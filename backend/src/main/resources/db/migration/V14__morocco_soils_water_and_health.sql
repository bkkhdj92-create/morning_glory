-- V14__morocco_soils_water_and_health.sql
-- Itération 2 : extensions i18n (FR/AR/EN), bénéfices plantes, précautions santé,
-- profils sols et eau pour les 12 régions du Maroc, et sources officielles (à vérifier).

-- 1. Colonnes supplémentaires sur plants (sans casser V5)
ALTER TABLE plants ADD COLUMN IF NOT EXISTS description_ar    TEXT;
ALTER TABLE plants ADD COLUMN IF NOT EXISTS description_en    TEXT;
ALTER TABLE plants ADD COLUMN IF NOT EXISTS benefits          TEXT[] NOT NULL DEFAULT '{}';
ALTER TABLE plants ADD COLUMN IF NOT EXISTS salt_tolerance    VARCHAR(10);
ALTER TABLE plants ADD COLUMN IF NOT EXISTS mature_size_label VARCHAR(120);
ALTER TABLE plants ADD COLUMN IF NOT EXISTS is_endemic_morocco BOOLEAN NOT NULL DEFAULT FALSE;

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname = 'plants_salt_tolerance_check') THEN
        ALTER TABLE plants ADD CONSTRAINT plants_salt_tolerance_check
            CHECK (salt_tolerance IS NULL OR salt_tolerance IN ('LOW', 'MEDIUM', 'HIGH'));
    END IF;
END $$;

-- 2. Colonnes i18n supplémentaires sur diseases, soil_types, cities
ALTER TABLE diseases ADD COLUMN IF NOT EXISTS description_ar   TEXT;
ALTER TABLE diseases ADD COLUMN IF NOT EXISTS description_en   TEXT;
ALTER TABLE diseases ADD COLUMN IF NOT EXISTS warning_signs_ar TEXT;
ALTER TABLE diseases ADD COLUMN IF NOT EXISTS warning_signs_en TEXT;

ALTER TABLE soil_types ADD COLUMN IF NOT EXISTS name_en        VARCHAR(100);
ALTER TABLE soil_types ADD COLUMN IF NOT EXISTS description_ar TEXT;
ALTER TABLE soil_types ADD COLUMN IF NOT EXISTS description_en TEXT;

ALTER TABLE cities ADD COLUMN IF NOT EXISTS name_en VARCHAR(120);

-- Traductions EN/AR pour les types de sols existants
UPDATE soil_types SET name_en = 'Sandy',
    description_ar = 'تربة خفيفة وجيدة الصرف، قليلة الاحتفاظ بالماء والعناصر الغذائية، وتسخن بسرعة.',
    description_en = 'Light, very well-draining soil with low water and nutrient retention; warms up quickly.'
WHERE code = 'SANDY' AND name_en IS NULL;

UPDATE soil_types SET name_en = 'Loamy',
    description_ar = 'تربة متوازنة تجمع بين الرمل والطمي والطين مع صرف واحتفاظ جيدين بالرطوبة.',
    description_en = 'Balanced soil mixing sand, silt, and clay with good drainage and moisture retention.'
WHERE code = 'LOAMY' AND name_en IS NULL;

UPDATE soil_types SET name_en = 'Clay',
    description_ar = 'تربة ثقيلة تحتفظ بالماء، بطيئة السخونة، وقد تسبب اختناق الجذور إذا كان الصرف ضعيفاً.',
    description_en = 'Heavy water-retentive soil that warms slowly; risk of root rot if drainage is poor.'
WHERE code = 'CLAY' AND name_en IS NULL;

UPDATE soil_types SET name_en = 'Calcareous',
    description_ar = 'تربة غنية بالكلس ذات حموضة مرتفعة (pH غالباً > 7.5)، قد تسبب اصفراراً بسبب نقص الحديد.',
    description_en = 'Lime-rich alkaline soil (pH often > 7.5); risk of iron chlorosis for sensitive plants.'
WHERE code = 'CALCAREOUS' AND name_en IS NULL;

UPDATE soil_types SET name_en = 'Rocky',
    description_ar = 'تربة حجرية شديدة الصرف وفقيرة بالمادة العضوية.',
    description_en = 'Stony, fast-draining soil low in organic matter.'
WHERE code = 'ROCKY' AND name_en IS NULL;

