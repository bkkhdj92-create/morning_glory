-- V2__iot_and_plants.sql
-- Capteurs IoT, relevés télémétriques, catalogue des plantes et interventions jardiniers

CREATE TABLE devices (
    id BIGSERIAL PRIMARY KEY,
    zone_id BIGINT NOT NULL REFERENCES zones(id) ON DELETE CASCADE,
    device_uid VARCHAR(100) NOT NULL UNIQUE,
    device_type VARCHAR(30) NOT NULL CHECK (device_type IN ('SOIL_MOISTURE', 'FLOW_METER', 'WEATHER_STATION', 'IP_CAMERA')),
    protocol VARCHAR(30) NOT NULL CHECK (protocol IN ('HTTP_REST', 'MQTT_BRIDGE', 'RTSP_STREAM')),
    stream_url VARCHAR(500),
    device_api_key VARCHAR(120),
    status VARCHAR(20) NOT NULL DEFAULT 'ONLINE' CHECK (status IN ('ONLINE', 'OFFLINE', 'MAINTENANCE')),
    last_seen_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE sensor_readings (
    id BIGSERIAL PRIMARY KEY,
    device_id BIGINT NOT NULL REFERENCES devices(id) ON DELETE CASCADE,
    zone_id BIGINT NOT NULL REFERENCES zones(id) ON DELETE CASCADE,
    soil_moisture_pct NUMERIC(5, 2),
    temperature_c NUMERIC(5, 2),
    air_humidity_pct NUMERIC(5, 2),
    water_flow_lpm NUMERIC(6, 2) DEFAULT 0.00,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE plants_catalog (
    id BIGSERIAL PRIMARY KEY,
    name_fr VARCHAR(150) NOT NULL,
    name_ar VARCHAR(150) NOT NULL,
    scientific_name VARCHAR(150) NOT NULL,
    category VARCHAR(30) NOT NULL CHECK (category IN ('FLEUR', 'ARBUSTE', 'ARBRE', 'AROMATIQUE', 'GAZON')),
    water_need VARCHAR(20) NOT NULL CHECK (water_need IN ('FAIBLE', 'MOYEN', 'ELEVE')),
    sun_exposure VARCHAR(100) NOT NULL,
    climate_suitability VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    care_tips TEXT NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    price_mad NUMERIC(10, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE garden_plants (
    id BIGSERIAL PRIMARY KEY,
    garden_id BIGINT NOT NULL REFERENCES gardens(id) ON DELETE CASCADE,
    zone_id BIGINT REFERENCES zones(id) ON DELETE SET NULL,
    plant_id BIGINT NOT NULL REFERENCES plants_catalog(id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL DEFAULT 1,
    planted_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE gardener_requests (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    garden_id BIGINT NOT NULL REFERENCES gardens(id) ON DELETE CASCADE,
    service_type VARCHAR(40) NOT NULL CHECK (service_type IN ('INSTALLATION_IOT', 'ENTRETIEN', 'DIAGNOSTIC_TERRAIN', 'PLANTATION')),
    preferred_date DATE NOT NULL,
    notes TEXT,
    status VARCHAR(25) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'ASSIGNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
    assigned_gardener_name VARCHAR(150),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_devices_zone_id ON devices(zone_id);
CREATE INDEX idx_sensor_readings_zone_recorded ON sensor_readings(zone_id, recorded_at DESC);
CREATE INDEX idx_sensor_readings_device_recorded ON sensor_readings(device_id, recorded_at DESC);
CREATE INDEX idx_garden_plants_garden ON garden_plants(garden_id);
CREATE INDEX idx_gardener_requests_user_status ON gardener_requests(user_id, status);
