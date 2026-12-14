package ma.morningglory.dto;

import jakarta.validation.constraints.DecimalMax;
import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import ma.morningglory.model.enums.AlertSeverity;
import ma.morningglory.model.enums.AlertType;
import ma.morningglory.model.enums.DeviceProtocol;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.DeviceType;
import ma.morningglory.model.enums.TriggerType;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public class GardenDtos {

    public record CreateGardenRequest(
            @NotBlank String name,
            String city,
            @NotNull @DecimalMin("1.0") BigDecimal surfaceM2
    ) {}

    public record GardenDto(
            Long id,
            String name,
            String city,
            BigDecimal surfaceM2,
            int zoneCount,
            long activeAlertsCount,
            Instant createdAt
    ) {}

    public record CreateZoneRequest(
            @NotBlank String name,
            String soilType,
            @DecimalMin("5.0") @DecimalMax("90.0") BigDecimal moistureThreshold,
            Boolean autoIrrigationEnabled
    ) {}

    public record UpdateZoneSettingsRequest(
            @DecimalMin("5.0") @DecimalMax("90.0") BigDecimal moistureThreshold,
            Boolean autoIrrigationEnabled
    ) {}

    public record IrrigateRequest(
            @Min(10) @Max(1800) Integer durationSeconds
    ) {}

    public record ZoneTelemetryDto(
            Long id,
            String name,
            String soilType,
            BigDecimal moistureThreshold,
            boolean autoIrrigationEnabled,
            BigDecimal latestSoilMoisturePct,
            BigDecimal latestTemperatureC,
            BigDecimal latestAirHumidityPct,
            BigDecimal latestWaterFlowLpm,
            Instant lastReadingAt,
            List<DeviceDto> devices
    ) {}

    public record DeviceDto(
            Long id,
            Long zoneId,
            String zoneName,
            String gardenName,
            String ownerEmail,
            String deviceUid,
            DeviceType deviceType,
            DeviceProtocol protocol,
            String streamUrl,
            String deviceApiKey,
            DeviceStatus status,
            Instant lastSeenAt
    ) {}

    public record SensorPointDto(
            Instant recordedAt,
            Long zoneId,
            String zoneName,
            BigDecimal soilMoisturePct,
            BigDecimal temperatureC,
            BigDecimal airHumidityPct,
            BigDecimal waterFlowLpm
    ) {}

    public record AlertDto(
            Long id,
            Long gardenId,
            Long zoneId,
            String zoneName,
            AlertType alertType,
            AlertSeverity severity,
            String message,
            boolean resolved,
            Instant createdAt
    ) {}

    public record IrrigationLogDto(
            Long id,
            Long zoneId,
            String zoneName,
            TriggerType triggerType,
            Integer durationSeconds,
            BigDecimal waterUsedLiters,
            Instant createdAt
    ) {}

    public record GardenPlantDto(
            Long id,
            Long plantId,
            String nameFr,
            String nameAr,
            String scientificName,
            String imageUrl,
            String zoneName,
            Integer quantity,
            Instant plantedAt
    ) {}

    public record DashboardResponse(
            GardenDto garden,
            List<ZoneTelemetryDto> zones,
            List<AlertDto> activeAlerts,
            List<SensorPointDto> history24h,
            List<DailyWaterPointDto> water7d,
            List<IrrigationLogDto> recentIrrigations,
            List<GardenPlantDto> gardenPlants,
            BigDecimal totalWater7dLiters,
            BigDecimal estimatedSavingsMad,
            int waterSavingsPercent
    ) {}

    public record DailyWaterPointDto(
            String day,
            String zoneName,
            BigDecimal liters
    ) {}

    public record WaterReportResponse(
            Long gardenId,
            String gardenName,
            BigDecimal smartWaterUsedLiters,
            BigDecimal traditionalEstimatedLiters,
            BigDecimal litersSaved,
            int savingsPercent,
            BigDecimal estimatedSavingsMad,
            List<DailyWaterPointDto> dailyBreakdown,
            List<IrrigationLogDto> logs
    ) {}
}
