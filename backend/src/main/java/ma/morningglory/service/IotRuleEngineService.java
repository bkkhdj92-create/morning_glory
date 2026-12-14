package ma.morningglory.service;

import ma.morningglory.dto.IotDtos.IotIngestRequest;
import ma.morningglory.dto.IotDtos.IotIngestResponse;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Alert;
import ma.morningglory.model.Device;
import ma.morningglory.model.IrrigationLog;
import ma.morningglory.model.SensorReading;
import ma.morningglory.model.Zone;
import ma.morningglory.model.enums.AlertSeverity;
import ma.morningglory.model.enums.AlertType;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.TriggerType;
import ma.morningglory.repository.AlertRepository;
import ma.morningglory.repository.DeviceRepository;
import ma.morningglory.repository.IrrigationLogRepository;
import ma.morningglory.repository.SensorReadingRepository;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Instant;
import java.util.ArrayList;
import java.util.List;

@Service
public class IotRuleEngineService {

    private final DeviceRepository deviceRepository;
    private final SensorReadingRepository sensorReadingRepository;
    private final AlertRepository alertRepository;
    private final IrrigationLogRepository irrigationLogRepository;
    private final ActiveIrrigationTracker activeIrrigationTracker;
    private final String globalDeviceKey;

    public IotRuleEngineService(DeviceRepository deviceRepository,
                                SensorReadingRepository sensorReadingRepository,
                                AlertRepository alertRepository,
                                IrrigationLogRepository irrigationLogRepository,
                                ActiveIrrigationTracker activeIrrigationTracker,
                                @Value("${app.iot.device-key}") String globalDeviceKey) {
        this.deviceRepository = deviceRepository;
        this.sensorReadingRepository = sensorReadingRepository;
        this.alertRepository = alertRepository;
        this.irrigationLogRepository = irrigationLogRepository;
        this.activeIrrigationTracker = activeIrrigationTracker;
        this.globalDeviceKey = globalDeviceKey;
    }

    @Transactional
    public IotIngestResponse ingestExternalReading(IotIngestRequest request, String providedDeviceKey) {
        Device device = deviceRepository.findByDeviceUid(request.deviceUid().trim())
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Capteur IoT inconnu : " + request.deviceUid()));

        boolean validGlobal = globalDeviceKey != null && !globalDeviceKey.isBlank() && globalDeviceKey.equals(providedDeviceKey);
        boolean validPerDevice = device.getDeviceApiKey() != null && device.getDeviceApiKey().equals(providedDeviceKey);
        if (!validGlobal && !validPerDevice) {
            throw new ApiException(HttpStatus.UNAUTHORIZED, "Clé IoT (X-Device-Key) invalide.");
        }

        return processTelemetry(device, request.soilMoisturePct(), request.temperatureC(),
                request.airHumidityPct(), request.waterFlowLpm(), false);
    }

    @Transactional
    public IotIngestResponse processTelemetry(Device device,
                                              BigDecimal soilMoisturePct,
                                              BigDecimal temperatureC,
                                              BigDecimal airHumidityPct,
                                              BigDecimal waterFlowLpm,
                                              boolean forceAlertOnDry) {
        Instant now = Instant.now();
        Zone zone = device.getZone();

        device.setStatus(DeviceStatus.ONLINE);
        device.setLastSeenAt(now);
        deviceRepository.save(device);

        SensorReading reading = new SensorReading();
        reading.setDevice(device);
        reading.setZone(zone);
        reading.setSoilMoisturePct(soilMoisturePct);
        reading.setTemperatureC(temperatureC);
        reading.setAirHumidityPct(airHumidityPct);
        reading.setWaterFlowLpm(waterFlowLpm != null ? waterFlowLpm : BigDecimal.ZERO);
        reading.setRecordedAt(now);
        sensorReadingRepository.save(reading);

        List<String> generatedAlerts = new ArrayList<>();
        boolean autoTriggered = false;

        // Règle 1 : Sol sec -> Alerte DRY_SOIL + arrosage automatique si activé
        if (soilMoisturePct != null && soilMoisturePct.compareTo(zone.getMoistureThreshold()) < 0) {
            boolean alreadyOpen = alertRepository.existsByZoneIdAndAlertTypeAndIsResolvedFalse(zone.getId(), AlertType.DRY_SOIL);
            if (!alreadyOpen || forceAlertOnDry) {
                Alert alert = new Alert();
                alert.setGarden(zone.getGarden());
                alert.setZone(zone);
                alert.setAlertType(AlertType.DRY_SOIL);
                alert.setSeverity(soilMoisturePct.compareTo(BigDecimal.valueOf(20)) < 0 ? AlertSeverity.CRITICAL : AlertSeverity.WARNING);
                alert.setMessage(String.format(
                        "Sol sec détecté sur %s (%s%% < seuil %s%%).",
                        zone.getName(),
                        soilMoisturePct.setScale(1, RoundingMode.HALF_UP),
                        zone.getMoistureThreshold().setScale(1, RoundingMode.HALF_UP)
                ));
                alertRepository.save(alert);
                generatedAlerts.add(AlertType.DRY_SOIL.name());
            }

            if (zone.isAutoIrrigationEnabled()) {
                autoTriggered = true;
                int durationSeconds = 60;
                BigDecimal liters = BigDecimal.valueOf(12.00);
                activeIrrigationTracker.markIrrigating(zone.getId(), durationSeconds);

                IrrigationLog log = new IrrigationLog();
                log.setZone(zone);
                log.setTriggerType(TriggerType.AUTO_RULE);
                log.setDurationSeconds(durationSeconds);
                log.setWaterUsedLiters(liters);
                irrigationLogRepository.save(log);

                // Remontée d'humidité simulée suite à l'arrosage automatique
                SensorReading recoveryReading = new SensorReading();
                recoveryReading.setDevice(device);
                recoveryReading.setZone(zone);
                BigDecimal recoveredMoisture = soilMoisturePct.add(BigDecimal.valueOf(18.0))
                        .min(BigDecimal.valueOf(52.0));
                recoveryReading.setSoilMoisturePct(recoveredMoisture);
                recoveryReading.setTemperatureC(temperatureC);
                recoveryReading.setAirHumidityPct(airHumidityPct);
                recoveryReading.setWaterFlowLpm(BigDecimal.valueOf(12.0));
                recoveryReading.setRecordedAt(now.plusSeconds(2));
                sensorReadingRepository.save(recoveryReading);
            }
        }

        // Règle 2 : Débit anormal > 10 L/min sans arrosage actif -> Fuite d'eau CRITICAL
        if (waterFlowLpm != null
                && waterFlowLpm.compareTo(BigDecimal.valueOf(10.0)) > 0
                && !activeIrrigationTracker.isZoneIrrigating(zone.getId())) {
            Alert leakAlert = new Alert();
            leakAlert.setGarden(zone.getGarden());
            leakAlert.setZone(zone);
            leakAlert.setAlertType(AlertType.WATER_LEAK);
            leakAlert.setSeverity(AlertSeverity.CRITICAL);
            leakAlert.setMessage(String.format(
                    "Fuite d'eau critique sur %s : débit anormal de %s L/min détecté hors arrosage !",
                    zone.getName(),
                    waterFlowLpm.setScale(1, RoundingMode.HALF_UP)
            ));
            alertRepository.save(leakAlert);
            generatedAlerts.add(AlertType.WATER_LEAK.name());
        }

        return new IotIngestResponse(true, device.getDeviceUid(), zone.getId(), autoTriggered, generatedAlerts, now);
    }
}
