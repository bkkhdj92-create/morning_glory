-- V1__init_schema.sql
-- Schéma initial Morning Glory : utilisateurs, jardins, zones, journaux d'arrosage et alertes

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(180) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(40),
    city VARCHAR(100) NOT NULL DEFAULT 'Tétouan',
    role VARCHAR(30) NOT NULL DEFAULT 'ROLE_USER' CHECK (role IN ('ROLE_USER', 'ROLE_ADMIN')),
    language_pref VARCHAR(5) NOT NULL DEFAULT 'FR' CHECK (language_pref IN ('FR', 'AR')),
    enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE gardens (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL DEFAULT 'Tétouan',
    surface_m2 NUMERIC(10, 2) NOT NULL DEFAULT 100.00,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE zones (
    id BIGSERIAL PRIMARY KEY,
    garden_id BIGINT NOT NULL REFERENCES gardens(id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    soil_type VARCHAR(80) NOT NULL DEFAULT 'Argilo-calcaire',
    moisture_threshold NUMERIC(5, 2) NOT NULL DEFAULT 30.00,
    auto_irrigation_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE irrigation_logs (
    id BIGSERIAL PRIMARY KEY,
    zone_id BIGINT NOT NULL REFERENCES zones(id) ON DELETE CASCADE,
    trigger_type VARCHAR(30) NOT NULL CHECK (trigger_type IN ('MANUAL', 'AUTO_RULE', 'AI_RECOMMENDATION')),
    duration_seconds INTEGER NOT NULL CHECK (duration_seconds > 0),
    water_used_liters NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE alerts (
    id BIGSERIAL PRIMARY KEY,
    garden_id BIGINT NOT NULL REFERENCES gardens(id) ON DELETE CASCADE,
    zone_id BIGINT REFERENCES zones(id) ON DELETE SET NULL,
    alert_type VARCHAR(30) NOT NULL CHECK (alert_type IN ('DRY_SOIL', 'WATER_LEAK', 'DEVICE_OFFLINE', 'PLANT_DISEASE')),
    severity VARCHAR(20) NOT NULL CHECK (severity IN ('INFO', 'WARNING', 'CRITICAL')),
    message TEXT NOT NULL,
    is_resolved BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_gardens_user_id ON gardens(user_id);
CREATE INDEX idx_zones_garden_id ON zones(garden_id);
CREATE INDEX idx_irrigation_logs_zone_created ON irrigation_logs(zone_id, created_at DESC);
CREATE INDEX idx_alerts_garden_resolved ON alerts(garden_id, is_resolved, created_at DESC);
