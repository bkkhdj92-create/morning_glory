-- V12__recommendation_functions.sql
-- Moteur de recommandation (plantes par ville, arrosage personnalisé) et vues utiles.
-- Les services Java appellent ces fonctions ; elles sont testées dans scripts/tests/verify_db.sql.

-- Normalise un nom de ville saisi par l'utilisateur : "Tétouan", "tetouan", "TETOUAN " -> 'tetouan'
CREATE OR REPLACE FUNCTION city_slug(p_text text) RETURNS text AS $$
    SELECT trim(both '-' from regexp_replace(lower(immutable_unaccent(coalesce(p_text, ''))), '[^a-z0-9]+', '-', 'g'))
$$ LANGUAGE sql IMMUTABLE PARALLEL SAFE;

-- Climat annuel effectif d'une ville : ses propres données, sinon la ville la plus proche de même zone climatique
-- (is_fallback = TRUE, toujours considéré comme estimé).
CREATE OR REPLACE VIEW v_city_climate AS
SELECT c.id AS city_id, c.slug, c.name_fr, c.name_ar, c.region_id, c.altitude_m, c.climate_zone_id,
       COALESCE(own.temp_mean_c, fb.temp_mean_c)   AS temp_mean_c,
       COALESCE(own.temp_min_c,  fb.temp_min_c)    AS temp_min_c,
       COALESCE(own.temp_max_c,  fb.temp_max_c)    AS temp_max_c,
       COALESCE(own.rainfall_mm, fb.rainfall_mm)   AS rainfall_mm,
       COALESCE(own.humidity_pct, fb.humidity_pct) AS humidity_pct,
       (own.city_id IS NULL AND fb.city_id IS NOT NULL) AS is_fallback,
       CASE WHEN own.city_id IS NOT NULL THEN own.is_estimated ELSE TRUE END AS is_estimated,
       fb.fb_city_name
FROM cities c
LEFT JOIN climate_data own ON own.city_id = c.id AND own.period_type = 'ANNUAL'
LEFT JOIN LATERAL (
    SELECT cd.city_id, cd.temp_mean_c, cd.temp_min_c, cd.temp_max_c, cd.rainfall_mm, cd.humidity_pct, c2.name_fr AS fb_city_name
    FROM climate_data cd
    JOIN cities c2 ON c2.id = cd.city_id
    WHERE own.city_id IS NULL
      AND cd.period_type = 'ANNUAL'
      AND c2.climate_zone_id = c.climate_zone_id
    ORDER BY power(c2.latitude - c.latitude, 2) + power(c2.longitude - c.longitude, 2)
    LIMIT 1
) fb ON TRUE;