UPDATE soil_types SET name_en = 'Humus-rich',
    description_ar = 'تربة غنية بالمادة العضوية (سماد عضوي)، خصبة ومنعشة.',
    description_en = 'Organic-rich, fertile soil that stays cool and holds moisture well.'
WHERE code = 'HUMUS' AND name_en IS NULL;

UPDATE soil_types SET name_en = 'Potting mix',
    description_ar = 'خليط خفيف مخصص للنباتات في الأصص والداخل.',
    description_en = 'Light growing medium for containers and indoor plants.'
WHERE code = 'POTTING' AND name_en IS NULL;

INSERT INTO soil_types (code, name_fr, name_ar, name_en, description_fr, description_ar, description_en)
VALUES (
    'SALINE',
    'Salin / littoral',
    'ملحية / ساحلية',
    'Saline / coastal',
    'Sol marqué par les embruns marins ou une eau d''irrigation légèrement salée ; privilégier des espèces tolérantes au sel.',
    'تربة متأثرة برذاذ البحر أو مياه سقي مائلة للملوحة؛ يُنصح بأنواع متحملة للملوحة.',
    'Soil affected by sea spray or slightly saline irrigation water; favor salt-tolerant species.'
)
ON CONFLICT (code) DO NOTHING;

-- 3. Table des précautions santé par plante (allergies, asthme, peau, enfants, animaux)
CREATE TABLE IF NOT EXISTS plant_health_precautions (
    id                  BIGSERIAL PRIMARY KEY,
    plant_id            BIGINT      NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    precaution_type     VARCHAR(25) NOT NULL CHECK (precaution_type IN
        ('POLLEN_ALLERGY', 'ASTHMA', 'SKIN_IRRITANT', 'CHILD_TOXIC', 'PET_TOXIC', 'FRAGILE_PERSONS')),
    severity            VARCHAR(10) NOT NULL CHECK (severity IN ('LOW', 'MEDIUM', 'HIGH')),
    note_fr             TEXT        NOT NULL,
    note_ar             TEXT,
    note_en             TEXT,
    source_id           BIGINT      REFERENCES data_sources(id),
    verification_status VARCHAR(20) NOT NULL DEFAULT 'TO_VERIFY'
        CHECK (verification_status IN ('TO_VERIFY', 'VERIFIED')),
    created_at          TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (plant_id, precaution_type)
);
CREATE INDEX IF NOT EXISTS idx_plant_health_plant ON plant_health_precautions(plant_id);
CREATE INDEX IF NOT EXISTS idx_plant_health_type ON plant_health_precautions(precaution_type);

-- 4. Profils de sols par région du Maroc
CREATE TABLE IF NOT EXISTS region_soil_profiles (
    id                  BIGSERIAL PRIMARY KEY,
    region_id           BIGINT       NOT NULL REFERENCES regions(id) ON DELETE CASCADE,
    soil_type_id        BIGINT       REFERENCES soil_types(id) ON DELETE SET NULL,
    dominance           VARCHAR(15)  NOT NULL DEFAULT 'COMMON' CHECK (dominance IN ('DOMINANT', 'COMMON', 'LOCAL')),
    texture_fr          VARCHAR(150) NOT NULL,
    ph_note             VARCHAR(100) NOT NULL DEFAULT 'À vérifier localement (analyse de sol recommandée)',
    drainage_level      VARCHAR(12)  NOT NULL CHECK (drainage_level IN ('LOW', 'MEDIUM', 'HIGH', 'VARIABLE')),
    salinity_risk       VARCHAR(12)  NOT NULL CHECK (salinity_risk IN ('LOW', 'MEDIUM', 'HIGH')),
    amendments_fr       TEXT         NOT NULL,
    amendments_ar       TEXT,
    amendments_en       TEXT,
    source_id           BIGINT       REFERENCES data_sources(id),
    verification_status VARCHAR(20)  NOT NULL DEFAULT 'TO_VERIFY'
        CHECK (verification_status IN ('TO_VERIFY', 'VERIFIED')),
    UNIQUE (region_id, soil_type_id)
);
CREATE INDEX IF NOT EXISTS idx_region_soil_region ON region_soil_profiles(region_id);

