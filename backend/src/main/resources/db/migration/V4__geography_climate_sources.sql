-- V4__geography_climate_sources.sql
-- Extensions, sources de données, régions/villes du Maroc, zones climatiques et données climatiques.

CREATE EXTENSION IF NOT EXISTS pg_trgm;
CREATE EXTENSION IF NOT EXISTS unaccent;

-- Fonction utilitaire : met à jour updated_at automatiquement
CREATE OR REPLACE FUNCTION set_updated_at() RETURNS trigger AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ---------------------------------------------------------------------------
-- Traçabilité des sources (nom, URL, licence, date) : exigé pour toute donnée importée
-- ---------------------------------------------------------------------------
CREATE TABLE data_sources (
    id           BIGSERIAL PRIMARY KEY,
    code         VARCHAR(60)  NOT NULL UNIQUE,
    name         VARCHAR(200) NOT NULL,
    url          VARCHAR(500),
    license      VARCHAR(200),
    retrieved_at DATE,
    notes        TEXT,
    created_at   TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
COMMENT ON TABLE data_sources IS 'Origine de chaque jeu de données. retrieved_at NULL = non téléchargé depuis l''URL (valeurs saisies à la main, à vérifier).';

-- ---------------------------------------------------------------------------
-- Géographie
-- ---------------------------------------------------------------------------
CREATE TABLE climate_zones (
    id                    BIGSERIAL PRIMARY KEY,
    code                  VARCHAR(10)  NOT NULL UNIQUE,
    name_fr               VARCHAR(150) NOT NULL,
    name_ar               VARCHAR(150),
    name_en               VARCHAR(150),
    description_fr        TEXT         NOT NULL,
    classification_system VARCHAR(40)  NOT NULL DEFAULT 'Köppen-Geiger'
);

CREATE TABLE regions (
    id           BIGSERIAL PRIMARY KEY,
    code         VARCHAR(10)  NOT NULL UNIQUE,
    name_fr      VARCHAR(150) NOT NULL UNIQUE,
    name_ar      VARCHAR(150) NOT NULL,
    name_en      VARCHAR(150),
    capital_city VARCHAR(100)
);

CREATE TABLE cities (
    id                        BIGSERIAL PRIMARY KEY,
    region_id                 BIGINT       NOT NULL REFERENCES regions(id) ON DELETE RESTRICT,
    slug                      VARCHAR(80)  NOT NULL UNIQUE,
    name_fr                   VARCHAR(120) NOT NULL,
    name_ar                   VARCHAR(120) NOT NULL,
    latitude                  NUMERIC(8, 5) NOT NULL CHECK (latitude BETWEEN -90 AND 90),
    longitude                 NUMERIC(8, 5) NOT NULL CHECK (longitude BETWEEN -180 AND 180),
    altitude_m                INTEGER,
    altitude_is_approx        BOOLEAN      NOT NULL DEFAULT TRUE,
    climate_zone_id           BIGINT       REFERENCES climate_zones(id),
    climate_zone_is_estimated BOOLEAN      NOT NULL DEFAULT TRUE,
    is_regional_capital       BOOLEAN      NOT NULL DEFAULT FALSE,
    UNIQUE (region_id, name_fr)
);
CREATE INDEX idx_cities_region ON cities(region_id);
CREATE INDEX idx_cities_name_trgm ON cities USING gin (name_fr gin_trgm_ops);

-- ---------------------------------------------------------------------------
-- Données climatiques.
-- ANNUAL : temp_min_c = moyenne des minimums du mois le plus froid,
--          temp_max_c = moyenne des maximums du mois le plus chaud.
-- MONTHLY: moyennes journalières min/max du mois.
-- ---------------------------------------------------------------------------
CREATE TABLE climate_data (
    id               BIGSERIAL PRIMARY KEY,
    city_id          BIGINT      NOT NULL REFERENCES cities(id) ON DELETE CASCADE,
    period_type      VARCHAR(10) NOT NULL CHECK (period_type IN ('ANNUAL', 'MONTHLY')),
    month            SMALLINT    CHECK (month BETWEEN 1 AND 12),
    temp_mean_c      NUMERIC(5, 2),
    temp_min_c       NUMERIC(5, 2),
    temp_max_c       NUMERIC(5, 2),
    abs_min_c        NUMERIC(5, 2),
    abs_max_c        NUMERIC(5, 2),
    rainfall_mm      NUMERIC(7, 1) CHECK (rainfall_mm >= 0),
    humidity_pct     NUMERIC(5, 2) CHECK (humidity_pct BETWEEN 0 AND 100),
    reference_period VARCHAR(30),
    is_estimated     BOOLEAN     NOT NULL DEFAULT TRUE,
    source_id        BIGINT      REFERENCES data_sources(id),
    notes            TEXT,
    created_at       TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CHECK ((period_type = 'ANNUAL' AND month IS NULL) OR (period_type = 'MONTHLY' AND month IS NOT NULL))
);
CREATE UNIQUE INDEX uq_climate_city_period ON climate_data (city_id, period_type, COALESCE(month, 0));
CREATE INDEX idx_climate_city ON climate_data(city_id);
COMMENT ON COLUMN climate_data.is_estimated IS 'TRUE = ordre de grandeur saisi à la main ; FALSE = importé d''une source mesurée (Open-Meteo, DGM...).';
