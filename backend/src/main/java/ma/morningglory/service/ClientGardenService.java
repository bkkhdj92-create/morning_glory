package ma.morningglory.service;

import ma.morningglory.dto.CatalogAndAdminDtos.AddGardenPlantRequest;
import ma.morningglory.dto.GardenDtos.*;
import ma.morningglory.dto.IotDtos.CreateClientDeviceRequest;
import ma.morningglory.exception.ApiException;
import ma.morningglory.model.*;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.DeviceType;
import ma.morningglory.model.enums.TriggerType;
import ma.morningglory.repository.*;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.UUID;

@Service
public class ClientGardenService {

    private static final BigDecimal FLOW_RATE_LPS = BigDecimal.valueOf(0.20); // 12 L/min
    private static final BigDecimal MAD_PER_LITER = BigDecimal.valueOf(0.016); // ~16 MAD/m³

    private final UserRepository userRepository;
    private final GardenRepository gardenRepository;
    private final ZoneRepository zoneRepository;
    private final DeviceRepository deviceRepository;
    private final SensorReadingRepository sensorReadingRepository;
    private final IrrigationLogRepository irrigationLogRepository;
    private final AlertRepository alertRepository;
    private final PlantCatalogRepository plantCatalogRepository;
    private final GardenPlantRepository gardenPlantRepository;
    private final ActiveIrrigationTracker activeIrrigationTracker;

    public ClientGardenService(UserRepository userRepository,
                               GardenRepository gardenRepository,
                               ZoneRepository zoneRepository,
                               DeviceRepository deviceRepository,
                               SensorReadingRepository sensorReadingRepository,
                               IrrigationLogRepository irrigationLogRepository,
                               AlertRepository alertRepository,
                               PlantCatalogRepository plantCatalogRepository,
                               GardenPlantRepository gardenPlantRepository,
                               ActiveIrrigationTracker activeIrrigationTracker) {
        this.userRepository = userRepository;
        this.gardenRepository = gardenRepository;
        this.zoneRepository = zoneRepository;
        this.deviceRepository = deviceRepository;
        this.sensorReadingRepository = sensorReadingRepository;
        this.irrigationLogRepository = irrigationLogRepository;
        this.alertRepository = alertRepository;
        this.plantCatalogRepository = plantCatalogRepository;
        this.gardenPlantRepository = gardenPlantRepository;
        this.activeIrrigationTracker = activeIrrigationTracker;
    }

    @Transactional(readOnly = true)
    public List<GardenDto> getUserGardens(Long userId) {
        return gardenRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .map(this::toGardenDto)
                .toList();
    }

    @Transactional
    public GardenDto createGarden(Long userId, CreateGardenRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Utilisateur introuvable."));
        Garden garden = new Garden();
        garden.setUser(user);
        garden.setName(request.name().trim());
        garden.setCity(request.city() != null && !request.city().isBlank() ? request.city().trim() : user.getCity());
        garden.setSurfaceM2(request.surfaceM2());
        Garden saved = gardenRepository.save(garden);

        Zone defaultZone = new Zone();
        defaultZone.setGarden(saved);
        defaultZone.setName("Zone 1 - Principale");
        defaultZone.setSoilType("Limoneux");
        defaultZone.setMoistureThreshold(BigDecimal.valueOf(30.0));
        defaultZone.setAutoIrrigationEnabled(true);
        zoneRepository.save(defaultZone);

        return toGardenDto(saved);
    }

