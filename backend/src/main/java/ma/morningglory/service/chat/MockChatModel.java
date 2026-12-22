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
        String lang = detectLang(q);
        boolean isAr = "AR".equals(lang);
        boolean isEn = "EN".equals(lang);
        boolean suggestGardener = context.hasLeakAlert() || context.hasDiseaseAlert();

        // 1. Services Morning Glory (lus réellement en base)
        if (containsAny(q, "service", "devis", "éclairage", "solaire", "solar", "b2b", "entreprise",
                "company", "modernis", "install", "quote", "خدمات", "إنارة", "شركة")) {
            String dbServices = listServicesText(lang);
            if (isAr) {
                return new ChatModelResult(
                        "خدمات Morning Glory المتوفرة:\n" + dbServices
                                + "\n\nيمكنك إرسال طلب ومتابعته عبر صفحة «الخدمات» (B2C) أو «فضاء المحترفين» (B2B).",
                        true
                );
            }
            if (isEn) {
                return new ChatModelResult(
                        "Available Morning Glory services:\n" + dbServices
                                + "\n\nVisit Services (B2C) or Pro Space (B2B) to submit and track your request.",
                        true
                );
            }
            return new ChatModelResult(
                    "Services Morning Glory enregistrés en base :\n" + dbServices
                            + "\n\nRendez-vous dans « Services » (/b2c/services) ou « Espace Pro B2B » (/b2b/requests) pour soumettre une demande et suivre son statut.",
                    true
            );
        }

        // 2. Navigation / Design 3D
        if (containsAny(q, "design", "3d", "plan", "navig", "page", "where", "تصميم", "أين")) {
            if (isAr) {
                return new ChatModelResult(
                        "يمكنك التنقل بين: لوحة التحكم، حديقتي، دليل النباتات، التصميم 3D (Three.js)، الحديقة الذكية، تحليل النباتات، الخدمات، الإشعارات والملف الشخصي.",
                        false
                );
            }
            if (isEn) {
                return new ChatModelResult(
                        "Available sections:\n• Dashboard\n• My Garden\n• Catalog (filters by region, soil, water, safety)\n• 3D Design (Three.js WebGL)\n• Smart Garden (simulated sensors)\n• Plant Analysis (informative symptom guide)\n• Services & Requests\n• Notifications & Profile",
                        false
                );
            }
            return new ChatModelResult(
                    "Navigation disponible dans Morning Glory :\n"
                            + "• Accueil / Dashboard — Résumé et raccourcis\n"
                            + "• Mon Jardin / Projets clients — Zones et plantations\n"
                            + "• Catalogue — Filtres par région, sol, eau, bénéfices et précautions santé\n"
                            + "• Design 3D — Scène WebGL Three.js interactive et sauvegardée en base\n"
                            + "• Jardin intelligent — Capteurs simulés, alertes et arrosage\n"
                            + "• Analyse Plantes — Questionnaire symptômes et statut réel des modèles IA\n"
                            + "• Services / Demandes — Suivi complet avec historique",
                    false
            );
        }

        // 3. Régions du Maroc / sol / stress hydrique
        if (containsAny(q, "région", "region", "maroc", "morocco", "sol ", "soil", "stress", "bassin", "جهة", "تربة", "المغرب")) {
            String regionInfo = searchRegion(q, lang);
            if (!regionInfo.isEmpty()) {
                return new ChatModelResult(regionInfo, false);
            }
        }

        // 4. Fuite d'eau
        if (containsAny(q, "fuite", "leak", "débit", "flow", "تسرب")) {
            if (context.hasLeakAlert()) {
                return new ChatModelResult(
                        isAr ? "تنبيه حرج مؤكد في " + context.primaryGardenName() + ": هناك تدفق مياه غير طبيعي. أغلق الصمام الرئيسي واطلب تدخلاً تقنياً."
                                : isEn ? "Critical alert confirmed on " + context.primaryGardenName() + ": abnormal water flow detected. Shut off the main valve and request technical support."
                                : "Alerte critique confirmée sur " + context.primaryGardenName() + " : un débit d'eau anormal est actif hors cycle d'arrosage. Fermez la vanne principale et demandez une intervention.",
                        true
                );
            }
            return new ChatModelResult(
                    isAr ? "لا يوجد تسرب مياه مكتشف حالياً في " + context.primaryGardenName() + "."
                            : isEn ? "Good news: no water leak is currently detected on " + context.primaryGardenName() + "."
                            : "Bonne nouvelle : aucune fuite n'est détectée sur " + context.primaryGardenName() + ". Les débits simulés sont normaux.",
                    false
            );
        }

        // 5. Arrosage / humidité
        if (containsAny(q, "arroser", "arrosage", "water", "eau", "humid", "sec", "dry", "irrig", "سقي", "ماء", "رطوبة")) {
            StringBuilder reply = new StringBuilder();
            if (context.zoneCount() > 0) {
                reply.append(isAr ? "حالة حديقتك " : isEn ? "Status of your garden " : "État de votre jardin ")
                        .append(context.primaryGardenName()).append(" :\n");
                for (ZoneSummary z : context.zones()) {
                    boolean isDry = z.soilMoisturePct().compareTo(z.moistureThreshold()) < 0;
                    reply.append("• ").append(z.name()).append(" : ")
                            .append(z.soilMoisturePct().setScale(1, RoundingMode.HALF_UP)).append("% (")
                            .append(z.temperatureC().setScale(1, RoundingMode.HALF_UP)).append("°C). ");
                    reply.append(isDry
                            ? (isAr ? "التربة جافة: يُنصح بالسقي.\n" : isEn ? "Dry soil: watering recommended.\n" : "Sol sec : un arrosage est recommandé.\n")
                            : (isAr ? "الرطوبة مناسبة.\n" : isEn ? "Moisture is optimal.\n" : "Hydratation optimale.\n"));
                }
            }
            String kb = searchKnowledge("WATERING", userMessage, lang);
            if (!kb.isEmpty()) {
                reply.append("\n📚 ").append(kb);
            }
            return new ChatModelResult(reply.toString().trim(), suggestGardener);
        }

        // 6. Maladies / symptômes / santé
        if (containsAny(q, "malad", "disease", "jaune", "yellow", "tache", "spot", "puceron", "aphid",
                "oïdium", "oidium", "mildiou", "cochenille", "rouille", "rust", "toxic", "allerg", "asth",
                "مرض", "صفراء", "حساس")) {
            String diseaseHint = searchDisease(q);
            String kb = searchKnowledge("DISEASE_PREVENTION", userMessage, lang);
            StringBuilder reply = new StringBuilder();
            if (!diseaseHint.isEmpty()) {
                reply.append(diseaseHint).append("\n\n");
            } else if (!kb.isEmpty()) {
                reply.append(kb).append("\n\n");
            }
            String disclaimer = isAr
                    ? "ℹ️ معلومات إرشادية فقط: لا تغني عن استشارة طبيب/أخصائي حساسية أو مهندس زراعي. نموذج التشخيص بالصور غير مفعّل حالياً."
                    : isEn ? "ℹ️ Indicative information only: does not replace advice from a doctor/allergist or agronomist. Image AI diagnosis is currently inactive."
                    : "ℹ️ Informations indicatives uniquement : ne remplace ni l'avis d'un médecin/allergologue ni celui d'un agronome. Le diagnostic IA photo n'est pas actif actuellement.";
            reply.append(disclaimer);
            return new ChatModelResult(reply.toString().trim(), true);
        }

        // 7. Alertes actives
        if (containsAny(q, "alerte", "alert", "problème", "problem", "statut", "status", "état", "تنبيه")) {
            if (context.activeAlerts().isEmpty()) {
                return new ChatModelResult(
                        isAr ? "لا توجد تنبيهات نشطة في " + context.primaryGardenName() + "."
                                : isEn ? "All clear on " + context.primaryGardenName() + " — no active alerts."
                                : "Tout est équilibré sur " + context.primaryGardenName() + " ! Aucune alerte active.",
                        false
                );
            }
            return new ChatModelResult(
                    (isAr ? "تنبيهات نشطة: " : isEn ? "Active alerts: " : "Alerte(s) active(s) : ")
                            + String.join(" ; ", context.activeAlerts()),
                    true
            );
        }

        // 8. Plante spécifique (inclut précautions santé si présentes)
        String plantInfo = searchPlant(q, lang);
        if (!plantInfo.isEmpty()) {
            return new ChatModelResult(plantInfo, false);
        }

        // 9. Recherche libre dans chatbot_knowledge
        String generalKb = searchKnowledge(null, userMessage, lang);
        if (!generalKb.isEmpty()) {
            return new ChatModelResult("📚 " + generalKb, suggestGardener);
        }

        // 10. Réponse par défaut avec compteurs réels PostgreSQL
        long plantsCount = count("plants");
        long diseasesCount = count("diseases");
        long regionsCount = count("regions");
        long kbCount = count("chatbot_knowledge");

        if (isAr) {
            return new ChatModelResult(
                    "مرحباً في مساعد Morning Glory (وضع قاعدة المعرفة MOCK بدون ذكاء اصطناعي خارجي).\n"
                            + "القاعدة تحتوي حالياً على " + plantsCount + " نبتة، " + diseasesCount + " مرضاً، " + regionsCount + " جهة مغربية، و" + kbCount + " بطاقة معرفة.\n"
                            + "اسألني عن السقي، نبتة (مثل الخزامى أو الزيتون)، مرض، جهة أو خدماتنا.",
                    suggestGardener
            );
        }
        if (isEn) {
            return new ChatModelResult(
                    "Welcome to the Morning Glory Assistant (MOCK knowledge-base mode — no external AI connected).\n"
                            + "Live database: " + plantsCount + " plants, " + diseasesCount + " diseases, " + regionsCount + " Moroccan regions, " + kbCount + " knowledge entries.\n"
                            + "Ask me about watering, a plant (e.g. lavender, olive), a disease, a region, or our services.",
                    suggestGardener
            );
        }
        return new ChatModelResult(
                "Bienvenue sur l'assistant Morning Glory (mode MOCK — réponses issues de la base de connaissances PostgreSQL, sans IA externe connectée).\n"
                        + "Base actuelle : " + plantsCount + " plantes, " + diseasesCount + " maladies, " + regionsCount + " régions du Maroc, " + kbCount + " fiches.\n"
                        + "Posez une question sur l'arrosage, une plante (ex: lavande, olivier, laurier-rose), une maladie, une région ou nos services.",
                suggestGardener
        );
    }

    private String detectLang(String q) {
        if (q.chars().anyMatch(c -> Character.UnicodeBlock.of(c) == Character.UnicodeBlock.ARABIC)) {
            return "AR";
        }
        if (containsAny(q, "water", "plant", "disease", "yellow", "service", "quote", "solar", "region", "morocco", "soil", "hello", "help", "where")) {
            return "EN";
        }
        return "FR";
    }

    private boolean containsAny(String q, String... tokens) {
        for (String t : tokens) {
            if (q.contains(t)) return true;
        }
        return false;
    }

    private long count(String table) {
        try {
            Long c = jdbc.queryForObject("SELECT COUNT(*) FROM " + table, Long.class);
            return c == null ? 0L : c;
        } catch (Exception ignored) {
            return 0L;
        }
    }

    private String listServicesText(String lang) {
        try {
            String col = "AR".equals(lang) ? "name_ar" : "EN".equals(lang) ? "name_en" : "name_fr";
            List<Map<String, Object>> rows = jdbc.queryForList(
                    "SELECT " + col + " AS nm, target_audience FROM services WHERE active = TRUE ORDER BY sort_order, id");
            StringBuilder sb = new StringBuilder();
            for (Map<String, Object> r : rows) {
                sb.append("• ").append(r.get("nm")).append(" (").append(r.get("target_audience")).append(")\n");
            }
            return sb.toString().trim();
        } catch (Exception ignored) {
            return "• Création, modernisation, irrigation intelligente, capteurs, éclairage solaire et intégration technologique.";
        }
    }

    private String searchRegion(String q, String lang) {
        try {
            List<Map<String, Object>> rows = jdbc.queryForList("""
                SELECT r.name_fr, r.name_ar, r.name_en, r.capital_city,
                       wp.water_stress_level, wp.basin_name, wp.saving_methods_fr, wp.verification_status
                  FROM regions r
                  LEFT JOIN region_water_profiles wp ON wp.region_id = r.id
                """);
            for (Map<String, Object> row : rows) {
                String nameFr = String.valueOf(row.get("name_fr")).toLowerCase(Locale.ROOT);
                String capital = String.valueOf(row.get("capital_city")).toLowerCase(Locale.ROOT);
                String firstToken = nameFr.split("[\\s-]+")[0];
                if ((firstToken.length() >= 4 && q.contains(firstToken)) || (capital.length() >= 4 && q.contains(capital))) {
                    String display = "AR".equals(lang) ? String.valueOf(row.get("name_ar"))
                            : "EN".equals(lang) ? String.valueOf(row.get("name_en"))
                            : String.valueOf(row.get("name_fr"));
                    return "🗺️ " + display + " (" + row.get("capital_city") + ")\n"
                            + "Bassin : " + row.get("basin_name") + " · Stress hydrique : " + row.get("water_stress_level")
                            + " [" + row.get("verification_status") + "]\n"
                            + (row.get("saving_methods_fr") != null ? "Méthodes économes : " + row.get("saving_methods_fr") : "");
                }
            }
        } catch (Exception ignored) {}
        return "";
    }

    private String searchKnowledge(String topic, String query, String lang) {
        try {
            if (topic != null) {
                List<Map<String, Object>> rows = jdbc.queryForList(
                        "SELECT title, content FROM chatbot_knowledge WHERE topic = ? AND language = ? LIMIT 1",
                        topic, lang);
                if (rows.isEmpty()) {
                    rows = jdbc.queryForList(
                            "SELECT title, content FROM chatbot_knowledge WHERE topic = ? LIMIT 1",
                            topic);
                }
                if (!rows.isEmpty()) {
                    return rows.get(0).get("title") + " : " + rows.get(0).get("content");
                }
                return "";
            }
            for (String w : query.toLowerCase(Locale.ROOT).split("[^\\p{L}0-9]+")) {
                if (w.length() < 4) continue;
                String like = "%" + w + "%";
                List<Map<String, Object>> rows = jdbc.queryForList(
                        "SELECT title, content FROM chatbot_knowledge WHERE language = ? AND (LOWER(title) LIKE ? OR LOWER(content) LIKE ?) LIMIT 1",
                        lang, like, like);
                if (!rows.isEmpty()) {
                    return rows.get(0).get("title") + " : " + rows.get(0).get("content");
                }
            }
        } catch (Exception ignored) {}
        return "";
    }

    private String searchDisease(String q) {
        try {
            List<Map<String, Object>> rows = jdbc.queryForList(
                    "SELECT id, name_fr, description_fr FROM diseases");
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

    private String searchPlant(String q, String lang) {
        try {
            List<Map<String, Object>> rows = jdbc.queryForList("""
                SELECT p.id, p.name_fr, p.name_ar, p.name_en, p.scientific_name, p.water_need, p.description_fr, c.maintenance_instructions
                  FROM plants p LEFT JOIN plant_care c ON c.plant_id = p.id
                 ORDER BY LENGTH(p.name_fr) DESC
                """);
            Map<String, Object> matched = null;
            for (Map<String, Object> row : rows) {
                String nameFr = String.valueOf(row.get("name_fr")).toLowerCase(Locale.ROOT);
                String nameEn = row.get("name_en") == null ? "" : String.valueOf(row.get("name_en")).toLowerCase(Locale.ROOT);
                String sci = row.get("scientific_name") == null ? "" : String.valueOf(row.get("scientific_name")).toLowerCase(Locale.ROOT);
                if ((nameFr.length() >= 4 && q.contains(nameFr))
                        || (nameEn.length() >= 4 && q.contains(nameEn))
                        || (sci.length() >= 5 && q.contains(sci))) {
                    matched = row;
                    break;
                }
            }
            if (matched == null) {
                for (Map<String, Object> row : rows) {
                    String nameFr = String.valueOf(row.get("name_fr")).toLowerCase(Locale.ROOT);
                    String nameEn = row.get("name_en") == null ? "" : String.valueOf(row.get("name_en")).toLowerCase(Locale.ROOT);
                    String tokenFr = nameFr.split("[\\s(-]+")[0];
                    String tokenEn = nameEn.split("[\\s(-]+")[0];
                    if ((tokenFr.length() >= 4 && q.contains(tokenFr)) || (tokenEn.length() >= 4 && q.contains(tokenEn))) {
                        matched = row;
                        break;
                    }
                }
            }
            if (matched != null) {
                Map<String, Object> row = matched;
                Long id = ((Number) row.get("id")).longValue();
                String displayName = "AR".equals(lang) && row.get("name_ar") != null ? String.valueOf(row.get("name_ar"))
                        : "EN".equals(lang) && row.get("name_en") != null ? String.valueOf(row.get("name_en"))
                        : String.valueOf(row.get("name_fr"));
                StringBuilder sb = new StringBuilder("🌿 ")
                        .append(displayName).append(" (").append(row.get("scientific_name")).append(")\n")
                        .append("Eau : ").append(row.get("water_need")).append("\n")
                        .append(row.get("description_fr"));
                if (row.get("maintenance_instructions") != null) {
                    sb.append("\nEntretien : ").append(row.get("maintenance_instructions"));
                }
                List<Map<String, Object>> precautions = jdbc.queryForList(
                        "SELECT precaution_type, severity, note_fr FROM plant_health_precautions WHERE plant_id = ?",
                        id);
                if (!precautions.isEmpty()) {
                    sb.append("\n\n⚠️ Précautions santé (informations indicatives) :");
                    for (Map<String, Object> p : precautions) {
                        sb.append("\n• ").append(p.get("precaution_type")).append(" (").append(p.get("severity"))
                                .append(") : ").append(p.get("note_fr"));
                    }
                }
                return sb.toString();
            }
        } catch (Exception ignored) {}
        return "";
    }
}
