-- V15__seed_morocco_plants_and_profiles.sql
-- Généré par scripts/seed/generate_v15_iteration2.py (NE PAS modifier V1-V12).
-- Étend le catalogue de 73 à 150+ plantes (FR/AR/EN), ajoute les précautions santé
-- (TO_VERIFY) et les profils qualitatifs sols/eau des 12 régions du Maroc (zéro faux chiffre).

-- 1. Enrichissement léger des plantes existantes (bénéfices & tolérance sel)
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '2–4 m' WHERE scientific_name = 'Nerium oleander' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','SHADE']::text[], salt_tolerance = 'HIGH', mature_size_label = '3–8 m (grimpante)' WHERE scientific_name = 'Bougainvillea spectabilis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','SHADE','WATER_SAVING','TRADITIONAL','COASTAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '4–10 m' WHERE scientific_name = 'Olea europaea' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['WATER_SAVING','SHADE','TRADITIONAL','EDIBLE']::text[], salt_tolerance = 'HIGH', mature_size_label = '6–10 m', is_endemic_morocco = TRUE WHERE scientific_name = 'Argania spinosa' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','SHADE','WATER_SAVING','TRADITIONAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '10–25 m' WHERE scientific_name = 'Phoenix dactylifera' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','AROMATIC','POLLINATORS','WATER_SAVING']::text[], salt_tolerance = 'MEDIUM', mature_size_label = '0,5–1 m', is_endemic_morocco = TRUE WHERE scientific_name = 'Lavandula dentata' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','AROMATIC','POLLINATORS','WATER_SAVING']::text[], salt_tolerance = 'LOW', mature_size_label = '0,4–0,8 m' WHERE scientific_name = 'Lavandula angustifolia' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','AROMATIC','POLLINATORS','WATER_SAVING']::text[], salt_tolerance = 'LOW', mature_size_label = '0,4–0,8 m', is_endemic_morocco = TRUE WHERE scientific_name = 'Lavandula stoechas' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','POLLINATORS','WATER_SAVING','COASTAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '0,6–1,5 m' WHERE scientific_name = 'Rosmarinus officinalis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','EDIBLE','POLLINATORS','TRADITIONAL']::text[], salt_tolerance = 'LOW', mature_size_label = '0,3–0,6 m' WHERE scientific_name = 'Mentha spicata' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','EDIBLE','TRADITIONAL','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '1–2,5 m' WHERE scientific_name = 'Aloysia citrodora' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '1–2 m' WHERE scientific_name = 'Agave americana' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','WATER_SAVING','TRADITIONAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '2–4 m' WHERE scientific_name = 'Opuntia ficus-indica' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','WATER_SAVING','TRADITIONAL']::text[], salt_tolerance = 'MEDIUM', mature_size_label = '0,4–0,6 m' WHERE scientific_name = 'Aloe vera' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['SHADE','ORNAMENTAL','TRADITIONAL']::text[], salt_tolerance = 'LOW', mature_size_label = '20–35 m', is_endemic_morocco = TRUE WHERE scientific_name = 'Cedrus atlantica' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['SHADE','EDIBLE','WATER_SAVING','TRADITIONAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '8–15 m' WHERE scientific_name = 'Ceratonia siliqua' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['SHADE','ORNAMENTAL','WATER_SAVING']::text[], salt_tolerance = 'MEDIUM', mature_size_label = '10–20 m' WHERE scientific_name = 'Cupressus sempervirens' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['SHADE','WATER_SAVING','COASTAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '10–18 m' WHERE scientific_name = 'Pinus halepensis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','ORNAMENTAL','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '3–5 m' WHERE scientific_name = 'Citrus limon' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','ORNAMENTAL','SHADE']::text[], salt_tolerance = 'LOW', mature_size_label = '4–7 m' WHERE scientific_name = 'Citrus × sinensis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','POLLINATORS','TRADITIONAL']::text[], salt_tolerance = 'LOW', mature_size_label = '3–5 m' WHERE scientific_name = 'Jasminum grandiflorum' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','AROMATIC','POLLINATORS','TRADITIONAL']::text[], salt_tolerance = 'LOW', mature_size_label = '1–2 m' WHERE scientific_name = 'Rosa damascena' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','POLLINATORS']::text[], salt_tolerance = 'HIGH', mature_size_label = '0,2–0,3 m' WHERE scientific_name = 'Gazania rigens' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['WATER_SAVING','COASTAL']::text[], salt_tolerance = 'HIGH', mature_size_label = '0,05–0,1 m (tondu)' WHERE scientific_name = 'Cynodon dactylon' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '2–4 m (grimpante)' WHERE scientific_name = 'Ipomoea tricolor' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','POLLINATORS','SHADE']::text[], salt_tolerance = 'MEDIUM', mature_size_label = '3–6 m (grimpante)' WHERE scientific_name = 'Trachelospermum jasminoides' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','ORNAMENTAL','WATER_SAVING']::text[], salt_tolerance = 'MEDIUM', mature_size_label = '3–5 m' WHERE scientific_name = 'Punica granatum' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','SHADE','WATER_SAVING']::text[], salt_tolerance = 'MEDIUM', mature_size_label = '4–8 m' WHERE scientific_name = 'Ficus carica' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE','ORNAMENTAL','WATER_SAVING','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '4–8 m' WHERE scientific_name = 'Prunus dulcis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['ORNAMENTAL','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '1,5–3 m' WHERE scientific_name = 'Hibiscus rosa-sinensis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','EDIBLE','WATER_SAVING','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '0,2–0,35 m' WHERE scientific_name = 'Thymus vulgaris' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','EDIBLE','WATER_SAVING','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '0,4–0,7 m' WHERE scientific_name = 'Salvia officinalis' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','EDIBLE','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '0,3–0,5 m' WHERE scientific_name = 'Ocimum basilicum' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['AROMATIC','EDIBLE','POLLINATORS']::text[], salt_tolerance = 'LOW', mature_size_label = '0,3–0,5 m' WHERE scientific_name = 'Coriandrum sativum' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE']::text[], salt_tolerance = 'LOW', mature_size_label = '1–2 m' WHERE scientific_name = 'Solanum lycopersicum' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE']::text[], salt_tolerance = 'LOW', mature_size_label = '0,5–0,9 m' WHERE scientific_name = 'Capsicum annuum' AND (benefits IS NULL OR cardinality(benefits) = 0);
UPDATE plants SET benefits = ARRAY['EDIBLE']::text[], salt_tolerance = 'LOW', mature_size_label = '0,2–0,3 m' WHERE scientific_name = 'Fragaria × ananassa' AND (benefits IS NULL OR cardinality(benefits) = 0);