    @Transactional
    public void deleteGarden(Long gardenId, Long userId) {
        Garden garden = gardenRepository.findByIdAndUserId(gardenId, userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Jardin introuvable ou accès refusé."));
        gardenRepository.delete(garden);
    }

    @Transactional(readOnly = true)
    public List<ZoneTelemetryDto> getZonesForGarden(Long gardenId, Long userId) {
        Garden garden = requireGardenOwner(gardenId, userId);
        return zoneRepository.findByGardenIdOrderByIdAsc(garden.getId()).stream()
                .map(this::toZoneTelemetryDto)
                .toList();
    }

    @Transactional
    public ZoneTelemetryDto createZone(Long gardenId, Long userId, CreateZoneRequest request) {
        Garden garden = requireGardenOwner(gardenId, userId);
        Zone zone = new Zone();
        zone.setGarden(garden);
        zone.setName(request.name().trim());
        zone.setSoilType(request.soilType() != null && !request.soilType().isBlank() ? request.soilType().trim() : "Argilo-calcaire");
        zone.setMoistureThreshold(request.moistureThreshold() != null ? request.moistureThreshold() : BigDecimal.valueOf(30.0));
        zone.setAutoIrrigationEnabled(request.autoIrrigationEnabled() == null || request.autoIrrigationEnabled());
        Zone saved = zoneRepository.save(zone);
        return toZoneTelemetryDto(saved);
    }

    @Transactional
    public ZoneTelemetryDto updateZoneSettings(Long zoneId, Long userId, UpdateZoneSettingsRequest request) {
        Zone zone = zoneRepository.findByIdAndGardenUserId(zoneId, userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Zone introuvable ou accès refusé."));
        if (request.moistureThreshold() != null) {
            zone.setMoistureThreshold(request.moistureThreshold());
        }
        if (request.autoIrrigationEnabled() != null) {
            zone.setAutoIrrigationEnabled(request.autoIrrigationEnabled());
        }
        return toZoneTelemetryDto(zoneRepository.save(zone));
    }

    @Transactional(readOnly = true)
    public DashboardResponse getDashboard(Long gardenId, Long userId) {
        Garden garden = requireGardenOwner(gardenId, userId);
        List<Zone> zones = zoneRepository.findByGardenIdOrderByIdAsc(garden.getId());
        List<ZoneTelemetryDto> zoneDtos = zones.stream().map(this::toZoneTelemetryDto).toList();

        List<AlertDto> activeAlerts = alertRepository.findByGardenIdAndIsResolvedFalseOrderByCreatedAtDesc(garden.getId())
                .stream()
                .map(this::toAlertDto)
                .toList();

        Instant since24h = Instant.now().minus(24, ChronoUnit.HOURS);
        List<SensorPointDto> history24h = sensorReadingRepository
                .findByZoneGardenIdAndRecordedAtAfterOrderByRecordedAtAsc(garden.getId(), since24h)
                .stream()
                .map(r -> new SensorPointDto(
                        r.getRecordedAt(),
                        r.getZone().getId(),
                        r.getZone().getName(),
                        r.getSoilMoisturePct(),
                        r.getTemperatureC(),
                        r.getAirHumidityPct(),
                        r.getWaterFlowLpm()
                ))
                .toList();

        Instant since7d = Instant.now().minus(7, ChronoUnit.DAYS);
        List<DailyWaterPointDto> water7d = mapDailyWater(irrigationLogRepository.aggregateDailyWaterByGarden(garden.getId(), since7d));
        BigDecimal totalWater7d = irrigationLogRepository.sumWaterUsedByGardenSince(garden.getId(), since7d);
        if (totalWater7d == null) totalWater7d = BigDecimal.ZERO;

        int savingsPct = 32;
        BigDecimal traditionalEstimate = totalWater7d.compareTo(BigDecimal.ZERO) > 0
                ? totalWater7d.divide(BigDecimal.valueOf(1.0 - (savingsPct / 100.0)), 2, RoundingMode.HALF_UP)
                : BigDecimal.ZERO;
        BigDecimal litersSaved = traditionalEstimate.subtract(totalWater7d).max(BigDecimal.ZERO);
        BigDecimal savingsMad = litersSaved.multiply(MAD_PER_LITER).setScale(2, RoundingMode.HALF_UP);

        List<IrrigationLogDto> recentIrrigations = irrigationLogRepository.findTop20ByZoneGardenIdOrderByCreatedAtDesc(garden.getId())
                .stream()
                .map(this::toIrrigationLogDto)
                .toList();

        List<GardenPlantDto> gardenPlants = gardenPlantRepository.findByGardenIdOrderByPlantedAtDesc(garden.getId())
                .stream()
                .map(this::toGardenPlantDto)
                .toList();

        return new DashboardResponse(
                toGardenDto(garden),
                zoneDtos,
                activeAlerts,
                history24h,
                water7d,
                recentIrrigations,
                gardenPlants,
                totalWater7d.setScale(2, RoundingMode.HALF_UP),
                savingsMad,
                savingsPct
        );
    }

    @Transactional
    public IrrigationLogDto irrigateZone(Long zoneId, Long userId, int durationSeconds) {
        Zone zone = zoneRepository.findByIdAndGardenUserId(zoneId, userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Zone introuvable ou accès refusé."));

        int safeDuration = Math.max(10, Math.min(1800, durationSeconds));
        activeIrrigationTracker.markIrrigating(zone.getId(), safeDuration);

        BigDecimal waterUsed = FLOW_RATE_LPS.multiply(BigDecimal.valueOf(safeDuration)).setScale(2, RoundingMode.HALF_UP);
        IrrigationLog log = new IrrigationLog();
        log.setZone(zone);
        log.setTriggerType(TriggerType.MANUAL);
        log.setDurationSeconds(safeDuration);
        log.setWaterUsedLiters(waterUsed);
        IrrigationLog savedLog = irrigationLogRepository.save(log);

        // Met à jour le dernier relevé d'humidité de la zone
        List<Device> devices = deviceRepository.findByZoneIdOrderByIdAsc(zone.getId());
        Device sensor = devices.stream()
                .filter(d -> d.getDeviceType() != DeviceType.IP_CAMERA)
                .findFirst()
                .orElse(null);

        if (sensor != null) {
            SensorReading latest = sensorReadingRepository.findTopByZoneIdOrderByRecordedAtDesc(zone.getId()).orElse(null);
            BigDecimal currentMoisture = latest != null && latest.getSoilMoisturePct() != null
                    ? latest.getSoilMoisturePct()
                    : BigDecimal.valueOf(35.0);
            BigDecimal boost = BigDecimal.valueOf(Math.min(20.0, safeDuration / 6.0));

            SensorReading updated = new SensorReading();
            updated.setDevice(sensor);
            updated.setZone(zone);
            updated.setSoilMoisturePct(currentMoisture.add(boost).min(BigDecimal.valueOf(62.0)).setScale(2, RoundingMode.HALF_UP));
            updated.setTemperatureC(latest != null && latest.getTemperatureC() != null ? latest.getTemperatureC() : BigDecimal.valueOf(22.5));
            updated.setAirHumidityPct(latest != null && latest.getAirHumidityPct() != null ? latest.getAirHumidityPct() : BigDecimal.valueOf(60.0));
            updated.setWaterFlowLpm(BigDecimal.valueOf(12.00));
            updated.setRecordedAt(Instant.now());
            sensorReadingRepository.save(updated);
        }

        return toIrrigationLogDto(savedLog);
    }

    @Transactional
    public AlertDto resolveAlert(Long alertId, Long userId) {
        Alert alert = alertRepository.findByIdAndGardenUserId(alertId, userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Alerte introuvable ou accès refusé."));
        alert.setResolved(true);
        return toAlertDto(alertRepository.save(alert));
    }

    @Transactional(readOnly = true)
    public WaterReportResponse getWaterReport(Long gardenId, Long userId) {
        Garden garden = requireGardenOwner(gardenId, userId);
        Instant since30d = Instant.now().minus(30, ChronoUnit.DAYS);

        BigDecimal smartWater = irrigationLogRepository.sumWaterUsedByGardenSince(garden.getId(), since30d);
        if (smartWater == null) smartWater = BigDecimal.ZERO;

        int savingsPct = 34;
        BigDecimal traditionalWater = smartWater.compareTo(BigDecimal.ZERO) > 0
                ? smartWater.divide(BigDecimal.valueOf(1.0 - (savingsPct / 100.0)), 2, RoundingMode.HALF_UP)
                : BigDecimal.ZERO;
        BigDecimal litersSaved = traditionalWater.subtract(smartWater).max(BigDecimal.ZERO).setScale(2, RoundingMode.HALF_UP);
        BigDecimal savingsMad = litersSaved.multiply(MAD_PER_LITER).setScale(2, RoundingMode.HALF_UP);

        List<DailyWaterPointDto> daily = mapDailyWater(irrigationLogRepository.aggregateDailyWaterByGarden(garden.getId(), since30d));
        List<IrrigationLogDto> logs = irrigationLogRepository.findByZoneGardenIdAndCreatedAtAfterOrderByCreatedAtDesc(garden.getId(), since30d)
                .stream()
                .map(this::toIrrigationLogDto)
                .toList();

        return new WaterReportResponse(
                garden.getId(),
                garden.getName(),
                smartWater.setScale(2, RoundingMode.HALF_UP),
                traditionalWater,
                litersSaved,
                savingsPct,
                savingsMad,
                daily,
                logs
        );
    }

    @Transactional(readOnly = true)
    public List<DeviceDto> getClientDevices(Long userId) {
        return deviceRepository.findByZoneGardenUserIdOrderByIdAsc(userId).stream()
                .map(this::toDeviceDto)
                .toList();
    }

    @Transactional
    public DeviceDto addClientDevice(Long userId, CreateClientDeviceRequest request) {
        Zone zone = zoneRepository.findByIdAndGardenUserId(request.zoneId(), userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Zone introuvable ou accès refusé."));
        if (deviceRepository.findByDeviceUid(request.deviceUid().trim()).isPresent()) {
            throw new ApiException(HttpStatus.CONFLICT, "Un appareil avec cet identifiant UID existe déjà.");
        }

        Device device = new Device();
        device.setZone(zone);
        device.setDeviceUid(request.deviceUid().trim());
        device.setDeviceType(request.deviceType());
        device.setProtocol(request.protocol());
        device.setStreamUrl(request.streamUrl());
        device.setDeviceApiKey("mg-" + UUID.randomUUID().toString().substring(0, 12));
        device.setStatus(DeviceStatus.ONLINE);
        device.setLastSeenAt(Instant.now());
        return toDeviceDto(deviceRepository.save(device));
    }

    @Transactional
    public GardenPlantDto addPlantToGarden(Long userId, AddGardenPlantRequest request) {
        Garden garden = requireGardenOwner(request.gardenId(), userId);
        PlantCatalog plant = plantCatalogRepository.findById(request.plantId())
                .orElseThrow(() -> new ApiException(HttpStatus.NOT_FOUND, "Plante introuvable dans le catalogue."));

        Zone zone = null;
        if (request.zoneId() != null) {
            zone = zoneRepository.findByIdAndGardenUserId(request.zoneId(), userId)
                    .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Zone invalide pour ce jardin."));
        } else {
            List<Zone> zones = zoneRepository.findByGardenIdOrderByIdAsc(garden.getId());
            if (!zones.isEmpty()) zone = zones.get(0);
        }

        GardenPlant gp = new GardenPlant();
        gp.setGarden(garden);
        gp.setZone(zone);
        gp.setPlant(plant);
        gp.setQuantity(request.quantity() != null ? request.quantity() : 1);
        return toGardenPlantDto(gardenPlantRepository.save(gp));
    }

    public Garden requireGardenOwner(Long gardenId, Long userId) {
        return gardenRepository.findByIdAndUserId(gardenId, userId)
                .orElseThrow(() -> new ApiException(HttpStatus.FORBIDDEN, "Jardin introuvable ou accès non autorisé."));
    }

    public DeviceDto toDeviceDto(Device d) {
        return new DeviceDto(
                d.getId(),
                d.getZone().getId(),
                d.getZone().getName(),
                d.getZone().getGarden().getName(),
                d.getZone().getGarden().getUser().getEmail(),
                d.getDeviceUid(),
                d.getDeviceType(),
                d.getProtocol(),
                d.getStreamUrl(),
                d.getDeviceApiKey(),
                d.getStatus(),
                d.getLastSeenAt()
        );
    }

    private GardenDto toGardenDto(Garden g) {
        int zoneCount = zoneRepository.findByGardenIdOrderByIdAsc(g.getId()).size();
        long alertsCount = alertRepository.findByGardenIdAndIsResolvedFalseOrderByCreatedAtDesc(g.getId()).size();
        return new GardenDto(g.getId(), g.getName(), g.getCity(), g.getSurfaceM2(), zoneCount, alertsCount, g.getCreatedAt());
    }

    private ZoneTelemetryDto toZoneTelemetryDto(Zone z) {
        SensorReading latest = sensorReadingRepository.findTopByZoneIdOrderByRecordedAtDesc(z.getId()).orElse(null);
        List<DeviceDto> devices = deviceRepository.findByZoneIdOrderByIdAsc(z.getId()).stream()
                .map(this::toDeviceDto)
                .toList();
        return new ZoneTelemetryDto(
                z.getId(),
                z.getName(),
                z.getSoilType(),
                z.getMoistureThreshold(),
                z.isAutoIrrigationEnabled(),
                latest != null ? latest.getSoilMoisturePct() : BigDecimal.valueOf(40.0),
                latest != null ? latest.getTemperatureC() : BigDecimal.valueOf(22.0),
                latest != null ? latest.getAirHumidityPct() : BigDecimal.valueOf(60.0),
                latest != null ? latest.getWaterFlowLpm() : BigDecimal.ZERO,
                latest != null ? latest.getRecordedAt() : z.getCreatedAt(),
                devices
        );
    }

    private AlertDto toAlertDto(Alert a) {
        return new AlertDto(
                a.getId(),
                a.getGarden().getId(),
                a.getZone() != null ? a.getZone().getId() : null,
                a.getZone() != null ? a.getZone().getName() : null,
                a.getAlertType(),
                a.getSeverity(),
                a.getMessage(),
                a.isResolved(),
                a.getCreatedAt()
        );
    }

    private IrrigationLogDto toIrrigationLogDto(IrrigationLog l) {
        return new IrrigationLogDto(
                l.getId(),
                l.getZone().getId(),
                l.getZone().getName(),
                l.getTriggerType(),
                l.getDurationSeconds(),
                l.getWaterUsedLiters(),
                l.getCreatedAt()
        );
    }

    private GardenPlantDto toGardenPlantDto(GardenPlant gp) {
        return new GardenPlantDto(
                gp.getId(),
                gp.getPlant().getId(),
                gp.getPlant().getNameFr(),
                gp.getPlant().getNameAr(),
                gp.getPlant().getScientificName(),
                gp.getPlant().getImageUrl(),
                gp.getZone() != null ? gp.getZone().getName() : null,
                gp.getQuantity(),
                gp.getPlantedAt()
        );
    }

    private List<DailyWaterPointDto> mapDailyWater(List<Object[]> rows) {
        return rows.stream()
                .map(row -> new DailyWaterPointDto(
                        String.valueOf(row[0]),
                        String.valueOf(row[1]),
                        row[2] instanceof BigDecimal bd ? bd : new BigDecimal(String.valueOf(row[2]))
                ))
                .toList();
    }
}
