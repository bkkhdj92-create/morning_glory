package ma.morningglory.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import ma.morningglory.model.enums.DeviceProtocol;
import ma.morningglory.model.enums.DeviceStatus;
import ma.morningglory.model.enums.DeviceType;

import java.math.BigDecimal;
import java.time.Instant;
import java.util.List;

public class IotDtos {

    public record IotIngestRequest(
            @NotBlank String deviceUid,
            BigDecimal soilMoisturePct,
            BigDecimal temperatureC,
            BigDecimal airHumidityPct,
            BigDecimal waterFlowLpm
    ) {}

    public record IotIngestResponse(
            boolean accepted,
            String deviceUid,
            Long zoneId,
            boolean autoIrrigationTriggered,
            List<String> generatedAlerts,
            Instant recordedAt
    ) {}

    public record SimulateScenarioRequest(
            @NotNull Long zoneId,
            @NotBlank String scenario
    ) {}

    public record CreateClientDeviceRequest(
            @NotNull Long zoneId,
            @NotBlank String deviceUid,
            @NotNull DeviceType deviceType,
            @NotNull DeviceProtocol protocol,
            String streamUrl
    ) {}

    public record UpdateDeviceRequest(
            DeviceStatus status,
            DeviceProtocol protocol,
            String streamUrl
    ) {}

    public record CameraDiagnosisResponse(
            String status,
            String healthLabel,
            String detectedCondition,
            int confidencePct,
            String treatmentAdvice,
            boolean alertCreated,
            Instant analyzedAt
    ) {}
}
