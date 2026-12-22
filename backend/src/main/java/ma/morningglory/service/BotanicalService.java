package ma.morningglory.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.sql.Array;
import java.util.*;

@Service
public class BotanicalService {

    private final JdbcTemplate jdbc;

    public BotanicalService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public List<Map<String, Object>> listPlants(String categoryCode, String waterNeed, String sunLevel, String q) {
        StringBuilder sql = new StringBuilder("""
            SELECT p.id, p.slug, p.scientific_name, p.name_fr, p.name_ar, p.name_en,
                   p.description_fr, p.flower_colors, p.growth_duration,
                   p.ideal_temp_min_c, p.ideal_temp_max_c, p.humidity_pref,
                   p.water_need, p.drought_tolerance, p.is_indoor, p.is_outdoor,
                   p.is_toxic, p.toxicity_note, p.origin_note, p.verification_status,
                   pc.code AS category_code, pc.name_fr AS category_fr, pc.name_ar AS category_ar,
                   ps.sun_level, ps.min_hours AS sun_min_hours, ps.max_hours AS sun_max_hours,
                   car.maintenance_instructions, car.fertilizer_recommendation, car.pruning_instructions,
                   (SELECT cat.image_url FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS catalog_image_url,
                   (SELECT cat.price_mad FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS price_mad,
                   (SELECT pi.url FROM plant_images pi WHERE pi.plant_id = p.id ORDER BY pi.is_primary DESC LIMIT 1) AS plant_image_url,
                   (SELECT COUNT(*) FROM plant_diseases pd WHERE pd.plant_id = p.id) AS disease_count,
                   (SELECT string_agg(DISTINCT st.name_fr, ', ')
                      FROM plant_soil_requirements sr
                      JOIN soil_types st ON st.id = sr.soil_type_id
                     WHERE sr.plant_id = p.id) AS soil_names
              FROM plants p
              JOIN plant_categories pc ON pc.id = p.category_id
              LEFT JOIN plant_sunlight ps ON ps.plant_id = p.id
              LEFT JOIN plant_care car ON car.plant_id = p.id
             WHERE 1=1
            """);

        List<Object> params = new ArrayList<>();
        if (categoryCode != null && !categoryCode.isBlank()) {
            sql.append(" AND pc.code = ?");
            params.add(categoryCode.trim().toUpperCase());
        }
        if (waterNeed != null && !waterNeed.isBlank()) {
            sql.append(" AND p.water_need = ?");
            params.add(waterNeed.trim().toUpperCase());
        }
        if (sunLevel != null && !sunLevel.isBlank()) {
            sql.append(" AND ps.sun_level = ?");
            params.add(sunLevel.trim().toUpperCase());
        }
        if (q != null && !q.isBlank()) {
            String like = "%" + q.trim().toLowerCase() + "%";
            sql.append(" AND (LOWER(p.name_fr) LIKE ? OR LOWER(p.name_ar) LIKE ? OR LOWER(p.scientific_name) LIKE ? OR LOWER(p.description_fr) LIKE ?)");
            params.add(like);
            params.add(like);
            params.add(like);
            params.add(like);
        }
        sql.append(" ORDER BY (CASE WHEN (SELECT cat.image_url FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) IS NOT NULL THEN 0 ELSE 1 END), p.name_fr ASC");

        return jdbc.query(sql.toString(), (rs, rowNum) -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", rs.getLong("id"));
            m.put("slug", rs.getString("slug"));
            m.put("scientificName", rs.getString("scientific_name"));
            m.put("nameFr", rs.getString("name_fr"));
            m.put("nameAr", rs.getString("name_ar"));
            m.put("nameEn", rs.getString("name_en"));
            m.put("descriptionFr", rs.getString("description_fr"));
            m.put("flowerColors", readTextArray(rs.getArray("flower_colors")));
            m.put("growthDuration", rs.getString("growth_duration"));
            m.put("idealTempMinC", rs.getBigDecimal("ideal_temp_min_c"));
            m.put("idealTempMaxC", rs.getBigDecimal("ideal_temp_max_c"));
            m.put("humidityPref", rs.getString("humidity_pref"));
            m.put("waterNeed", rs.getString("water_need"));
            m.put("droughtTolerance", rs.getString("drought_tolerance"));
            m.put("isIndoor", rs.getBoolean("is_indoor"));
            m.put("isOutdoor", rs.getBoolean("is_outdoor"));
            m.put("isToxic", rs.getBoolean("is_toxic"));
            m.put("toxicityNote", rs.getString("toxicity_note"));
            m.put("originNote", rs.getString("origin_note"));
            m.put("verificationStatus", rs.getString("verification_status"));
            m.put("categoryCode", rs.getString("category_code"));
            m.put("categoryFr", rs.getString("category_fr"));
            m.put("categoryAr", rs.getString("category_ar"));
            m.put("sunLevel", rs.getString("sun_level"));
            m.put("sunMinHours", rs.getBigDecimal("sun_min_hours"));
            m.put("sunMaxHours", rs.getBigDecimal("sun_max_hours"));
            m.put("maintenanceInstructions", rs.getString("maintenance_instructions"));
            m.put("fertilizerRecommendation", rs.getString("fertilizer_recommendation"));
            m.put("pruningInstructions", rs.getString("pruning_instructions"));
            String img = rs.getString("plant_image_url");
            if (img == null || img.isBlank()) img = rs.getString("catalog_image_url");
            m.put("imageUrl", img);
            m.put("priceMad", rs.getBigDecimal("price_mad"));
            m.put("diseaseCount", rs.getInt("disease_count"));
            m.put("soilNames", rs.getString("soil_names"));
            return m;
        }, params.toArray());
    }

    public Map<String, Object> getPlantDetail(Long plantId) {
        List<Map<String, Object>> base = jdbc.query("""
            SELECT p.*, pc.code AS category_code, pc.name_fr AS category_fr, pc.name_ar AS category_ar,
                   ps.sun_level, ps.min_hours AS sun_min_hours, ps.max_hours AS sun_max_hours, ps.notes AS sun_notes,
                   car.maintenance_instructions, car.fertilizer_recommendation, car.pruning_instructions,
                   cr.frost_min_c, cr.heat_max_c, cr.rainfall_min_mm, cr.rainfall_max_mm, cr.notes AS climate_notes,
                   (SELECT pi.url FROM plant_images pi WHERE pi.plant_id = p.id ORDER BY pi.is_primary DESC LIMIT 1) AS plant_image_url,
                   (SELECT cat.image_url FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS catalog_image_url,
                   (SELECT cat.price_mad FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS price_mad,
                   (SELECT cat.id FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS catalog_id
              FROM plants p
              JOIN plant_categories pc ON pc.id = p.category_id
              LEFT JOIN plant_sunlight ps ON ps.plant_id = p.id
              LEFT JOIN plant_care car ON car.plant_id = p.id
              LEFT JOIN plant_climate_requirements cr ON cr.plant_id = p.id
             WHERE p.id = ?
            """, (rs, rn) -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", rs.getLong("id"));
            m.put("catalogId", rs.getObject("catalog_id"));
            m.put("slug", rs.getString("slug"));
            m.put("scientificName", rs.getString("scientific_name"));
            m.put("nameFr", rs.getString("name_fr"));
            m.put("nameAr", rs.getString("name_ar"));
            m.put("nameEn", rs.getString("name_en"));
            m.put("descriptionFr", rs.getString("description_fr"));
            m.put("flowerColors", readTextArray(rs.getArray("flower_colors")));
            m.put("growthDuration", rs.getString("growth_duration"));
            m.put("idealTempMinC", rs.getBigDecimal("ideal_temp_min_c"));
            m.put("idealTempMaxC", rs.getBigDecimal("ideal_temp_max_c"));
            m.put("humidityPref", rs.getString("humidity_pref"));
            m.put("waterNeed", rs.getString("water_need"));
            m.put("droughtTolerance", rs.getString("drought_tolerance"));
            m.put("isIndoor", rs.getBoolean("is_indoor"));
            m.put("isOutdoor", rs.getBoolean("is_outdoor"));
            m.put("isToxic", rs.getBoolean("is_toxic"));
            m.put("toxicityNote", rs.getString("toxicity_note"));
            m.put("originNote", rs.getString("origin_note"));
            m.put("verificationStatus", rs.getString("verification_status"));
            m.put("categoryCode", rs.getString("category_code"));
            m.put("categoryFr", rs.getString("category_fr"));
            m.put("categoryAr", rs.getString("category_ar"));
            m.put("sunLevel", rs.getString("sun_level"));
            m.put("sunMinHours", rs.getBigDecimal("sun_min_hours"));
            m.put("sunMaxHours", rs.getBigDecimal("sun_max_hours"));
            m.put("sunNotes", rs.getString("sun_notes"));
            m.put("maintenanceInstructions", rs.getString("maintenance_instructions"));
            m.put("fertilizerRecommendation", rs.getString("fertilizer_recommendation"));
            m.put("pruningInstructions", rs.getString("pruning_instructions"));
            m.put("frostMinC", rs.getBigDecimal("frost_min_c"));
            m.put("heatMaxC", rs.getBigDecimal("heat_max_c"));
            m.put("rainfallMinMm", rs.getObject("rainfall_min_mm"));
            m.put("rainfallMaxMm", rs.getObject("rainfall_max_mm"));
            m.put("climateNotes", rs.getString("climate_notes"));
            String img = rs.getString("plant_image_url");
            if (img == null || img.isBlank()) img = rs.getString("catalog_image_url");
            m.put("imageUrl", img);
            m.put("priceMad", rs.getBigDecimal("price_mad"));
            return m;
        }, plantId);

        if (base.isEmpty()) {
            return null;
        }
        Map<String, Object> detail = base.get(0);

        detail.put("waterRequirements", jdbc.query("""
            SELECT season, watering_interval_days, moisture_preference, volume_l_min, volume_l_max, notes
              FROM plant_water_requirements WHERE plant_id = ?
             ORDER BY CASE season WHEN 'SPRING' THEN 1 WHEN 'SUMMER' THEN 2 WHEN 'AUTUMN' THEN 3 ELSE 4 END
            """, (rs, rn) -> {
            Map<String, Object> w = new LinkedHashMap<>();
            w.put("season", rs.getString("season"));
            w.put("intervalDays", rs.getInt("watering_interval_days"));
            w.put("moisturePreference", rs.getString("moisture_preference"));
            w.put("volumeLMin", rs.getBigDecimal("volume_l_min"));
            w.put("volumeLMax", rs.getBigDecimal("volume_l_max"));
            w.put("notes", rs.getString("notes"));
            return w;
        }, plantId));

        detail.put("soils", jdbc.query("""
            SELECT st.code, st.name_fr, st.name_ar, sr.ph_min, sr.ph_max, sr.drainage, sr.notes
              FROM plant_soil_requirements sr
              JOIN soil_types st ON st.id = sr.soil_type_id
             WHERE sr.plant_id = ?
            """, (rs, rn) -> {
            Map<String, Object> s = new LinkedHashMap<>();
            s.put("code", rs.getString("code"));
            s.put("nameFr", rs.getString("name_fr"));
            s.put("nameAr", rs.getString("name_ar"));
            s.put("phMin", rs.getBigDecimal("ph_min"));
            s.put("phMax", rs.getBigDecimal("ph_max"));
            s.put("drainage", rs.getString("drainage"));
            s.put("notes", rs.getString("notes"));
            return s;
        }, plantId));

        detail.put("seasons", jdbc.query("""
            SELECT season_type, months, notes FROM plant_seasons WHERE plant_id = ?
            """, (rs, rn) -> {
            Map<String, Object> s = new LinkedHashMap<>();
            s.put("seasonType", rs.getString("season_type"));
            s.put("months", readShortArray(rs.getArray("months")));
            s.put("notes", rs.getString("notes"));
            return s;
        }, plantId));

        detail.put("diseases", jdbc.query("""
            SELECT d.id, d.code, d.name_fr, d.name_ar, d.scientific_name, d.disease_type,
                   d.severity_level, d.description_fr, d.warning_signs, pd.susceptibility, pd.notes
              FROM plant_diseases pd
              JOIN diseases d ON d.id = pd.disease_id
             WHERE pd.plant_id = ?
             ORDER BY CASE d.severity_level WHEN 'CRITICAL' THEN 1 WHEN 'HIGH' THEN 2 WHEN 'MEDIUM' THEN 3 ELSE 4 END
            """, (rs, rn) -> {
            Map<String, Object> d = new LinkedHashMap<>();
            d.put("id", rs.getLong("id"));
            d.put("code", rs.getString("code"));
            d.put("nameFr", rs.getString("name_fr"));
            d.put("nameAr", rs.getString("name_ar"));
            d.put("scientificName", rs.getString("scientific_name"));
            d.put("diseaseType", rs.getString("disease_type"));
            d.put("severityLevel", rs.getString("severity_level"));
            d.put("descriptionFr", rs.getString("description_fr"));
            d.put("warningSigns", rs.getString("warning_signs"));
            d.put("susceptibility", rs.getString("susceptibility"));
            d.put("notes", rs.getString("notes"));
            return d;
        }, plantId));

        detail.put("regions", jdbc.query("""
            SELECT r.name_fr, r.name_ar, pr.presence
              FROM plant_regions pr
              JOIN regions r ON r.id = pr.region_id
             WHERE pr.plant_id = ?
             ORDER BY r.name_fr
            """, (rs, rn) -> Map.of(
                "nameFr", rs.getString("name_fr"),
                "nameAr", rs.getString("name_ar"),
                "presence", rs.getString("presence")
        ), plantId));

        return detail;
    }

    public List<Map<String, Object>> listCategories() {
        return jdbc.query("SELECT code, name_fr, name_ar, name_en FROM plant_categories ORDER BY name_fr",
                (rs, rn) -> Map.of(
                        "code", rs.getString("code"),
                        "nameFr", rs.getString("name_fr"),
                        "nameAr", rs.getString("name_ar"),
                        "nameEn", rs.getString("name_en")
                ));
    }

    public List<Map<String, Object>> listCities() {
        return jdbc.query("""
            SELECT c.id, c.name_fr, c.name_ar, r.name_fr AS region_fr
              FROM cities c JOIN regions r ON r.id = c.region_id
             ORDER BY c.name_fr
            """, (rs, rn) -> Map.of(
                "id", rs.getLong("id"),
                "nameFr", rs.getString("name_fr"),
                "nameAr", rs.getString("name_ar"),
                "regionFr", rs.getString("region_fr")
        ));
    }

    public List<Map<String, Object>> listSoils() {
        return jdbc.query("SELECT id, code, name_fr, name_ar, description_fr FROM soil_types ORDER BY name_fr",
                (rs, rn) -> Map.of(
                        "id", rs.getLong("id"),
                        "code", rs.getString("code"),
                        "nameFr", rs.getString("name_fr"),
                        "nameAr", rs.getString("name_ar") == null ? "" : rs.getString("name_ar"),
                        "descriptionFr", rs.getString("description_fr")
                ));
    }

    public List<Map<String, Object>> listDiseases(String q) {
        StringBuilder sql = new StringBuilder("""
            SELECT d.id, d.code, d.disease_type, d.name_fr, d.name_ar, d.name_en,
                   d.scientific_name, d.description_fr, d.affected_parts, d.warning_signs,
                   d.severity_level, d.verification_status,
                   (SELECT COUNT(*) FROM plant_diseases pd WHERE pd.disease_id = d.id) AS affected_plants_count
              FROM diseases d
             WHERE 1=1
            """);
        List<Object> params = new ArrayList<>();
        if (q != null && !q.isBlank()) {
            String like = "%" + q.trim().toLowerCase() + "%";
            sql.append(" AND (LOWER(d.name_fr) LIKE ? OR LOWER(d.name_ar) LIKE ? OR LOWER(d.description_fr) LIKE ? OR LOWER(COALESCE(d.scientific_name, '')) LIKE ?)");
            params.add(like);
            params.add(like);
            params.add(like);
            params.add(like);
        }
        sql.append(" ORDER BY CASE d.severity_level WHEN 'CRITICAL' THEN 1 WHEN 'HIGH' THEN 2 WHEN 'MEDIUM' THEN 3 ELSE 4 END, d.name_fr");

        List<Map<String, Object>> diseases = jdbc.query(sql.toString(), (rs, rn) -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", rs.getLong("id"));
            m.put("code", rs.getString("code"));
            m.put("diseaseType", rs.getString("disease_type"));
            m.put("nameFr", rs.getString("name_fr"));
            m.put("nameAr", rs.getString("name_ar"));
            m.put("nameEn", rs.getString("name_en"));
            m.put("scientificName", rs.getString("scientific_name"));
            m.put("descriptionFr", rs.getString("description_fr"));
            m.put("affectedParts", readTextArray(rs.getArray("affected_parts")));
            m.put("warningSigns", rs.getString("warning_signs"));
            m.put("severityLevel", rs.getString("severity_level"));
            m.put("verificationStatus", rs.getString("verification_status"));
            m.put("affectedPlantsCount", rs.getInt("affected_plants_count"));
            return m;
        }, params.toArray());

        for (Map<String, Object> d : diseases) {
            Long id = (Long) d.get("id");
            d.put("symptoms", jdbc.queryForList(
                    "SELECT symptom_text FROM disease_symptoms WHERE disease_id = ? ORDER BY sort_order",
                    String.class, id));
            d.put("causes", jdbc.queryForList(
                    "SELECT cause_text FROM disease_causes WHERE disease_id = ? ORDER BY sort_order",
                    String.class, id));
            d.put("solutions", jdbc.query(
                    "SELECT solution_type, description, safety_note FROM disease_solutions WHERE disease_id = ? ORDER BY priority",
                    (rs, rn) -> {
                        Map<String, Object> s = new LinkedHashMap<>();
                        s.put("solutionType", rs.getString("solution_type"));
                        s.put("description", rs.getString("description"));
                        s.put("safetyNote", rs.getString("safety_note"));
                        return s;
                    }, id));
            d.put("preventions", jdbc.queryForList(
                    "SELECT prevention_text FROM disease_preventions WHERE disease_id = ? ORDER BY sort_order",
                    String.class, id));
        }
        return diseases;
    }

    public List<Map<String, Object>> listChatbotKnowledge(String lang, String q) {
        StringBuilder sql = new StringBuilder("""
            SELECT id, topic, language, title, content, tags, verification_status
              FROM chatbot_knowledge
             WHERE 1=1
            """);
        List<Object> params = new ArrayList<>();
        if (lang != null && !lang.isBlank()) {
            sql.append(" AND language = ?");
            params.add(lang.trim().toUpperCase());
        }
        if (q != null && !q.isBlank()) {
            String like = "%" + q.trim().toLowerCase() + "%";
            sql.append(" AND (LOWER(title) LIKE ? OR LOWER(content) LIKE ?)");
            params.add(like);
            params.add(like);
        }
        sql.append(" ORDER BY topic, title");
        return jdbc.query(sql.toString(), (rs, rn) -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", rs.getLong("id"));
            m.put("topic", rs.getString("topic"));
            m.put("language", rs.getString("language"));
            m.put("title", rs.getString("title"));
            m.put("content", rs.getString("content"));
            m.put("tags", readTextArray(rs.getArray("tags")));
            m.put("verificationStatus", rs.getString("verification_status"));
            return m;
        }, params.toArray());
    }

    public List<Map<String, Object>> recommendPlants(String city, String water, String sun, String soil, String category, int limit) {
        int safeLimit = Math.max(1, Math.min(30, limit));
        return jdbc.query(
                "SELECT * FROM recommend_plants(?, ?, ?, ?, ?, ?)",
                (rs, rn) -> {
                    Map<String, Object> m = new LinkedHashMap<>();
                    m.put("plantId", rs.getLong("plant_id"));
                    m.put("nameFr", rs.getString("name_fr"));
                    m.put("nameAr", rs.getString("name_ar"));
                    m.put("scientificName", rs.getString("scientific_name"));
                    m.put("score", rs.getObject("score"));
                    m.put("reasons", rs.getObject("reasons"));
                    return m;
                },
                city,
                water == null || water.isBlank() ? "MEDIUM" : water.toUpperCase(),
                sun == null || sun.isBlank() ? "FULL_SUN" : sun.toUpperCase(),
                soil == null || soil.isBlank() ? "LOAMY" : soil.toUpperCase(),
                (category == null || category.isBlank()) ? null : category.toUpperCase(),
                safeLimit
        );
    }

    public List<Map<String, Object>> getAiModelsStatus() {
        return jdbc.query("""
            SELECT id, code, name, task, provider, endpoint_env, version, training_data, min_confidence, is_active, notes
              FROM ai_models ORDER BY id
            """, (rs, rn) -> {
            Map<String, Object> m = new LinkedHashMap<>();
            m.put("id", rs.getLong("id"));
            m.put("code", rs.getString("code"));
            m.put("name", rs.getString("name"));
            m.put("task", rs.getString("task"));
            m.put("provider", rs.getString("provider"));
            m.put("endpointEnv", rs.getString("endpoint_env"));
            m.put("version", rs.getString("version"));
            m.put("trainingData", rs.getString("training_data"));
            m.put("minConfidence", rs.getBigDecimal("min_confidence"));
            m.put("isActive", rs.getBoolean("is_active"));
            m.put("notes", rs.getString("notes"));
            return m;
        });
    }

    public Map<String, Object> getExtendedStats() {
        Map<String, Object> stats = new LinkedHashMap<>();
        stats.put("botanicalPlantsCount", jdbc.queryForObject("SELECT COUNT(*) FROM plants", Long.class));
        stats.put("diseasesCount", jdbc.queryForObject("SELECT COUNT(*) FROM diseases", Long.class));
        stats.put("chatbotKnowledgeCount", jdbc.queryForObject("SELECT COUNT(*) FROM chatbot_knowledge", Long.class));
        stats.put("citiesCount", jdbc.queryForObject("SELECT COUNT(*) FROM cities", Long.class));
        stats.put("gardenDesignsCount", jdbc.queryForObject("SELECT COUNT(*) FROM garden_designs", Long.class));
        stats.put("activeAiModelsCount", jdbc.queryForObject("SELECT COUNT(*) FROM ai_models WHERE is_active = TRUE", Long.class));
        return stats;
    }

    public Map<String, Object> createDisease(Map<String, Object> body) {
        String code = String.valueOf(body.getOrDefault("code", "")).trim().toUpperCase();
        String nameFr = String.valueOf(body.getOrDefault("nameFr", "")).trim();
        String nameAr = String.valueOf(body.getOrDefault("nameAr", nameFr)).trim();
        String type = String.valueOf(body.getOrDefault("diseaseType", "FUNGAL")).trim().toUpperCase();
        String severity = String.valueOf(body.getOrDefault("severityLevel", "MEDIUM")).trim().toUpperCase();
        String description = String.valueOf(body.getOrDefault("descriptionFr", "")).trim();
        String warning = String.valueOf(body.getOrDefault("warningSigns", "Surveiller l'évolution.")).trim();
        String scientific = body.get("scientificName") != null ? String.valueOf(body.get("scientificName")).trim() : null;

        Long id = jdbc.queryForObject("""
            INSERT INTO diseases (code, disease_type, name_fr, name_ar, scientific_name, description_fr, affected_parts, warning_signs, severity_level)
            VALUES (?, ?, ?, ?, ?, ?, ARRAY['LEAVES'], ?, ?)
            RETURNING id
            """, Long.class, code, type, nameFr, nameAr, scientific, description, warning, severity);
        return Map.of("id", id, "code", code, "nameFr", nameFr);
    }

    public void updateDisease(Long id, Map<String, Object> body) {
        jdbc.update("""
            UPDATE diseases
               SET name_fr = COALESCE(?, name_fr),
                   name_ar = COALESCE(?, name_ar),
                   scientific_name = COALESCE(?, scientific_name),
                   description_fr = COALESCE(?, description_fr),
                   warning_signs = COALESCE(?, warning_signs),
                   severity_level = COALESCE(?, severity_level)
             WHERE id = ?
            """,
                body.get("nameFr"),
                body.get("nameAr"),
                body.get("scientificName"),
                body.get("descriptionFr"),
                body.get("warningSigns"),
                body.get("severityLevel"),
                id);
    }

    public void deleteDisease(Long id) {
        jdbc.update("DELETE FROM diseases WHERE id = ?", id);
    }

    // ----------------- V2 BOTANICAL & REGIONS (Iteration 2) -----------------

    public List<ma.morningglory.dto.PlatformDtos.PlantV2SummaryDto> listPlantsV2(
            String q,
            String category,
            String region,
            String soil,
            String water,
            String sun,
            String benefit,
            Boolean allergySafe,
            Boolean kidsSafe,
            Boolean petsSafe,
            String lang) {
        String l = lang == null ? "FR" : lang.trim().toUpperCase(Locale.ROOT);
        StringBuilder sql = new StringBuilder("""
            SELECT p.id, p.slug, p.scientific_name, p.name_fr, p.name_ar, p.name_en,
                   p.description_fr, p.description_ar, p.description_en,
                   pc.code AS category_code, pc.name_fr AS category_fr, pc.name_ar AS category_ar, pc.name_en AS category_en,
                   p.water_need, p.drought_tolerance, p.salt_tolerance, ps.sun_level,
                   p.is_indoor, p.is_outdoor, p.is_toxic, p.is_endemic_morocco, p.mature_size_label,
                   p.ideal_temp_min_c, p.ideal_temp_max_c, p.benefits,
                   (SELECT cat.image_url FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS catalog_image_url,
                   (SELECT cat.price_mad FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) AS price_mad,
                   (SELECT pi.url FROM plant_images pi WHERE pi.plant_id = p.id ORDER BY pi.is_primary DESC LIMIT 1) AS plant_image_url,
                   (SELECT COUNT(*) FROM plant_health_precautions php WHERE php.plant_id = p.id) AS precaution_count,
                   (SELECT php.severity FROM plant_health_precautions php
                     WHERE php.plant_id = p.id
                     ORDER BY CASE php.severity WHEN 'HIGH' THEN 1 WHEN 'MEDIUM' THEN 2 ELSE 3 END
                     LIMIT 1) AS max_precaution_severity,
                   (SELECT ARRAY_AGG(DISTINCT php.precaution_type) FROM plant_health_precautions php WHERE php.plant_id = p.id) AS precaution_types
              FROM plants p
              JOIN plant_categories pc ON pc.id = p.category_id
              LEFT JOIN plant_sunlight ps ON ps.plant_id = p.id
             WHERE 1=1
            """);

        List<Object> params = new ArrayList<>();
        if (q != null && !q.isBlank()) {
            String like = "%" + q.trim().toLowerCase(Locale.ROOT) + "%";
            sql.append(" AND (LOWER(p.name_fr) LIKE ? OR LOWER(p.name_ar) LIKE ? OR LOWER(p.name_en) LIKE ? OR LOWER(p.scientific_name) LIKE ? OR LOWER(p.description_fr) LIKE ?)");
            for (int i = 0; i < 5; i++) params.add(like);
        }
        if (category != null && !category.isBlank()) {
            sql.append(" AND pc.code = ?");
            params.add(category.trim().toUpperCase(Locale.ROOT));
        }
        if (region != null && !region.isBlank()) {
            sql.append("""
                 AND EXISTS (
                     SELECT 1 FROM plant_regions pr
                       JOIN regions r ON r.id = pr.region_id
                      WHERE pr.plant_id = p.id AND UPPER(r.code) = ?
                 )
                """);
            params.add(region.trim().toUpperCase(Locale.ROOT));
        }
        if (soil != null && !soil.isBlank()) {
            sql.append("""
                 AND EXISTS (
                     SELECT 1 FROM plant_soil_requirements sr
                       JOIN soil_types st ON st.id = sr.soil_type_id
                      WHERE sr.plant_id = p.id AND UPPER(st.code) = ?
                 )
                """);
            params.add(soil.trim().toUpperCase(Locale.ROOT));
        }
        if (water != null && !water.isBlank()) {
            sql.append(" AND p.water_need = ?");
            params.add(water.trim().toUpperCase(Locale.ROOT));
        }
        if (sun != null && !sun.isBlank()) {
            sql.append(" AND ps.sun_level = ?");
            params.add(sun.trim().toUpperCase(Locale.ROOT));
        }
        if (benefit != null && !benefit.isBlank()) {
            sql.append(" AND ? = ANY(p.benefits)");
            params.add(benefit.trim().toUpperCase(Locale.ROOT));
        }
        if (Boolean.TRUE.equals(allergySafe)) {
            sql.append("""
                 AND NOT EXISTS (
                     SELECT 1 FROM plant_health_precautions php
                      WHERE php.plant_id = p.id AND php.precaution_type IN ('POLLEN_ALLERGY', 'ASTHMA')
                 )
                """);
        }
        if (Boolean.TRUE.equals(kidsSafe)) {
            sql.append("""
                 AND p.is_toxic = FALSE
                 AND NOT EXISTS (
                     SELECT 1 FROM plant_health_precautions php
                      WHERE php.plant_id = p.id AND php.precaution_type = 'CHILD_TOXIC'
                 )
                """);
        }
        if (Boolean.TRUE.equals(petsSafe)) {
            sql.append("""
                 AND NOT EXISTS (
                     SELECT 1 FROM plant_health_precautions php
                      WHERE php.plant_id = p.id AND php.precaution_type = 'PET_TOXIC'
                 )
                """);
        }
        sql.append(" ORDER BY (CASE WHEN (SELECT pi.url FROM plant_images pi WHERE pi.plant_id = p.id LIMIT 1) IS NOT NULL OR (SELECT cat.image_url FROM plants_catalog cat WHERE cat.plant_id = p.id LIMIT 1) IS NOT NULL THEN 0 ELSE 1 END), p.name_fr ASC");

        return jdbc.query(sql.toString(), (rs, rn) -> {
            String nameFr = rs.getString("name_fr");
            String nameAr = rs.getString("name_ar");
            String nameEn = rs.getString("name_en");
            String descFr = rs.getString("description_fr");
            String descAr = rs.getString("description_ar");
            String descEn = rs.getString("description_en");
            String catFr = rs.getString("category_fr");
            String catAr = rs.getString("category_ar");
            String catEn = rs.getString("category_en");
            String img = rs.getString("plant_image_url");
            if (img == null || img.isBlank()) img = rs.getString("catalog_image_url");

            return new ma.morningglory.dto.PlatformDtos.PlantV2SummaryDto(
                    rs.getLong("id"),
                    rs.getString("slug"),
                    rs.getString("scientific_name"),
                    pickLang(l, nameFr, nameAr, nameEn),
                    nameFr,
                    nameAr,
                    nameEn,
                    pickLang(l, descFr, descAr, descEn),
                    rs.getString("category_code"),
                    pickLang(l, catFr, catAr, catEn),
                    rs.getString("water_need"),
                    rs.getString("drought_tolerance"),
                    rs.getString("salt_tolerance"),
                    rs.getString("sun_level"),
                    rs.getBoolean("is_indoor"),
                    rs.getBoolean("is_outdoor"),
                    rs.getBoolean("is_toxic"),
                    rs.getBoolean("is_endemic_morocco"),
                    rs.getString("mature_size_label"),
                    rs.getBigDecimal("ideal_temp_min_c"),
                    rs.getBigDecimal("ideal_temp_max_c"),
                    readTextArray(rs.getArray("benefits")),
                    rs.getString("max_precaution_severity"),
                    rs.getInt("precaution_count"),
                    readTextArray(rs.getArray("precaution_types")),
                    img,
                    rs.getBigDecimal("price_mad")
            );
        }, params.toArray());
    }

    public ma.morningglory.dto.PlatformDtos.PlantExtrasDto getPlantExtras(Long plantId) {
        List<Map<String, Object>> exists = jdbc.queryForList(
                "SELECT id, category_id, water_need, benefits FROM plants WHERE id = ?", plantId);
        if (exists.isEmpty()) {
            return null;
        }
        Long categoryId = ((Number) exists.get(0).get("category_id")).longValue();
        String waterNeed = String.valueOf(exists.get(0).get("water_need"));
        List<String> benefits = jdbc.queryForList(
                "SELECT unnest(benefits) FROM plants WHERE id = ?", String.class, plantId);

        List<ma.morningglory.dto.PlatformDtos.HealthPrecautionDto> precautions = jdbc.query("""
            SELECT php.id, php.precaution_type, php.severity, php.note_fr, php.note_ar, php.note_en,
                   ds.code AS source_code, ds.name AS source_name, php.verification_status
              FROM plant_health_precautions php
              LEFT JOIN data_sources ds ON ds.id = php.source_id
             WHERE php.plant_id = ?
             ORDER BY CASE php.severity WHEN 'HIGH' THEN 1 WHEN 'MEDIUM' THEN 2 ELSE 3 END, php.precaution_type
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.HealthPrecautionDto(
                rs.getLong("id"),
                rs.getString("precaution_type"),
                rs.getString("severity"),
                rs.getString("note_fr"),
                rs.getString("note_ar"),
                rs.getString("note_en"),
                rs.getString("source_code"),
                rs.getString("source_name"),
                rs.getString("verification_status")
        ), plantId);

        List<ma.morningglory.dto.PlatformDtos.RelatedPlantDto> related = jdbc.query("""
            SELECT p.id, p.slug, p.scientific_name, p.name_fr, p.name_ar, p.name_en,
                   pc.code AS category_code, p.water_need
              FROM plants p
              JOIN plant_categories pc ON pc.id = p.category_id
             WHERE p.id <> ? AND (p.category_id = ? OR p.water_need = ?)
             ORDER BY (CASE WHEN p.category_id = ? AND p.water_need = ? THEN 0 WHEN p.category_id = ? THEN 1 ELSE 2 END), p.name_fr
             LIMIT 6
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RelatedPlantDto(
                rs.getLong("id"),
                rs.getString("slug"),
                rs.getString("scientific_name"),
                rs.getString("name_fr"),
                rs.getString("name_ar"),
                rs.getString("name_en"),
                rs.getString("category_code"),
                rs.getString("water_need")
        ), plantId, categoryId, waterNeed, categoryId, waterNeed, categoryId);

        List<ma.morningglory.dto.PlatformDtos.RegionPresenceDto> regions = jdbc.query("""
            SELECT r.id, r.code, r.name_fr, r.name_ar, r.name_en, pr.presence
              FROM plant_regions pr
              JOIN regions r ON r.id = pr.region_id
             WHERE pr.plant_id = ?
             ORDER BY r.name_fr
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RegionPresenceDto(
                rs.getLong("id"),
                rs.getString("code"),
                rs.getString("name_fr"),
                rs.getString("name_ar"),
                rs.getString("name_en"),
                rs.getString("presence")
        ), plantId);

        return new ma.morningglory.dto.PlatformDtos.PlantExtrasDto(plantId, precautions, benefits, related, regions);
    }

    public List<ma.morningglory.dto.PlatformDtos.RegionSummaryDto> listRegions() {
        return jdbc.query("""
            SELECT r.id, r.code, r.name_fr, r.name_ar, r.name_en, r.capital_city,
                   rw.basin_name, rw.water_stress_level, rw.salinity_hardness_level, rw.verification_status,
                   (SELECT COUNT(*) FROM cities c WHERE c.region_id = r.id) AS city_count,
                   (SELECT COUNT(*) FROM region_soil_profiles rsp WHERE rsp.region_id = r.id) AS soil_count
              FROM regions r
              LEFT JOIN region_water_profiles rw ON rw.region_id = r.id
             ORDER BY r.name_fr ASC
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RegionSummaryDto(
                rs.getLong("id"),
                rs.getString("code"),
                rs.getString("name_fr"),
                rs.getString("name_ar"),
                rs.getString("name_en"),
                rs.getString("capital_city"),
                rs.getString("basin_name"),
                rs.getString("water_stress_level"),
                rs.getString("salinity_hardness_level"),
                rs.getInt("city_count"),
                rs.getInt("soil_count"),
                rs.getString("verification_status")
        ));
    }

    public ma.morningglory.dto.PlatformDtos.RegionDetailDto getRegionDetail(String code) {
        String norm = code.trim().toUpperCase(Locale.ROOT);
        List<ma.morningglory.dto.PlatformDtos.RegionSummaryDto> summaries = jdbc.query("""
            SELECT r.id, r.code, r.name_fr, r.name_ar, r.name_en, r.capital_city,
                   rw.basin_name, rw.water_stress_level, rw.salinity_hardness_level, rw.verification_status,
                   (SELECT COUNT(*) FROM cities c WHERE c.region_id = r.id) AS city_count,
                   (SELECT COUNT(*) FROM region_soil_profiles rsp WHERE rsp.region_id = r.id) AS soil_count
              FROM regions r
              LEFT JOIN region_water_profiles rw ON rw.region_id = r.id
             WHERE UPPER(r.code) = ?
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RegionSummaryDto(
                rs.getLong("id"),
                rs.getString("code"),
                rs.getString("name_fr"),
                rs.getString("name_ar"),
                rs.getString("name_en"),
                rs.getString("capital_city"),
                rs.getString("basin_name"),
                rs.getString("water_stress_level"),
                rs.getString("salinity_hardness_level"),
                rs.getInt("city_count"),
                rs.getInt("soil_count"),
                rs.getString("verification_status")
        ), norm);

        if (summaries.isEmpty()) {
            return null;
        }
        ma.morningglory.dto.PlatformDtos.RegionSummaryDto region = summaries.get(0);

        List<ma.morningglory.dto.PlatformDtos.RegionWaterProfileDto> waterRows = jdbc.query("""
            SELECT rw.basin_name, rw.water_stress_level, rw.main_source_fr, rw.irrigation_quality_fr,
                   rw.salinity_hardness_level, rw.restrictions_fr, rw.saving_methods_fr, rw.treated_water_reuse_fr,
                   ds.code AS source_code, rw.verification_status
              FROM region_water_profiles rw
              LEFT JOIN data_sources ds ON ds.id = rw.source_id
             WHERE rw.region_id = ?
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RegionWaterProfileDto(
                rs.getString("basin_name"),
                rs.getString("water_stress_level"),
                rs.getString("main_source_fr"),
                rs.getString("irrigation_quality_fr"),
                rs.getString("salinity_hardness_level"),
                rs.getString("restrictions_fr"),
                rs.getString("saving_methods_fr"),
                rs.getString("treated_water_reuse_fr"),
                rs.getString("source_code"),
                rs.getString("verification_status")
        ), region.id());
        ma.morningglory.dto.PlatformDtos.RegionWaterProfileDto waterProfile = waterRows.isEmpty() ? null : waterRows.get(0);

        List<ma.morningglory.dto.PlatformDtos.RegionSoilProfileDto> soilProfiles = jdbc.query("""
            SELECT rsp.id, st.code AS soil_code, st.name_fr AS soil_name_fr, st.name_ar AS soil_name_ar, st.name_en AS soil_name_en,
                   rsp.dominance, rsp.texture_fr, rsp.ph_note, rsp.drainage_level, rsp.salinity_risk, rsp.amendments_fr,
                   ds.code AS source_code, rsp.verification_status
              FROM region_soil_profiles rsp
              LEFT JOIN soil_types st ON st.id = rsp.soil_type_id
              LEFT JOIN data_sources ds ON ds.id = rsp.source_id
             WHERE rsp.region_id = ?
             ORDER BY CASE rsp.dominance WHEN 'DOMINANT' THEN 1 WHEN 'COMMON' THEN 2 ELSE 3 END
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RegionSoilProfileDto(
                rs.getLong("id"),
                rs.getString("soil_code"),
                rs.getString("soil_name_fr"),
                rs.getString("soil_name_ar"),
                rs.getString("soil_name_en"),
                rs.getString("dominance"),
                rs.getString("texture_fr"),
                rs.getString("ph_note"),
                rs.getString("drainage_level"),
                rs.getString("salinity_risk"),
                rs.getString("amendments_fr"),
                rs.getString("source_code"),
                rs.getString("verification_status")
        ), region.id());

        List<ma.morningglory.dto.PlatformDtos.RegionCityDto> cities = jdbc.query("""
            SELECT c.id, c.slug, c.name_fr, c.name_ar, c.name_en,
                   cz.code AS climate_zone_code, cz.name_fr AS climate_zone_name_fr,
                   c.is_regional_capital, vc.temp_min_c, vc.temp_max_c, vc.rainfall_mm
              FROM cities c
              LEFT JOIN climate_zones cz ON cz.id = c.climate_zone_id
              LEFT JOIN v_city_climate vc ON vc.city_id = c.id
             WHERE c.region_id = ?
             ORDER BY c.is_regional_capital DESC, c.name_fr ASC
            """, (rs, rn) -> new ma.morningglory.dto.PlatformDtos.RegionCityDto(
                rs.getLong("id"),
                rs.getString("slug"),
                rs.getString("name_fr"),
                rs.getString("name_ar"),
                rs.getString("name_en"),
                rs.getString("climate_zone_code"),
                rs.getString("climate_zone_name_fr"),
                rs.getBoolean("is_regional_capital"),
                rs.getBigDecimal("temp_min_c"),
                rs.getBigDecimal("temp_max_c"),
                rs.getBigDecimal("rainfall_mm")
        ), region.id());

        // Critères calculés depuis les vraies données de la région (jamais inventés)
        String stress = waterProfile != null && waterProfile.waterStressLevel() != null
                ? waterProfile.waterStressLevel()
                : "MEDIUM";
        boolean highStress = "HIGH".equals(stress) || "VERY_HIGH".equals(stress);
        boolean highSalinity = soilProfiles.stream().anyMatch(s -> "HIGH".equals(s.salinityRisk()))
                || (waterProfile != null && "HIGH".equals(waterProfile.salinityHardnessLevel()));
        java.math.BigDecimal minRegionalTemp = cities.stream()
                .map(ma.morningglory.dto.PlatformDtos.RegionCityDto::tempMinC)
                .filter(Objects::nonNull)
                .min(java.math.BigDecimal::compareTo)
                .orElse(null);
        boolean frostRisk = minRegionalTemp != null && minRegionalTemp.doubleValue() <= 4.0;

        List<ma.morningglory.dto.PlatformDtos.RegionPlantAdviceDto> recommended = jdbc.query("""
            SELECT p.id, p.slug, p.scientific_name, p.name_fr, p.name_ar, p.name_en,
                   p.water_need, p.drought_tolerance, p.salt_tolerance,
                   pr.presence, cr.frost_min_c
              FROM plants p
              LEFT JOIN plant_regions pr ON pr.plant_id = p.id AND pr.region_id = ?
              LEFT JOIN plant_climate_requirements cr ON cr.plant_id = p.id
             WHERE p.is_outdoor = TRUE
               AND (? = FALSE OR p.water_need = 'LOW')
               AND (? = FALSE OR p.salt_tolerance IN ('HIGH', 'MEDIUM') OR p.salt_tolerance IS NULL)
               AND (? = FALSE OR cr.frost_min_c IS NULL OR cr.frost_min_c <= ?)
             ORDER BY (CASE WHEN pr.plant_id IS NOT NULL THEN 0 ELSE 1 END),
                      (CASE p.drought_tolerance WHEN 'HIGH' THEN 0 WHEN 'MEDIUM' THEN 1 ELSE 2 END),
                      p.name_fr
             LIMIT 12
            """, (rs, rn) -> {
                String reason = rs.getString("presence") != null
                        ? "Adaptée/présente dans la région (" + rs.getString("presence") + ")"
                        : (highStress ? "Faible besoin en eau adapté au stress hydrique " + stress
                            : "Profil climatique et tolérance compatibles");
                if (highSalinity && "HIGH".equals(rs.getString("salt_tolerance"))) {
                    reason += " · tolère la salinité";
                }
                return new ma.morningglory.dto.PlatformDtos.RegionPlantAdviceDto(
                        rs.getLong("id"), rs.getString("slug"), rs.getString("scientific_name"),
                        rs.getString("name_fr"), rs.getString("name_ar"), rs.getString("name_en"),
                        rs.getString("water_need"), rs.getString("drought_tolerance"), rs.getString("salt_tolerance"),
                        reason
                );
            }, region.id(), highStress, highSalinity, frostRisk, minRegionalTemp != null ? minRegionalTemp : java.math.BigDecimal.ZERO);

        List<ma.morningglory.dto.PlatformDtos.RegionPlantAdviceDto> avoid = jdbc.query("""
            SELECT p.id, p.slug, p.scientific_name, p.name_fr, p.name_ar, p.name_en,
                   p.water_need, p.drought_tolerance, p.salt_tolerance, cr.frost_min_c
              FROM plants p
              LEFT JOIN plant_climate_requirements cr ON cr.plant_id = p.id
             WHERE p.is_outdoor = TRUE
               AND (
                    (? = TRUE AND p.water_need = 'HIGH')
                 OR (? = TRUE AND p.salt_tolerance = 'LOW')
                 OR (? = TRUE AND cr.frost_min_c IS NOT NULL AND cr.frost_min_c > ?)
               )
             ORDER BY (CASE p.water_need WHEN 'HIGH' THEN 0 ELSE 1 END), p.name_fr
             LIMIT 10
            """, (rs, rn) -> {
                List<String> reasons = new ArrayList<>();
                if (highStress && "HIGH".equals(rs.getString("water_need"))) {
                    reasons.add("Besoin en eau élevé (stress hydrique " + stress + ")");
                }
                if (highSalinity && "LOW".equals(rs.getString("salt_tolerance"))) {
                    reasons.add("Sensible à la salinité");
                }
                java.math.BigDecimal fm = rs.getBigDecimal("frost_min_c");
                if (frostRisk && fm != null && fm.compareTo(minRegionalTemp) > 0) {
                    reasons.add("Sensible au gel (seuil " + fm + "°C vs min estimé " + minRegionalTemp + "°C)");
                }
                return new ma.morningglory.dto.PlatformDtos.RegionPlantAdviceDto(
                        rs.getLong("id"), rs.getString("slug"), rs.getString("scientific_name"),
                        rs.getString("name_fr"), rs.getString("name_ar"), rs.getString("name_en"),
                        rs.getString("water_need"), rs.getString("drought_tolerance"), rs.getString("salt_tolerance"),
                        String.join(" · ", reasons)
                );
            }, highStress, highSalinity, frostRisk, minRegionalTemp != null ? minRegionalTemp : java.math.BigDecimal.ZERO);

        Map<String, Object> criteria = new LinkedHashMap<>();
        criteria.put("waterStressLevel", stress);
        criteria.put("highWaterStress", highStress);
        criteria.put("highSalinityRisk", highSalinity);
        criteria.put("frostRisk", frostRisk);
        criteria.put("minEstimatedTempC", minRegionalTemp);
        criteria.put("verificationNote", "Calculé dynamiquement à partir de la base PostgreSQL (données marquées TO_VERIFY tant que non validées officiellement).");

        return new ma.morningglory.dto.PlatformDtos.RegionDetailDto(region, waterProfile, soilProfiles, cities, recommended, avoid, criteria);
    }

    private String pickLang(String lang, String fr, String ar, String en) {
        if ("AR".equals(lang) && ar != null && !ar.isBlank()) return ar;
        if ("EN".equals(lang) && en != null && !en.isBlank()) return en;
        return fr;
    }

    private List<String> readTextArray(Array sqlArray) {
        if (sqlArray == null) return List.of();
        try {
            Object raw = sqlArray.getArray();
            if (raw instanceof String[] arr) return Arrays.asList(arr);
            if (raw instanceof Object[] arr) {
                return Arrays.stream(arr).map(String::valueOf).toList();
            }
        } catch (Exception ignored) {}
        return List.of();
    }

    private List<Integer> readShortArray(Array sqlArray) {
        if (sqlArray == null) return List.of();
        try {
            Object raw = sqlArray.getArray();
            if (raw instanceof Short[] arr) return Arrays.stream(arr).map(Short::intValue).toList();
            if (raw instanceof Object[] arr) {
                return Arrays.stream(arr).map(o -> ((Number) o).intValue()).toList();
            }
        } catch (Exception ignored) {}
        return List.of();
    }
}
