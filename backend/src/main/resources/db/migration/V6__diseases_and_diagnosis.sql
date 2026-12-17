-- V6__diseases_and_diagnosis.sql
-- Maladies et ravageurs, symptômes, causes, traitements, prévention, liens plantes-maladies,
-- et tout le socle du scanner IA (modèles, correspondance classes IA -> base, images de jeux de données, historique).

CREATE TABLE diseases (
    id                  BIGSERIAL PRIMARY KEY,
    code                VARCHAR(40)  NOT NULL UNIQUE,
    disease_type        VARCHAR(20)  NOT NULL CHECK (disease_type IN
        ('FUNGAL', 'OOMYCETE', 'BACTERIAL', 'VIRAL', 'PEST_INSECT', 'PEST_MITE', 'PEST_MOLLUSC', 'PHYSIOLOGICAL')),
    name_fr             VARCHAR(150) NOT NULL,
    name_ar             VARCHAR(150) NOT NULL,
    name_en             VARCHAR(150),
    scientific_name     VARCHAR(200),
    description_fr      TEXT         NOT NULL,
    affected_parts      TEXT[]       NOT NULL CHECK (affected_parts <@ ARRAY['LEAVES','STEMS','ROOTS','FLOWERS','FRUITS','TRUNK','BULBS']),
    warning_signs       TEXT         NOT NULL,
    severity_level      VARCHAR(10)  NOT NULL CHECK (severity_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    source_id           BIGINT       REFERENCES data_sources(id),
    verification_status VARCHAR(20)  NOT NULL DEFAULT 'UNVERIFIED_SEED'
        CHECK (verification_status IN ('UNVERIFIED_SEED', 'EXPERT_VERIFIED')),
    created_at          TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_diseases_name_fr_trgm ON diseases USING gin (name_fr gin_trgm_ops);
CREATE TRIGGER trg_diseases_updated BEFORE UPDATE ON diseases FOR EACH ROW EXECUTE FUNCTION set_updated_at();

CREATE TABLE disease_symptoms (
    id            BIGSERIAL PRIMARY KEY,
    disease_id    BIGINT NOT NULL REFERENCES diseases(id) ON DELETE CASCADE,
    affected_part VARCHAR(10) CHECK (affected_part IN ('LEAVES','STEMS','ROOTS','FLOWERS','FRUITS','TRUNK','BULBS')),
    symptom_text  TEXT   NOT NULL,
    sort_order    SMALLINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_disease_symptoms_disease ON disease_symptoms(disease_id);

CREATE TABLE disease_causes (
    id         BIGSERIAL PRIMARY KEY,
    disease_id BIGINT NOT NULL REFERENCES diseases(id) ON DELETE CASCADE,
    category   VARCHAR(15) NOT NULL CHECK (category IN ('PATHOGEN', 'ENVIRONMENTAL', 'CULTURAL')),
    cause_text TEXT   NOT NULL,
    sort_order SMALLINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_disease_causes_disease ON disease_causes(disease_id);

CREATE TABLE disease_solutions (
    id            BIGSERIAL PRIMARY KEY,
    disease_id    BIGINT NOT NULL REFERENCES diseases(id) ON DELETE CASCADE,
    solution_type VARCHAR(12) NOT NULL CHECK (solution_type IN ('CULTURAL', 'NATURAL', 'BIOLOGICAL', 'CHEMICAL')),
    description   TEXT   NOT NULL,
    safety_note   TEXT,
    priority      SMALLINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_disease_solutions_disease ON disease_solutions(disease_id);
COMMENT ON TABLE disease_solutions IS 'Les solutions CHEMICAL citent des familles de matières actives, jamais de doses : suivre l''étiquette d''un produit homologué ONSSA.';

CREATE TABLE disease_preventions (
    id              BIGSERIAL PRIMARY KEY,
    disease_id      BIGINT NOT NULL REFERENCES diseases(id) ON DELETE CASCADE,
    prevention_text TEXT   NOT NULL,
    sort_order      SMALLINT NOT NULL DEFAULT 0
);
CREATE INDEX idx_disease_preventions_disease ON disease_preventions(disease_id);

-- Plantes touchées par chaque maladie (many-to-many)
CREATE TABLE plant_diseases (
    plant_id      BIGINT NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    disease_id    BIGINT NOT NULL REFERENCES diseases(id) ON DELETE CASCADE,
    susceptibility VARCHAR(12) NOT NULL DEFAULT 'COMMON' CHECK (susceptibility IN ('COMMON', 'OCCASIONAL', 'RARE')),
    notes         TEXT,
    PRIMARY KEY (plant_id, disease_id)
);
CREATE INDEX idx_plant_diseases_disease ON plant_diseases(disease_id);

-- ---------------------------------------------------------------------------
-- Stockage de fichiers (local ou cloud : le chemin dépend du fournisseur configuré)
-- ---------------------------------------------------------------------------
CREATE TABLE stored_files (
    id               BIGSERIAL PRIMARY KEY,
    user_id          BIGINT REFERENCES users(id) ON DELETE SET NULL,
    storage_provider VARCHAR(20)  NOT NULL CHECK (storage_provider IN ('LOCAL', 'S3', 'GCS', 'AZURE')),
    storage_path     VARCHAR(500) NOT NULL,
    original_name    VARCHAR(255),
    content_type     VARCHAR(100) NOT NULL,
    size_bytes       BIGINT       NOT NULL CHECK (size_bytes >= 0),
    sha256           CHAR(64),
    created_at       TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    UNIQUE (storage_provider, storage_path)
);
CREATE INDEX idx_stored_files_user ON stored_files(user_id);

-- ---------------------------------------------------------------------------
-- Scanner IA : registre de modèles, correspondance classes -> base, images de jeux de données
-- ---------------------------------------------------------------------------
CREATE TABLE ai_models (
    id             BIGSERIAL PRIMARY KEY,
    code           VARCHAR(60)  NOT NULL UNIQUE,
    name           VARCHAR(200) NOT NULL,
    task           VARCHAR(30)  NOT NULL CHECK (task IN ('DISEASE_CLASSIFICATION', 'SPECIES_IDENTIFICATION', 'CHAT')),
    provider       VARCHAR(40)  NOT NULL CHECK (provider IN ('LOCAL_MODEL', 'EXTERNAL_API')),
    endpoint_env   VARCHAR(80),
    version        VARCHAR(40),
    training_data  VARCHAR(200),
    license_note   TEXT,
    min_confidence NUMERIC(4, 3) NOT NULL DEFAULT 0.600 CHECK (min_confidence BETWEEN 0 AND 1),
    is_active      BOOLEAN      NOT NULL DEFAULT FALSE,
    notes          TEXT,
    created_at     TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
COMMENT ON COLUMN ai_models.is_active IS 'FALSE tant qu''un vrai modèle/une vraie clé API n''est pas configuré. Aucun diagnostic simulé n''est produit.';
COMMENT ON COLUMN ai_models.endpoint_env IS 'Nom de la variable d''environnement qui contient l''URL/la clé (jamais la valeur elle-même).';

-- Chaque étiquette renvoyée par un modèle est reliée à une plante et/ou une maladie vérifiée de la base
CREATE TABLE ai_class_mappings (
    id           BIGSERIAL PRIMARY KEY,
    model_code   VARCHAR(60)  NOT NULL REFERENCES ai_models(code) ON DELETE CASCADE,
    class_label  VARCHAR(200) NOT NULL,
    plant_id     BIGINT REFERENCES plants(id) ON DELETE SET NULL,
    disease_id   BIGINT REFERENCES diseases(id) ON DELETE SET NULL,
    is_healthy   BOOLEAN      NOT NULL DEFAULT FALSE,
    mapping_note TEXT,
    UNIQUE (model_code, class_label),
    CHECK (NOT (is_healthy AND disease_id IS NOT NULL))
);
CREATE INDEX idx_ai_class_mappings_disease ON ai_class_mappings(disease_id);

-- Images des jeux PlantVillage / PlantDoc importées (métadonnées ; les fichiers restent sur disque)
CREATE TABLE dataset_images (
    id           BIGSERIAL PRIMARY KEY,
    dataset      VARCHAR(30)  NOT NULL CHECK (dataset IN ('PLANTVILLAGE', 'PLANTDOC', 'OTHER')),
    class_label  VARCHAR(200) NOT NULL,
    relative_path VARCHAR(500) NOT NULL,
    split        VARCHAR(10)  CHECK (split IN ('TRAIN', 'VAL', 'TEST')),
    plant_id     BIGINT REFERENCES plants(id) ON DELETE SET NULL,
    disease_id   BIGINT REFERENCES diseases(id) ON DELETE SET NULL,
    source_id    BIGINT REFERENCES data_sources(id),
    imported_at  TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    UNIQUE (dataset, relative_path)
);
CREATE INDEX idx_dataset_images_class ON dataset_images(dataset, class_label);

-- Historique des diagnostics (champs exigés + traçabilité du modèle)
CREATE TABLE diagnosis_history (
    id               BIGSERIAL PRIMARY KEY,
    user_id          BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    plant_id         BIGINT       REFERENCES plants(id) ON DELETE SET NULL,
    disease_id       BIGINT       REFERENCES diseases(id) ON DELETE SET NULL,
    garden_id        BIGINT       REFERENCES gardens(id) ON DELETE SET NULL,
    file_id          BIGINT       REFERENCES stored_files(id) ON DELETE SET NULL,
    image_url        VARCHAR(500) NOT NULL,
    diagnosis_result VARCHAR(255) NOT NULL,
    status           VARCHAR(20)  NOT NULL CHECK (status IN ('DISEASE_FOUND', 'HEALTHY', 'LOW_CONFIDENCE', 'NOT_IDENTIFIED', 'MODEL_UNAVAILABLE')),
    confidence_score NUMERIC(5, 4) CHECK (confidence_score BETWEEN 0 AND 1),
    model_code       VARCHAR(60)  REFERENCES ai_models(code) ON DELETE SET NULL,
    model_version    VARCHAR(40),
    top_predictions  JSONB,
    recommendations  TEXT,
    diagnosis_date   TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_diagnosis_user_date ON diagnosis_history(user_id, diagnosis_date DESC);
CREATE INDEX idx_diagnosis_disease ON diagnosis_history(disease_id);
COMMENT ON COLUMN diagnosis_history.status IS 'MODEL_UNAVAILABLE / NOT_IDENTIFIED / LOW_CONFIDENCE = repli explicite quand le modèle ne peut pas conclure ; aucune valeur aléatoire.';
