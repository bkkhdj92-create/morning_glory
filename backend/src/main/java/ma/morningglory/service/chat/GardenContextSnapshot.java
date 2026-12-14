package ma.morningglory.service.chat;

import java.math.BigDecimal;
import java.util.List;

public record GardenContextSnapshot(
        String summaryForPrompt,
        String primaryGardenName,
        int zoneCount,
        List<ZoneSummary> zones,
        List<String> activeAlerts,
        List<String> plantNames,
        boolean hasDryZone,
        boolean hasLeakAlert,
        boolean hasDiseaseAlert
) {
    public record ZoneSummary(
            String name,
            BigDecimal soilMoisturePct,
            BigDecimal moistureThreshold,
            BigDecimal temperatureC,
            boolean autoIrrigationEnabled
    ) {}
}
