-- V5__plant_catalogue.sql
-- Catalogue botanique normalisé : plantes, catégories, soins, eau, soleil, sol, saisons, exigences climatiques.
-- La table commerciale existante plants_catalog est conservée et reliée à plants via plant_id.

CREATE TABLE plant_categories (
    id      BIGSERIAL PRIMARY KEY,
    code    VARCHAR(30)  NOT NULL UNIQUE,
    name_fr VARCHAR(100) NOT NULL,
    name_ar VARCHAR(100) NOT NULL,
    name_en VARCHAR(100) NOT NULL
);

CREATE TABLE soil_types (
    id             BIGSERIAL PRIMARY KEY,
    code           VARCHAR(20)  NOT NULL UNIQUE,
    name_fr        VARCHAR(100) NOT NULL,
    name_ar        VARCHAR(100),
    description_fr TEXT         NOT NULL
);

CREATE TABLE plants (
    id                  BIGSERIAL PRIMARY KEY,
    slug                VARCHAR(120) NOT NULL UNIQUE,
    scientific_name     VARCHAR(150) NOT NULL UNIQUE,
    name_fr             VARCHAR(150) NOT NULL,
    name_ar             VARCHAR(150) NOT NULL,
    name_en             VARCHAR(150) NOT NULL,
    description_fr      TEXT         NOT NULL,
    category_id         BIGINT       NOT NULL REFERENCES plant_categories(id),
    flower_colors       TEXT[]       NOT NULL DEFAULT '{}',
    growth_duration     VARCHAR(200),
    ideal_temp_min_c    NUMERIC(4, 1),
    ideal_temp_max_c    NUMERIC(4, 1),
    humidity_pref       VARCHAR(10)  NOT NULL CHECK (humidity_pref IN ('LOW', 'MEDIUM', 'HIGH')),
    water_need          VARCHAR(10)  NOT NULL CHECK (water_need IN ('LOW', 'MEDIUM', 'HIGH')),
    drought_tolerance   VARCHAR(10)  NOT NULL CHECK (drought_tolerance IN ('LOW', 'MEDIUM', 'HIGH')),
    is_indoor           BOOLEAN      NOT NULL DEFAULT FALSE,
    is_outdoor          BOOLEAN      NOT NULL DEFAULT TRUE,
    is_toxic            BOOLEAN      NOT NULL DEFAULT FALSE,
    toxicity_note       TEXT,
    origin_note         TEXT,
    gbif_key            BIGINT,
    source_id           BIGINT       REFERENCES data_sources(id),
    verification_status VARCHAR(20)  NOT NULL DEFAULT 'UNVERIFIED_SEED'
        CHECK (verification_status IN ('UNVERIFIED_SEED', 'GBIF_MATCHED', 'EXPERT_VERIFIED')),
    created_at          TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    CHECK (is_indoor OR is_outdoor),
    CHECK (ideal_temp_min_c IS NULL OR ideal_temp_max_c IS NULL OR ideal_temp_min_c <= ideal_temp_max_c)
);
CREATE INDEX idx_plants_category ON plants(category_id);
CREATE INDEX idx_plants_name_fr_trgm ON plants USING gin (name_fr gin_trgm_ops);
CREATE INDEX idx_plants_name_en_trgm ON plants USING gin (name_en gin_trgm_ops);
CREATE INDEX idx_plants_sci_trgm ON plants USING gin (scientific_name gin_trgm_ops);
CREATE TRIGGER trg_plants_updated BEFORE UPDATE ON plants FOR EACH ROW EXECUTE FUNCTION set_updated_at();
COMMENT ON COLUMN plants.verification_status IS 'UNVERIFIED_SEED = saisi à la main, à valider ; GBIF_MATCHED = nom scientifique confirmé via GBIF ; EXPERT_VERIFIED = relu par un agronome.';