-- 2. Nouvelles plantes adaptées à tout le Maroc (84 espèces)
INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'chamaerops-humilis', 'Chamaerops humilis', 'Palmier nain (Doum)', 'الدوم (النخيل القزم)', 'Mediterranean fan palm', 'Palmier emblématique et rustique du Maroc, naturellement adapté à la sécheresse et aux sols pauvres.', 'نخيل محلي أصيل ومقاوم للجفاف والتربة الفقيرة في المغرب.', 'Native Moroccan dwarf palm tolerant of drought, wind, and poor soils.',
    (SELECT id FROM plant_categories WHERE code = 'PALM'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, TRUE, '1–4 m',
    -5, 42, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Chamaerops humilis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage espacé une fois installé ; retirer les palmes sèches à la base.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Chamaerops humilis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Chamaerops humilis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -5, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Chamaerops humilis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chamaerops humilis' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chamaerops humilis' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chamaerops humilis' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chamaerops humilis' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaerops humilis' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Chamaerops humilis' AND d.code = 'RED_PALM_WEEVIL' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Chamaerops humilis' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'washingtonia-robusta', 'Washingtonia robusta', 'Palmier du Mexique (Washingtonia)', 'نخيل واشنطن', 'Mexican fan palm', 'Grand palmier élancé très utilisé dans les avenues et grands jardins marocains.', 'نخيل طويل القامة يُستعمل بكثرة في الحدائق الكبيرة والشوارع بالمغرب.', 'Tall slender fan palm widely suited to spacious Moroccan landscapes.',
    (SELECT id FROM plant_categories WHERE code = 'PALM'), 'MEDIUM', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '15–25 m',
    -4, 46, ARRAY['ORNAMENTAL','SHADE','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Washingtonia robusta'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage modéré en été ; prévoir un large espacement loin des câbles.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Washingtonia robusta'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Washingtonia robusta'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 46,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Washingtonia robusta'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Washingtonia robusta' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Washingtonia robusta' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Washingtonia robusta' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Washingtonia robusta' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Washingtonia robusta' AND d.code = 'RED_PALM_WEEVIL' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Washingtonia robusta' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'syagrus-romanzoffiana', 'Syagrus romanzoffiana', 'Palmier reine', 'نخيل الملكة', 'Queen palm', 'Palmier élégant au feuillage arqué plumeux apprécié en climat doux littoral.', 'نخيل أنيق ذو أوراق ريشية مقوسة يلائم المناخ الساحلي المعتدل.', 'Graceful feather palm suited to mild coastal Moroccan gardens.',
    (SELECT id FROM plant_categories WHERE code = 'PALM'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '10–15 m',
    -2, 40, ARRAY['ORNAMENTAL','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Syagrus romanzoffiana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Maintenir un sol frais et bien drainé ; apport de magnésium en sol pauvre.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Syagrus romanzoffiana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Syagrus romanzoffiana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 40,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Syagrus romanzoffiana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Syagrus romanzoffiana' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Syagrus romanzoffiana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Syagrus romanzoffiana' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Syagrus romanzoffiana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Syagrus romanzoffiana' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Syagrus romanzoffiana' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Syagrus romanzoffiana' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Syagrus romanzoffiana' AND d.code = 'IRON_CHLOROSIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Syagrus romanzoffiana' AND d.code = 'RED_PALM_WEEVIL' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cycas-revoluta', 'Cycas revoluta', 'Cycas du Japon', 'السيكاس', 'Sago palm', 'Plante au port de petit palmier à croissance lente. Attention : très toxique en cas d''ingestion.', 'نبات بطيء النمو يشبه النخيل الصغير. تنبيه: سام جداً عند البلع.', 'Slow-growing palm-like cycad. Warning: highly toxic if ingested.',
    (SELECT id FROM plant_categories WHERE code = 'PALM'), 'MEDIUM', 'LOW', 'HIGH', 'MEDIUM',
    TRUE, TRUE, TRUE, FALSE, '1–2,5 m',
    -3, 38, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Cycas revoluta'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant, arroser seulement quand le substrat sèche.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cycas revoluta'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cycas revoluta'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cycas revoluta'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cycas revoluta' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cycas revoluta' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cycas revoluta' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cycas revoluta' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cycas revoluta' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cycas revoluta' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cycas revoluta' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cycas revoluta' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cycas revoluta' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cycas revoluta' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cycas revoluta' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'wisteria-sinensis', 'Wisteria sinensis', 'Glycine de Chine', 'الوستيريا (غليسين)', 'Chinese wisteria', 'Grande grimpante ligneuse à grappes violettes parfumées, idéale sur pergola.', 'نبات متسلق خشبي ذو عناقيد بنفسجية عطرية مثالي للمظلات.', 'Vigorous woody climber with fragrant violet blooms for sturdy pergolas.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, TRUE, FALSE, '6–10 m (grimpante)',
    -12, 38, ARRAY['ORNAMENTAL','SHADE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Wisteria sinensis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Prévoir un support très solide ; taille après floraison et en hiver.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Wisteria sinensis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Wisteria sinensis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -12, 38,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Wisteria sinensis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Wisteria sinensis' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Wisteria sinensis' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Wisteria sinensis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Wisteria sinensis' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Wisteria sinensis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Wisteria sinensis' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Wisteria sinensis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Wisteria sinensis' AND d.code = 'IRON_CHLOROSIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Wisteria sinensis' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'passiflora-caerulea', 'Passiflora caerulea', 'Passiflore bleue', 'زهرة الآلام الزرقاء', 'Blue passionflower', 'Grimpante rapide aux fleurs graphiques originales qui habillent clôtures et treillis.', 'متسلقة سريعة النمو بأزهار مميزة لتغطية الأسوار والتعريشات.', 'Fast-growing climber with striking flowers for fences and trellises.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '4–8 m (grimpante)',
    -5, 40, ARRAY['ORNAMENTAL','POLLINATORS','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Passiflora caerulea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier en été, taille légère de discipline au printemps.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Passiflora caerulea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Passiflora caerulea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -5, 40,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Passiflora caerulea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Passiflora caerulea' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Passiflora caerulea' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Passiflora caerulea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Passiflora caerulea' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Passiflora caerulea' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Passiflora caerulea' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Passiflora caerulea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Passiflora caerulea' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Passiflora caerulea' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'lonicera-japonica', 'Lonicera japonica', 'Chèvrefeuille du Japon', 'صريمة الجدي (العسلة)', 'Japanese honeysuckle', 'Grimpante persistante très parfumée au crépuscule, parfaite pour haies et pergolas.', 'متسلقة دائمة الخضرة شديدة العطر مساءً مثالية للأسوار.', 'Fragrant evergreen climber for screens and pergolas.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '4–6 m (grimpante)',
    -10, 38, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Lonicera japonica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tailler après floraison pour limiter la vigueur ; baies non comestibles.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lonicera japonica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Lonicera japonica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 38,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lonicera japonica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lonicera japonica' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lonicera japonica' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lonicera japonica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lonicera japonica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lonicera japonica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lonicera japonica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lonicera japonica' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lonicera japonica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lonicera japonica' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lonicera japonica' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'campsis-radicans', 'Campsis radicans', 'Bignone (Trompette de Virginie)', 'بوق الكرمة', 'Trumpet vine', 'Grimpante vigoureuse aux trompettes orange-rouge estivales très résistantes à la chaleur.', 'متسلقة قوية بأزهار برتقالية حمراء صيفية مقاومة للحرارة.', 'Heat-tolerant vigorous climber with summer trumpet blooms.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '6–10 m (grimpante)',
    -12, 42, ARRAY['ORNAMENTAL','POLLINATORS','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Campsis radicans'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Support robuste requis ; taille courte en fin d''hiver.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Campsis radicans'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Campsis radicans'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -12, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Campsis radicans'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Campsis radicans' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Campsis radicans' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Campsis radicans' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Campsis radicans' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Campsis radicans' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Campsis radicans' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'plumbago-auriculata', 'Plumbago auriculata', 'Plumbago du Cap (Dentelaire)', 'بلومباغو (زهرة الرصاص)', 'Cape leadwort', 'Arbuste sarmenteux à floraison bleu ciel abondante du printemps à l''automne.', 'شجيرة متسلقة بأزهار زرقاء سماوية غزيرة من الربيع إلى الخريف.', 'Scrambling shrub producing abundant sky-blue flowers across warm seasons.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '2–4 m',
    -2, 42, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Plumbago auriculata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage modéré, taille de rajeunissement en fin d''hiver.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Plumbago auriculata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Plumbago auriculata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Plumbago auriculata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Plumbago auriculata' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Plumbago auriculata' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Plumbago auriculata' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Plumbago auriculata' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Plumbago auriculata' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Plumbago auriculata' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Plumbago auriculata' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'jasminum-polyanthum', 'Jasminum polyanthum', 'Jasmin d''hiver parfumé', 'الياسمين الصيني', 'Pink jasmine', 'Jasmin grimpant à floraison hivernale et printanière intensément parfumée.', 'ياسمين متسلق يزهر بكثافة في الشتاء والربيع برائحة قوية.', 'Winter-to-spring blooming jasmine prized for sweet fragrance.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '3–5 m',
    -4, 36, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Jasminum polyanthum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier au printemps, protéger des vents secs et brûlants.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Jasminum polyanthum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Jasminum polyanthum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 36,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Jasminum polyanthum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Jasminum polyanthum' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Jasminum polyanthum' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Jasminum polyanthum' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Jasminum polyanthum' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Jasminum polyanthum' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Jasminum polyanthum' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Jasminum polyanthum' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Jasminum polyanthum' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'parthenocissus-tricuspidata', 'Parthenocissus tricuspidata', 'Vigne vierge', 'الكرمة العذراء', 'Boston ivy', 'Grimpante caduque couvrant les murs et virant au rouge à l''automne.', 'متسلقة متساقطة الأوراق تغطي الجدران وتتحول للأحمر خريفاً.', 'Deciduous self-clinging vine offering summer shade and autumn color.',
    (SELECT id FROM plant_categories WHERE code = 'CLIMBER'), 'MEDIUM', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '10–15 m',
    -15, 38, ARRAY['ORNAMENTAL','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Parthenocissus tricuspidata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Surveiller près des gouttières et boiseries ; faible besoin en eau.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Parthenocissus tricuspidata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Parthenocissus tricuspidata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Parthenocissus tricuspidata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Parthenocissus tricuspidata' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'pistacia-lentiscus', 'Pistacia lentiscus', 'Pistachier lentisque', 'الضرو (المصطكى)', 'Mastic tree', 'Arbuste méditerranéen persistant très robuste, pilier des haies sobres au Maroc.', 'شجيرة متوسطية دائمة الخضرة شديدة المقاومة للجفاف والملوحة.', 'Evergreen Mediterranean shrub ideal for low-water hedges across Morocco.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, TRUE, '1,5–4 m',
    -6, 44, ARRAY['WATER_SAVING','COASTAL','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Pistacia lentiscus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Presque aucun arrosage une fois établi ; taille facile en haie.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pistacia lentiscus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Pistacia lentiscus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -6, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pistacia lentiscus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia lentiscus' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia lentiscus' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia lentiscus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia lentiscus' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia lentiscus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pistacia lentiscus' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'arbutus-unedo', 'Arbutus unedo', 'Arbousier (Sasnou)', 'قطلب (ساسنو)', 'Strawberry tree', 'Arbuste sauvage des montagnes marocaines donnant fleurs blanches et fruits rouges à l''automne.', 'شجيرة جبلية مغربية تنتج أزهاراً بيضاء وثماراً حمراء خريفاً.', 'Native shrub with white autumn flowers and edible red fruits.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'MEDIUM', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, TRUE, '3–6 m',
    -10, 40, ARRAY['ORNAMENTAL','EDIBLE','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Arbutus unedo'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Préfère un sol neutre à légèrement acide ; arrosage modéré.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Arbutus unedo'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Arbutus unedo'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Arbutus unedo'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Arbutus unedo' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Arbutus unedo' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Arbutus unedo' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Arbutus unedo' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Arbutus unedo' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Arbutus unedo' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Arbutus unedo' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Arbutus unedo' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Arbutus unedo' AND d.code = 'LEAF_SPOT' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Arbutus unedo' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cistus-ladanifer', 'Cistus ladanifer', 'Ciste ladanifère', 'القستوس (اللادان)', 'Gum rockrose', 'Arbuste résineux de la flore nord-africaine à grandes fleurs blanches maculées.', 'شجيرة متوسطية عطرية بأزهار بيضاء كبيرة مقاومة للجفاف.', 'Aromatic native rockrose thriving on dry rocky slopes.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, TRUE, '1–2 m',
    -8, 42, ARRAY['WATER_SAVING','ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Cistus ladanifer'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol obligatoirement drainant ; éviter tout excès d''eau et le calcaire fort.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cistus ladanifer'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cistus ladanifer'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -8, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cistus ladanifer'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cistus ladanifer' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cistus ladanifer' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cistus ladanifer' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cistus ladanifer' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cistus ladanifer' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cistus ladanifer' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cistus ladanifer' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cistus ladanifer' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'callistemon-citrinus', 'Callistemon citrinus', 'Rince-bouteille', 'فرشاة الزجاج', 'Bottlebrush', 'Arbuste persistant spectaculaire aux épis rouge vif attirant abeilles et oiseaux.', 'شجيرة دائمة الخضرة بأزهار حمراء جاذبة للملقحات.', 'Evergreen shrub bearing bright crimson bottlebrush spikes.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '2–4 m',
    -4, 42, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Callistemon citrinus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tailler les épis fanés ; sol non détrempé et pauvre en calcaire actif.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Callistemon citrinus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Callistemon citrinus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Callistemon citrinus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Callistemon citrinus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Callistemon citrinus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Callistemon citrinus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Callistemon citrinus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Callistemon citrinus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Callistemon citrinus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Callistemon citrinus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Callistemon citrinus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Callistemon citrinus' AND d.code = 'IRON_CHLOROSIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Callistemon citrinus' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'tecoma-stans', 'Tecoma stans', 'Tecoma jaune', 'تيكوما صفراء', 'Yellow bells', 'Grand arbuste florifère en clochettes jaune d''or supportant très bien la chaleur estivale.', 'شجيرة غزيرة الأزهار الصفراء شديدة التحمل للحرارة.', 'Heat-loving shrub covered in bright yellow trumpet clusters.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '2–5 m',
    -1, 45, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Tecoma stans'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage espacé en été ; taille de forme au début du printemps.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tecoma stans'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Tecoma stans'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 45,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tecoma stans'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tecoma stans' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tecoma stans' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tecoma stans' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tecoma stans' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tecoma stans' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tecoma stans' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'pittosporum-tobira', 'Pittosporum tobira', 'Pittosporum du Japon', 'بيتسبوروم (التوبيرا)', 'Japanese mock orange', 'Arbuste persistant très résistant au vent salin littoral, fleurs crème parfumées.', 'شجيرة دائمة الخضرة مقاومة لرياح البحر بأزهار عطرية.', 'Wind- and salt-tolerant evergreen hedge shrub with fragrant blooms.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'MEDIUM', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '2–4 m',
    -7, 40, ARRAY['ORNAMENTAL','COASTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Pittosporum tobira'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Supporte très bien la taille régulière en boule ou haie.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pittosporum tobira'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Pittosporum tobira'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -7, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pittosporum tobira'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pittosporum tobira' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pittosporum tobira' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pittosporum tobira' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pittosporum tobira' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pittosporum tobira' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pittosporum tobira' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pittosporum tobira' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pittosporum tobira' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pittosporum tobira' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pittosporum tobira' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pittosporum tobira' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pittosporum tobira' AND d.code = 'SOOTY_MOLD' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pittosporum tobira' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'viburnum-tinus', 'Viburnum tinus', 'Laurier-tin', 'غار التين', 'Laurustinus', 'Arbuste persistant rustique fleurissant blanc-rosé en plein hiver.', 'شجيرة دائمة الخضرة تزهر شتاءً بأزهار بيضاء وردية.', 'Hardy evergreen hedge shrub blooming throughout winter.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'MEDIUM', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '2–4 m',
    -10, 38, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Viburnum tinus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage faible une fois établi ; tailler après floraison.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Viburnum tinus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Viburnum tinus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Viburnum tinus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Viburnum tinus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Viburnum tinus' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Viburnum tinus' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viburnum tinus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viburnum tinus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viburnum tinus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viburnum tinus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viburnum tinus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viburnum tinus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Viburnum tinus' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Viburnum tinus' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'duranta-erecta', 'Duranta erecta', 'Duranta (Vanille)', 'دورانتا', 'Golden dewdrop', 'Arbuste à grappes violettes ou bleues et feuillage lumineux apprécié en haie basse.', 'شجيرة زينة بأزهار بنفسجية جميلة تصلح للأسوار المنخفضة.', 'Ornamental shrub with cascading violet blooms; berries toxic if eaten.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '2–4 m',
    0, 42, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Duranta erecta'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Taille régulière pour garder un port dense ; arrosage suivi en été.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Duranta erecta'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Duranta erecta'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 42,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Duranta erecta'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Duranta erecta' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Duranta erecta' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Duranta erecta' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Duranta erecta' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Duranta erecta' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Duranta erecta' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Duranta erecta' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Duranta erecta' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Duranta erecta' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'abelia-x-grandiflora', 'Abelia × grandiflora', 'Abélia à grandes fleurs', 'أبيليا', 'Glossy abelia', 'Arbuste semi-persistant élégant offrant une floraison blanche rosée très longue.', 'شجيرة أنيقة طويلة الإزهار بأزهار بيضاء وردية.', 'Long-blooming semi-evergreen shrub attractive to pollinators.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'MEDIUM', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '1–2 m',
    -10, 38, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Abelia × grandiflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant, arrosage modéré, taille légère en fin d''hiver.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Abelia × grandiflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Abelia × grandiflora'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Abelia × grandiflora'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Abelia × grandiflora' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Abelia × grandiflora' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Abelia × grandiflora' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Abelia × grandiflora' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Abelia × grandiflora' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Abelia × grandiflora' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Abelia × grandiflora' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Abelia × grandiflora' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'euphorbia-pulcherrima', 'Euphorbia pulcherrima', 'Poinsettia (Étoile de Noël)', 'بنت القنصل', 'Poinsettia', 'Plante à bractées rouges hivernales. Attention : sève/latex irritant pour la peau.', 'نبات بأوراق حمراء شتوية. تنبيه: عصارته مهيجة للجلد.', 'Popular winter color plant. Warning: irritating milky sap.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    TRUE, TRUE, TRUE, FALSE, '0,5–2 m',
    8, 34, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Euphorbia pulcherrima'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Lumière vive sans plein soleil brûlant, arrosage modéré.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Euphorbia pulcherrima'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Euphorbia pulcherrima'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 8, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Euphorbia pulcherrima'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia pulcherrima' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia pulcherrima' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia pulcherrima' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia pulcherrima' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia pulcherrima' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia pulcherrima' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Euphorbia pulcherrima' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Euphorbia pulcherrima' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'euphorbia-tirucalli', 'Euphorbia tirucalli', 'Euphorbe crayon', 'شجرة القلم', 'Pencil cactus', 'Succulente architecturale très sobre. Attention : latex très irritant (yeux/peau).', 'نبتة عصارية شديدة المقاومة للجفاف. تنبيه: عصارتها مهيجة جداً.', 'Architectural low-water succulent. Warning: highly irritating sap.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    TRUE, TRUE, TRUE, FALSE, '1–4 m',
    0, 44, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Euphorbia tirucalli'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Porter des gants lors de toute taille ; sol très drainant.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Euphorbia tirucalli'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Euphorbia tirucalli'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Euphorbia tirucalli'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia tirucalli' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia tirucalli' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia tirucalli' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia tirucalli' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Euphorbia tirucalli' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Euphorbia tirucalli' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'ricinus-communis', 'Ricinus communis', 'Ricin', 'الخروع', 'Castor bean', 'Grande plante ornementale à feuillage palmé. ATTENTION : graines extrêmement toxiques.', 'نبات زينة سريع النمو. تنبيه شديد: بذوره شديدة السمية.', 'Fast ornamental foliage plant. WARNING: seeds are extremely toxic.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '2–4 m',
    -1, 45, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Ricinus communis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Déconseillé dans les jardins fréquentés par des enfants ou animaux.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ricinus communis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Ricinus communis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 45,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ricinus communis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ricinus communis' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ricinus communis' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ricinus communis' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ricinus communis' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ricinus communis' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ricinus communis' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'datura-stramonium', 'Datura stramonium', 'Datura (Stramoine)', 'الداتورة (البركوان)', 'Jimsonweed', 'Fleur en trompette spectaculaire. ATTENTION : plante entière fortement toxique.', 'نبتة بأزهار بوقية. تنبيه شديد: جميع أجزائها شديدة السمية.', 'Trumpet-flowered plant. WARNING: all parts are highly toxic.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, TRUE, FALSE, '0,5–1,5 m',
    0, 42, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Datura stramonium'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'À éviter strictement près des enfants, animaux domestiques et personnes fragiles.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Datura stramonium'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Datura stramonium'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Datura stramonium'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Datura stramonium' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Datura stramonium' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Datura stramonium' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Datura stramonium' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Datura stramonium' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Datura stramonium' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'tetraclinis-articulata', 'Tetraclinis articulata', 'Thuya de Barbarie (Ar''ar)', 'العرعار', 'Barbary thuja', 'Conifère emblématique d''Afrique du Nord et des collines marocaines, extrêmement résistant à la sécheresse.', 'شجرة العرعار المغربية الأصيلة، شديدة المقاومة للجفاف والتربة الصخرية.', 'Iconic North African conifer thriving on dry calcareous hills.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, TRUE, '6–12 m',
    -8, 42, ARRAY['WATER_SAVING','SHADE','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Tetraclinis articulata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage uniquement durant l''installation ; supporte les sols secs et calcaires.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tetraclinis articulata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Tetraclinis articulata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -8, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tetraclinis articulata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tetraclinis articulata' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tetraclinis articulata' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tetraclinis articulata' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tetraclinis articulata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tetraclinis articulata' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'juniperus-phoenicea', 'Juniperus phoenicea', 'Genévrier de Phénicie', 'العرعر الفينيقي', 'Phoenicean juniper', 'Arbre/arbuste littoral et montagnard très adapté aux zones arides et venteuses.', 'شجرة متوسطية مقاومة جداً للرياح والملوحة والجفاف.', 'Drought- and wind-hardy native juniper for coastal and arid regions.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, TRUE, '3–8 m',
    -10, 42, ARRAY['WATER_SAVING','COASTAL','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Juniperus phoenicea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant, presque sans irrigation une fois adulte.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Juniperus phoenicea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Juniperus phoenicea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Juniperus phoenicea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Juniperus phoenicea' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Juniperus phoenicea' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Juniperus phoenicea' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Juniperus phoenicea' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Juniperus phoenicea' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Juniperus phoenicea' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'quercus-suber', 'Quercus suber', 'Chêne-liège', 'البلوط الفليني', 'Cork oak', 'Arbre forestier emblématique du nord et du plateau de la Maâmora, sol non calcaire.', 'شجرة البلوط الفليني الأصيلة لغابة المعمورة والشمال المغربي.', 'Iconic Moroccan native oak of Mamora and northern hills (acidic soil).',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'MEDIUM', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, TRUE, '12–20 m',
    -10, 40, ARRAY['SHADE','WATER_SAVING','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Quercus suber'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Éviter les sols très calcaires ; arrosage profond les premières années.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Quercus suber'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Quercus suber'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Quercus suber'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Quercus suber' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Quercus suber' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Quercus suber' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Quercus suber' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Quercus suber' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Quercus suber' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Quercus suber' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Quercus suber' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Quercus suber' AND d.code = 'IRON_CHLOROSIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'schinus-molle', 'Schinus molle', 'Faux-poivrier (Poivrier de Californie)', 'الفلفل الكاذب', 'Peruvian pepper tree', 'Arbre pleureur au feuillage léger très utilisé pour l''ombrage des places et jardins arides.', 'شجرة ظل أنيقة سريعة النمو ومقاومة للجفاف بالمغرب.', 'Graceful evergreen shade tree widely adapted to dry Moroccan regions.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, TRUE, FALSE, '8–15 m',
    -4, 44, ARRAY['SHADE','WATER_SAVING','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Schinus molle'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Distance suffisante des fondations ; taille de formation jeune.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Schinus molle'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Schinus molle'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Schinus molle'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Schinus molle' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Schinus molle' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Schinus molle' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Schinus molle' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Schinus molle' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Schinus molle' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Schinus molle' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'acacia-dealbata', 'Acacia dealbata', 'Mimosa d''hiver', 'الميموزا', 'Silver wattle', 'Arbre à floraison jaune parfumée spectaculaire en fin d''hiver ; pollen parfois allergisant.', 'شجرة بأزهار صفراء عطرية شتاءً ذات حبوب لقاح قد تسبب الحساسية.', 'Fragrant yellow winter-blooming tree; pollen may trigger allergies.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'MEDIUM', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '6–12 m',
    -5, 38, ARRAY['ORNAMENTAL','POLLINATORS','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Acacia dealbata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Préfère un sol peu calcaire et abrité des vents violents.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Acacia dealbata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Acacia dealbata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -5, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Acacia dealbata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Acacia dealbata' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Acacia dealbata' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Acacia dealbata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Acacia dealbata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Acacia dealbata' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Acacia dealbata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Acacia dealbata' AND d.code = 'IRON_CHLOROSIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Acacia dealbata' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'tamarix-africana', 'Tamarix africana', 'Tamaris d''Afrique', 'الأثل (الطرفاء)', 'African tamarisk', 'Arbre plumeux résistant aux embruns marins, à l''eau saumâtre et aux vents secs.', 'شجرة شديدة التحمل للملوحة ورياح البحر والجفاف.', 'Exceptionally salt- and wind-tolerant tree for coastal and oasis zones.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, TRUE, '3–6 m',
    -8, 45, ARRAY['COASTAL','WATER_SAVING','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Tamarix africana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Idéal en brise-vent en zone littorale ou sol salin.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tamarix africana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Tamarix africana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -8, 45,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tamarix africana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix africana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix africana' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix africana' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix africana' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix africana' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tamarix africana' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'morus-alba', 'Morus alba', 'Mûrier blanc', 'شجرة التوت الأبيض', 'White mulberry', 'Arbre d''ombrage caduc très populaire dans les cours et jardins familiaux marocains.', 'شجرة ظل شائعة جداً في الحدائق المغربية وتنتج ثماراً حلوة.', 'Classic deciduous courtyard shade tree producing sweet berries.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'MEDIUM', 'MEDIUM', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '8–14 m',
    -15, 42, ARRAY['SHADE','EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Morus alba'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Taille en couronne en hiver pour conserver une ombre agréable l''été.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Morus alba'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Morus alba'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 42,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Morus alba'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Morus alba' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Morus alba' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Morus alba' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Morus alba' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Morus alba' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Morus alba' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'albizia-julibrissin', 'Albizia julibrissin', 'Arbre à soie (Albizia)', 'الألبيزيا (شجرة الحرير)', 'Silk tree', 'Arbre au feuillage léger en parasol et fleurs plumeuses roses tout l''été.', 'شجرة ظل خفيف بأزهار وردية ناعمة طوال الصيف.', 'Umbrella-shaped shade tree with feathery pink summer blooms.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '6–10 m',
    -12, 40, ARRAY['SHADE','ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Albizia julibrissin'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant, arrosage modéré ; très beau en terrasse.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Albizia julibrissin'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Albizia julibrissin'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -12, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Albizia julibrissin'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Albizia julibrissin' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Albizia julibrissin' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Albizia julibrissin' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Albizia julibrissin' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Albizia julibrissin' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Albizia julibrissin' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'citrus-aurantium', 'Citrus aurantium', 'Bigaradier (Oranger amer)', 'النارنج (الليمون المر)', 'Bitter orange', 'Arbre emblématique des avenues et patios marocains, fleurs d''oranger intensément parfumées.', 'شجرة النارنج الأيقونية في شوارع ورياضات المغرب برائحة الزهر.', 'Iconic Moroccan street and patio tree prized for orange blossom scent.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '4–8 m',
    -4, 42, ARRAY['ORNAMENTAL','SHADE','POLLINATORS','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Citrus aurantium'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Goutte-à-goutte régulier l''été ; surveiller mineuse des agrumes.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Citrus aurantium'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Citrus aurantium'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 42,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Citrus aurantium'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Citrus aurantium' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Citrus aurantium' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Citrus aurantium' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Citrus aurantium' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Citrus aurantium' AND d.code = 'CITRUS_LEAFMINER' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Citrus aurantium' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Citrus aurantium' AND d.code = 'SOOTY_MOLD' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'delonix-regia', 'Delonix regia', 'Flamboyant', 'البوانسيانا (شجرة اللهب)', 'Royal poinciana', 'Arbre spectaculaire à floraison rouge flamboyant dans les zones chaudes sans gel.', 'شجرة مذهلة بأزهار حمراء نارية ملائمة للمناطق الدافئة.', 'Showy crimson-flowering shade tree for frost-free southern Morocco.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'LOW', 'MEDIUM', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '8–12 m',
    2, 45, ARRAY['SHADE','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Delonix regia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'À réserver aux régions littorales douces ou chaudes sans gelée.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Delonix regia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Delonix regia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 45,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Delonix regia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Delonix regia' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Delonix regia' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Delonix regia' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Delonix regia' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Delonix regia' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Delonix regia' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Delonix regia' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Delonix regia' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Delonix regia' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'salix-babylonica', 'Salix babylonica', 'Saule pleureur', 'الصفصاف الباكي', 'Weeping willow', 'Arbre caduc à installer près d''un bassin ou zone fraîche ; racines puissantes.', 'شجرة متساقطة تزرع قرب المياه والمناطق الرطبة.', 'Graceful weeping tree for damp areas away from underground pipes.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '10–15 m',
    -15, 38, ARRAY['SHADE','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Salix babylonica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tenir éloigné des canalisations et fosses septiques.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Salix babylonica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Salix babylonica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 38,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Salix babylonica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Salix babylonica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Salix babylonica' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Salix babylonica' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salix babylonica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salix babylonica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salix babylonica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salix babylonica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salix babylonica' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Salix babylonica' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Salix babylonica' AND d.code = 'LEAF_SPOT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'persea-americana', 'Persea americana', 'Avocatier', 'الأفوكادو', 'Avocado', 'Arbre fruitier subtropical exigeant un excellent drainage et une eau peu salée.', 'شجرة مثمرة تحتاج تربة جيدة الصرف ومياهاً قليلة الملوحة.', 'Subtropical fruit tree requiring sharp drainage and low-salinity water.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, TRUE, FALSE, '6–12 m',
    0, 38, ARRAY['EDIBLE','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Persea americana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Paillage épais recommandé ; toxique pour chiens/chats (feuilles/noyau).', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Persea americana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Persea americana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 38,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Persea americana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Persea americana' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Persea americana' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Persea americana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Persea americana' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Persea americana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Persea americana' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Persea americana' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Persea americana' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Persea americana' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'eriobotrya-japonica', 'Eriobotrya japonica', 'Néflier du Japon (M''zah)', 'المزاح (البشملة)', 'Loquat', 'Arbre fruitier persistant donnant ses fruits sucrés dès le printemps au Maroc.', 'شجرة مثمرة دائمة الخضرة تعطي ثمارها اللذيذة في الربيع.', 'Evergreen fruit tree yielding sweet spring loquats across Morocco.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '4–8 m',
    -6, 40, ARRAY['EDIBLE','SHADE','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Eriobotrya japonica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Supporte bien le calcaire modéré ; arroser pendant le grossissement des fruits.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Eriobotrya japonica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Eriobotrya japonica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -6, 40,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Eriobotrya japonica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Eriobotrya japonica' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Eriobotrya japonica' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Eriobotrya japonica' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Eriobotrya japonica' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Eriobotrya japonica' AND d.code = 'ANTHRACNOSE' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'prunus-armeniaca', 'Prunus armeniaca', 'Abricotier', 'المشمش', 'Apricot', 'Arbre fruitier appréciant les hivers marqués et étés secs et ensoleillés.', 'شجرة مثمرة تلائم المناطق ذات الشتاء البارد والصيف المشمس.', 'Fruit tree suited to continental and inland Moroccan climates.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'LOW', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '4–7 m',
    -15, 42, ARRAY['EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Prunus armeniaca'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Taille douce après récolte ; surveiller les gelées tardives.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Prunus armeniaca'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Prunus armeniaca'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 42,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Prunus armeniaca'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Prunus armeniaca' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Prunus armeniaca' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Prunus armeniaca' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus armeniaca' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus armeniaca' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus armeniaca' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus armeniaca' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus armeniaca' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Prunus armeniaca' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Prunus armeniaca' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'psidium-guajava', 'Psidium guajava', 'Goyavier', 'الجوافة', 'Guava', 'Arbuste fruitier généreux des régions douces à chaudes du Maroc.', 'شجرة مثمرة استوائية خفيفة مناسبة للسواحل الدافئة.', 'Tropical fruit shrub thriving in mild frost-free Moroccan gardens.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '3–6 m',
    0, 42, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Psidium guajava'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier en saison chaude ; taille légère annuelle.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Psidium guajava'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Psidium guajava'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 42,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Psidium guajava'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Psidium guajava' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Psidium guajava' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Psidium guajava' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Psidium guajava' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Psidium guajava' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Psidium guajava' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Psidium guajava' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Psidium guajava' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cydonia-oblonga', 'Cydonia oblonga', 'Cognassier', 'السفرجل', 'Quince', 'Fruitier rustique aux belles fleurs rose pâle et fruits parfumés d''automne.', 'شجرة مثمرة تقليدية ذات أزهار وردية وثمار عطرية خريفاً.', 'Hardy traditional fruit tree producing fragrant autumn quinces.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '3–5 m',
    -18, 38, ARRAY['EDIBLE','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Cydonia oblonga'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tolère les sols un peu lourds ; arrosage régulier en été.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cydonia oblonga'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cydonia oblonga'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -18, 38,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cydonia oblonga'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cydonia oblonga' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cydonia oblonga' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cydonia oblonga' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cydonia oblonga' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cydonia oblonga' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cydonia oblonga' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cydonia oblonga' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cydonia oblonga' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cydonia oblonga' AND d.code = 'APPLE_SCAB' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'diospyros-kaki', 'Diospyros kaki', 'Plaqueminier (Kaki)', 'الكاكي', 'Persimmon', 'Arbre fruitier offrant un superbe feuillage automnal et des fruits orange lumineux.', 'شجرة مثمرة بأوراق خريفية جذابة وثمار برتقالية حلوة.', 'Ornamental fruit tree with vivid autumn foliage and orange fruits.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '5–9 m',
    -12, 38, ARRAY['EDIBLE','ORNAMENTAL','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Diospyros kaki'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier durant l''été pour éviter la chute prématurée des fruits.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Diospyros kaki'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Diospyros kaki'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -12, 38,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Diospyros kaki'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Diospyros kaki' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Diospyros kaki' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Diospyros kaki' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Diospyros kaki' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Diospyros kaki' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Diospyros kaki' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Diospyros kaki' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Diospyros kaki' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'prunus-domestica', 'Prunus domestica', 'Prunier', 'البرقوق', 'Plum', 'Fruitier adaptable offrant floraison printanière abondante et fruits d''été.', 'شجرة مثمرة بأزهار ربيعية غزيرة وثمار صيفية.', 'Adaptable orchard tree suited to northern and Atlas foothill zones.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '4–7 m',
    -18, 38, ARRAY['EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Prunus domestica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage modéré, taille d''éclaircie en hiver.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Prunus domestica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Prunus domestica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -18, 38,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Prunus domestica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Prunus domestica' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Prunus domestica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Prunus domestica' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus domestica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus domestica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus domestica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus domestica' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Prunus domestica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Prunus domestica' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Prunus domestica' AND d.code = 'PEACH_LEAF_CURL' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'rubus-idaeus', 'Rubus idaeus', 'Framboisier', 'التوت البري (فرامبواز)', 'Raspberry', 'Petit fruitier vigoureux à cultiver en sol frais, paillé et abrité du plein soleil brûlant.', 'نبات ثمار صغيرة يفضل التربة الرطبة والمغطاة والظل الجزئي.', 'Berry shrub preferring cool mulched soil and morning sun.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '1,5–2 m',
    -20, 34, ARRAY['EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Rubus idaeus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Goutte-à-goutte indispensable en été ; palisser les cannes.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Rubus idaeus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Rubus idaeus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -20, 35,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Rubus idaeus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Rubus idaeus' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Rubus idaeus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rubus idaeus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rubus idaeus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rubus idaeus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rubus idaeus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Rubus idaeus' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Rubus idaeus' AND d.code = 'BOTRYTIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'pistacia-vera', 'Pistacia vera', 'Pistachier vrai', 'الفستق', 'Pistachio', 'Arbre rustique adapté aux zones semi-arides continentales avec hivers froids et étés chauds.', 'شجرة الفستق الملائمة للمناخ شبه الجاف ذي الشتاء البارد.', 'Dryland nut tree requiring winter chill and hot dry summers.',
    (SELECT id FROM plant_categories WHERE code = 'FRUIT'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '5–9 m',
    -10, 44, ARRAY['EDIBLE','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Pistacia vera'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Prévoir un pied mâle et des pieds femelles pour la pollinisation.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pistacia vera'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Pistacia vera'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pistacia vera'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia vera' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia vera' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pistacia vera' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia vera' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia vera' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia vera' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia vera' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pistacia vera' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pistacia vera' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'agapanthus-africanus', 'Agapanthus africanus', 'Agapanthe bleue', 'الأغابانتوس', 'African lily', 'Vivace élégante aux ombelles bleues ou blanches très résistante en bord de mer.', 'نبتة معمرة بأزهار زرقاء كروية مقاومة للملوحة والجفاف.', 'Architectural blue-blooming perennial tough near the coast.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, TRUE, FALSE, '0,6–1 m',
    -3, 40, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Agapanthus africanus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant ; sève légèrement irritante lors de la division.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Agapanthus africanus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Agapanthus africanus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -3, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Agapanthus africanus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Agapanthus africanus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Agapanthus africanus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Agapanthus africanus' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Agapanthus africanus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Agapanthus africanus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Agapanthus africanus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Agapanthus africanus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Agapanthus africanus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Agapanthus africanus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Agapanthus africanus' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'strelitzia-reginae', 'Strelitzia reginae', 'Oiseau de paradis', 'عصفور الجنة', 'Bird of paradise', 'Vivace sculpturale aux fleurs orange et bleu emblématiques des jardins modernes.', 'نبتة استوائية أنيقة بأزهار برتقالية وزرقاء لافتة.', 'Sculptural perennial producing iconic orange-and-blue blooms.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'MEDIUM', 'MEDIUM', 'HIGH', 'MEDIUM',
    TRUE, TRUE, TRUE, FALSE, '1–1,8 m',
    0, 40, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Strelitzia reginae'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier en été puis modéré en hiver ; très beau en pot ou massif.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Strelitzia reginae'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Strelitzia reginae'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 40,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Strelitzia reginae'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Strelitzia reginae' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Strelitzia reginae' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Strelitzia reginae' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Strelitzia reginae' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Strelitzia reginae' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Strelitzia reginae' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Strelitzia reginae' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Strelitzia reginae' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Strelitzia reginae' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Strelitzia reginae' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Strelitzia reginae' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'osteospermum-ecklonis', 'Osteospermum ecklonis', 'Marguerite du Cap', 'أقحوان الرأس', 'African daisy', 'Fleur vivace violette, rose ou blanche offrant une longue floraison très sobre en eau.', 'زهرة معمرة بألوان بنفسجية وبيضاء قليلة الاستهلاك للماء.', 'Sun-loving low-water perennial daisy in purple and white shades.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,3–0,6 m',
    -2, 38, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Osteospermum ecklonis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Supprimer les fleurs fanées pour prolonger la floraison.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Osteospermum ecklonis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Osteospermum ecklonis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Osteospermum ecklonis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Osteospermum ecklonis' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Osteospermum ecklonis' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Osteospermum ecklonis' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Osteospermum ecklonis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Osteospermum ecklonis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Osteospermum ecklonis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Osteospermum ecklonis' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Osteospermum ecklonis' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Osteospermum ecklonis' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Osteospermum ecklonis' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Osteospermum ecklonis' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'verbena-bonariensis', 'Verbena bonariensis', 'Verveine de Buenos Aires', 'فيربينا طويلة', 'Purpletop vervain', 'Fleur aérienne violette très prisée des jardins contemporains et pollinisateurs.', 'زهرة بنفسجية رشيقة محببة للحدائق الحديثة والنحل.', 'Airy violet-topped perennial that draws butterflies and bees.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1–1,5 m',
    -8, 40, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Verbena bonariensis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Très peu exigeante ; se ressème naturellement.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Verbena bonariensis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Verbena bonariensis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -8, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Verbena bonariensis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Verbena bonariensis' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Verbena bonariensis' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Verbena bonariensis' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Verbena bonariensis' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Verbena bonariensis' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'gaura-lindheimeri', 'Gaura lindheimeri', 'Gaura blanc/rose', 'الغاورا', 'Whirling butterflies', 'Vivace vaporeuse résistant parfaitement à la chaleur sèche et au vent.', 'نبتة معمرة رقيقة شديدة المقاومة للحرارة والرياح.', 'Wispy long-blooming perennial built for hot dry beds.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '0,6–1 m',
    -10, 42, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Gaura lindheimeri'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Rabattre en fin d''hiver pour relancer la touffe.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Gaura lindheimeri'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Gaura lindheimeri'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Gaura lindheimeri'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Gaura lindheimeri' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Gaura lindheimeri' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Gaura lindheimeri' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Gaura lindheimeri' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Gaura lindheimeri' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Gaura lindheimeri' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'pelargonium-peltatum', 'Pelargonium peltatum', 'Géranium lierre', 'إبرة الراعي المتدلي', 'Ivy-leaf geranium', 'Incontournable des balcons et jardinières marocaines, port retombant très fleuri.', 'مثالي للشرفات والأصص المعلقة بأزهاره الغزيرة.', 'Classic trailing balcony geranium thriving in sunny pots.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '0,3–0,8 m (retombant)',
    0, 40, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Pelargonium peltatum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Laisser sécher légèrement le terreau entre deux arrosages.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pelargonium peltatum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Pelargonium peltatum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pelargonium peltatum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pelargonium peltatum' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pelargonium peltatum' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pelargonium peltatum' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pelargonium peltatum' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pelargonium peltatum' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pelargonium peltatum' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pelargonium peltatum' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pelargonium peltatum' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pelargonium peltatum' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pelargonium peltatum' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pelargonium peltatum' AND d.code = 'BOTRYTIS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'canna-indica', 'Canna indica', 'Canna (Balisier)', 'الكانا (الموز الهندي)', 'Indian shot', 'Vivace tropicale généreuse à grandes feuilles et fleurs rouges, orange ou jaunes.', 'نبتة استوائية بأوراق عريضة وأزهار حمراء وصفراء زاهية.', 'Bold tropical perennial for rich, moist sunny beds.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '1–2 m',
    -2, 42, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Canna indica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage abondant en été ; idéal en bord de bassin.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Canna indica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Canna indica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 42,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Canna indica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Canna indica' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Canna indica' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Canna indica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna indica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna indica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna indica' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna indica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna indica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna indica' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Canna indica' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Canna indica' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cosmos-bipinnatus', 'Cosmos bipinnatus', 'Cosmos', 'الكوزموس', 'Garden cosmos', 'Annuelle facile à floraison légère rose, blanche ou magenta tout l''été.', 'زهرة حولية سهلة العناية بألوان وردية وبيضاء.', 'Effortless annual producing airy pink and white blooms.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,6–1,2 m',
    2, 40, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Cosmos bipinnatus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Éviter l''excès d''engrais azoté pour favoriser les fleurs.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cosmos bipinnatus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cosmos bipinnatus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cosmos bipinnatus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cosmos bipinnatus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cosmos bipinnatus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cosmos bipinnatus' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cosmos bipinnatus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cosmos bipinnatus' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cosmos bipinnatus' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'tropaeolum-majus', 'Tropaeolum majus', 'Capucine', 'أبو خنجر (الكابوسين)', 'Nasturtium', 'Plante compagne du potager attirant les pucerons loin des légumes.', 'نبتة صديقة للخضر تساعد على حماية الحديقة من الحشرات.', 'Trailing edible companion flower ideal for borders and veggie beds.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,3–1 m',
    2, 34, ARRAY['ORNAMENTAL','POLLINATORS','EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Tropaeolum majus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Fleurs et feuilles comestibles (goût poivré) ; sol pauvre.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tropaeolum majus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Tropaeolum majus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tropaeolum majus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tropaeolum majus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tropaeolum majus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tropaeolum majus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tropaeolum majus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tropaeolum majus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tropaeolum majus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tropaeolum majus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tropaeolum majus' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tropaeolum majus' AND d.code = 'BLACK_SPOT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'viola-x-wittrockiana', 'Viola × wittrockiana', 'Pensée de jardin', 'البنفسج (الثالوث)', 'Garden pansy', 'Fleur de saison fraîche (automne à printemps) très colorée pour bordures et pots.', 'زهرة شتوية وربيعية غنية بالألوان للأحواض والأصص.', 'Cool-season bedding flower ideal for autumn through spring in Morocco.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,15–0,25 m',
    -8, 24, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Viola × wittrockiana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arroser régulièrement sans mouiller les fleurs ; sensible aux fortes chaleurs.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Viola × wittrockiana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Viola × wittrockiana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -8, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Viola × wittrockiana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Viola × wittrockiana' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Viola × wittrockiana' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Viola × wittrockiana' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Viola × wittrockiana' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Viola × wittrockiana' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Viola × wittrockiana' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'catharanthus-roseus', 'Catharanthus roseus', 'Pervenche de Madagascar', 'الونكا (المدغشقرية)', 'Madagascar periwinkle', 'Floraison continue tout l''été même sous forte chaleur ; toxique en cas d''ingestion.', 'تزهر طوال الصيف حتى في الحرارة المرتفعة؛ سامة عند البلع.', 'Heat-proof summer flower blooming nonstop in sunny beds (toxic if eaten).',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, TRUE, FALSE, '0,3–0,6 m',
    8, 45, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Catharanthus roseus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage modéré au pied ; excellent drainage impératif.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Catharanthus roseus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Catharanthus roseus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 45,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Catharanthus roseus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Catharanthus roseus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Catharanthus roseus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Catharanthus roseus' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Catharanthus roseus' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'portulaca-grandiflora', 'Portulaca grandiflora', 'Pourpier à grandes fleurs', 'الرجلة المزهرة', 'Moss rose', 'Couvre-sol fleuri succulent ultra-sobre en eau pour plein soleil brûlant.', 'نبتة عصارية مزهرة شديدة التحمل للشمس والجفاف.', 'Succulent flowering groundcover thriving in blistering sun.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,1–0,2 m',
    2, 46, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Portulaca grandiflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Laisser sécher complètement entre deux arrosages.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Portulaca grandiflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Portulaca grandiflora'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 46,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Portulaca grandiflora'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Portulaca grandiflora' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Portulaca grandiflora' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Portulaca grandiflora' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulaca grandiflora' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Portulaca grandiflora' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'aptenia-cordifolia', 'Aptenia cordifolia', 'Apténia (Glaciale à feuilles en cœur)', 'الأبتينيا', 'Baby sun rose', 'Couvre-sol persistant vert vif à petites fleurs magenta, excellente alternative au gazon.', 'نبات مغطٍ للتربة شديد المقاومة للجفاف وبديل اقتصادي للعشب.', 'Lush succulent groundcover ideal for dry lawns and coastal slopes.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,1–0,2 m',
    -2, 44, ARRAY['WATER_SAVING','COASTAL','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Aptenia cordifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Supporte très bien les embruns et la sécheresse estivale.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Aptenia cordifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Aptenia cordifolia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Aptenia cordifolia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Aptenia cordifolia' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Aptenia cordifolia' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Aptenia cordifolia' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Aptenia cordifolia' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Aptenia cordifolia' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'phyla-nodiflora', 'Phyla nodiflora', 'Lippia (Verveine nodiflore)', 'الليبيا الزاحفة', 'Frogfruit groundcover', 'Alternative écologique au gazon classique : supporte le piétinement et réduit fortement l''eau.', 'بديل بيئي ممتاز للعشب التقليدي يوفر الكثير من مياه السقي.', 'Eco-friendly lawn alternative tolerating heat, salt, and foot traffic.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,05–0,1 m',
    -5, 44, ARRAY['WATER_SAVING','POLLINATORS','COASTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Phyla nodiflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tonte rare ou absente ; petites fleurs mellifères appréciées des abeilles.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Phyla nodiflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Phyla nodiflora'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -5, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Phyla nodiflora'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Phyla nodiflora' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Phyla nodiflora' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Phyla nodiflora' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Phyla nodiflora' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Phyla nodiflora' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Phyla nodiflora' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'dichondra-repens', 'Dichondra repens', 'Dichondra rampant', 'ديكوندرا', 'Kidney weed lawn', 'Couvre-sol velouté sans tonte idéal en zones ombragées et patios.', 'غطاء أرضي ناعم بدون قص مثالي للظل الجزئي والفناءات.', 'Velvety no-mow groundcover suited to shaded patios and pathways.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,05 m',
    -2, 36, ARRAY['ORNAMENTAL','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Dichondra repens'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier en été ; peu adapté au piétinement intensif.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dichondra repens'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Dichondra repens'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 36,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dichondra repens'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dichondra repens' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dichondra repens' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dichondra repens' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dichondra repens' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dichondra repens' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dichondra repens' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dichondra repens' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dichondra repens' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dichondra repens' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'thymus-serpyllum', 'Thymus serpyllum', 'Thym serpolet', 'الزعتر البري الزاحف', 'Creeping thyme', 'Tapis aromatique persistant entre dalles et rocailles ensoleillées.', 'غطاء أرضي عطري رائع بين بلاطات الممرات والحدائق الصخرية.', 'Fragrant drought-tolerant creeping herb for stepping-stone paths.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,05–0,1 m',
    -15, 40, ARRAY['WATER_SAVING','POLLINATORS','AROMATIC']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Thymus serpyllum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol obligatoirement drainant ; très faible arrosage.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Thymus serpyllum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Thymus serpyllum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Thymus serpyllum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymus serpyllum' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymus serpyllum' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymus serpyllum' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus serpyllum' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus serpyllum' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus serpyllum' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus serpyllum' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus serpyllum' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus serpyllum' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Thymus serpyllum' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'festuca-arundinacea', 'Festuca arundinacea', 'Fétuque élevée (Gazon méditerranéen)', 'الفستوكة العالية (عشب)', 'Tall fescue lawn', 'Graminée à gazon robuste mais au pollen potentiellement allergisant en floraison si non tondue.', 'عشب حدائق متين، قد يسبب لقاحه حساسية إن تُرك يزهر بدون قص.', 'Durable lawn grass; keep mowed to limit allergenic pollen.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '0,06–0,12 m (tondu)',
    -15, 38, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Festuca arundinacea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tonte haute (6–7 cm) en été pour limiter l''évaporation ; arrosage matinal.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Festuca arundinacea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Festuca arundinacea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 38,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Festuca arundinacea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Festuca arundinacea' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Festuca arundinacea' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Festuca arundinacea' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Festuca arundinacea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Festuca arundinacea' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Festuca arundinacea' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Festuca arundinacea' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Festuca arundinacea' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Festuca arundinacea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Festuca arundinacea' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Festuca arundinacea' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'portulacaria-afra', 'Portulacaria afra', 'Arbre de jade miniature (Éléphant bush)', 'شجرة الفيل العصارية', 'Elephant bush', 'Succulente non toxique et ultra-sobre pouvant être taillée en haie basse ou bonsaï.', 'عصارية غير سامة ومقاومة جداً للجفاف ومناسبة للحدائق والأصص.', 'Pet-safe drought-tolerant succulent ideal for pots and dry beds.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    TRUE, TRUE, FALSE, FALSE, '0,5–2 m',
    0, 44, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Portulacaria afra'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arroser rarement en hiver ; excellent drainage obligatoire.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Portulacaria afra'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Portulacaria afra'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Portulacaria afra'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Portulacaria afra' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Portulacaria afra' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Portulacaria afra' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Portulacaria afra' AND r.code = 'DOD' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Portulacaria afra' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Portulacaria afra' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'yucca-elephantipes', 'Yucca elephantipes', 'Yucca pied d''éléphant', 'اليوكا', 'Spineless yucca', 'Silhouettes graphiques persistantes résistantes à la sécheresse et aux embruns.', 'نبتة هندسية دائمة الخضرة مقاومة للجفاف والملوحة.', 'Architectural evergreen yucca thriving in dry coastal or inland sites.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    TRUE, TRUE, TRUE, FALSE, '2–5 m',
    -2, 44, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Yucca elephantipes'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant, arrosage modéré l''été ; attention aux pointes de feuilles.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Yucca elephantipes'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Yucca elephantipes'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Yucca elephantipes'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Yucca elephantipes' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Yucca elephantipes' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Yucca elephantipes' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Yucca elephantipes' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Yucca elephantipes' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Yucca elephantipes' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Yucca elephantipes' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'carpobrotus-edulis', 'Carpobrotus edulis', 'Griffe de sorcière', 'أصابع الساحرة', 'Ice plant', 'Succulente rampante couvrant talus secs et sables côtiers. À contenir car très vigoureuse.', 'عصارية زاحفة تتحمل رذاذ البحر والجفاف على السواحل.', 'Salt-proof coastal trailing succulent (control spread near wild zones).',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,15–0,3 m',
    -2, 44, ARRAY['WATER_SAVING','COASTAL','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Carpobrotus edulis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Ne pas arroser en hiver ; surveiller l''expansion en zone naturelle.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Carpobrotus edulis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Carpobrotus edulis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Carpobrotus edulis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Carpobrotus edulis' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Carpobrotus edulis' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Carpobrotus edulis' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Carpobrotus edulis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Carpobrotus edulis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Carpobrotus edulis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Carpobrotus edulis' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Carpobrotus edulis' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Carpobrotus edulis' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Carpobrotus edulis' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'kalanchoe-blossfeldiana', 'Kalanchoe blossfeldiana', 'Kalanchoé fleuri', 'كالانشو', 'Flaming Katy', 'Petite succulente d''intérieur et balcon aux bouquets rouges, roses ou jaunes.', 'عصارية مزهرة سهلة العناية للداخل والشرفات.', 'Easy blooming succulent for bright interiors and terraces.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'LOW',
    TRUE, TRUE, TRUE, FALSE, '0,2–0,4 m',
    5, 36, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Kalanchoe blossfeldiana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Toxique pour animaux domestiques en cas d''ingestion.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Kalanchoe blossfeldiana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Kalanchoe blossfeldiana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 36,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Kalanchoe blossfeldiana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Kalanchoe blossfeldiana' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'sedum-mexicanum', 'Sedum mexicanum', 'Sédum doré (Orpin)', 'السيدوم الذهبي', 'Mexican stonecrop', 'Couvre-sol succulente lumineux vert-doré idéal en rocailles et toitures végétalisées.', 'نبتة عصارية مغطية للتربة بلون ذهبي مشرق.', 'Golden drought-tolerant stonecrop for dry borders and pots.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '0,1–0,2 m',
    -4, 42, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Sedum mexicanum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Très peu d''eau ; parfait en plein soleil.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Sedum mexicanum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Sedum mexicanum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Sedum mexicanum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Sedum mexicanum' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Sedum mexicanum' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Sedum mexicanum' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Sedum mexicanum' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Sedum mexicanum' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'dasylirion-wheeleri', 'Dasylirion wheeleri', 'Dasylirion bleu', 'داسيليريون أزرق', 'Desert spoon', 'Succulente architecturale bleu-argenté idéale pour jardins secs contemporains.', 'نبتة صحراوية فضية زرقاء مثالية للحدائق العصرية الجافة.', 'Sculptural blue-gray desert plant for xeriscaped gardens.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1–1,8 m',
    -10, 46, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Dasylirion wheeleri'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol minéral hyper drainant ; attention aux marges dentées.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dasylirion wheeleri'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Dasylirion wheeleri'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 46,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dasylirion wheeleri'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dasylirion wheeleri' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dasylirion wheeleri' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dasylirion wheeleri' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dasylirion wheeleri' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dasylirion wheeleri' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'haworthiopsis-attenuata', 'Haworthiopsis attenuata', 'Haworthia zébrée', 'هاوورثيا مخططة', 'Zebra haworthia', 'Petite succulente graphique non toxique parfaite pour rebords de fenêtre intérieurs.', 'عصارية صغيرة آمنة ومناسبة للزراعة داخل المنزل.', 'Pet-safe compact striped succulent ideal for bright windowsills.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'LOW',
    TRUE, FALSE, FALSE, FALSE, '0,1–0,2 m',
    8, 34, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Haworthiopsis attenuata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arroser très légèrement quand le terreau est complètement sec.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Haworthiopsis attenuata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Haworthiopsis attenuata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 8, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Haworthiopsis attenuata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Haworthiopsis attenuata' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Haworthiopsis attenuata' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Haworthiopsis attenuata' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Haworthiopsis attenuata' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Haworthiopsis attenuata' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'origanum-vulgare', 'Origanum vulgare', 'Origan (Zaâtar)', 'الزعتر البري (أوريغانو)', 'Oregano', 'Aromatique méditerranéenne vivace très mellifère et économe en eau.', 'نبتة عطرية متوسطية معمرة قليلة الاستهلاك للماء وجاذبة للنحل.', 'Hardy Mediterranean culinary herb that attracts pollinators.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,3–0,6 m',
    -15, 40, ARRAY['AROMATIC','EDIBLE','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Origanum vulgare'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Récolter avant floraison complète pour un arôme intense.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Origanum vulgare'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Origanum vulgare'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Origanum vulgare'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum vulgare' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum vulgare' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum vulgare' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum vulgare' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum vulgare' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Origanum vulgare' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Origanum vulgare' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'thymbra-capitata', 'Thymbra capitata', 'Thym en tête', 'زعتر الرؤوس', 'Conehead thyme', 'Thym sauvage méditerranéen au parfum prononcé et fleurs mauves estivales.', 'زعتر بري متوسطي قوي الرائحة يزهر باللون البنفسجي.', 'Wild Mediterranean thyme with purple summer flowers.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, TRUE, '0,2–0,5 m',
    -6, 42, ARRAY['AROMATIC','POLLINATORS','WATER_SAVING','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Thymbra capitata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant caillouteux ; aucun engrais riche nécessaire.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Thymbra capitata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Thymbra capitata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -6, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Thymbra capitata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymbra capitata' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymbra capitata' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymbra capitata' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymbra capitata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymbra capitata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymbra capitata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymbra capitata' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymbra capitata' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymbra capitata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Thymbra capitata' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'melissa-officinalis', 'Melissa officinalis', 'Mélisse citronnelle', 'المليسة (الترنجان)', 'Lemon balm', 'Vivace aromatique au parfum doux de citron appréciée en infusion.', 'نبتة عطرية برائحة الليمون المنعشة محبوبة للشاي العشبي.', 'Citrus-scented perennial herb thriving in partial shade.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,4–0,7 m',
    -15, 34, ARRAY['AROMATIC','EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Melissa officinalis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Rabattre après floraison pour garder un feuillage frais et tendre.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Melissa officinalis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Melissa officinalis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Melissa officinalis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Melissa officinalis' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Melissa officinalis' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Melissa officinalis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Melissa officinalis' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Melissa officinalis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Melissa officinalis' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Melissa officinalis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Melissa officinalis' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'origanum-majorana', 'Origanum majorana', 'Marjolaine (Mardedouch)', 'مرددوش (البردقوش)', 'Sweet marjoram', 'Herbe traditionnelle très présente dans les jardins et terrasses marocains.', 'نبتة عطرية تقليدية أساسية في الحدائق والشرفات المغربية.', 'Traditional sweet culinary herb widely grown in Moroccan gardens.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'LOW', 'LOW', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,3–0,5 m',
    -3, 38, ARRAY['AROMATIC','EDIBLE','POLLINATORS','TRADITIONAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Origanum majorana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage modéré, pincer les extrémités pour densifier.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Origanum majorana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Origanum majorana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -3, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Origanum majorana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum majorana' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum majorana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Origanum majorana' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Origanum majorana' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Origanum majorana' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'allium-schoenoprasum', 'Allium schoenoprasum', 'Ciboulette', 'الثوم المعمر', 'Chives', 'Aromatique facile en pot ou bordure ; attention : toxique pour chiens et chats.', 'نبتة عطرية سهلة في الأصص؛ سامة للقطط والكلاب عند البلع.', 'Easy kitchen herb with purple blooms (toxic to cats and dogs).',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    FALSE, TRUE, TRUE, FALSE, '0,2–0,4 m',
    -20, 34, ARRAY['AROMATIC','EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Allium schoenoprasum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Couper aux ciseaux selon besoin ; arroser régulièrement.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Allium schoenoprasum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Allium schoenoprasum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -20, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Allium schoenoprasum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Allium schoenoprasum' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Allium schoenoprasum' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Allium schoenoprasum' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium schoenoprasum' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium schoenoprasum' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium schoenoprasum' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium schoenoprasum' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium schoenoprasum' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium schoenoprasum' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Allium schoenoprasum' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Allium schoenoprasum' AND d.code = 'THRIPS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'anethum-graveolens', 'Anethum graveolens', 'Aneth', 'الشبت', 'Dill', 'Plante aromatique annuelle attirant les insectes auxiliaires (coccinelles).', 'نبتة عطرية حولية تجذب الحشرات النافعة للحديقة.', 'Annual culinary herb supporting beneficial garden insects.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,5–1 m',
    0, 36, ARRAY['AROMATIC','EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Anethum graveolens'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Semis direct en plein soleil ; sol léger et drainant.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Anethum graveolens'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Anethum graveolens'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 36,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Anethum graveolens'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Anethum graveolens' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Anethum graveolens' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anethum graveolens' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Anethum graveolens' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Anethum graveolens' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'foeniculum-vulgare', 'Foeniculum vulgare', 'Fenouil aromatique (Besbas)', 'البسباس (الشمر)', 'Fennel', 'Vivace vigoureuse au feuillage plumeux et fleurs jaunes très visitées par les auxiliaires.', 'نبتة عطرية قوية تجذب الملقحات وتتحمل الجفاف.', 'Feathery perennial herb thriving across Morocco''s sunny climates.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1–1,8 m',
    -10, 42, ARRAY['AROMATIC','EDIBLE','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Foeniculum vulgare'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Éviter la proximité immédiate de la coriandre ; peu exigeante en eau.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Foeniculum vulgare'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Foeniculum vulgare'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Foeniculum vulgare'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Foeniculum vulgare' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Foeniculum vulgare' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Foeniculum vulgare' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Foeniculum vulgare' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Foeniculum vulgare' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'satureja-montana', 'Satureja montana', 'Sarriette des montagnes', 'الزعتر الجبلي (السارييت)', 'Winter savory', 'Sous-arbrisseau aromatique résistant au gel et à la sécheresse des hauteurs.', 'شجيرة عطرية مقاومة للبرد والجفاف في المرتفعات.', 'Hardy perennial culinary herb suited to cooler foothill gardens.',
    (SELECT id FROM plant_categories WHERE code = 'AROMATIC'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,2–0,4 m',
    -15, 38, ARRAY['AROMATIC','EDIBLE','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Satureja montana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol calcaire et caillouteux idéal ; taille légère au printemps.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Satureja montana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Satureja montana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Satureja montana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Satureja montana' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Satureja montana' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Satureja montana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Satureja montana' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Satureja montana' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Satureja montana' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Satureja montana' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Satureja montana' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cucurbita-pepo', 'Cucurbita pepo', 'Courgette', 'القرع الأخضر (الكوسة)', 'Zucchini', 'Légume productif du potager marocain à arroser au pied pour limiter l''oïdium.', 'خضار صيفي غزير الإنتاج يُسقى عند القاعدة لتفادي البياض الدقيقي.', 'Productive warm-season squash; water at the base to prevent mildew.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,6–1 m',
    10, 38, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Cucurbita pepo'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Paillage épais et goutte-à-goutte recommandés.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cucurbita pepo'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cucurbita pepo'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 38,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cucurbita pepo'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cucurbita pepo' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cucurbita pepo' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucurbita pepo' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cucurbita pepo' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cucurbita pepo' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cucurbita pepo' AND d.code = 'DOWNY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'solanum-melongena', 'Solanum melongena', 'Aubergine', 'الباذنجان', 'Eggplant', 'Légume-fruit amateur de chaleur estivale et sol riche bien réchauffé.', 'خضار محب للحرارة والتربة الغنية جيدة الصرف.', 'Heat-loving vegetable suited to sunny Moroccan kitchen gardens.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,6–1 m',
    12, 40, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Solanum melongena'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tuteurer et arroser régulièrement en période de fructification.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Solanum melongena'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Solanum melongena'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 40,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Solanum melongena'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Solanum melongena' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Solanum melongena' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solanum melongena' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Solanum melongena' AND d.code = 'WHITEFLIES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Solanum melongena' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Solanum melongena' AND d.code = 'EARLY_BLIGHT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cucumis-sativus', 'Cucumis sativus', 'Concombre', 'الخيار', 'Cucumber', 'Grimpante potagère idéale sur treillis pour économiser l''espace et aérer le feuillage.', 'نبات خضار متسلق يفضل التربة الرطبة والتهوية الجيدة.', 'Trellised vegetable saving space and improving airflow.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '1–2 m (palissé)',
    12, 36, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Cucumis sativus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier au goutte-à-goutte sans mouiller les feuilles.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cucumis sativus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cucumis sativus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 36,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cucumis sativus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cucumis sativus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cucumis sativus' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cucumis sativus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cucumis sativus' AND d.code = 'DOWNY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cucumis sativus' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cucumis sativus' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'daucus-carota', 'Daucus carota', 'Carotte (Khizou)', 'الجزر', 'Carrot', 'Légume-racine préférant un sol sableux ou limoneux fin sans cailloux.', 'خضار جذري يفضل التربة الرملية الخفيفة والخالية من الحجارة.', 'Root vegetable needing loose stone-free sandy or loamy soil.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,3 m',
    4, 32, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Daucus carota'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Maintenir le sol légèrement frais durant la germination.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Daucus carota'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Daucus carota'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Daucus carota'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Daucus carota' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Daucus carota' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Daucus carota' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Daucus carota' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Daucus carota' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'allium-cepa', 'Allium cepa', 'Oignon (Besla)', 'البصل', 'Onion', 'Culture de base facile ; éviter tout excès d''eau en fin de cycle pour une bonne conservation.', 'زراعة أساسية سهلة تتحمل الجفاف النسبي؛ سام للحيوانات الأليفة.', 'Essential kitchen crop (avoid overwatering near harvest; toxic to pets).',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'LOW', 'LOW', 'MEDIUM', 'LOW',
    FALSE, TRUE, TRUE, FALSE, '0,4 m',
    -2, 38, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Allium cepa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Stopper l''arrosage dès que les fanes jaunissent.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Allium cepa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Allium cepa'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Allium cepa'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Allium cepa' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Allium cepa' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Allium cepa' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Allium cepa' AND d.code = 'DOWNY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Allium cepa' AND d.code = 'THRIPS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'vicia-faba', 'Vicia faba', 'Fève (Foul)', 'الفول', 'Fava bean', 'Légumineuse d''automne/hiver enrichissant naturellement le sol en azote.', 'بقوليات شتوية تغني التربة بالآزوت بشكل طبيعي.', 'Cool-season legume naturally enriching garden soil with nitrogen.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'MEDIUM', 'LOW', 'MEDIUM', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,6–1 m',
    -4, 28, ARRAY['EDIBLE','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Vicia faba'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Pincer le sommet pour limiter les pucerons noirs au printemps.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Vicia faba'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Vicia faba'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Vicia faba'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Vicia faba' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Vicia faba' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Vicia faba' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Vicia faba' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Vicia faba' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Vicia faba' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'lactuca-sativa', 'Lactuca sativa', 'Laitue', 'الخس', 'Lettuce', 'Légume-feuille rapide de saison fraîche (automne à printemps au Maroc).', 'خضار ورقي سريع النمو يلائم المواسم المعتدلة والباردة.', 'Quick cool-season salad crop ideal for autumn through spring.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,2–0,3 m',
    0, 26, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Lactuca sativa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Protéger du plein soleil chaud pour éviter la montée en graine.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lactuca sativa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Lactuca sativa'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 35,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lactuca sativa'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lactuca sativa' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lactuca sativa' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lactuca sativa' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lactuca sativa' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lactuca sativa' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lactuca sativa' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lactuca sativa' AND d.code = 'DOWNY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'spinacia-oleracea', 'Spinacia oleracea', 'Épinard', 'السبانخ', 'Spinach', 'Culture d''automne-hiver très riche en feuilles tendres.', 'خضار شتوي غني ينمو جيداً في الجو المعتدل.', 'Cool-season leafy crop thriving from autumn to early spring.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'HIGH', 'MEDIUM', 'LOW', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '0,25 m',
    -4, 24, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Spinacia oleracea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arroser régulièrement sans détremper.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Spinacia oleracea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Spinacia oleracea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Spinacia oleracea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Spinacia oleracea' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Spinacia oleracea' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Spinacia oleracea' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Spinacia oleracea' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Spinacia oleracea' AND d.code = 'DOWNY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Spinacia oleracea' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'beta-vulgaris', 'Beta vulgaris', 'Betterave', 'الشمندر (الباربا)', 'Beetroot', 'Légume-racine tolérant mieux une eau légèrement minéralisée que la plupart des légumes.', 'خضار جذري يتحمل ملوحة المياه الخفيفة أكثر من غيره.', 'Versatile root crop tolerant of moderately mineralized water.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,3 m',
    -2, 34, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Beta vulgaris'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Récolter jeune pour des racines tendres.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Beta vulgaris'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Beta vulgaris'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Beta vulgaris'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Beta vulgaris' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Beta vulgaris' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Beta vulgaris' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Beta vulgaris' AND d.code = 'LEAF_SPOT' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Beta vulgaris' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'raphanus-sativus', 'Raphanus sativus', 'Radis', 'الفجل', 'Radish', 'Récolte très rapide (3 à 4 semaines) idéale pour initier les jardins familiaux et bacs.', 'سريع النضج ومثالي للأصص والحدائق العائلية.', 'Fast-maturing beginner crop ideal for containers and raised beds.',
    (SELECT id FROM plant_categories WHERE code = 'VEGETABLE'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,15 m',
    0, 28, ARRAY['EDIBLE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Raphanus sativus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arrosage régulier pour éviter les racines piquantes ou creuses.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Raphanus sativus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Raphanus sativus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Raphanus sativus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Raphanus sativus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Raphanus sativus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Raphanus sativus' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Raphanus sativus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Raphanus sativus' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'ficus-elastica', 'Ficus elastica', 'Caoutchouc (Ficus elastica)', 'فيكس مطاطي', 'Rubber plant', 'Plante d''intérieur graphique. Attention : latex blanc irritant et toxique si ingéré.', 'نبات داخلي أنيق؛ عصارته البيضاء مهيجة وسامة عند البلع.', 'Popular indoor foliage tree. Warning: irritating milky sap.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'LOW', 'MEDIUM', 'LOW',
    TRUE, FALSE, TRUE, FALSE, '1–3 m (en pot)',
    10, 32, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Ficus elastica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Dépoussiérer les feuilles ; arroser quand le haut du terreau est sec.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ficus elastica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Ficus elastica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 10, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ficus elastica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ficus elastica' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus elastica' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ficus elastica' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ficus elastica' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'ficus-lyrata', 'Ficus lyrata', 'Ficus lyre', 'فيكس القيثارة', 'Fiddle-leaf fig', 'Grande plante d''intérieur tendance demandant une lumière indirecte constante.', 'نبات داخلي أنيق يحتاج إضاءة غير مباشرة ثابتة.', 'Statement indoor plant preferring bright indirect light and routine.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    TRUE, FALSE, TRUE, FALSE, '1,5–3 m',
    12, 30, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Ficus lyrata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Éviter les courants d''air ; latex irritant pour peau sensible.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ficus lyrata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Ficus lyrata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 12, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ficus lyrata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ficus lyrata' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus lyrata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ficus lyrata' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ficus lyrata' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'dieffenbachia-seguine', 'Dieffenbachia seguine', 'Dieffenbachia', 'ديفنباخيا', 'Dumb cane', 'Plante d''intérieur panachée. ATTENTION : sève très irritante et toxique (enfants/animaux).', 'نبات داخلي مرقط؛ تنبيه: عصارته سامة ومهيجة للأطفال والحيوانات.', 'Striking indoor plant. WARNING: highly irritating/toxic sap.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'HIGH', 'MEDIUM', 'LOW', 'LOW',
    TRUE, FALSE, TRUE, FALSE, '0,6–1,5 m',
    14, 30, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Dieffenbachia seguine'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Porter des gants lors du rempotage ; placer hors de portée.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dieffenbachia seguine'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Dieffenbachia seguine'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 14, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dieffenbachia seguine'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dieffenbachia seguine' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dieffenbachia seguine' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dieffenbachia seguine' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dieffenbachia seguine' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'anthurium-andraeanum', 'Anthurium andraeanum', 'Anthurium (Flamant rose)', 'الأنثوريوم', 'Flamingo flower', 'Plante d''intérieur fleurie longue durée en bractées rouges, blanches ou roses.', 'نبات داخلي مزهر بألوان حمراء وبيضاء تدوم طويلاً.', 'Long-blooming indoor plant preferring warmth and humidity.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'HIGH', 'MEDIUM', 'LOW', 'LOW',
    TRUE, FALSE, TRUE, FALSE, '0,4–0,7 m',
    15, 30, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Anthurium andraeanum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Eau peu calcaire recommandée ; sève irritante.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Anthurium andraeanum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Anthurium andraeanum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 15, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Anthurium andraeanum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Anthurium andraeanum' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anthurium andraeanum' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anthurium andraeanum' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anthurium andraeanum' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anthurium andraeanum' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anthurium andraeanum' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Anthurium andraeanum' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Anthurium andraeanum' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Anthurium andraeanum' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'peperomia-obtusifolia', 'Peperomia obtusifolia', 'Pépéromia', 'بيبيروميا', 'Baby rubberplant', 'Plante d''intérieur compacte, facile et sans danger pour enfants et animaux.', 'نبات داخلي صغير وسهل وآمن للأطفال والحيوانات الأليفة.', 'Compact, pet-safe, low-maintenance indoor foliage plant.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'LOW', 'HIGH', 'LOW',
    TRUE, FALSE, FALSE, FALSE, '0,2–0,35 m',
    12, 30, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Peperomia obtusifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Laisser sécher le terreau entre deux arrosages.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Peperomia obtusifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Peperomia obtusifolia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 12, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Peperomia obtusifolia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Peperomia obtusifolia' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Peperomia obtusifolia' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Peperomia obtusifolia' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Peperomia obtusifolia' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'pilea-peperomioides', 'Pilea peperomioides', 'Plante à monnaie chinoise', 'نبتة النقود الصينية', 'Chinese money plant', 'Plante d''intérieur moderne à feuilles rondes, non toxique pour les animaux.', 'نبات داخلي عصري بأوراق دائرية وآمن للحيوانات.', 'Modern pet-safe indoor plant with circular leaves.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'LOW', 'MEDIUM', 'LOW',
    TRUE, FALSE, FALSE, FALSE, '0,2–0,4 m',
    10, 28, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Pilea peperomioides'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tourner régulièrement le pot pour une croissance symétrique.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pilea peperomioides'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Pilea peperomioides'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 10, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Pilea peperomioides'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Pilea peperomioides' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pilea peperomioides' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pilea peperomioides' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pilea peperomioides' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pilea peperomioides' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pilea peperomioides' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Pilea peperomioides' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pilea peperomioides' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Pilea peperomioides' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'chamaedorea-elegans', 'Chamaedorea elegans', 'Palmier nain d''intérieur', 'نخيل الصالون', 'Parlor palm', 'Palmier d''intérieur très tolérant à la mi-ombre et sans danger pour les animaux.', 'نخيل داخلي يتحمل الإضاءة المنخفضة وآمن للحيوانات.', 'Shade-tolerant, pet-safe classic parlor palm.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    TRUE, FALSE, FALSE, FALSE, '0,5–1,5 m',
    12, 28, ARRAY['ORNAMENTAL','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'SHADE' FROM plants p WHERE p.scientific_name = 'Chamaedorea elegans'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Arroser modérément ; brumiser en air très sec.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Chamaedorea elegans'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Chamaedorea elegans'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 12, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Chamaedorea elegans'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chamaedorea elegans' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chamaedorea elegans' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Chamaedorea elegans' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Chamaedorea elegans' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'calathea-orbifolia', 'Calathea orbifolia', 'Calathéa orbifolia', 'كالاتيا', 'Prayer plant', 'Plante non toxique au feuillage rayé spectaculaire appréciant une humidité régulière.', 'نبات داخلي آمن ذو أوراق مخططة يحب الرطوبة المنتظمة.', 'Pet-safe tropical foliage plant thriving on steady humidity.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    TRUE, FALSE, FALSE, FALSE, '0,4–0,8 m',
    16, 28, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Calathea orbifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Éviter l''eau calcaire et le soleil direct.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Calathea orbifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Calathea orbifolia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 16, 35,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Calathea orbifolia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Calathea orbifolia' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Calathea orbifolia' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Calathea orbifolia' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Calathea orbifolia' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Calathea orbifolia' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Calathea orbifolia' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'dracaena-marginata', 'Dracaena marginata', 'Dragonnier de Madagascar', 'دراسينيا', 'Madagascar dragon tree', 'Plante d''intérieur robuste et graphique ; toxique pour chiens et chats.', 'نبات داخلي متين قليل الحاجة للماء؛ سام للحيوانات الأليفة.', 'Tough architectural indoor tree (toxic to dogs and cats).',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'LOW', 'HIGH', 'LOW',
    TRUE, FALSE, TRUE, FALSE, '1–2,5 m',
    12, 32, ARRAY['ORNAMENTAL','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'BRIGHT_INDIRECT' FROM plants p WHERE p.scientific_name = 'Dracaena marginata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Très économe en eau ; idéal pour bureaux et salons.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dracaena marginata'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Dracaena marginata'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 12, 35,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Dracaena marginata'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Dracaena marginata' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Dracaena marginata' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dracaena marginata' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Dracaena marginata' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'nymphaea-alba', 'Nymphaea alba', 'Nénuphar blanc', 'زنبق الماء الأبيض', 'White water lily', 'Plante aquatique emblématique des bassins calmes, apporte ombre à l''eau et limite les algues.', 'نبات مائي مثالي للأحواض والبرك الهادئة ويحد من الطحالب.', 'Iconic floating pond plant that shades water and reduces algae.',
    (SELECT id FROM plant_categories WHERE code = 'AQUATIC'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,15 m (flottant)',
    -10, 38, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Nymphaea alba'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Installer en panier immergé (40–80 cm de profondeur) sans jet d''eau direct.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Nymphaea alba'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Nymphaea alba'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 38,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Nymphaea alba'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Nymphaea alba' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Nymphaea alba' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Nymphaea alba' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Nymphaea alba' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Nymphaea alba' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Nymphaea alba' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Nymphaea alba' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Nymphaea alba' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Nymphaea alba' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'cyperus-papyrus', 'Cyperus papyrus', 'Papyrus d''Égypte', 'نبات البردي', 'Egyptian papyrus', 'Plante semi-aquatique spectaculaire pour berges de bassins et patios à fontaine.', 'نبات مائي أنيق لحواف البرك ونوافير الحدائق المغربية.', 'Dramatic waterside plant for ponds and courtyard fountains.',
    (SELECT id FROM plant_categories WHERE code = 'AQUATIC'), 'HIGH', 'HIGH', 'LOW', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1,5–2,5 m',
    2, 42, ARRAY['ORNAMENTAL','SHADE']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Cyperus papyrus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Maintenir le pied constamment humide ou immergé de quelques cm.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cyperus papyrus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Cyperus papyrus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 42,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Cyperus papyrus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cyperus papyrus' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cyperus papyrus' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Cyperus papyrus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Cyperus papyrus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cyperus papyrus' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Cyperus papyrus' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'iris-pseudacorus', 'Iris pseudacorus', 'Iris des marais', 'سوسن المستنقعات', 'Yellow flag iris', 'Iris aquatique jaune vif très utile pour la phytoépuration des bassins ornementaux.', 'سوسن مائي أصفر مثالي لتنقية مياه الأحواض الزخرفية.', 'Bright yellow pond-margin iris supporting natural water filtration.',
    (SELECT id FROM plant_categories WHERE code = 'AQUATIC'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, TRUE, FALSE, '0,8–1,2 m',
    -15, 38, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Iris pseudacorus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Porter des gants lors de la division (sève légèrement irritante).', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Iris pseudacorus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Iris pseudacorus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 38,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Iris pseudacorus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Iris pseudacorus' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Iris pseudacorus' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Iris pseudacorus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Iris pseudacorus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Iris pseudacorus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Iris pseudacorus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Iris pseudacorus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Iris pseudacorus' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'mentha-aquatica', 'Mentha aquatica', 'Menthe aquatique', 'النعناع المائي', 'Water mint', 'Menthe parfumée de bordure humide ou bassin, très appréciée des pollinisateurs.', 'نعناع عطري لحواف البرك والمناطق الرطبة.', 'Fragrant pond-edge herb highly attractive to pollinators.',
    (SELECT id FROM plant_categories WHERE code = 'AQUATIC'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,3–0,6 m',
    -15, 35, ARRAY['AROMATIC','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Mentha aquatica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Contenir en panier pour éviter qu''elle n''envahisse le bassin.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Mentha aquatica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Mentha aquatica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 35,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Mentha aquatica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Mentha aquatica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Mentha aquatica' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Mentha aquatica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Mentha aquatica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Mentha aquatica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Mentha aquatica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Mentha aquatica' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'typha-latifolia', 'Typha latifolia', 'Massette (Roseau des étangs)', 'البوط (القصب المائي)', 'Broadleaf cattail', 'Plante filtrante naturelle des zones humides et lagunages écologiques.', 'نبات مائي منقٍ للمياه مناسب للبرك البيئية.', 'Natural wetland filter plant for ecological ponds.',
    (SELECT id FROM plant_categories WHERE code = 'AQUATIC'), 'HIGH', 'HIGH', 'LOW', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1,5–2,5 m',
    -20, 40, ARRAY['WATER_SAVING','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Typha latifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Installer dans un bac immergé pour limiter son expansion.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Typha latifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Typha latifolia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -20, 40,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Typha latifolia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Typha latifolia' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Typha latifolia' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Typha latifolia' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Typha latifolia' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Typha latifolia' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Typha latifolia' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Typha latifolia' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Typha latifolia' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Typha latifolia' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'canna-glauca', 'Canna glauca', 'Canna aquatique jaune', 'كانا مائية صفراء', 'Water canna', 'Plante de berge lumineuse à fleurs jaunes idéales pour bassins modernes.', 'نبتة حواف مائية بأزهار صفراء مشرقة للأحواض العصرية.', 'Luminous yellow waterside plant for modern garden ponds.',
    (SELECT id FROM plant_categories WHERE code = 'AQUATIC'), 'HIGH', 'HIGH', 'LOW', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '1–1,6 m',
    0, 42, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Canna glauca'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tolère quelques centimètres d''eau stagnante au-dessus du collet.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Canna glauca'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'HIGH' = 'LOW' THEN s.d_low WHEN 'HIGH' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'HIGH' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'HIGH' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Canna glauca'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 42,
       CASE WHEN 'HIGH' = 'LOW' THEN 180 WHEN 'HIGH' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'HIGH' = 'LOW' THEN 800 WHEN 'HIGH' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'HIGH', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Canna glauca'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Canna glauca' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Canna glauca' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Canna glauca' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna glauca' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna glauca' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna glauca' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna glauca' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna glauca' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Canna glauca' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Canna glauca' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'rosmarinus-prostratus', 'Rosmarinus prostratus', 'Romarin rampant', 'إكليل الجبل الزاحف', 'Trailing rosemary', 'Version retombante ultra-sobre du romarin pour murets, talus et pots suspendus.', 'نوع زاحف من إكليل الجبل قليل الماء ومثالي للمنحدرات والجدران.', 'Cascading drought-proof rosemary for retaining walls and slopes.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,3–0,5 m',
    -6, 44, ARRAY['AROMATIC','WATER_SAVING','COASTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Rosmarinus prostratus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Aucun arrosage excessif ; plein soleil indispensable.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Rosmarinus prostratus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Rosmarinus prostratus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -6, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Rosmarinus prostratus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Rosmarinus prostratus' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Rosmarinus prostratus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Rosmarinus prostratus' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Rosmarinus prostratus' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Rosmarinus prostratus' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Rosmarinus prostratus' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'tamarix-gallica', 'Tamarix gallica', 'Tamaris de France', 'الطرفاء المتوسطية', 'French tamarisk', 'Floraison plumeuse rose délicate en climat littoral venté et salin.', 'شجيرة ساحلية مقاومة للملوحة والرياح بأزهار وردية ناعمة.', 'Plumed pink coastal shrub thriving in windy saline soils.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '3–6 m',
    -10, 44, ARRAY['COASTAL','WATER_SAVING','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Tamarix gallica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Taille légère après floraison pour garder un port dense.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tamarix gallica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Tamarix gallica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -10, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tamarix gallica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix gallica' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix gallica' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tamarix gallica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tamarix gallica' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tamarix gallica' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'myrtus-communis', 'Myrtus communis', 'Myrte commun (Rihane)', 'الآس (الريحان)', 'Common myrtle', 'Arbuste méditerranéen sacré très parfumé aux fleurs blanches et baies bleu-noir.', 'شجيرة الريحان المتوسطية العطرية المألوفة في الحدائق المغربية.', 'Fragrant native Mediterranean evergreen ideal for clipped hedges.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, TRUE, '1,5–3 m',
    -7, 42, ARRAY['ORNAMENTAL','AROMATIC','TRADITIONAL','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Myrtus communis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tolère très bien la taille géométrique ou libre.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Myrtus communis'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Myrtus communis'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -7, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Myrtus communis'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Myrtus communis' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Myrtus communis' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Myrtus communis' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Myrtus communis' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Myrtus communis' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Myrtus communis' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Myrtus communis' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Myrtus communis' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Myrtus communis' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Myrtus communis' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Myrtus communis' AND d.code = 'SOOTY_MOLD' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'thymus-satureioides', 'Thymus satureioides', 'Thym du Maroc (Zaitra)', 'الزعيترة', 'Moroccan thyme', 'Espèce endémique du Maroc très réputée en herboristerie culinaire traditionnelle.', 'نبتة الزعيترة المغربية المتوطنة ذات العطر القوي.', 'Moroccan endemic thyme prized for aroma and drought resilience.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, TRUE, '0,2–0,4 m',
    -6, 42, ARRAY['AROMATIC','WATER_SAVING','TRADITIONAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Thymus satureioides'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol drainant caillouteux ; arroser très modérément.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Thymus satureioides'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Thymus satureioides'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -6, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Thymus satureioides'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymus satureioides' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymus satureioides' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Thymus satureioides' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus satureioides' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus satureioides' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus satureioides' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus satureioides' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus satureioides' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Thymus satureioides' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Thymus satureioides' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'euphorbia-officinarum', 'Euphorbia officinarum', 'Euphorbe du Maroc (Daghmous)', 'الدغموس', 'Moroccan euphorbia', 'Succulente endémique emblématique du Souss et du Sud marocain. Attention : latex irritant.', 'نبتة الدغموس المغربية الأصيلة؛ تنبيه: عصارتها مهيجة.', 'Endemic Moroccan cactus-like euphorbia. Warning: irritating latex.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, TRUE, TRUE, '0,5–1,5 m',
    0, 48, ARRAY['WATER_SAVING','TRADITIONAL','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Euphorbia officinarum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Plein soleil absolu et arrosage quasi nul ; gants obligatoires.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Euphorbia officinarum'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Euphorbia officinarum'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 48,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Euphorbia officinarum'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia officinarum' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia officinarum' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Euphorbia officinarum' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia officinarum' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia officinarum' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia officinarum' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Euphorbia officinarum' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Euphorbia officinarum' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'lavandula-multifida', 'Lavandula multifida', 'Lavande découpée', 'خزامى متشعبة', 'Fernleaf lavender', 'Lavande nord-africaine fleurissant presque toute l''année en climat doux.', 'خزامى مغربية تزهر تقريباً طوال السنة في المناخ المعتدل.', 'Native Moroccan fernleaf lavender blooming nearly year-round.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, TRUE, '0,5–0,9 m',
    -2, 44, ARRAY['ORNAMENTAL','AROMATIC','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Lavandula multifida'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol ultra drainant, tailler légèrement après chaque vague de fleurs.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lavandula multifida'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Lavandula multifida'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 44,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lavandula multifida'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lavandula multifida' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lavandula multifida' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lavandula multifida' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lavandula multifida' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lavandula multifida' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'perovskia-atriplicifolia', 'Perovskia atriplicifolia', 'Sauge de Russie', 'الميرمية الروسية', 'Russian sage', 'Vivace vaporeuse bleu lavande résistant aussi bien au froid qu''aux étés secs.', 'نبتة معمرة زرقاء تقاوم البرد والجفاف الصيفي.', 'Airy lavender-blue perennial handling both heat and winter cold.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '0,8–1,2 m',
    -20, 42, ARRAY['ORNAMENTAL','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Perovskia atriplicifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Rabattre court à la fin de l''hiver.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Perovskia atriplicifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Perovskia atriplicifolia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -20, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Perovskia atriplicifolia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Perovskia atriplicifolia' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Perovskia atriplicifolia' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Perovskia atriplicifolia' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Perovskia atriplicifolia' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Perovskia atriplicifolia' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Perovskia atriplicifolia' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Perovskia atriplicifolia' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Perovskia atriplicifolia' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Perovskia atriplicifolia' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Perovskia atriplicifolia' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'echinacea-purpurea', 'Echinacea purpurea', 'Échinacée pourpre', 'إكناسيا (القنفذية)', 'Purple coneflower', 'Vivace robuste à grandes fleurs rose-pourpre très attractive pour les papillons.', 'زهرة معمرة متينة بلون وردي بنفسجي تجذب الفراشات.', 'Tough coneflower perennial supporting butterflies and bees.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '0,6–1 m',
    -20, 38, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Echinacea purpurea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Laisser les tiges sèches en hiver ou tailler court au printemps.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Echinacea purpurea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Echinacea purpurea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -20, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Echinacea purpurea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Echinacea purpurea' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Echinacea purpurea' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Echinacea purpurea' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echinacea purpurea' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echinacea purpurea' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echinacea purpurea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echinacea purpurea' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echinacea purpurea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Echinacea purpurea' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'salvia-leucantha', 'Salvia leucantha', 'Sauge du Mexique', 'ميرمية مكسيكية', 'Mexican bush sage', 'Arbuste velouté violet-blanc en fleurs tout l''automne et début d''hiver.', 'شجيرة مخملية بنفسجية وبيضاء تزهر خريفاً وشتاءً.', 'Velvety purple-white sage blooming heavily in autumn.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1–1,5 m',
    -2, 42, ARRAY['ORNAMENTAL','POLLINATORS','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Salvia leucantha'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Rabattre sévèrement en fin d''hiver pour renouveler la touffe.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Salvia leucantha'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Salvia leucantha'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Salvia leucantha'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Salvia leucantha' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Salvia leucantha' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Salvia leucantha' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Salvia leucantha' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Salvia leucantha' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'polygala-myrtifolia', 'Polygala myrtifolia', 'Polygala à feuilles de myrte', 'بوليغالا', 'September bush', 'Arbuste violet très florifère apprécié en massifs côtiers et terrasses modernes.', 'شجيرة بنفسجية غزيرة الأزهار مناسبة للسواحل والشرفات.', 'Evergreen purple-flowering shrub ideal for coastal borders.',
    (SELECT id FROM plant_categories WHERE code = 'SHRUB'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '1–2 m',
    -2, 40, ARRAY['ORNAMENTAL','COASTAL','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Polygala myrtifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tailler légèrement après les pics de floraison.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Polygala myrtifolia'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Polygala myrtifolia'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Polygala myrtifolia'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Polygala myrtifolia' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Polygala myrtifolia' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Polygala myrtifolia' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Polygala myrtifolia' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Polygala myrtifolia' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Polygala myrtifolia' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Polygala myrtifolia' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Polygala myrtifolia' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Polygala myrtifolia' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Polygala myrtifolia' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Polygala myrtifolia' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'hesperaloe-parviflora', 'Hesperaloe parviflora', 'Yucca rouge', 'يوكا حمراء', 'Red yucca', 'Succulente sans épines à hampes florales corail ultra-résistante à la chaleur.', 'عصارية بدون أشواك بأزهار مرجانية شديدة التحمل للحرارة.', 'Spineless desert accent with coral flower spikes.',
    (SELECT id FROM plant_categories WHERE code = 'SUCCULENT'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,8–1,2 m',
    -15, 48, ARRAY['ORNAMENTAL','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Hesperaloe parviflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Parfait pour xeriscaping et terrains très ensoleillés.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Hesperaloe parviflora'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Hesperaloe parviflora'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 48,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Hesperaloe parviflora'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Hesperaloe parviflora' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Hesperaloe parviflora' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Hesperaloe parviflora' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Hesperaloe parviflora' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Hesperaloe parviflora' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'lagerstroemia-indica', 'Lagerstroemia indica', 'Lilas des Indes', 'ليلك الهند', 'Crape myrtle', 'Petit arbre d''ornement à floraison estivale rose, violette ou blanche et écorce décorative.', 'شجرة زينة صغيرة بأزهار صيفية وردية أو بنفسجية.', 'Small ornamental shade tree blooming in vibrant summer hues.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'LOW', 'LOW', 'HIGH', 'LOW',
    FALSE, TRUE, FALSE, FALSE, '3–7 m',
    -12, 42, ARRAY['ORNAMENTAL','SHADE','WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Lagerstroemia indica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Aérer le centre de la ramure pour prévenir l''oïdium.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lagerstroemia indica'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Lagerstroemia indica'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -12, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Lagerstroemia indica'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lagerstroemia indica' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lagerstroemia indica' AND st.code = 'CLAY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Lagerstroemia indica' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Lagerstroemia indica' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lagerstroemia indica' AND d.code = 'POWDERY_MILDEW' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Lagerstroemia indica' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'ficus-microcarpa', 'Ficus microcarpa', 'Ficus de Chine (Retusa)', 'فيكس ريتوزا', 'Curtain fig', 'Arbre persistant très fréquent dans les boulevards et cours urbaines. Latex irritant.', 'شجرة ظل حضرية واسعة الانتشار؛ عصارتها مهيجة.', 'Popular evergreen urban shade tree with mildly irritating latex.',
    (SELECT id FROM plant_categories WHERE code = 'TREE'), 'MEDIUM', 'MEDIUM', 'MEDIUM', 'MEDIUM',
    TRUE, TRUE, TRUE, FALSE, '5–12 m',
    -1, 42, ARRAY['SHADE','ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Ficus microcarpa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Planter loin des canalisations ; surveiller cochenilles et fumagine.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ficus microcarpa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Ficus microcarpa'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 42,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Ficus microcarpa'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ficus microcarpa' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ficus microcarpa' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Ficus microcarpa' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus microcarpa' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus microcarpa' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus microcarpa' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus microcarpa' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Ficus microcarpa' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ficus microcarpa' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Ficus microcarpa' AND d.code = 'SOOTY_MOLD' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'solenostemon-scutellarioides', 'Solenostemon scutellarioides', 'Coléus', 'كوليوس (القطيفة)', 'Coleus', 'Plante au feuillage spectaculaire pourpre, rose et vert chartreuse pour mi-ombre.', 'نبتة أوراق ملونة بنفسجية وخضراء للظل الجزئي.', 'Vibrant foliage plant for shaded borders and bright interiors.',
    (SELECT id FROM plant_categories WHERE code = 'INDOOR'), 'MEDIUM', 'MEDIUM', 'LOW', 'LOW',
    TRUE, TRUE, TRUE, FALSE, '0,3–0,8 m',
    10, 34, ARRAY['ORNAMENTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Solenostemon scutellarioides'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Pincer les fleurs pour maintenir la densité du feuillage.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Solenostemon scutellarioides'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'MEDIUM' = 'LOW' THEN s.d_low WHEN 'MEDIUM' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'MEDIUM' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Solenostemon scutellarioides'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 10, 35,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 180 WHEN 'MEDIUM' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'MEDIUM' = 'LOW' THEN 800 WHEN 'MEDIUM' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'MEDIUM', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Solenostemon scutellarioides'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Solenostemon scutellarioides' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Solenostemon scutellarioides' AND st.code = 'HUMUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solenostemon scutellarioides' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solenostemon scutellarioides' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solenostemon scutellarioides' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solenostemon scutellarioides' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Solenostemon scutellarioides' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Solenostemon scutellarioides' AND d.code = 'MEALYBUGS' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Solenostemon scutellarioides' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'alcea-rosea', 'Alcea rosea', 'Rose trémière', 'الخطمي (الختمية)', 'Hollyhock', 'Fleur verticale romantique résistant au sec et offrant un fort impact visuel.', 'زهرة طويلة أنيقة تتحمل الجفاف وتجذب النحل.', 'Tall cottage-style flowering spike thriving in sunny borders.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'MEDIUM',
    FALSE, TRUE, FALSE, FALSE, '1,5–2,5 m',
    -15, 40, ARRAY['ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Alcea rosea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tuteurer en zone ventée ; surveiller la rouille.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Alcea rosea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Alcea rosea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -15, 40,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Alcea rosea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Alcea rosea' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Alcea rosea' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Alcea rosea' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Alcea rosea' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Alcea rosea' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Alcea rosea' AND d.code = 'SLUGS_SNAILS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'tulbaghia-violacea', 'Tulbaghia violacea', 'Ail de société', 'ثوم الزينة البنفسجي', 'Society garlic', 'Vivace violette à odeur aillée éloignant naturellement certains nuisibles.', 'نبتة معمرة بنفسجية تتحمل الجفاف والملوحة.', 'Drought- and salt-hardy violet perennial for borders.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,4–0,6 m',
    -4, 42, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Tulbaghia violacea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Floraison quasi continue en climat littoral doux.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tulbaghia violacea'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Tulbaghia violacea'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Tulbaghia violacea'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tulbaghia violacea' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tulbaghia violacea' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Tulbaghia violacea' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Tulbaghia violacea' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Tulbaghia violacea' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'echium-wildpretii', 'Echium wildpretii', 'Vipérine rouge', 'أفعوية تيد', 'Tower of jewels', 'Floraison en immense épi corail spectaculaire en climat doux et sec.', 'نبتة مذهلة بسنبلة أزهار حمراء طويلة للمناخ الجاف.', 'Architectural biennial flower spike loved by pollinators.',
    (SELECT id FROM plant_categories WHERE code = 'FLOWER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, TRUE, FALSE, '1–2,5 m',
    -2, 38, ARRAY['ORNAMENTAL','WATER_SAVING','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Echium wildpretii'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol ultra drainant et plein soleil.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Echium wildpretii'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Echium wildpretii'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -2, 38,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Echium wildpretii'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Echium wildpretii' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Echium wildpretii' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Echium wildpretii' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echium wildpretii' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echium wildpretii' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echium wildpretii' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echium wildpretii' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Echium wildpretii' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Echium wildpretii' AND d.code = 'ROOT_ROT' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'asparagus-densiflorus', 'Asparagus densiflorus', 'Asperge de Sprenger', 'الهليون الزخرفي', 'Asparagus fern', 'Feuillage plumeux vert vif ultra-résistant en suspension, bac ou talus côtier.', 'أوراق ريشية خضراء شديدة التحمل للأصص والظل الجزئي.', 'Tough feathery foliage plant for coastal beds and hanging baskets.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    TRUE, TRUE, TRUE, FALSE, '0,4–0,8 m',
    -2, 42, ARRAY['ORNAMENTAL','WATER_SAVING','COASTAL']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'PARTIAL_SHADE' FROM plants p WHERE p.scientific_name = 'Asparagus densiflorus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Attention : baies rouges toxiques si ingérées.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Asparagus densiflorus'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Asparagus densiflorus'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, 5, 42,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Asparagus densiflorus'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Asparagus densiflorus' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Asparagus densiflorus' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Asparagus densiflorus' AND st.code = 'POTTING' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Asparagus densiflorus' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Asparagus densiflorus' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Asparagus densiflorus' AND r.code = 'RSK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Asparagus densiflorus' AND r.code = 'CS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Asparagus densiflorus' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Asparagus densiflorus' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Asparagus densiflorus' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Asparagus densiflorus' AND d.code = 'SPIDER_MITES' ON CONFLICT (plant_id, disease_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Asparagus densiflorus' AND d.code = 'SCALE_INSECTS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'chloris-gayana', 'Chloris gayana', 'Herbe de Rhodes (couvre-sol aride)', 'حشيشة رودس', 'Rhodes grass', 'Graminée tolérante à la sécheresse et à la salinité ; pollen potentiellement allergisant si non fauchée.', 'نجيلية مقاومة للملوحة والجفاف؛ يُنصح بقصها قبل الإزهار.', 'Drought- and salt-tolerant grass suited to arid zones.',
    (SELECT id FROM plant_categories WHERE code = 'GROUNDCOVER'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, FALSE, '0,3–0,8 m',
    2, 46, ARRAY['WATER_SAVING']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Chloris gayana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Tondre régulièrement pour limiter les pollens en zone habitée.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Chloris gayana'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Chloris gayana'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -1, 46,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Chloris gayana'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chloris gayana' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chloris gayana' AND st.code = 'SALINE' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Chloris gayana' AND st.code = 'LOAMY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chloris gayana' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chloris gayana' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chloris gayana' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chloris gayana' AND r.code = 'GON' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chloris gayana' AND r.code = 'LSH' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'WELL_ADAPTED', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Chloris gayana' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Chloris gayana' AND d.code = 'RUST' ON CONFLICT (plant_id, disease_id) DO NOTHING;

INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    'capparis-spinosa', 'Capparis spinosa', 'Câprier (Kebbar)', 'الكبار', 'Caper bush', 'Plante emblématique des murets et terrains rocailleux du Maroc, fleurs blanches spectaculaires.', 'نبتة الكبار المغربية المشهورة المقاومة للجفاف والحرارة.', 'Iconic Moroccan rock-wall shrub with showy blooms and edible buds.',
    (SELECT id FROM plant_categories WHERE code = 'ENDEMIC'), 'LOW', 'LOW', 'HIGH', 'HIGH',
    FALSE, TRUE, FALSE, TRUE, '0,5–1 m (retombant)',
    -4, 46, ARRAY['EDIBLE','WATER_SAVING','TRADITIONAL','ORNAMENTAL','POLLINATORS']::text[], (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, 'FULL_SUN' FROM plants p WHERE p.scientific_name = 'Capparis spinosa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, 'Sol pauvre et pierreux ; quasi aucun arrosage.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Capparis spinosa'
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN 'LOW' = 'LOW' THEN s.d_low WHEN 'LOW' = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN 'LOW' = 'LOW' THEN 'DRY_BETWEEN' WHEN 'LOW' = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = 'Capparis spinosa'
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, -4, 46,
       CASE WHEN 'LOW' = 'LOW' THEN 180 WHEN 'LOW' = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN 'LOW' = 'LOW' THEN 800 WHEN 'LOW' = 'MEDIUM' THEN 1100 ELSE 1600 END,
       'LOW', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = 'Capparis spinosa'
ON CONFLICT (plant_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Capparis spinosa' AND st.code = 'ROCKY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Capparis spinosa' AND st.code = 'CALCAREOUS' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st WHERE p.scientific_name = 'Capparis spinosa' AND st.code = 'SANDY' ON CONFLICT (plant_id, soil_type_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'FM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'MS' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'ORI' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'BMK' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'SM' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'DT' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_regions (plant_id, region_id, presence, source_id) SELECT p.id, r.id, 'NATIVE', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') FROM plants p, regions r WHERE p.scientific_name = 'Capparis spinosa' AND r.code = 'TTA' ON CONFLICT (plant_id, region_id) DO NOTHING;
INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d WHERE p.scientific_name = 'Capparis spinosa' AND d.code = 'APHIDS' ON CONFLICT (plant_id, disease_id) DO NOTHING;

-- 3. Précautions santé par plante (allergies, asthme, peau, enfants, animaux — TO_VERIFY)
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'HIGH', 'Toutes les parties du laurier-rose sont fortement toxiques en cas d''ingestion. Éviter près des aires de jeux.', 'جميع أجزاء الدفلى شديدة السمية عند البلع. تجنبها قرب أماكن لعب الأطفال.', 'All parts of oleander are highly toxic if ingested. Avoid near play areas.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Nerium oleander' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'HIGH', 'Toxique pour les chiens, chats et chevaux (ingestion de feuilles ou fleurs).', 'سام للكلاب والقطط والخيول عند أكل الأوراق أو الأزهار.', 'Toxic to dogs, cats, and horses if chewed or swallowed.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Nerium oleander' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'HIGH', 'Graines extrêmement toxiques (ricine). Déconseillé dans un jardin familial.', 'البذور شديدة السمية (الريسين). غير مناسب للحدائق العائلية.', 'Seeds are extremely toxic (ricin). Not recommended for family gardens.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ricinus communis' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'HIGH', 'Fortement toxique pour les animaux domestiques.', 'شديد السمية للحيوانات الأليفة.', 'Severely toxic to pets.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ricinus communis' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'HIGH', 'Plante entière fortement toxique. À proscrire près des enfants.', 'النبتة كاملة شديدة السمية. يجب تجنبها قرب الأطفال.', 'Entire plant is highly toxic. Keep away from children.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Datura stramonium' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'HIGH', 'Fortement toxique pour les animaux domestiques.', 'شديد السمية للحيوانات الأليفة.', 'Highly toxic to pets.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Datura stramonium' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'POLLEN_ALLERGY', 'HIGH', 'Pollen très allergisant en hiver et début de printemps (à éviter près des chambres ou personnes sensibles).', 'حبوب لقاح شديدة التسبب في الحساسية شتاءً وربيعاً.', 'Strongly allergenic pollen in winter and early spring.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Cupressus sempervirens' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'ASTHMA', 'HIGH', 'Peut aggraver les symptômes respiratoires chez les personnes asthmatiques en période de pollinisation.', 'قد يزيد من أعراض الربو خلال موسم اللقاح.', 'May aggravate asthma symptoms during pollination.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Cupressus sempervirens' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'POLLEN_ALLERGY', 'HIGH', 'Pollen d''olivier souvent allergisant au printemps dans le bassin méditerranéen.', 'حبوب لقاح الزيتون قد تسبب الحساسية في فصل الربيع.', 'Olive pollen is a common spring allergen in Mediterranean regions.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Olea europaea' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'ASTHMA', 'MEDIUM', 'À planter à distance des fenêtres pour les personnes asthmatiques sensibles.', 'يُفضّل غرسه بعيداً عن النوافذ لمرضى الربو.', 'Place away from bedroom windows for sensitive asthmatics.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Olea europaea' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'POLLEN_ALLERGY', 'MEDIUM', 'Les graminées non tondues libèrent un pollen allergisant au printemps/été.', 'حبوب لقاح النجيليات غير المقصوصة تسبب الحساسية.', 'Unmowed grass releases allergenic pollen.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Cynodon dactylon' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'POLLEN_ALLERGY', 'MEDIUM', 'Tondre avant la floraison pour limiter le pollen chez les personnes sensibles.', 'احرص على قص العشب قبل الإزهار لتقليل حبوب اللقاح.', 'Keep mowed before flowering to limit pollen.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Festuca arundinacea' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'POLLEN_ALLERGY', 'MEDIUM', 'Pollen de graminée potentiellement allergisant si non fauché.', 'قد يسبب لقاحها حساسية إن لم تُقص.', 'Grass pollen may trigger allergies if left unmowed.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Chloris gayana' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'POLLEN_ALLERGY', 'MEDIUM', 'Pollen pouvant gêner les personnes allergiques en fin d''hiver.', 'حبوب لقاح قد تزعج المصابين بالحساسية أواخر الشتاء.', 'Pollen may bother sensitive individuals in late winter.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Acacia dealbata' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'MEDIUM', 'Latex irritant au contact de la peau et pouvant favoriser des allergies respiratoires.', 'عصارة مهيجة للجلد عند الملامسة.', 'Irritating sap/latex upon skin contact.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ficus benjamina' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'MEDIUM', 'Latex blanc irritant pour la peau et les yeux lors de la taille.', 'عصارة بيضاء مهيجة للجلد والعينين عند التقليم.', 'White latex irritates skin and eyes when pruned.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ficus elastica' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Modérément toxique pour chiens et chats en cas d''ingestion.', 'متوسط السمية للكلاب والقطط.', 'Moderately toxic to dogs and cats if ingested.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ficus elastica' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'MEDIUM', 'Latex irritant lors de la taille : porter des gants.', 'عصارة مهيجة عند التقليم؛ يُنصح بارتداء قفازات.', 'Irritating sap when pruning; wear gloves.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ficus microcarpa' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'MEDIUM', 'Sève irritante en cas de contact prolongé avec la peau.', 'عصارة مهيجة عند ملامسة الجلد.', 'Irritating sap upon prolonged skin contact.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Ficus lyrata' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'HIGH', 'Latex très irritant pour la peau et les yeux (gants obligatoires lors de l''entretien).', 'عصارة شديدة التهيج للجلد والعينين؛ القفازات ضرورية.', 'Highly irritating sap for skin and eyes; gloves mandatory.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Euphorbia tirucalli' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'LOW', 'Latex pouvant irriter les peaux sensibles.', 'عصارة قد تهيّج البشرة الحساسة.', 'Milky sap can irritate sensitive skin.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Euphorbia pulcherrima' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'HIGH', 'Latex très caustique : ne pas laisser près des enfants et porter des gants.', 'عصارة حارقة جداً؛ يجب إبعادها عن الأطفال.', 'Very caustic latex; keep away from children and wear gloves.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Euphorbia officinarum' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'HIGH', 'Cristaux irritants provoquant un gonflement buccal en cas de mastication.', 'تسبب تورماً وتهيجاً شديداً للفم عند المضغ.', 'Causes severe mouth irritation and swelling if chewed.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Dieffenbachia seguine' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'HIGH', 'Très toxique pour chats et chiens.', 'شديد السمية للقطط والكلاب.', 'Highly toxic to cats and dogs.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Dieffenbachia seguine' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'HIGH', 'Extrêmement toxique pour chiens et chats (graines et feuilles).', 'شديد السمية للكلاب والقطط.', 'Extremely toxic to dogs and cats.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Cycas revoluta' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'HIGH', 'Toxique par ingestion ; déconseillé en présence de jeunes enfants.', 'سام عند البلع؛ يُتجنّب قرب الأطفال الصغار.', 'Toxic if ingested; avoid around young children.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Cycas revoluta' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'MEDIUM', 'Baies immatures toxiques ; feuilles légèrement irritantes.', 'الثمار غير الناضجة سامة عند البلع.', 'Unripe berries are toxic if swallowed.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Lantana camara' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Toxique pour animaux domestiques en cas d''ingestion.', 'سام للحيوانات الأليفة عند البلع.', 'Toxic to pets if ingested.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Lantana camara' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'MEDIUM', 'Sève irritante et épines terminales rigides : risque de blessure.', 'عصارة مهيجة وأشواك حادة قد تسبب إصابات.', 'Irritating sap and sharp spines pose injury risks.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Agave americana' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'LOW', 'Le latex jaune de la peau peut être irritant pour chiens et chats.', 'العصارة الصفراء تحت القشرة قد تكون سامة للحيوانات.', 'Yellow latex under skin may irritate pets if ingested.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Aloe vera' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'MEDIUM', 'Baies jaunes toxiques en cas d''ingestion.', 'الثمار الصفراء سامة عند البلع.', 'Yellow berries are toxic if swallowed.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Duranta erecta' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Feuilles, écorce et noyau toxiques pour plusieurs animaux domestiques.', 'الأوراق والنواة سامة لبعض الحيوانات الأليفة.', 'Leaves, bark, and pit can be toxic to pets.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Persea americana' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Sève irritante pour la bouche des chiens et chats.', 'عصارة مهيجة لفم القطط والكلاب.', 'Irritating to cats and dogs if chewed.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Monstera deliciosa' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Irritation buccale chez les animaux domestiques en cas d''ingestion.', 'يسبب تهيجاً فموياً للحيوانات الأليفة.', 'Causes oral irritation in pets if chewed.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Spathiphyllum wallisii' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Irritant pour chats et chiens en cas de mastication.', 'مهيج للقطط والكلاب عند المضغ.', 'Irritating to cats and dogs if chewed.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Epipremnum aureum' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Légèrement toxique/irritant pour animaux domestiques.', 'مهيج/سام بدرجة خفيفة للحيوانات الأليفة.', 'Mildly toxic/irritating to pets.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Zamioculcas zamiifolia' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Toxique en cas d''ingestion par chiens ou chats.', 'سام للقطط والكلاب عند البلع.', 'Toxic to dogs and cats if ingested.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Dracaena trifasciata' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Toxique en cas d''ingestion par chiens ou chats.', 'سام للقطط والكلاب عند البلع.', 'Toxic to dogs and cats if ingested.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Dracaena marginata' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'MEDIUM', 'Gousses et graines toxiques en cas d''ingestion.', 'البذور والقرون سامة عند البلع.', 'Seeds and pods are toxic if ingested.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Wisteria sinensis' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Toxique pour chiens et chats.', 'سام للكلاب والقطط.', 'Toxic to dogs and cats.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Kalanchoe blossfeldiana' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'CHILD_TOXIC', 'MEDIUM', 'Plante toxique si ingérée (contient des alcaloïdes).', 'نبتة سامة عند البلع.', 'Toxic if ingested (contains alkaloids).', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Catharanthus roseus' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Les Allium sont toxiques pour chiens et chats.', 'نباتات الثوم والبصل سامة للحيوانات الأليفة.', 'Allium species are toxic to dogs and cats.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Allium schoenoprasum' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'HIGH', 'L''oignon est toxique pour chiens et chats.', 'البصل سام للكلاب والقطط.', 'Onion is toxic to dogs and cats.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Allium cepa' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'SKIN_IRRITANT', 'MEDIUM', 'La sève du lierre peut irriter les peaux sensibles ; baies toxiques.', 'عصارة اللبلاب قد تهيّج البشرة الحساسة.', 'Sap may irritate sensitive skin; berries are toxic.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Hedera helix' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'PET_TOXIC', 'MEDIUM', 'Bulbes toxiques pour animaux domestiques.', 'الأبصال سامة للحيوانات الأليفة.', 'Bulbs are toxic to pets.', (SELECT id FROM data_sources WHERE code = 'ASPCA_TOXIC'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Narcissus tazetta' ON CONFLICT (plant_id, precaution_type) DO NOTHING;
INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) SELECT p.id, 'FRAGILE_PERSONS', 'LOW', 'Allergie alimentaire possible chez les personnes sensibilisées aux fraises.', 'قد تسبب حساسية غذائية لدى البعض.', 'Possible food allergy for sensitive individuals.', (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'TO_VERIFY' FROM plants p WHERE p.scientific_name = 'Fragaria × ananassa' ON CONFLICT (plant_id, precaution_type) DO NOTHING;

-- 4. Profils sols pour les 12 régions administratives du Maroc (qualitatifs, TO_VERIFY)
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Argilo-limoneux à argilo-calcaire (collines du Rif)', 'LOW', 'LOW', 'Apport de compost mûr et drainage des zones basses avant plantation.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'TTA' AND st.code = 'CLAY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'LOCAL', 'Sableux littoral (côte atlantique Larache/Assilah)', 'HIGH', 'MEDIUM', 'Enrichir en matière organique et pailler pour retenir l''humidité.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'TTA' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Calcaire à limono-calcaire (plateaux semi-arides)', 'MEDIUM', 'MEDIUM', 'Chélate de fer si chlorose ; privilégier plantes calcicoles sobres.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'ORI' AND st.code = 'CALCAREOUS' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'LOCAL', 'Salin en zones basses et littoral (Nador/Saïdia)', 'MEDIUM', 'HIGH', 'Choisir des espèces tolérantes au sel (tamaris, lentisque, atriplex).', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'ORI' AND st.code = 'SALINE' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Limoneux à argilo-limoneux fertile (plaine du Saïss)', 'MEDIUM', 'LOW', 'Compost annuel et paillage estival pour limiter l''évaporation.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'FM' AND st.code = 'LOAMY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'COMMON', 'Rocailleux calcaire (Moyen Atlas / Ifrane / Azrou)', 'HIGH', 'LOW', 'Paillage et espèces rustiques résistantes au froid.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'FM' AND st.code = 'ROCKY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Sableux léger (Maâmora et littoral)', 'HIGH', 'LOW', 'Apports réguliers de compost et irrigation goutte-à-goutte fractionnée.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'RSK' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'COMMON', 'Argileux profond (vallée du Gharb)', 'LOW', 'LOW', 'Travail léger du sol et drainage pour éviter l''asphyxie racinaire.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'RSK' AND st.code = 'CLAY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Argilo-calcaire (plaine du Tadla / piémont Atlas)', 'MEDIUM', 'LOW', 'Compost et paillage ; surveillance de la chlorose ferrique.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'BMK' AND st.code = 'CALCAREOUS' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'LOCAL', 'Rocailleux de montagne (Azilal / Khénifra)', 'HIGH', 'LOW', 'Plantes rustiques adaptées au gel hivernal.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'BMK' AND st.code = 'ROCKY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Limono-argileux (Chaouia / Doukkala)', 'MEDIUM', 'MEDIUM', 'Paillage organique et rotation des cultures au potager.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'CS' AND st.code = 'LOAMY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'COMMON', 'Sableux côtier (El Jadida / Casablanca)', 'HIGH', 'HIGH', 'Espèces résistantes aux embruns (pittosporum, plumbago, tamaris).', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'CS' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Limono-calcaire sec (Haouz / Marrakech)', 'MEDIUM', 'MEDIUM', 'Paillage minéral/organique obligatoire et goutte-à-goutte profond.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'MS' AND st.code = 'CALCAREOUS' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'LOCAL', 'Sableux littoral venté (Essaouira / Safi)', 'HIGH', 'HIGH', 'Brise-vent végétaux tolérants au sel et à la sécheresse.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'MS' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Rocailleux et sableux désertique (Drâa / Tafilalet)', 'HIGH', 'HIGH', 'Fosses de plantation amendées en compost et paillage épais.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'DT' AND st.code = 'ROCKY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'COMMON', 'Salin localement en palmeraies et oasis', 'MEDIUM', 'HIGH', 'Irrigation économe et sélection d''espèces d''oasis tolérantes.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'DT' AND st.code = 'SALINE' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Sableux à sablo-limoneux (plaine du Souss)', 'HIGH', 'MEDIUM', 'Compost et irrigation localisée indispensable.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'SM' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'COMMON', 'Aride caillouteux (Anti-Atlas / zones à arganier)', 'HIGH', 'LOW', 'Espèces endémiques et succulentes (arganier, euphorbes, figuier de Barbarie).', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'SM' AND st.code = 'ROCKY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Sableux aride et rocailleux (Guelmim / Tan-Tan)', 'HIGH', 'HIGH', 'Xeriscaping strict, paillage minéral et brise-vent.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'GON' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Sableux aride soumis aux alizés marins', 'HIGH', 'HIGH', 'Plantes halophytes et succulentes ; protection contre le vent.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'LSH' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;
INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) SELECT r.id, st.id, 'DOMINANT', 'Sableux littoral très venté et sec', 'HIGH', 'HIGH', 'Haies brise-vent sobres, sols amendés en substrat organique localisé.', (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' FROM regions r, soil_types st WHERE r.code = 'DOD' AND st.code = 'SANDY' ON CONFLICT (region_id, soil_type_id) DO NOTHING;

-- 5. Profils eau pour les 12 régions / bassins hydrauliques du Maroc (qualitatifs, TO_VERIFY)
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassins du Loukkos, Tangérois et Côtiers Méditerranéens', 'MEDIUM', 'Barrages, nappes phréatiques locales et pluviométrie hivernale plus marquée que dans le sud.', 'Qualité généralement favorable pour l''ornemental ; dureté modérée à calcaire selon les zones.', 'MEDIUM', 'Restrictions ponctuelles possibles lors des étés secs ; suivre les communiqués locaux (ABH / autorités).', 'Goutte-à-goutte, paillage organique, récupération d''eau de pluie en hiver.', 'Opportunité pour grands espaces verts publics/hôteliers selon les projets locaux autorisés.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'TTA' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin de la Moulouya', 'HIGH', 'Ressources de la Moulouya, barrages et nappes souterraines sollicitées.', 'Dureté et salinité variables à surveiller près de la plaine côtière et en zone aride.', 'HIGH', 'Vigilance hydrique forte en période de sécheresse ; arrosage de jour déconseillé.', 'Irrigation goutte-à-goutte nocturne/matinale, plantes méditerranéennes sobres, paillage.', 'À envisager pour jardins collectifs et B2B via filières homologuées.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'ORI' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin du Sebou (haut et moyen Sebou)', 'MEDIUM', 'Barrages du Sebou, sources montagneuses et nappes du Saïss (en baisse sur certains secteurs).', 'Qualité globalement correcte mais souvent calcaire.', 'MEDIUM', 'Modération recommandée en été et respect des arrêtés locaux en cas de déficit pluviométrique.', 'Programmation saisonnière, goutte-à-goutte, paillage et capteurs d''humidité.', 'Pertinent pour golfs, campus et grands parcs sous réserve d''autorisation locale.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'FM' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassins du Bouregreg-Chaouia et Bas-Sebou', 'HIGH', 'Barrages (Sidi Mohammed Ben Abdellah), transferts inter-bassins et nappes côtières.', 'Qualité potable contrôlée (ONEE) ; possible minéralisation/dureté modérée sur puits.', 'MEDIUM', 'Restrictions d''arrosage de pelouses fréquentes lors des années sèches.', 'Remplacer les gazons gourmands par couvre-sols sobres (lippia, gazania), irrigation localisée.', 'Piste active dans la région pour espaces verts collectifs autorisés.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'RSK' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin de l''Oum Er-Rbia', 'HIGH', 'Barrages de l''Atlas et nappes de la plaine du Tadla fortement sollicités.', 'Calcaire fréquent ; vérifier la salinité sur forages agricoles.', 'MEDIUM', 'Vigilance sécheresse accrue sur tout le bassin ; priorisation de l''eau potable.', 'Goutte-à-goutte enterré/surface, paillage épais, choix d''arbres méditerranéens sobres.', 'À étudier au cas par cas pour projets B2B et collectivités.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'BMK' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassins de Bouregreg-Chaouia et Bas-Oum Er-Rbia', 'VERY_HIGH', 'Transferts hydrauliques, barrages et projets de dessalement sur le littoral.', 'Variable selon l''origine (réseau contrôlé vs puits côtiers parfois salins).', 'HIGH', 'Restrictions possibles sur l''arrosage des jardins et piscines en période de tension.', 'Xeriscaping moderne, succulentes, goutte-à-goutte piloté, éclairage solaire autonome.', 'Fort intérêt pour l''arrosage des espaces verts hôteliers/urbains via eaux épurées.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'CS' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin du Tensift (et Haouz)', 'VERY_HIGH', 'Barrages du Haut Atlas, nappes surexploitées et transfert/dessalement côtier.', 'Eau souvent dure/calcaire ; salinité plus élevée possible dans les forages du Haouz ou côtiers.', 'HIGH', 'Restrictions strictes fréquentes sur pelouses gourmandes ; arrêt de l''arrosage par aspersion en plein jour.', 'Jardins secs (olivier, agave, bougainvillier, lavande), paillage minéral, goutte-à-goutte.', 'Réutilisation déjà encouragée pour grands espaces verts/golfs autorisés.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'MS' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassins du Ziz-Rheris et Drâa', 'VERY_HIGH', 'Barrages oasiens, khettaras traditionnelles et nappes souterraines limitées.', 'Eau souvent minéralisée et parfois salée en aval des vallées.', 'HIGH', 'Stress hydrique structurel : préservation prioritaire des cultures vivrières et palmeraies.', 'Micro-irrigation ultra-économe, ombrage multi-strate (modèle oasis), espèces désertiques.', 'Valorisation locale des eaux usées épurées selon capacité de la commune.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'DT' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin de Souss-Massa', 'VERY_HIGH', 'Barrages, nappes fortement déficitaires et usine de dessalement régionale.', 'Qualité variable : eau dessalée/réseau douce vs nappes locales plus salées.', 'HIGH', 'Encadrement strict de l''irrigation ; éviter impérativement les gazons classiques.', 'Flore aride/endémique (arganier, lavande découpée, cactus), paillage et goutte-à-goutte.', 'Réutilisation d''eaux traitées très pertinente pour resorts et espaces verts urbains.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'SM' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin de Guelmim-Oued Noun', 'VERY_HIGH', 'Nappes fossiles/locales limitées, faibles pluies et oueds saisonniers.', 'Salinité souvent modérée à élevée sur forages.', 'HIGH', 'Ressource très rare : chaque projet doit intégrer une forte sobriété hydrique.', 'Plantes désertiques/halophytes, paillage minéral, capteurs pour zéro gaspillage.', 'Envisageable localement si station d''épuration disponible.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'GON' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin de Sakia El Hamra', 'VERY_HIGH', 'Dessalement d''eau de mer et nappes profondes saumâtres.', 'Salinité à vérifier systématiquement sur eau non traitée ; eau réseau contrôlée.', 'HIGH', 'Priorité absolue à l''eau potable ; végétalisation ornementale sobre uniquement.', 'Couvre-sols succulents, brise-vent salins (tamaris), micro-irrigation fermée.', 'Eaux traitées recommandées pour plantations urbaines autorisées.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'LSH' ON CONFLICT (region_id) DO NOTHING;
INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) SELECT r.id, 'Bassin d''Oued Ed-Dahab', 'VERY_HIGH', 'Ressources souterraines limitées et projets de dessalement.', 'Salinité potentiellement élevée hors réseau traité ; embruns constants.', 'HIGH', 'Végétalisation raisonnée : éviter toute espèce à fort besoin en eau douce.', 'Espèces résistantes au vent et au sel, paillage minéral, irrigation goutte-à-goutte stricte.', 'Solution pertinente pour complexes hôteliers et aménagements côtiers.', (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' FROM regions r WHERE r.code = 'DOD' ON CONFLICT (region_id) DO NOTHING;
