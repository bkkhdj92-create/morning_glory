-- V7__users_chat_gardens_features.sql
-- Extension des utilisateurs (profil, reset mot de passe, logout JWT, favoris),
-- chatbot (conversations, connaissances, feedback) et projets de jardin (conception, recommandations).

-- Fonction immuable pour pouvoir indexer / générer des colonnes sans accents
CREATE OR REPLACE FUNCTION immutable_unaccent(text) RETURNS text AS $$
    SELECT public.unaccent('public.unaccent', $1)
$$ LANGUAGE sql IMMUTABLE PARALLEL SAFE STRICT;

-- array_to_string n'est pas déclarée IMMUTABLE ; pour un text[] le résultat est pourtant déterministe
CREATE OR REPLACE FUNCTION immutable_join_tags(text[]) RETURNS text AS $$
    SELECT array_to_string($1, ' ')
$$ LANGUAGE sql IMMUTABLE PARALLEL SAFE STRICT;

-- ---------------------------------------------------------------------------
-- Utilisateurs
-- ---------------------------------------------------------------------------
ALTER TABLE users ADD COLUMN first_name    VARCHAR(80);
ALTER TABLE users ADD COLUMN last_name     VARCHAR(80);
ALTER TABLE users ADD COLUMN region        VARCHAR(100);
ALTER TABLE users ADD COLUMN city_id       BIGINT REFERENCES cities(id) ON DELETE SET NULL;
ALTER TABLE users ADD COLUMN profile_image VARCHAR(500);
ALTER TABLE users ADD COLUMN updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW();

UPDATE users
SET first_name = split_part(full_name, ' ', 1),
    last_name  = NULLIF(btrim(substr(full_name, length(split_part(full_name, ' ', 1)) + 1)), '');

CREATE TRIGGER trg_users_updated BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE INDEX idx_users_city_id ON users(city_id);

