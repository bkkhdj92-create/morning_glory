-- 00_create_db.sql
-- Création du rôle et de la base de données PostgreSQL pour Morning Glory
-- Exécuter connecté en tant que superutilisateur (ex: postgres)

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'morning_glory') THEN
        CREATE ROLE morning_glory WITH LOGIN PASSWORD 'morning_glory_secret';
    END IF;
END
$$;

SELECT 'CREATE DATABASE morning_glory OWNER morning_glory ENCODING ''UTF8'''
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'morning_glory')\gexec

GRANT ALL PRIVILEGES ON DATABASE morning_glory TO morning_glory;