-- Catégories supplémentaires (many-to-many) : ex. la lavande est AROMATIC + FLOWER + MEDICINAL
CREATE TABLE plant_category_links (
    plant_id    BIGINT NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    category_id BIGINT NOT NULL REFERENCES plant_categories(id) ON DELETE CASCADE,
    PRIMARY KEY (plant_id, category_id)
);

CREATE TABLE plant_images (
    id         BIGSERIAL PRIMARY KEY,
    plant_id   BIGINT       NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    url        VARCHAR(500) NOT NULL,
    caption    VARCHAR(255),
    author     VARCHAR(200),
    license    VARCHAR(100),
    source_url VARCHAR(500),
    is_primary BOOLEAN      NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    UNIQUE (plant_id, url)
);
CREATE UNIQUE INDEX uq_plant_primary_image ON plant_images(plant_id) WHERE is_primary;

-- Entretien général (1 ligne par plante)
CREATE TABLE plant_care (
    plant_id                BIGINT PRIMARY KEY REFERENCES plants(id) ON DELETE CASCADE,
    maintenance_instructions TEXT NOT NULL,
    fertilizer_recommendation TEXT,
    pruning_instructions    TEXT,
    source_id               BIGINT REFERENCES data_sources(id)
);

-- Calendrier d'entretien : tâches par mois
CREATE TABLE plant_care_tasks (
    id        BIGSERIAL PRIMARY KEY,
    plant_id  BIGINT      NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    task_type VARCHAR(20) NOT NULL CHECK (task_type IN ('PLANT', 'FERTILIZE', 'PRUNE', 'HARVEST', 'REPOT', 'TREAT_PREVENTIVE')),
    months    SMALLINT[]  NOT NULL CHECK (cardinality(months) > 0),
    details   TEXT,
    UNIQUE (plant_id, task_type)
);

-- Besoins en eau par saison. watering_interval_days = intervalle de référence pour une plante installée,
-- en conditions « moyennes » (avant ajustement par température, pluie et sol).
CREATE TABLE plant_water_requirements (
    id                     BIGSERIAL PRIMARY KEY,
    plant_id               BIGINT      NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    season                 VARCHAR(10) NOT NULL CHECK (season IN ('WINTER', 'SPRING', 'SUMMER', 'AUTUMN')),
    watering_interval_days SMALLINT    NOT NULL CHECK (watering_interval_days BETWEEN 1 AND 90),
    moisture_preference    VARCHAR(20) NOT NULL CHECK (moisture_preference IN ('DRY_BETWEEN', 'MODERATELY_MOIST', 'CONSTANTLY_MOIST')),
    volume_l_min           NUMERIC(6, 1),
    volume_l_max           NUMERIC(6, 1),
    notes                  TEXT,
    UNIQUE (plant_id, season)
);
COMMENT ON COLUMN plant_water_requirements.volume_l_min IS 'NULL = pas de valeur fiable (dépend de la taille, du sol et du système d''arrosage).';

CREATE TABLE plant_sunlight (
    plant_id  BIGINT PRIMARY KEY REFERENCES plants(id) ON DELETE CASCADE,
    sun_level VARCHAR(20) NOT NULL CHECK (sun_level IN ('FULL_SUN', 'PARTIAL_SHADE', 'SHADE', 'BRIGHT_INDIRECT')),
    min_hours NUMERIC(3, 1),
    max_hours NUMERIC(3, 1),
    notes     TEXT
);

CREATE TABLE plant_soil_requirements (
    id           BIGSERIAL PRIMARY KEY,
    plant_id     BIGINT NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    soil_type_id BIGINT NOT NULL REFERENCES soil_types(id),
    ph_min       NUMERIC(3, 1),
    ph_max       NUMERIC(3, 1),
    drainage     VARCHAR(10) NOT NULL DEFAULT 'GOOD' CHECK (drainage IN ('GOOD', 'MODERATE', 'POOR_OK')),
    notes        TEXT,
    UNIQUE (plant_id, soil_type_id)
);

