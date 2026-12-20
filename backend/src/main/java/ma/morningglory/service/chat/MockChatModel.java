package ma.morningglory.service.chat;

import ma.morningglory.service.chat.GardenContextSnapshot.ZoneSummary;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.math.RoundingMode;
import java.util.List;
import java.util.Locale;
import java.util.Map;

@Service
@ConditionalOnProperty(name = "app.chat.mode", havingValue = "MOCK", matchIfMissing = true)
public class MockChatModel implements ChatModel {

    private final JdbcTemplate jdbc;

    public MockChatModel(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    @Override
    public ChatModelResult generateReply(String userMessage, GardenContextSnapshot context) {
        String q = userMessage.toLowerCase(Locale.ROOT);
        boolean isArabic = q.chars().anyMatch(c -> Character.UnicodeBlock.of(c) == Character.UnicodeBlock.ARABIC);
        boolean suggestGardener = context.hasLeakAlert() || context.hasDiseaseAlert();

        // 1. Navigation & Services Morning Glory
        if (q.contains("service") || q.contains("devis") || q.contains("éclairage") || q.contains("solaire")
                || q.contains("b2b") || q.contains("entreprise") || q.contains("modernis") || q.contains("خدمات")) {
            if (isArabic) {
                return new ChatModelResult(
                        "تقدم Morning Glory خدمات متكاملة: إنشاء الحدائق الذكية، تحديث الحدائق القائمة، السقي الذكي بالتنقيط، تركيب المستشعرات، الإنارة الشمسية، والتكامل التقني للشركات (B2B). يمكنك إرسال طلب من صفحة «الخدمات».",
                        true
                );
            }
            return new ChatModelResult(
                    "Morning Glory propose 6 services clés en main :\n"
                            + "• Création de jardins connectés\n"
                            + "• Modernisation de jardins existants\n"
                            + "• Irrigation intelligente goutte-à-goutte\n"
                            + "• Installation de capteurs IoT\n"
                            + "• Éclairage solaire de jardin\n"
                            + "• Intégration technologique (Particuliers & B2B)\n\n"
                            + "Rendez-vous dans la rubrique « Services & Demandes » ou « Espace Pro B2B » pour soumettre votre projet et suivre son statut.",
                    true
            );
        }

        if (q.contains("design") || q.contains("3d") || q.contains("plan") || q.contains("navig") || q.contains("page") || q.contains("تصميم")) {
            return new ChatModelResult(
                    isArabic
                            ? "يمكنك التنقل بين: لوحة التحكم، حديقتي، التصميم 3D، المستشعرات والمتابعة، دليل النباتات، تحليل النباتات، الخدمات، وفضاء المحترفين B2B."
                            : "Voici les espaces disponibles dans Morning Glory :\n"
                            + "• Dashboard — Vue d'ensemble et raccourcis rapides\n"
                            + "• Mon Jardin — Gérer vos jardins, zones et plantes\n"
                            + "• Design 3D — Concevoir votre jardin et sauvegarder le plan en base\n"
                            + "• Capteurs & Suivi — Humidité, température, alertes et arrosage\n"
                            + "• Catalogue — 73 fiches botaniques + offres commerciales\n"
                            + "• Analyse Plantes — Statut du scanner IA et guide des 28 maladies",
                    false
            );
        }

        // 2. Fuite d'eau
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

        // 3. Arrosage / humidité (données réelles du jardin + base de connaissances)
        if (q.contains("arroser") || q.contains("arrosage") || q.contains("eau") || q.contains("humid") || q.contains("sec") || q.contains("سقي") || q.contains("ماء")) {
            StringBuilder reply = new StringBuilder();
            if (context.zoneCount() > 0) {
                reply.append(isArabic ? "حالة حديقتك " : "Voici l'état de votre jardin ").append(context.primaryGardenName()).append(" :\n");
                List<ZoneSummary> zones = context.zones();
                for (ZoneSummary z : zones) {
                    boolean isDry = z.soilMoisturePct().compareTo(z.moistureThreshold()) < 0;
                    reply.append("• ").append(z.name()).append(" : ")
                            .append(z.soilMoisturePct().setScale(1, RoundingMode.HALF_UP)).append("% (seuil ")
                            .append(z.moistureThreshold().setScale(1, RoundingMode.HALF_UP)).append("%, ")
                            .append(z.temperatureC().setScale(1, RoundingMode.HALF_UP)).append("°C). ");
                    reply.append(isDry
                            ? (isArabic ? "التربة جافة: يُنصح بالسقي.\n" : "Sol sec : un arrosage de 60 à 90s est recommandé.\n")
                            : (isArabic ? "الرطوبة ممتازة.\n" : "Hydratation optimale, inutile d'arroser.\n"));
                }
            }
            String kb = searchKnowledge("WATERING", userMessage, isArabic ? "AR" : "FR");
            if (!kb.isEmpty()) {
                reply.append("\n📚 Conseil base Morning Glory :\n").append(kb);
            }
            return new ChatModelResult(reply.toString().trim(), suggestGardener);
        }

        // 4. Maladies & ravageurs (requête réelle sur la table diseases + chatbot_knowledge)
        if (q.contains("malad") || q.contains("jaune") || q.contains("tache") || q.contains("puceron")
                || q.contains("oïdium") || q.contains("oidium") || q.contains("mildiou") || q.contains("cochenille")
                || q.contains("rouille") || q.contains("jardinier") || q.contains("مرض") || q.contains("بستاني")) {
            String diseaseHint = searchDisease(userMessage);
            String kb = searchKnowledge("DISEASE_PREVENTION", userMessage, isArabic ? "AR" : "FR");
            StringBuilder reply = new StringBuilder();
            if (!diseaseHint.isEmpty()) {
                reply.append(diseaseHint).append("\n\n");
            } else if (!kb.isEmpty()) {
                reply.append(kb).append("\n\n");
            } else {
                String plantsInfo = context.plantNames().isEmpty() ? "vos plantes" : String.join(", ", context.plantNames());
                reply.append("Pour prévenir les maladies sur ").append(plantsInfo)
                        .append(", arrosez au pied tôt le matin, aérez le feuillage et éliminez les parties atteintes. ");
            }
            reply.append("Note : le modèle IA de diagnostic photo n'est pas encore actif ; en cas de doute persistant, planifiez la visite d'un jardinier qualifié.");
            return new ChatModelResult(reply.toString().trim(), true);
        }

        // 5. Alertes actives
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

        // 6. Recherche plante spécifique dans la table plants
        String plantInfo = searchPlant(userMessage);
        if (!plantInfo.isEmpty()) {
            return new ChatModelResult(plantInfo, false);
        }

        // 7. Recherche libre dans chatbot_knowledge
        String generalKb = searchKnowledge(null, userMessage, isArabic ? "AR" : "FR");
        if (!generalKb.isEmpty()) {
            return new ChatModelResult("📚 " + generalKb, suggestGardener);
        }

        // 8. Réponse par défaut contextualisée (mode MOCK explicite)
        if (context.zoneCount() == 0) {
            return new ChatModelResult(
                    "Bienvenue sur l'assistant Morning Glory (mode hors-ligne / MOCK basé sur la base PostgreSQL). Créez un jardin dans « Mon Jardin » pour consulter vos capteurs, ou posez-moi une question sur nos 73 plantes, 28 maladies ou nos services.",
                    false
            );
        }
        String firstZoneSummary = context.zones().stream()
                .map(z -> z.name() + " (" + z.soilMoisturePct().setScale(1, RoundingMode.HALF_UP) + "%, " + z.temperatureC().setScale(1, RoundingMode.HALF_UP) + "°C)")
                .reduce((a, b) -> a + " | " + b)
                .orElse("");
        return new ChatModelResult(
                "Je suis connecté à " + context.primaryGardenName() + " [" + firstZoneSummary + "] (mode MOCK sans clé Gemini).\n"
                        + "Posez-moi une question sur l'arrosage, une plante (ex: lavande, olivier, rosier), une maladie (ex: oïdium, pucerons), nos services ou la navigation.",
                suggestGardener
        );
    }

    private String searchKnowledge(String topic, String query, String lang) {
        try {
            String[] words = query.toLowerCase(Locale.ROOT).split("[^\\p{L}0-9]+");
            List<Map<String, Object>> rows;
            if (topic != null) {
                rows = jdbc.queryForList(
                        "SELECT title, content FROM chatbot_knowledge WHERE topic = ? AND language = ? LIMIT 1",
                        topic, lang);
                if (rows.isEmpty()) {
                    rows = jdbc.queryForList(
                            "SELECT title, content FROM chatbot_knowledge WHERE topic = ? LIMIT 1",
                            topic);
                }
            } else {
                for (String w : words) {
                    if (w.length() < 4) continue;
                    String like = "%" + w + "%";
                    rows = jdbc.queryForList(
                            "SELECT title, content FROM chatbot_knowledge WHERE language = ? AND (LOWER(title) LIKE ? OR LOWER(content) LIKE ?) LIMIT 1",
                            lang, like, like);
                    if (!rows.isEmpty()) {
                        Map<String, Object> r = rows.get(0);
                        return r.get("title") + " : " + r.get("content");
                    }
                }
                return "";
            }
            if (!rows.isEmpty()) {
                Map<String, Object> r = rows.get(0);
                return r.get("title") + " : " + r.get("content");
            }
        } catch (Exception ignored) {}
        return "";
    }

    private String searchDisease(String query) {
        try {
            String q = query.toLowerCase(Locale.ROOT);
            List<Map<String, Object>> rows = jdbc.queryForList(
                    "SELECT id, name_fr, scientific_name, description_fr, warning_signs FROM diseases");
            for (Map<String, Object> row : rows) {
                String name = String.valueOf(row.get("name_fr")).toLowerCase(Locale.ROOT);
                String firstToken = name.split("[\\s(-]+")[0];
                if (firstToken.length() >= 4 && q.contains(firstToken)) {
                    Long id = ((Number) row.get("id")).longValue();
                    List<String> prevs = jdbc.queryForList(
                            "SELECT prevention_text FROM disease_preventions WHERE disease_id = ? ORDER BY sort_order LIMIT 2",
                            String.class, id);
                    StringBuilder sb = new StringBuilder("🔍 ").append(row.get("name_fr"))
                            .append(" : ").append(row.get("description_fr"));
                    if (!prevs.isEmpty()) {
                        sb.append("\nPrévention : ").append(String.join(" ; ", prevs));
                    }
                    return sb.toString();
                }
            }
        } catch (Exception ignored) {}
        return "";
    }

    private String searchPlant(String query) {
        try {
            String q = query.toLowerCase(Locale.ROOT);
            List<Map<String, Object>> rows = jdbc.queryForList("""
                SELECT p.name_fr, p.name_ar, p.scientific_name, p.water_need, p.description_fr, c.maintenance_instructions
                  FROM plants p LEFT JOIN plant_care c ON c.plant_id = p.id
                """);
            for (Map<String, Object> row : rows) {
                String name = String.valueOf(row.get("name_fr")).toLowerCase(Locale.ROOT);
                String token = name.split("[\\s(-]+")[0];
                if (token.length() >= 4 && q.contains(token)) {
                    return "🌿 " + row.get("name_fr") + " (" + row.get("scientific_name") + ")\n"
                            + "Besoin en eau : " + row.get("water_need") + "\n"
                            + row.get("description_fr") + "\n"
                            + (row.get("maintenance_instructions") != null ? "Entretien : " + row.get("maintenance_instructions") : "");
                }
            }
        } catch (Exception ignored) {}
        return "";
    }
}
