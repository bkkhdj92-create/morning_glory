package ma.morningglory.service;

import ma.morningglory.dto.IotDtos.IotIngestResponse;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.Device;
import ma.morningglory.model.SensorReading;
import ma.morningglory.model.Zone;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.DeviceType;
import ma.morningglory.repository.DeviceRepository;
import ma.morningglory.repository.SensorReadingRepository;
import ma.morningglory.repository.ZoneRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.List;
import java.util.concurrent.ThreadLocalRandom;

@Service
public class IoTSimulatorService {

    private static final Logger log = LoggerFactory.getLogger(IoTSimulatorService.class);

    private final DeviceRepository deviceRepository;
    private final ZoneRepository zoneRepository;
    private final SensorReadingRepository sensorReadingRepository;
    private final IotRuleEngineService ruleEngineService;
    private final ActiveIrrigationTracker activeIrrigationTracker;
    private final boolean simulatorEnabled;

    public IoTSimulatorService(DeviceRepository deviceRepository,
                               ZoneRepository zoneRepository,
                               SensorReadingRepository sensorReadingRepository,
                               IotRuleEngineService ruleEngineService,
                               ActiveIrrigationTracker activeIrrigationTracker,
                               @Value("${app.iot.simulator.enabled:true}") boolean simulatorEnabled) {
        this.deviceRepository = deviceRepository;
        this.zoneRepository = zoneRepository;
        this.sensorReadingRepository = sensorReadingRepository;
        this.ruleEngineService = ruleEngineService;
        this.activeIrrigationTracker = activeIrrigationTracker;
        this.simulatorEnabled = simulatorEnabled;
    }

    @Scheduled(fixedRate = 15000, initialDelay = 10000)
    public void simulatePeriodicTelemetry() {
        if (!simulatorEnabled) {
            return;
        }
        List<Zone> zones = zoneRepository.findAll();
        for (Zone zone : zones) {
            List<Device> zoneDevices = deviceRepository.findByZoneIdOrderByIdAsc(zone.getId());
            Device primarySensor = zoneDevices.stream()
                    .filter(d -> d.getStatus() == DeviceStatus.ONLINE && d.getDeviceType() != DeviceType.IP_CAMERA)
                    .findFirst()
                    .orElse(null);
            if (primarySensor == null) {
                continue;
            }

            SensorReading latest = sensorReadingRepository.findTopByZoneIdOrderByRecordedAtDesc(zone.getId()).orElse(null);
            double baseMoisture = latest != null && latest.getSoilMoisturePct() != null
                    ? latest.getSoilMoisturePct().doubleValue()
                    : 44.0;
            double baseTemp = latest != null && latest.getTemperatureC() != null
                    ? latest.getTemperatureC().doubleValue()
                    : 22.8;
            double baseAir = latest != null && latest.getAirHumidityPct() != null
                    ? latest.getAirHumidityPct().doubleValue()
                    : 60.0;

            ThreadLocalRandom rnd = ThreadLocalRandom.current();
            double deltaMoisture = activeIrrigationTracker.isZoneIrrigating(zone.getId())
                    ? rnd.nextDouble(1.0, 3.0)
                    : rnd.nextDouble(-0.8, 0.5);
            double nextMoisture = clamp(baseMoisture + deltaMoisture, 22.0, 68.0);
            double nextTemp = clamp(baseTemp + rnd.nextDouble(-0.4, 0.4), 17.5, 31.0);
            double nextAir = clamp(baseAir + rnd.nextDouble(-1.2, 1.2), 45.0, 78.0);
            double flow = activeIrrigationTracker.isZoneIrrigating(zone.getId()) ? 12.0 : 0.0;

            try {
                ruleEngineService.processTelemetry(
                        primarySensor,
                        bd(nextMoisture),
                        bd(nextTemp),
                        bd(nextAir),
                        bd(flow),
                        false
                );
            } catch (Exception ex) {
                log.debug("Simulation IoT ignorée pour zone {}: {}", zone.getId(), ex.getMessage());
            }
        }
    }

    public IotIngestResponse triggerScenario(Long zoneId, Long userId, boolean isAdmin, String scenario) {
        Zone zone = isAdmin
                ? zoneRepository.findById(zoneId).orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Zone introuvable."))
                : zoneRepository.findByIdAndGardenUserId(zoneId, userId)
                        .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Accès refusé à cette zone."));

        List<Device> devices = deviceRepository.findByZoneIdOrderByIdAsc(zone.getId());
        Device sensor = devices.stream()
                .filter(d -> d.getDeviceType() != DeviceType.IP_CAMERA)
                .findFirst()
                .orElseGet(() -> createVirtualSensorIfMissing(zone));

        String normalized = scenario.trim().toUpperCase();
        return switch (normalized) {
            case "DRY_SOIL" -> ruleEngineService.processTelemetry(
                    sensor,
                    BigDecimal.valueOf(18.0),
                    BigDecimal.valueOf(28.4),
                    BigDecimal.valueOf(44.0),
                    BigDecimal.ZERO,
                    true
            );
            case "WATER_LEAK" -> {
                activeIrrigationTracker.clearIrrigating(zone.getId());
                yield ruleEngineService.processTelemetry(
                        sensor,
                        BigDecimal.valueOf(45.0),
                        BigDecimal.valueOf(23.0),
                        BigDecimal.valueOf(58.0),
                        BigDecimal.valueOf(17.5),
                        false
                );
            }
            default -> throw new ApiException(HttpStatus.BAD_REQUEST, "Scénario non supporté : " + scenario + " (attendu : DRY_SOIL ou WATER_LEAK)");
        };
    }

    private Device createVirtualSensorIfMissing(Zone zone) {
        Device virtual = new Device();
        virtual.setZone(zone);
        virtual.setDeviceUid("MG-SIM-" + zone.getId());
        virtual.setDeviceType(DeviceType.SOIL_MOISTURE);
        virtual.setProtocol(ma.morningglory.model.enums.DeviceProtocol.MQTT_BRIDGE);
        virtual.setDeviceApiKey("mg-sim-key-" + zone.getId());
        virtual.setStatus(DeviceStatus.ONLINE);
        return deviceRepository.save(virtual);
    }

    private double clamp(double value, double min, double max) {
        return Math.max(min, Math.min(max, value));
    }

    private BigDecimal bd(double v) {
        return BigDecimal.valueOf(v).setScale(2, RoundingMode.HALF_UP);
    }
}