-- 5. Profils eau par région / bassin hydraulique du Maroc (qualitatifs, zéro faux chiffre)
CREATE TABLE IF NOT EXISTS region_water_profiles (
    id                      BIGSERIAL PRIMARY KEY,
    region_id               BIGINT       NOT NULL UNIQUE REFERENCES regions(id) ON DELETE CASCADE,
    basin_name              VARCHAR(180) NOT NULL,
    water_stress_level      VARCHAR(12)  NOT NULL CHECK (water_stress_level IN ('LOW', 'MEDIUM', 'HIGH', 'VERY_HIGH')),
    main_source_fr          TEXT         NOT NULL,
    main_source_ar          TEXT,
    main_source_en          TEXT,
    irrigation_quality_fr   TEXT         NOT NULL,
    irrigation_quality_ar   TEXT,
    irrigation_quality_en   TEXT,
    salinity_hardness_level VARCHAR(12)  NOT NULL CHECK (salinity_hardness_level IN ('LOW', 'MEDIUM', 'HIGH', 'VARIABLE')),
    restrictions_fr         TEXT         NOT NULL,
    restrictions_ar         TEXT,
    restrictions_en         TEXT,
    saving_methods_fr       TEXT         NOT NULL,
    saving_methods_ar       TEXT,
    saving_methods_en       TEXT,
    treated_water_reuse_fr  TEXT,
    source_id               BIGINT       REFERENCES data_sources(id),
    verification_status     VARCHAR(20)  NOT NULL DEFAULT 'TO_VERIFY'
        CHECK (verification_status IN ('TO_VERIFY', 'VERIFIED')),
    updated_at              TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

-- 6. Nouvelles sources officielles à référencer (retrieved_at NULL = à vérifier par l'équipe)
INSERT INTO data_sources (code, name, url, license, retrieved_at, notes) VALUES
('HCP_MAROC', 'Haut-Commissariat au Plan (HCP Maroc)', 'https://www.hcp.ma', 'Consultation publique / attribution', NULL, 'Référence officielle pour le découpage territorial et les données régionales au Maroc.'),
('MIN_AGRI_MAROC', 'Ministère de l''Agriculture, de la Pêche Maritime, du Développement Rural et des Eaux et Forêts', 'https://www.agriculture.gov.ma', 'Source officielle publique', NULL, 'Référence nationale sur les cultures, sols agricoles et programmes d''irrigation économe.'),
('ABH_MAROC', 'Agences de Bassins Hydrauliques du Maroc (Ministère de l''Équipement et de l''Eau)', 'https://www.equipement.gov.ma', 'Source officielle publique', NULL, 'Référence officielle pour les bassins hydrauliques, stress hydrique et restrictions d''eau.'),
('ONEE_MAROC', 'ONEE — Office National de l''Électricité et de l''Eau Potable', 'http://www.onee.ma', 'Source officielle publique', NULL, 'Référence qualité de l''eau et réutilisation des eaux usées épurées.'),
('FAO_SOILS', 'FAO — Soils Portal & EcoCrop / Irrigation Water Quality', 'https://www.fao.org/soils-portal', 'Attribution requise', NULL, 'Références internationales sur textures de sol, drainage, salinité et gestion de l''irrigation.'),
('ASPCA_TOXIC', 'ASPCA Animal Poison Control — Toxic & Non-Toxic Plants', 'https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants', 'Référence informative (non commerciale)', NULL, 'Référence recommandée pour vérifier la toxicité animale des plantes (à recouper par l''équipe).')
ON CONFLICT (code) DO NOTHING;

-- Catégories botaniques additionnelles pour couvrir l'ensemble des familles demandées
INSERT INTO plant_categories (code, name_fr, name_ar, name_en) VALUES
('CLIMBER', 'Plantes grimpantes', 'نباتات متسلقة', 'Climbing plants'),
('PALM', 'Palmiers', 'نخيل', 'Palms'),
('SHRUB', 'Arbustes', 'شجيرات', 'Shrubs'),
('GROUNDCOVER', 'Gazons & couvre-sols', 'عشب ونباتات مغطية للتربة', 'Lawns & groundcovers'),
('AQUATIC', 'Plantes aquatiques', 'نباتات مائية', 'Aquatic plants'),
('ENDEMIC', 'Flore locale / endémique Maroc', 'نباتات محلية ومستوطنة بالمغرب', 'Moroccan native & endemic flora')
ON CONFLICT (code) DO NOTHING;
