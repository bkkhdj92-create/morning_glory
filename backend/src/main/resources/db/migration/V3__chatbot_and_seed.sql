-- V3__chatbot_and_seed.sql
-- Table chatbot IA et données initiales Morning Glory (Tétouan, Maroc)

CREATE TABLE chat_messages (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    sender VARCHAR(10) NOT NULL CHECK (sender IN ('USER', 'BOT')),
    message_text TEXT NOT NULL,
    context_snapshot TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_chat_messages_user_created ON chat_messages(user_id, created_at ASC);

-- Comptes démo (les hashes BOOTSTRAP_BCRYPT_* sont encodés par DemoCredentialBootstrap au premier démarrage)
INSERT INTO users (full_name, email, password_hash, phone, city, role, language_pref, enabled) VALUES
('Youssef El Amrani', 'admin@morningglory.ma', 'BOOTSTRAP_BCRYPT_Admin123!', '+212 6 61 45 22 10', 'Tétouan', 'ROLE_ADMIN', 'FR', TRUE),
('Salma Bennani', 'client@morningglory.ma', 'BOOTSTRAP_BCRYPT_Client123!', '+212 6 62 78 91 34', 'Tétouan', 'ROLE_USER', 'FR', TRUE);

-- Jardin de démonstration à Tétouan
INSERT INTO gardens (user_id, name, city, surface_m2)
SELECT id, 'Villa Liseron - Tétouan', 'Tétouan', 320.00
FROM users WHERE email = 'client@morningglory.ma';

-- 2 Zones du jardin
INSERT INTO zones (garden_id, name, soil_type, moisture_threshold, auto_irrigation_enabled)
SELECT g.id, 'Zone 1 - Pelouse & Bordures', 'Limoneux fertile', 32.00, TRUE
FROM gardens g WHERE g.name = 'Villa Liseron - Tétouan';

INSERT INTO zones (garden_id, name, soil_type, moisture_threshold, auto_irrigation_enabled)
SELECT g.id, 'Zone 2 - Rosiers, Jasmin & Agrumes', 'Argilo-calcaire drainant', 28.00, TRUE
FROM gardens g WHERE g.name = 'Villa Liseron - Tétouan';

-- 4 Capteurs IoT + 1 Caméra IP simulée
INSERT INTO devices (zone_id, device_uid, device_type, protocol, stream_url, device_api_key, status, last_seen_at)
SELECT z.id, 'MG-SENS-001', 'SOIL_MOISTURE', 'MQTT_BRIDGE', NULL, 'mg-key-sens-001', 'ONLINE', NOW()
FROM zones z WHERE z.name = 'Zone 1 - Pelouse & Bordures';

INSERT INTO devices (zone_id, device_uid, device_type, protocol, stream_url, device_api_key, status, last_seen_at)
SELECT z.id, 'MG-FLOW-002', 'FLOW_METER', 'HTTP_REST', NULL, 'mg-key-flow-002', 'ONLINE', NOW()
FROM zones z WHERE z.name = 'Zone 1 - Pelouse & Bordures';

INSERT INTO devices (zone_id, device_uid, device_type, protocol, stream_url, device_api_key, status, last_seen_at)
SELECT z.id, 'MG-WETH-003', 'WEATHER_STATION', 'HTTP_REST', NULL, 'mg-key-weth-003', 'ONLINE', NOW()
FROM zones z WHERE z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes';

INSERT INTO devices (zone_id, device_uid, device_type, protocol, stream_url, device_api_key, status, last_seen_at)
SELECT z.id, 'MG-SENS-004', 'SOIL_MOISTURE', 'MQTT_BRIDGE', NULL, 'mg-key-sens-004', 'ONLINE', NOW()
FROM zones z WHERE z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes';

INSERT INTO devices (zone_id, device_uid, device_type, protocol, stream_url, device_api_key, status, last_seen_at)
SELECT z.id, 'MG-CAM-001', 'IP_CAMERA', 'RTSP_STREAM', 'https://images.unsplash.com/photo-1558904541-efa843a96f01?auto=format&fit=crop&w=1000&q=80', 'mg-key-cam-001', 'ONLINE', NOW()
FROM zones z WHERE z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes';

-- Historique initial de relevés sur 24h pour courbes immédiates
INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 46.5, 21.8, 64.0, 0.0, NOW() - INTERVAL '18 hours'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-001';

INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 43.2, 24.1, 59.0, 0.0, NOW() - INTERVAL '12 hours'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-001';

INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 39.8, 25.4, 56.0, 0.0, NOW() - INTERVAL '6 hours'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-001';

INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 48.0, 22.5, 62.0, 0.0, NOW() - INTERVAL '1 hour'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-001';

INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 41.0, 22.0, 61.0, 0.0, NOW() - INTERVAL '16 hours'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-004';

INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 37.5, 24.8, 55.0, 0.0, NOW() - INTERVAL '8 hours'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-004';

INSERT INTO sensor_readings (device_id, zone_id, soil_moisture_pct, temperature_c, air_humidity_pct, water_flow_lpm, recorded_at)
SELECT d.id, z.id, 44.2, 23.1, 60.0, 0.0, NOW() - INTERVAL '1 hour'
FROM devices d JOIN zones z ON d.zone_id = z.id WHERE d.device_uid = 'MG-SENS-004';

-- Journaux d'arrosage des 7 derniers jours
INSERT INTO irrigation_logs (zone_id, trigger_type, duration_seconds, water_used_liters, created_at)
SELECT z.id, 'AUTO_RULE', 120, 24.0, NOW() - INTERVAL '6 days' FROM zones z WHERE z.name = 'Zone 1 - Pelouse & Bordures';
INSERT INTO irrigation_logs (zone_id, trigger_type, duration_seconds, water_used_liters, created_at)
SELECT z.id, 'AI_RECOMMENDATION', 90, 18.0, NOW() - INTERVAL '4 days' FROM zones z WHERE z.name = 'Zone 1 - Pelouse & Bordures';
INSERT INTO irrigation_logs (zone_id, trigger_type, duration_seconds, water_used_liters, created_at)
SELECT z.id, 'AUTO_RULE', 110, 22.0, NOW() - INTERVAL '2 days' FROM zones z WHERE z.name = 'Zone 1 - Pelouse & Bordures';
INSERT INTO irrigation_logs (zone_id, trigger_type, duration_seconds, water_used_liters, created_at)
SELECT z.id, 'MANUAL', 60, 12.0, NOW() - INTERVAL '1 day' FROM zones z WHERE z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes';
INSERT INTO irrigation_logs (zone_id, trigger_type, duration_seconds, water_used_liters, created_at)
SELECT z.id, 'AI_RECOMMENDATION', 75, 15.0, NOW() - INTERVAL '3 days' FROM zones z WHERE z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes';

-- Catalogue de 12 plantes méditerranéennes & marocaines (avec images Unsplash libres de droits)
INSERT INTO plants_catalog (name_fr, name_ar, scientific_name, category, water_need, sun_exposure, climate_suitability, description, care_tips, image_url, price_mad) VALUES
(
    'Liseron bleu (Morning Glory)',
    'لبلاب أزرق (مجد الصباح)',
    'Ipomoea tricolor',
    'FLEUR',
    'MOYEN',
    'Plein soleil',
    'Tétouan, Tanger, Rabat, Casablanca',
    'Fleur emblématique de Morning Glory : ses corolles bleu-violet s''ouvrent chaque matin à l''aube et se referment l''après-midi.',
    'Installer un treillis pour favoriser la grimpée. Arroser régulièrement sans détremper le sol.',
    'https://images.unsplash.com/photo-1597848212624-a19eb35e2651?auto=format&fit=crop&w=800&q=80',
    65.00
),
(
    'Bougainvillier pourpre',
    'جهنمية أرجوانية',
    'Bougainvillea spectabilis',
    'ARBUSTE',
    'FAIBLE',
    'Plein soleil',
    'Tétouan, Tanger, Marrakech, Agadir',
    'Arbuste grimpant méditerranéen très résistant à la chaleur et aux embruns du littoral nord-marocain.',
    'Réduire l''arrosage en hiver. Tailler légèrement après la floraison estivale.',
    'https://images.unsplash.com/photo-1589923188900-85dae523342b?auto=format&fit=crop&w=800&q=80',
    120.00
),
(
    'Jasmin du Maroc',
    'ياسمين مغربي',
    'Jasminum grandiflorum',
    'ARBUSTE',
    'MOYEN',
    'Soleil à mi-ombre',
    'Tétouan, Tanger, Fès, Rabat',
    'Plante grimpante parfumée incontournable des patios et jardins marocains, offrant une floraison blanche abondante.',
    'Pailler le pied en été pour conserver la fraîcheur et enrichir en compost au printemps.',
    'https://images.unsplash.com/photo-1627483262769-04d0a74014a6?auto=format&fit=crop&w=800&q=80',
    95.00
),
(
    'Olivier méditerranéen',
    'زيتون متوسطي',
    'Olea europaea',
    'ARBRE',
    'FAIBLE',
    'Plein soleil',
    'Tétouan, Fès, Meknès, Marrakech',
    'Arbre millénaire symbole de sobriété hydrique, parfait pour structurer un jardin marocain durable.',
    'Sol impérativement bien drainé. Arrosage espacé mais profond durant les deux premières années.',
    'https://images.unsplash.com/photo-1509144830370-3b2d92c46103?auto=format&fit=crop&w=800&q=80',
    380.00
),
(
    'Lavande dentée',
    'خزامى متوسطية',
    'Lavandula dentata',
    'AROMATIQUE',
    'FAIBLE',
    'Plein soleil',
    'Tétouan, Tanger, Rabat, Ifrane',
    'Sous-arbrisseau aromatique aux épis violets parfumés qui attire les pollinisateurs et demande très peu d''eau.',
    'Tailler d''un tiers après la floraison pour garder un port compact. Éviter l''excès d''humidité.',
    'https://images.unsplash.com/photo-1499002238440-d264edd596ec?auto=format&fit=crop&w=800&q=80',
    45.00
),
(
    'Géranium zonale',
    'إبرة الراعي',
    'Pelargonium zonale',
    'FLEUR',
    'FAIBLE',
    'Soleil vif',
    'Tétouan, Rabat, Casablanca, Essaouira',
    'Floraison généreuse du printemps à l''automne, idéale pour les bordures ensoleillées et jardinières.',
    'Supprimer les fleurs fanées régulièrement et arroser au pied sans mouiller le feuillage.',
    'https://images.unsplash.com/photo-1596547609652-9cf5d8d76921?auto=format&fit=crop&w=800&q=80',
    40.00
),
(
    'Menthe marocaine (Naânaâ)',
    'نعناع مغربي',
    'Mentha spicata',
    'AROMATIQUE',
    'ELEVE',
    'Mi-ombre à soleil doux',
    'Tétouan, Tanger, Meknès, Rabat',
    'Variété traditionnelle au parfum intense utilisée pour le thé à la menthe, très vigoureuse avec un suivi d''humidité.',
    'Maintenir le sol frais grâce au capteur d''humidité et tailler fréquemment pour stimuler les jeunes pousses.',
    'https://images.unsplash.com/photo-1628556270448-4d4e4148e1b1?auto=format&fit=crop&w=800&q=80',
    25.00
),
(
    'Hibiscus rose de Chine',
    'خطمي صيني (هيبسكوس)',
    'Hibiscus rosa-sinensis',
    'ARBUSTE',
    'MOYEN',
    'Plein soleil',
    'Tétouan, Tanger, Casablanca, Agadir',
    'Arbuste tropical à grandes fleurs spectaculaires apportant une touche colorée toute la belle saison.',
    'Protéger des vents froids en hiver et surveiller l''apparition de pucerons via la caméra IA.',
    'https://images.unsplash.com/photo-1565011523534-747a8601f10a?auto=format&fit=crop&w=800&q=80',
    110.00
),
(
    'Laurier-rose',
    'دفلى متوسطية',
    'Nerium oleander',
    'ARBUSTE',
    'FAIBLE',
    'Plein soleil',
    'Tétouan, Tanger, Rabat, Marrakech',
    'Arbuste rustique extrêmement résistant à la sécheresse et à la chaleur urbaine.',
    'Arrosage modéré la première année puis très espacé. Idéal en haie brise-vue.',
    'https://images.unsplash.com/photo-1591857177580-dc82b9ac4e1e?auto=format&fit=crop&w=800&q=80',
    85.00
),
(
    'Citronnier des 4 saisons',
    'شجرة الحامض',
    'Citrus limon',
    'ARBRE',
    'MOYEN',
    'Plein soleil abrité',
    'Tétouan, Tanger, Rabat, Marrakech',
    'Agrume productif offrant fleurs parfumées et citrons toute l''année dans le climat doux du nord du Maroc.',
    'Arrosage goutte-à-goutte régulier en été et apport d''engrais spécial agrumes au printemps.',
    'https://images.unsplash.com/photo-1587049352846-4a222e784d38?auto=format&fit=crop&w=800&q=80',
    240.00
),
(
    'Gazania soleil',
    'غازانيا مشمسة',
    'Gazania rigens',
    'GAZON',
    'FAIBLE',
    'Plein soleil',
    'Tétouan, Tanger, Marrakech, Agadir',
    'Couvre-sol fleuri très économe en eau, alternative écologique au gazon gourmand sur les talus ensoleillés.',
    'Supporte très bien les sols secs et sablonneux. Se referme le soir et s''ouvre au soleil.',
    'https://images.unsplash.com/photo-1560717789-0ac7c58ac90a?auto=format&fit=crop&w=800&q=80',
    35.00
),
(
    'Rosier de Damas',
    'ورد دمشقي (الورد البلدي)',
    'Rosa damascena',
    'FLEUR',
    'MOYEN',
    'Plein soleil',
    'Tétouan, Fès, Kelaat M''Gouna, Rabat',
    'Rosier parfumé emblématique du Maroc, réputé pour ses pétales délicats et son parfum puissant.',
    'Arroser au pied tôt le matin pour prévenir l''oïdium. Taille annuelle en fin d''hiver.',
    'https://images.unsplash.com/photo-1518709594023-6eab9bab7b23?auto=format&fit=crop&w=800&q=80',
    90.00
);

-- Plantes déjà présentes dans le jardin de démo
INSERT INTO garden_plants (garden_id, zone_id, plant_id, quantity)
SELECT g.id, z.id, p.id, 4
FROM gardens g
JOIN zones z ON z.garden_id = g.id AND z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes'
JOIN plants_catalog p ON p.scientific_name = 'Ipomoea tricolor'
WHERE g.name = 'Villa Liseron - Tétouan';

INSERT INTO garden_plants (garden_id, zone_id, plant_id, quantity)
SELECT g.id, z.id, p.id, 6
FROM gardens g
JOIN zones z ON z.garden_id = g.id AND z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes'
JOIN plants_catalog p ON p.scientific_name = 'Rosa damascena'
WHERE g.name = 'Villa Liseron - Tétouan';

INSERT INTO garden_plants (garden_id, zone_id, plant_id, quantity)
SELECT g.id, z.id, p.id, 2
FROM gardens g
JOIN zones z ON z.garden_id = g.id AND z.name = 'Zone 2 - Rosiers, Jasmin & Agrumes'
JOIN plants_catalog p ON p.scientific_name = 'Citrus limon'
WHERE g.name = 'Villa Liseron - Tétouan';

-- Demande d'intervention jardinier de démo
INSERT INTO gardener_requests (user_id, garden_id, service_type, preferred_date, notes, status, assigned_gardener_name)
SELECT u.id, g.id, 'ENTRETIEN', CURRENT_DATE + 3, 'Taille de printemps des rosiers et vérification des goutteurs Zone 2.', 'ASSIGNED', 'Karim Tazi'
FROM users u JOIN gardens g ON g.user_id = u.id
WHERE u.email = 'client@morningglory.ma';

-- Message d'accueil du chatbot
INSERT INTO chat_messages (user_id, sender, message_text, context_snapshot)
SELECT id, 'BOT', 'Bonjour Salma ! Je suis l''assistant IA Morning Glory. Je surveille votre jardin Villa Liseron à Tétouan (2 zones actives). Comment puis-je vous aider aujourd''hui ?', '{"garden":"Villa Liseron - Tétouan","zones":2}'
FROM users WHERE email = 'client@morningglory.ma';
