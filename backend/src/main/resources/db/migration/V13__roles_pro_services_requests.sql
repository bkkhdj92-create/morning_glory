-- V13__roles_pro_services_requests.sql
-- Itération 2 : séparation réelle B2C (ROLE_USER) / B2B (ROLE_PRO) / Admin (ROLE_ADMIN),
-- langue EN, profils professionnels, catalogue des services, couverture régionale,
-- et table unifiée service_requests (colonne customer_type alignée avec PlatformService)
-- + historique des statuts (sans supprimer ni modifier gardener_requests).

-- 1. Étendre les contraintes users.role et users.language_pref
ALTER TABLE users DROP CONSTRAINT IF EXISTS users_role_check;
ALTER TABLE users ADD CONSTRAINT users_role_check
    CHECK (role IN ('ROLE_USER', 'ROLE_PRO', 'ROLE_ADMIN'));

ALTER TABLE users DROP CONSTRAINT IF EXISTS users_language_pref_check;
ALTER TABLE users ADD CONSTRAINT users_language_pref_check
    CHECK (language_pref IN ('FR', 'AR', 'EN'));

-- 2. Profils professionnels B2B (remplace le localStorage côté frontend)
CREATE TABLE IF NOT EXISTS professional_profiles (
    id            BIGSERIAL PRIMARY KEY,
    user_id       BIGINT       NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
    company_name  VARCHAR(180) NOT NULL,
    activity_type VARCHAR(100) NOT NULL,
    region_id     BIGINT       REFERENCES regions(id) ON DELETE SET NULL,
    city_id       BIGINT       REFERENCES cities(id) ON DELETE SET NULL,
    city_label    VARCHAR(120),
    phone         VARCHAR(40),
    website       VARCHAR(255),
    description   TEXT,
    created_at    TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at    TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_pro_profiles_region ON professional_profiles(region_id);

DROP TRIGGER IF EXISTS trg_pro_profiles_updated ON professional_profiles;
CREATE TRIGGER trg_pro_profiles_updated
    BEFORE UPDATE ON professional_profiles
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- 3. Catalogue des services Morning Glory (B2C, B2B ou BOTH)
CREATE TABLE IF NOT EXISTS services (
    id              BIGSERIAL PRIMARY KEY,
    code            VARCHAR(50)  NOT NULL UNIQUE,
    name_fr         VARCHAR(150) NOT NULL,
    name_ar         VARCHAR(150) NOT NULL,
    name_en         VARCHAR(150) NOT NULL,
    description_fr  TEXT         NOT NULL,
    description_ar  TEXT         NOT NULL,
    description_en  TEXT         NOT NULL,
    target_audience VARCHAR(10)  NOT NULL DEFAULT 'BOTH' CHECK (target_audience IN ('B2C', 'B2B', 'BOTH')),
    icon            VARCHAR(16)  NOT NULL DEFAULT '🌿',
    active          BOOLEAN      NOT NULL DEFAULT TRUE,
    sort_order      SMALLINT     NOT NULL DEFAULT 0,
    created_at      TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at      TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);

DROP TRIGGER IF EXISTS trg_services_updated ON services;
CREATE TRIGGER trg_services_updated
    BEFORE UPDATE ON services
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- Couverture nationale service <-> région
CREATE TABLE IF NOT EXISTS service_coverage (
    service_id BIGINT  NOT NULL REFERENCES services(id) ON DELETE CASCADE,
    region_id  BIGINT  NOT NULL REFERENCES regions(id) ON DELETE CASCADE,
    is_active  BOOLEAN NOT NULL DEFAULT TRUE,
    notes      TEXT,
    PRIMARY KEY (service_id, region_id)
);

-- 4. Demandes de services unifiées (B2C et B2B séparés via customer_type)
CREATE TABLE IF NOT EXISTS service_requests (
    id                         BIGSERIAL PRIMARY KEY,
    user_id                    BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    customer_type              VARCHAR(10)  NOT NULL CHECK (customer_type IN ('B2C', 'B2B')),
    service_id                 BIGINT       REFERENCES services(id) ON DELETE SET NULL,
    garden_id                  BIGINT       REFERENCES gardens(id) ON DELETE SET NULL,
    project_type               VARCHAR(60)  NOT NULL DEFAULT 'GARDEN_PROJECT',
    title                      VARCHAR(200) NOT NULL,
    description                TEXT,
    region_id                  BIGINT       REFERENCES regions(id) ON DELETE SET NULL,
    city_id                    BIGINT       REFERENCES cities(id) ON DELETE SET NULL,
    location_detail            VARCHAR(255),
    garden_dimensions          VARCHAR(120),
    needs                      TEXT,
    preferred_date             DATE,
    status                     VARCHAR(25)  NOT NULL DEFAULT 'PENDING'
        CHECK (status IN ('PENDING', 'REVIEWING', 'ASSIGNED', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED')),
    assigned_team              VARCHAR(150),
    admin_notes                TEXT,
    legacy_gardener_request_id BIGINT UNIQUE REFERENCES gardener_requests(id) ON DELETE SET NULL,
    created_at                 TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at                 TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_service_requests_user ON service_requests(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_service_requests_type_status ON service_requests(customer_type, status, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_service_requests_region ON service_requests(region_id);

DROP TRIGGER IF EXISTS trg_service_requests_updated ON service_requests;
CREATE TRIGGER trg_service_requests_updated
    BEFORE UPDATE ON service_requests
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- Historique des changements de statut des demandes
CREATE TABLE IF NOT EXISTS service_request_status_history (
    id         BIGSERIAL PRIMARY KEY,
    request_id BIGINT      NOT NULL REFERENCES service_requests(id) ON DELETE CASCADE,
    old_status VARCHAR(25),
    new_status VARCHAR(25) NOT NULL,
    changed_by BIGINT      REFERENCES users(id) ON DELETE SET NULL,
    comment    TEXT,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS idx_srv_req_hist_req ON service_request_status_history(request_id, changed_at DESC);

-- 5. Données initiales : 8 services Morning Glory (FR / AR / EN)
INSERT INTO services (code, name_fr, name_ar, name_en, description_fr, description_ar, description_en, target_audience, icon, active, sort_order) VALUES
(
    'GARDEN_CREATION',
    'Création de jardin',
    'إنشاء الحدائق',
    'Garden creation',
    'Conception paysagère complète, choix des végétaux adaptés au climat marocain et intégration numérique dès la création.',
    'تصميم وتنسيق حدائق متكامل مع اختيار نباتات ملائمة للمناخ المغربي ودمج التكنولوجيا منذ الإنشاء.',
    'Full landscape design, plant selection suited to the Moroccan climate, and smart integration from day one.',
    'B2C', '🏡', TRUE, 1
),
(
    'GARDEN_MODERNIZATION',
    'Modernisation de jardin',
    'تحديث الحدائق',
    'Garden modernization',
    'Réaménagement d''un jardin existant pour le rendre plus esthétique, plus confortable et plus économe en eau.',
    'إعادة تأهيل وتحديث الحدائق القائمة لجعلها أكثر جمالاً وراحة وأقل استهلاكاً للمياه.',
    'Upgrading an existing garden for improved comfort, aesthetics, and water efficiency.',
    'BOTH', '✨', TRUE, 2
),
(
    'SMART_IRRIGATION',
    'Irrigation intelligente',
    'السقي الذكي',
    'Smart irrigation',
    'Réseaux goutte-à-goutte pilotés par zones selon les besoins des plantes, l''humidité du sol et les saisons.',
    'أنظمة سقي بالتنقيط متعددة المناطق حسب حاجة النباتات ورطوبة التربة والفصول.',
    'Zone-based drip irrigation driven by plant needs, soil moisture, and seasonal adjustments.',
    'BOTH', '💧', TRUE, 3
),
(
    'SENSORS_MONITORING',
    'Capteurs et monitoring',
    'المستشعرات والمراقبة',
    'Sensors & monitoring',
    'Installation de capteurs d''humidité du sol, température, débitmètres et suivi numérique depuis le tableau de bord.',
    'تركيب مستشعرات رطوبة التربة ودرجة الحرارة وتدفق المياه مع متابعة رقمية مستمرة.',
    'Deployment of soil moisture, temperature, and flow sensors with live digital monitoring.',
    'BOTH', '📡', TRUE, 4
),
(
    'SOLAR_LIGHTING',
    'Éclairage solaire',
    'الإنارة الشمسية',
    'Solar lighting',
    'Balises et éclairages solaires LED basse consommation pour valoriser allées, terrasses et massifs.',
    'أعمدة ومصابيح إنارة شمسية موفرة للطاقة لإبراز الممرات والشرفات والحدائق.',
    'Low-energy solar LED bollards and garden lighting to enhance walkways and terraces.',
    'BOTH', '☀️', TRUE, 5
),
(
    'TECH_INTEGRATION',
    'Intégration technologique',
    'التكامل التكنولوجي',
    'Technology integration',
    'Accompagnement technologique des entreprises de paysagisme, bureaux d''études, pépinières et hôtels sur les projets de leurs clients.',
    'شراكة تقنية مع شركات تنسيق الحدائق ومكاتب الدراسات والمشاتل والفنادق لتجهيز مشاريع عملائهم بالتكنولوجيا.',
    'Technology integration partner for landscaping companies, design offices, nurseries, and hospitality projects.',
    'B2B', '🤝', TRUE, 6
),
(
    'MAINTENANCE',
    'Entretien du jardin',
    'صيانة الحدائق',
    'Garden maintenance',
    'Taille saisonnière, désherbage, paillage et vérification des goutteurs et équipements connectés.',
    'تقليم موسمي، تنظيف، تغطية التربة وفحص شبكة السقي بالتنقيط والأجهزة المتصلة.',
    'Seasonal pruning, weeding, mulching, and inspection of drip lines and connected equipment.',
    'B2C', '✂️', TRUE, 7
),
(
    'SITE_DIAGNOSIS',
    'Diagnostic de terrain',
    'تشخيص ميداني',
    'Field diagnosis',
    'Visite technique sur site pour évaluer le sol, l''exposition, l''eau disponible et les priorités d''aménagement.',
    'زيارة ميدانية لتقييم نوع التربة والتعرض للشمس والمياه المتاحة وأولويات التهيئة.',
    'On-site technical assessment of soil, sun exposure, water availability, and layout priorities.',
    'BOTH', '🔎', TRUE, 8
)
ON CONFLICT (code) DO NOTHING;

-- Couverture nationale sur les 12 régions administratives du Maroc
INSERT INTO service_coverage (service_id, region_id, is_active)
SELECT s.id, r.id, TRUE
FROM services s
CROSS JOIN regions r
ON CONFLICT (service_id, region_id) DO NOTHING;

-- 6. Migration douce et idempotente des anciennes lignes de gardener_requests
INSERT INTO service_requests (
    user_id, customer_type, service_id, garden_id, project_type, title, description,
    region_id, city_id, location_detail, preferred_date, status, assigned_team, legacy_gardener_request_id, created_at
)
SELECT
    gr.user_id,
    CASE WHEN u.role = 'ROLE_PRO' THEN 'B2B' ELSE 'B2C' END,
    (SELECT id FROM services WHERE code = CASE gr.service_type
        WHEN 'INSTALLATION_IOT' THEN 'SENSORS_MONITORING'
        WHEN 'ENTRETIEN' THEN 'MAINTENANCE'
        WHEN 'DIAGNOSTIC_TERRAIN' THEN 'SITE_DIAGNOSIS'
        WHEN 'PLANTATION' THEN 'GARDEN_CREATION'
        ELSE 'MAINTENANCE'
    END),
    gr.garden_id,
    gr.service_type,
    'Demande ' || gr.service_type || ' — ' || g.name,
    gr.notes,
    c.region_id,
    c.id,
    g.city,
    gr.preferred_date,
    gr.status,
    gr.assigned_gardener_name,
    gr.id,
    gr.created_at
FROM gardener_requests gr
JOIN users u ON u.id = gr.user_id
JOIN gardens g ON g.id = gr.garden_id
LEFT JOIN cities c ON LOWER(c.name_fr) = LOWER(g.city)
ON CONFLICT (legacy_gardener_request_id) DO NOTHING;

INSERT INTO service_request_status_history (request_id, old_status, new_status, comment, changed_at)
SELECT sr.id, NULL, sr.status, 'Migration initiale depuis gardener_requests', sr.created_at
FROM service_requests sr
WHERE sr.legacy_gardener_request_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM service_request_status_history h WHERE h.request_id = sr.id);