-- Réinitialisation du mot de passe : on ne stocke que le hash du jeton
CREATE TABLE password_reset_tokens (
    id         BIGSERIAL PRIMARY KEY,
    user_id    BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    token_hash CHAR(64)     NOT NULL UNIQUE,
    expires_at TIMESTAMPTZ  NOT NULL,
    used_at    TIMESTAMPTZ,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_pwd_reset_user ON password_reset_tokens(user_id);

-- Déconnexion : liste des jetons JWT révoqués (jti) jusqu'à leur expiration
CREATE TABLE revoked_tokens (
    jti        VARCHAR(64) PRIMARY KEY,
    user_id    BIGINT      REFERENCES users(id) ON DELETE CASCADE,
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_revoked_tokens_expires ON revoked_tokens(expires_at);

CREATE TABLE user_favorite_plants (
    user_id    BIGINT      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    plant_id   BIGINT      NOT NULL REFERENCES plants(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (user_id, plant_id)
);
CREATE INDEX idx_favorites_plant ON user_favorite_plants(plant_id);

-- ---------------------------------------------------------------------------
-- Chatbot
-- ---------------------------------------------------------------------------
CREATE TABLE chat_conversations (
    id         BIGSERIAL PRIMARY KEY,
    user_id    BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title      VARCHAR(200),
    language   VARCHAR(2)   NOT NULL DEFAULT 'FR' CHECK (language IN ('FR', 'AR', 'EN')),
    created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_chat_conv_user ON chat_conversations(user_id, updated_at DESC);
CREATE TRIGGER trg_chat_conv_updated BEFORE UPDATE ON chat_conversations FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- Les messages existants (V3) sont rattachés à une conversation par utilisateur
ALTER TABLE chat_messages ADD COLUMN conversation_id BIGINT REFERENCES chat_conversations(id) ON DELETE CASCADE;
ALTER TABLE chat_messages ADD COLUMN language        VARCHAR(2);
ALTER TABLE chat_messages ADD COLUMN model_code      VARCHAR(60);
ALTER TABLE chat_messages ADD COLUMN retrieved_refs  JSONB;
ALTER TABLE chat_messages ADD COLUMN is_uncertain    BOOLEAN NOT NULL DEFAULT FALSE;
COMMENT ON COLUMN chat_messages.retrieved_refs IS 'Références base de données (plantes, maladies, connaissances) utilisées pour construire la réponse.';

INSERT INTO chat_conversations (user_id, title, language)
SELECT DISTINCT m.user_id, 'Conversation initiale', 'FR' FROM chat_messages m;
UPDATE chat_messages m SET conversation_id = c.id FROM chat_conversations c WHERE c.user_id = m.user_id;
CREATE INDEX idx_chat_messages_conv ON chat_messages(conversation_id, created_at);

CREATE TABLE chatbot_knowledge (
    id                  BIGSERIAL PRIMARY KEY,
    topic               VARCHAR(40)  NOT NULL CHECK (topic IN
        ('WATERING', 'SOIL', 'SUNLIGHT', 'SEASONAL', 'GARDEN_DESIGN', 'DISEASE_PREVENTION', 'IDENTIFICATION', 'CLIMATE_MOROCCO', 'GENERAL')),
    language            VARCHAR(2)   NOT NULL CHECK (language IN ('FR', 'AR', 'EN')),
    title               VARCHAR(200) NOT NULL,
    content             TEXT         NOT NULL,
    tags                TEXT[]       NOT NULL DEFAULT '{}',
    plant_id            BIGINT       REFERENCES plants(id) ON DELETE SET NULL,
    disease_id          BIGINT       REFERENCES diseases(id) ON DELETE SET NULL,
    source_id           BIGINT       REFERENCES data_sources(id),
    verification_status VARCHAR(20)  NOT NULL DEFAULT 'UNVERIFIED_SEED' CHECK (verification_status IN ('UNVERIFIED_SEED', 'EXPERT_VERIFIED')),
    search_tsv          TSVECTOR GENERATED ALWAYS AS (
        to_tsvector('simple', coalesce(title, '') || ' ' || content || ' ' || immutable_join_tags(tags))
    ) STORED,
    created_at          TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_chatbot_knowledge_tsv ON chatbot_knowledge USING gin (search_tsv);
CREATE INDEX idx_chatbot_knowledge_topic ON chatbot_knowledge(topic, language);

CREATE TABLE chatbot_feedback (
    id         BIGSERIAL PRIMARY KEY,
    message_id BIGINT      NOT NULL REFERENCES chat_messages(id) ON DELETE CASCADE,
    user_id    BIGINT      NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rating     SMALLINT    NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment    TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (message_id, user_id)
);

-- ---------------------------------------------------------------------------
-- Jardins : dimensions, type, ville, exposition + conceptions et recommandations sauvegardées
-- ---------------------------------------------------------------------------
ALTER TABLE gardens ADD COLUMN description        TEXT;
ALTER TABLE gardens ADD COLUMN garden_type        VARCHAR(20) NOT NULL DEFAULT 'PRIVATE_GARDEN'
    CHECK (garden_type IN ('PRIVATE_GARDEN', 'BALCONY', 'TERRACE', 'PATIO', 'ROOFTOP', 'VEGETABLE_GARDEN', 'ORCHARD', 'OTHER'));
ALTER TABLE gardens ADD COLUMN length_m           NUMERIC(8, 2) CHECK (length_m > 0);
ALTER TABLE gardens ADD COLUMN width_m            NUMERIC(8, 2) CHECK (width_m > 0);
ALTER TABLE gardens ADD COLUMN city_id            BIGINT REFERENCES cities(id) ON DELETE SET NULL;
ALTER TABLE gardens ADD COLUMN sun_exposure       VARCHAR(15) CHECK (sun_exposure IN ('FULL_SUN', 'PARTIAL_SHADE', 'SHADE'));
ALTER TABLE gardens ADD COLUMN soil_type_id       BIGINT REFERENCES soil_types(id);
ALTER TABLE gardens ADD COLUMN water_availability VARCHAR(10) CHECK (water_availability IN ('LOW', 'MEDIUM', 'HIGH'));
ALTER TABLE gardens ADD COLUMN updated_at         TIMESTAMPTZ NOT NULL DEFAULT NOW();
CREATE TRIGGER trg_gardens_updated BEFORE UPDATE ON gardens FOR EACH ROW EXECUTE FUNCTION set_updated_at();
CREATE INDEX idx_gardens_city_id ON gardens(city_id);

CREATE TABLE garden_designs (
    id         BIGSERIAL PRIMARY KEY,
    garden_id  BIGINT       NOT NULL REFERENCES gardens(id) ON DELETE CASCADE,
    name       VARCHAR(150) NOT NULL,
    layout     JSONB        NOT NULL DEFAULT '{}'::jsonb,
    notes      TEXT,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_garden_designs_garden ON garden_designs(garden_id);
CREATE TRIGGER trg_garden_designs_updated BEFORE UPDATE ON garden_designs FOR EACH ROW EXECUTE FUNCTION set_updated_at();

CREATE TABLE saved_recommendations (
    id         BIGSERIAL PRIMARY KEY,
    user_id    BIGINT       NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    garden_id  BIGINT       REFERENCES gardens(id) ON DELETE CASCADE,
    rec_type   VARCHAR(20)  NOT NULL CHECK (rec_type IN ('PLANT', 'WATERING', 'DISEASE_TREATMENT', 'GARDEN_TIP')),
    plant_id   BIGINT       REFERENCES plants(id) ON DELETE SET NULL,
    disease_id BIGINT       REFERENCES diseases(id) ON DELETE SET NULL,
    title      VARCHAR(200) NOT NULL,
    content    TEXT         NOT NULL,
    payload    JSONB,
    created_at TIMESTAMPTZ  NOT NULL DEFAULT NOW()
);
CREATE INDEX idx_saved_rec_user ON saved_recommendations(user_id, created_at DESC);
CREATE INDEX idx_saved_rec_garden ON saved_recommendations(garden_id);