-- Saisons : floraison, plantation, taille, récolte (mois 1-12, peut chevaucher l'année)
CREATE TABLE plant_seasons (
    id          BIGSERIAL PRIMARY KEY,
    plant_id    BIGINT      NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    season_type VARCHAR(15) NOT NULL CHECK (season_type IN ('FLOWERING', 'PLANTING', 'PRUNING', 'HARVEST')),
    months      SMALLINT[]  NOT NULL CHECK (cardinality(months) > 0),
    notes       TEXT,
    UNIQUE (plant_id, season_type)
);

-- Exigences climatiques utilisées par le moteur de recommandation par ville
CREATE TABLE plant_climate_requirements (
    plant_id          BIGINT PRIMARY KEY REFERENCES plants(id) ON DELETE CASCADE,
    frost_min_c       NUMERIC(4, 1) NOT NULL,
    heat_max_c        NUMERIC(4, 1) NOT NULL,
    rainfall_min_mm   INTEGER       NOT NULL CHECK (rainfall_min_mm >= 0),
    rainfall_max_mm   INTEGER       NOT NULL,
    humidity_pref     VARCHAR(10)   NOT NULL CHECK (humidity_pref IN ('LOW', 'MEDIUM', 'HIGH')),
    needs_irrigation_below_mm INTEGER,
    chill_required_below_c    NUMERIC(4, 1),
    heat_required_above_c     NUMERIC(4, 1),
    source_id         BIGINT REFERENCES data_sources(id),
    notes             TEXT,
    CHECK (rainfall_max_mm >= rainfall_min_mm)
);
COMMENT ON COLUMN plant_climate_requirements.frost_min_c IS 'Température minimale approximative tolérée (°C) par une plante adulte.';
COMMENT ON COLUMN plant_climate_requirements.heat_max_c IS 'Température maximale approximative tolérée (°C).';
COMMENT ON COLUMN plant_climate_requirements.chill_required_below_c IS 'Plantes à besoin de froid hivernal (cèdre, pommier...) : la moyenne des minimums du mois le plus froid doit être <= cette valeur. NULL = pas d''exigence.';
COMMENT ON COLUMN plant_climate_requirements.heat_required_above_c IS 'Plantes à besoin de chaleur estivale (dattier...) : la moyenne des maximums du mois le plus chaud doit être >= cette valeur. NULL = pas d''exigence.';
COMMENT ON COLUMN plant_climate_requirements.rainfall_min_mm IS 'Pluviométrie annuelle minimale pour se passer d''irrigation régulière (mm/an).';

-- Présence documentée / adaptation connue par région (NE remplace PAS le calcul climatique par ville)
CREATE TABLE plant_regions (
    plant_id    BIGINT      NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    region_id   BIGINT      NOT NULL REFERENCES regions(id) ON DELETE CASCADE,
    presence    VARCHAR(20) NOT NULL CHECK (presence IN ('NATIVE', 'TRADITIONAL_CROP', 'WELL_ADAPTED')),
    notes       TEXT,
    source_id   BIGINT REFERENCES data_sources(id),
    PRIMARY KEY (plant_id, region_id)
);

-- Lien catalogue commercial existant -> fiche botanique
ALTER TABLE plants_catalog ADD COLUMN plant_id BIGINT REFERENCES plants(id) ON DELETE SET NULL;
CREATE INDEX idx_plants_catalog_plant ON plants_catalog(plant_id);

-- Le jardin peut contenir une plante de la fiche botanique sans équivalent commercial
ALTER TABLE garden_plants ADD COLUMN master_plant_id BIGINT REFERENCES plants(id) ON DELETE CASCADE;
ALTER TABLE garden_plants ALTER COLUMN plant_id DROP NOT NULL;
ALTER TABLE garden_plants ADD CONSTRAINT chk_garden_plants_ref CHECK (plant_id IS NOT NULL OR master_plant_id IS NOT NULL);
CREATE INDEX idx_garden_plants_master ON garden_plants(master_plant_id);
 select * from plant_categories;