-- Recommandation de plantes pour une ville, selon température, pluie, humidité, sol, soleil et eau disponible.
--   p_water : disponibilité en eau du jardin (LOW / MEDIUM / HIGH)
--   p_sun   : FULL_SUN / PARTIAL_SHADE / SHADE (optionnel)
--   p_soil  : code de sol, ex. SANDY, CLAY, LOAMY, CALCAREOUS (optionnel)
-- Filtres éliminatoires : gel (min. du mois le plus froid - 3 °C, marge de sécurité), chaleur (max. du mois le plus chaud),
-- besoin de froid hivernal ou de chaleur estivale (cèdre, pommier, dattier...),
-- plante d'extérieur, besoin d'irrigation incompatible avec l'eau disponible. Le reste modifie un score (0-110).
-- La présence régionale documentée (plant_regions) n'est qu'un bonus.
CREATE OR REPLACE FUNCTION recommend_plants(
    p_city text,
    p_water text DEFAULT 'MEDIUM',
    p_sun text DEFAULT NULL,
    p_soil text DEFAULT NULL,
    p_category text DEFAULT NULL,
    p_limit integer DEFAULT 20
) RETURNS TABLE (
    plant_id bigint, slug text, name_fr text, name_ar text, name_en text, scientific_name text, category_code text,
    score integer, needs_irrigation boolean, climate_is_estimated boolean, climate_is_fallback boolean, reasons text[]
) AS $$
WITH city AS (
    SELECT * FROM v_city_climate
    WHERE slug = city_slug(p_city) OR city_slug(name_fr) = city_slug(p_city)
    ORDER BY (slug = city_slug(p_city)) DESC
    LIMIT 1
),
cand AS (
    SELECT p.id, p.slug, p.name_fr, p.name_ar, p.name_en, p.scientific_name, pc.code AS cat_code, p.water_need, p.drought_tolerance,
           r.frost_min_c, r.heat_max_c, r.rainfall_min_mm, r.rainfall_max_mm, r.humidity_pref, r.chill_required_below_c, r.heat_required_above_c,
           ci.temp_min_c AS c_min, ci.temp_max_c AS c_max, ci.rainfall_mm AS c_rain, ci.humidity_pct AS c_hum,
           ci.is_estimated AS c_est, ci.is_fallback AS c_fb, ci.region_id,
           ps.sun_level
    FROM plants p
    JOIN plant_categories pc ON pc.id = p.category_id
    JOIN plant_climate_requirements r ON r.plant_id = p.id
    LEFT JOIN plant_sunlight ps ON ps.plant_id = p.id
    CROSS JOIN city ci
    WHERE p.is_outdoor
      AND ci.temp_min_c IS NOT NULL AND ci.temp_max_c IS NOT NULL AND ci.rainfall_mm IS NOT NULL
      AND (p_category IS NULL
           OR pc.code = upper(p_category)
           OR EXISTS (SELECT 1 FROM plant_category_links l JOIN plant_categories c2 ON c2.id = l.category_id
                      WHERE l.plant_id = p.id AND c2.code = upper(p_category)))
),
scored AS (
    SELECT c.*,
           (c.c_min - 3) - c.frost_min_c AS cold_margin,
           c.heat_max_c - c.c_max        AS heat_margin,
           (c.c_rain < c.rainfall_min_mm) AS needs_irr,
           CASE WHEN p_sun IS NULL OR c.sun_level IS NULL THEN 0
                WHEN c.sun_level = upper(p_sun) THEN 0
                WHEN (upper(p_sun), c.sun_level) IN (('FULL_SUN','PARTIAL_SHADE'), ('PARTIAL_SHADE','FULL_SUN'),
                                                     ('PARTIAL_SHADE','SHADE'), ('SHADE','PARTIAL_SHADE')) THEN 1
                ELSE 2 END AS sun_fit,
           CASE WHEN p_soil IS NULL THEN NULL
                ELSE EXISTS (SELECT 1 FROM plant_soil_requirements s JOIN soil_types st ON st.id = s.soil_type_id
                             WHERE s.plant_id = c.id AND st.code = upper(p_soil)) END AS soil_ok,
           EXISTS (SELECT 1 FROM plant_regions pr WHERE pr.plant_id = c.id AND pr.region_id = c.region_id) AS in_region
    FROM cand c
)
SELECT s.id, s.slug, s.name_fr, s.name_ar, s.name_en, s.scientific_name, s.cat_code,
       (100
        + CASE WHEN s.heat_margin < 3 THEN -10 ELSE 0 END
        + CASE WHEN s.cold_margin < 2 THEN -10 ELSE 0 END
        + CASE WHEN s.c_rain BETWEEN s.rainfall_min_mm AND s.rainfall_max_mm THEN 10 ELSE 0 END
        + CASE WHEN s.c_rain > s.rainfall_max_mm THEN -10 ELSE 0 END
        + CASE WHEN s.needs_irr AND upper(p_water) <> 'HIGH' THEN -10 ELSE 0 END
        + CASE WHEN s.humidity_pref = 'HIGH' AND s.c_hum < 55 THEN -10
               WHEN s.humidity_pref = 'LOW'  AND s.c_hum > 75 THEN -10 ELSE 0 END
        + CASE s.sun_fit WHEN 1 THEN -10 ELSE 0 END
        + CASE WHEN s.soil_ok IS TRUE THEN 5 WHEN s.soil_ok IS FALSE THEN -15 ELSE 0 END
        + CASE WHEN s.in_region THEN 10 ELSE 0 END)::integer AS score,
       s.needs_irr, s.c_est, s.c_fb,
       array_remove(ARRAY[
           CASE WHEN s.c_rain BETWEEN s.rainfall_min_mm AND s.rainfall_max_mm THEN 'Pluviométrie annuelle adaptée (' || s.c_rain::int || ' mm)' END,
           CASE WHEN s.needs_irr THEN 'Pluie annuelle (' || s.c_rain::int || ' mm) inférieure au besoin (' || s.rainfall_min_mm || ' mm) : irrigation nécessaire' END,
           CASE WHEN s.c_rain > s.rainfall_max_mm THEN 'Pluviométrie élevée : soigner le drainage' END,
           CASE WHEN s.cold_margin < 2 THEN 'Proche de la limite de tolérance au froid' END,
           CASE WHEN s.heat_margin < 3 THEN 'Proche de la limite de tolérance à la chaleur' END,
           CASE WHEN s.humidity_pref = 'HIGH' AND s.c_hum < 55 THEN 'Air plus sec que ce que la plante préfère' END,
           CASE WHEN s.humidity_pref = 'LOW' AND s.c_hum > 75 THEN 'Air plus humide que ce que la plante préfère : aérer' END,
           CASE WHEN s.sun_fit = 1 THEN 'Exposition acceptable mais pas idéale' END,
           CASE WHEN s.soil_ok IS TRUE THEN 'Convient au sol demandé' WHEN s.soil_ok IS FALSE THEN 'Sol demandé non idéal : amender le sol' END,
           CASE WHEN s.in_region THEN 'Présence documentée dans la région' END
       ], NULL) AS reasons
