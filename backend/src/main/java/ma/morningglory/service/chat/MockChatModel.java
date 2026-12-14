package ma.morningglory.service.chat;

import ma.morningglory.service.chat.GardenContextSnapshot.ZoneSummary;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Service;

import java.math.RoundingMode;
import java.util.List;
import java.util.Locale;

@Service
@ConditionalOnProperty(name = "app.chat.mode", havingValue = "MOCK", matchIfMissing = true)
public class MockChatModel implements ChatModel {

    @Override
    public ChatModelResult generateReply(String userMessage, GardenContextSnapshot context) {
        String q = userMessage.toLowerCase(Locale.ROOT);
        boolean suggestGardener = context.hasLeakAlert() || context.hasDiseaseAlert();

        if (context.zoneCount() == 0) {
            return new ChatModelResult(
                    "Vous n'avez pas encore de zone configurée. Créez un jardin et associez un capteur IoT pour que je puisse analyser votre sol en temps réel !",
                    false
            );
        }

        // 1. Fuite d'eau ou anomalie débit
        if (q.contains("fuite") || q.contains("leak") || q.contains("débit") || q.contains("تسرب")) {
            if (context.hasLeakAlert()) {
                return new ChatModelResult(
                        "Alerte critique confirmée sur " + context.primaryGardenName() + " : un débit d'eau anormal est actif hors cycle d'arrosage. Fermez la vanne principale et faites intervenir un technicien Morning Glory.",
                        true
                );
            }
            return new ChatModelResult(
                    "Bonne nouvelle : aucune fuite n'est détectée sur vos débitmètres à " + context.primaryGardenName() + ". Les débits sont normaux.",
                    false
            );
        }

        // 2. Question sur l'arrosage / humidité
        if (q.contains("arroser") || q.contains("arrosage") || q.contains("eau") || q.contains("humid") || q.contains("sec") || q.contains("سقي") || q.contains("ماء")) {
            StringBuilder reply = new StringBuilder("Voici l'état réel de votre jardin ").append(context.primaryGardenName()).append(" :\n");
            List<ZoneSummary> zones = context.zones();
            for (ZoneSummary z : zones) {
                boolean isDry = z.soilMoisturePct().compareTo(z.moistureThreshold()) < 0;
                reply.append("• ").append(z.name()).append(" : humidité à ")
                        .append(z.soilMoisturePct().setScale(1, RoundingMode.HALF_UP)).append("% (seuil ")
                        .append(z.moistureThreshold().setScale(1, RoundingMode.HALF_UP)).append("%, ")
                        .append(z.temperatureC().setScale(1, RoundingMode.HALF_UP)).append("°C). ");
                if (isDry) {
                    reply.append("Sol sec : un arrosage immédiat de 60 à 90s est recommandé.\n");
                } else {
                    reply.append("Hydratation optimale, inutile d'arroser maintenant.\n");
                }
            }
            if (!context.hasDryZone()) {
                reply.append("En différant l'arrosage inutile, vous économisez jusqu'à 34% d'eau aujourd'hui.");
            }
            return new ChatModelResult(reply.toString().trim(), suggestGardener);
        }

        // 3. Maladie, feuilles jaunes, parasites ou demande jardinier
        if (q.contains("malad") || q.contains("jaune") || q.contains("tache") || q.contains("puceron")
                || q.contains("oïdium") || q.contains("oidium") || q.contains("jardinier") || q.contains("technicien")
                || q.contains("مرض") || q.contains("بستاني")) {
            String plantsInfo = context.plantNames().isEmpty()
                    ? "vos massifs"
                    : String.join(", ", context.plantNames());
            String extraAlert = context.hasDiseaseAlert()
                    ? " Une alerte sanitaire caméra IA est d'ailleurs ouverte sur votre jardin."
                    : "";
            return new ChatModelResult(
                    "Pour surveiller la santé de " + plantsInfo + ", utilisez l'analyse photo dans le Centre IoT & Caméras." + extraAlert
                            + " Si le problème persiste sur le terrain ou concerne le système goutte-à-goutte, je vous recommande de planifier la visite d'un jardinier qualifié.",
                    true
            );
        }

        // 4. Alertes actives
        if (q.contains("alerte") || q.contains("problème") || q.contains("statut") || q.contains("état") || q.contains("تنبيه")) {
            if (context.activeAlerts().isEmpty()) {
                return new ChatModelResult(
                        "Tout est au vert sur " + context.primaryGardenName() + " ! Aucune alerte active sur vos " + context.zoneCount() + " zones.",
                        false
                );
            }
            return new ChatModelResult(
                    "Vous avez " + context.activeAlerts().size() + " alerte(s) active(s) sur " + context.primaryGardenName() + " : "
                            + String.join(" ; ", context.activeAlerts()),
                    true
            );
        }

        // 5. Réponse contextuelle générale
        String firstZoneSummary = context.zones().stream()
                .map(z -> z.name() + " (" + z.soilMoisturePct().setScale(1, RoundingMode.HALF_UP) + "%, " + z.temperatureC().setScale(1, RoundingMode.HALF_UP) + "°C)")
                .reduce((a, b) -> a + " | " + b)
                .orElse("");
        return new ChatModelResult(
                "Je suis connecté en direct à " + context.primaryGardenName() + " [" + firstZoneSummary + "]. "
                        + "Posez-moi une question sur l'arrosage, l'humidité du sol, vos plantes méditerranéennes ou demandez une intervention terrain.",
                suggestGardener
        );
    }
}
