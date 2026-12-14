package ma.morningglory.service.chat;

import ma.morningglory.model.Alert;
import ma.morningglory.model.Garden;
import ma.morningglory.model.GardenPlant;
import ma.morningglory.model.SensorReading;
import ma.morningglory.model.Zone;
import ma.morningglory.model.enums.AlertType;
import ma.morningglory.repository.*;
import ma.morningglory.service.chat.GardenContextSnapshot.ZoneSummary;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class GardenContextService {

    private final GardenRepository gardenRepository;
    private final ZoneRepository zoneRepository;
    private final SensorReadingRepository sensorReadingRepository;
    private final AlertRepository alertRepository;
    private final GardenPlantRepository gardenPlantRepository;

    public GardenContextService(GardenRepository gardenRepository,
                                ZoneRepository zoneRepository,
                                SensorReadingRepository sensorReadingRepository,
                                AlertRepository alertRepository,
                                GardenPlantRepository gardenPlantRepository) {
        this.gardenRepository = gardenRepository;
        this.zoneRepository = zoneRepository;
        this.sensorReadingRepository = sensorReadingRepository;
        this.alertRepository = alertRepository;
        this.gardenPlantRepository = gardenPlantRepository;
    }

    @Transactional(readOnly = true)
    public GardenContextSnapshot buildContext(Long userId, Long requestedGardenId) {
        List<Garden> gardens = gardenRepository.findByUserIdOrderByCreatedAtDesc(userId);
        if (gardens.isEmpty()) {
            return new GardenContextSnapshot(
                    "Aucun jardin configuré pour cet utilisateur.",
                    "Aucun jardin",
                    0,
                    List.of(),
                    List.of(),
                    List.of(),
                    false,
                    false,
                    false
            );
        }

        Garden garden = gardens.stream()
                .filter(g -> requestedGardenId != null && g.getId().equals(requestedGardenId))
                .findFirst()
                .orElse(gardens.get(0));

        List<Zone> zones = zoneRepository.findByGardenIdOrderByIdAsc(garden.getId());
        List<ZoneSummary> zoneSummaries = new ArrayList<>();
        boolean hasDryZone = false;

        for (Zone z : zones) {
            SensorReading latest = sensorReadingRepository.findTopByZoneIdOrderByRecordedAtDesc(z.getId()).orElse(null);
            BigDecimal moisture = latest != null && latest.getSoilMoisturePct() != null
                    ? latest.getSoilMoisturePct() : BigDecimal.valueOf(40.0);
            BigDecimal temp = latest != null && latest.getTemperatureC() != null
                    ? latest.getTemperatureC() : BigDecimal.valueOf(22.5);
            if (moisture.compareTo(z.getMoistureThreshold()) < 0) {
                hasDryZone = true;
            }
            zoneSummaries.add(new ZoneSummary(z.getName(), moisture, z.getMoistureThreshold(), temp, z.isAutoIrrigationEnabled()));
        }

        List<Alert> alerts = alertRepository.findByGardenIdAndIsResolvedFalseOrderByCreatedAtDesc(garden.getId());
        List<String> alertMessages = alerts.stream().map(Alert::getMessage).toList();
        boolean hasLeakAlert = alerts.stream().anyMatch(a -> a.getAlertType() == AlertType.WATER_LEAK);
        boolean hasDiseaseAlert = alerts.stream().anyMatch(a -> a.getAlertType() == AlertType.PLANT_DISEASE);

        List<GardenPlant> gardenPlants = gardenPlantRepository.findByGardenIdOrderByPlantedAtDesc(garden.getId());
        List<String> plantNames = gardenPlants.stream()
                .map(gp -> gp.getPlant().getNameFr() + " (x" + gp.getQuantity() + ")")
                .toList();

        StringBuilder sb = new StringBuilder();
        sb.append("Jardin actif : ").append(garden.getName())
                .append(" à ").append(garden.getCity())
                .append(" (").append(garden.getSurfaceM2()).append(" m²). ");
        sb.append("Zones (").append(zoneSummaries.size()).append(") : ");
        sb.append(zoneSummaries.stream()
                .map(zs -> String.format("%s [humidité sol=%s%%, seuil=%s%%, temp=%s°C, arrosage auto=%s]",
                        zs.name(), zs.soilMoisturePct(), zs.moistureThreshold(), zs.temperatureC(),
                        zs.autoIrrigationEnabled() ? "activé" : "désactivé"))
                .collect(Collectors.joining(" ; ")));
        if (!plantNames.isEmpty()) {
            sb.append(". Plantes du jardin : ").append(String.join(", ", plantNames));
        }
        if (!alertMessages.isEmpty()) {
            sb.append(". Alertes actives : ").append(String.join(" | ", alertMessages));
        } else {
            sb.append(". Aucune alerte active.");
        }

        return new GardenContextSnapshot(
                sb.toString(),
                garden.getName(),
                zoneSummaries.size(),
                zoneSummaries,
                alertMessages,
                plantNames,
                hasDryZone,
                hasLeakAlert,
                hasDiseaseAlert
        );
    }
}