FROM scored s
WHERE s.cold_margin >= 0
  AND s.heat_margin >= 0
  AND s.sun_fit < 2
  AND (s.chill_required_below_c IS NULL OR s.c_min <= s.chill_required_below_c)
  AND (s.heat_required_above_c IS NULL OR s.c_max >= s.heat_required_above_c)
  AND (upper(p_water) <> 'LOW' OR NOT s.needs_irr OR s.drought_tolerance = 'HIGH')
  AND NOT (upper(p_water) = 'MEDIUM' AND s.needs_irr AND s.water_need = 'HIGH' AND s.c_rain < 0.6 * s.rainfall_min_mm)
ORDER BY 8 DESC, s.name_fr
LIMIT GREATEST(p_limit, 1);
$$ LANGUAGE sql STABLE;

-- Recommandation d'arrosage personnalisée : intervalle de référence de la plante pour la saison du mois demandé,
-- ajusté selon le sol, la pluviométrie annuelle et la chaleur estivale de la ville.
-- NB : sans données météo en temps réel, c'est une recommandation de base ; le service Java peut la
-- corriger avec la pluie prévue (Open-Meteo) et les capteurs d'humidité du sol.
CREATE OR REPLACE FUNCTION watering_recommendation(
    p_plant text, p_city text, p_month integer, p_soil text DEFAULT NULL
) RETURNS TABLE (
    plant_slug text, season text, base_interval_days integer, recommended_interval_days integer, moisture_preference text,
    adjustments text[], climate_is_estimated boolean
) AS $$
WITH pl AS (
    SELECT id, slug FROM plants WHERE slug = p_plant OR lower(scientific_name) = lower(p_plant) OR lower(name_fr) = lower(p_plant) LIMIT 1
),
ci AS (
    SELECT * FROM v_city_climate WHERE slug = city_slug(p_city) OR city_slug(name_fr) = city_slug(p_city) LIMIT 1
),
se AS (
    SELECT CASE WHEN p_month IN (12, 1, 2) THEN 'WINTER' WHEN p_month IN (3, 4, 5) THEN 'SPRING'
                WHEN p_month IN (6, 7, 8) THEN 'SUMMER' ELSE 'AUTUMN' END AS s
),
base AS (
    SELECT pl.slug, se.s AS season, w.watering_interval_days AS base_d, w.moisture_preference AS moist, ci.rainfall_mm, ci.temp_max_c,
           ci.is_estimated AS est,
           CASE upper(coalesce(p_soil, '')) WHEN 'SANDY' THEN 0.75 WHEN 'ROCKY' THEN 0.75 WHEN 'CLAY' THEN 1.25 WHEN 'HUMUS' THEN 1.1 ELSE 1.0 END AS f_soil,
           CASE WHEN se.s <> 'SUMMER' AND ci.rainfall_mm >= 600 THEN 1.3
                WHEN se.s <> 'SUMMER' AND ci.rainfall_mm < 200 THEN 0.9 ELSE 1.0 END AS f_rain,
           CASE WHEN se.s = 'SUMMER' AND ci.temp_max_c >= 36 THEN 0.8
                WHEN se.s = 'SUMMER' AND ci.temp_max_c <= 28 THEN 1.15 ELSE 1.0 END AS f_heat
    FROM pl CROSS JOIN se
    JOIN plant_water_requirements w ON w.plant_id = pl.id AND w.season = se.s
    CROSS JOIN ci
)
SELECT b.slug, b.season, b.base_d,
       GREATEST(1, round(b.base_d * b.f_soil * b.f_rain * b.f_heat))::integer,
       b.moist,
       array_remove(ARRAY[
           CASE WHEN b.f_soil < 1 THEN 'Sol drainant : arroser plus souvent' WHEN b.f_soil > 1 THEN 'Sol qui retient l''eau : espacer les arrosages' END,
           CASE WHEN b.f_rain > 1 THEN 'Ville pluvieuse : espacer hors été' WHEN b.f_rain < 1 THEN 'Ville très sèche : rapprocher légèrement' END,
           CASE WHEN b.f_heat < 1 THEN 'Été très chaud : rapprocher les arrosages' WHEN b.f_heat > 1 THEN 'Été tempéré : espacer légèrement' END
       ], NULL),
       b.est
FROM base b;
$$ LANGUAGE sql STABLE;

-- Fiche maladie complète (utilisée par GET /api/diseases/{id} et par le scanner)
CREATE OR REPLACE VIEW v_disease_overview AS
SELECT d.id, d.code, d.name_fr, d.name_ar, d.name_en, d.scientific_name, d.disease_type, d.severity_level, d.affected_parts,
       (SELECT count(*) FROM disease_symptoms s WHERE s.disease_id = d.id)    AS symptom_count,
       (SELECT count(*) FROM disease_solutions s WHERE s.disease_id = d.id)   AS solution_count,
       (SELECT count(*) FROM disease_preventions s WHERE s.disease_id = d.id) AS prevention_count,
       (SELECT count(*) FROM plant_diseases pd WHERE pd.disease_id = d.id)    AS plant_count
FROM diseases d;
