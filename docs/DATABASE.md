# Base de données Morning Glory (PostgreSQL)

Migrations Flyway **V1 à V12** dans `backend/src/main/resources/db/migration/`. V1–V3 sont celles du projet d'origine (inchangées) ; **V4–V12 sont ajoutées** et ne modifient aucune table existante de façon destructive (uniquement des colonnes ajoutées).

| Migration | Contenu |
|---|---|
| V4 | extensions `pg_trgm`/`unaccent`, `data_sources`, `climate_zones`, `regions`, `cities`, `climate_data` |
| V5 | `plants`, catégories, soins, eau par saison, soleil, sols, saisons, exigences climatiques, `plant_regions`, calendrier d'entretien |
| V6 | maladies (symptômes, causes, solutions, prévention), `plant_diseases`, `stored_files`, `ai_models`, `ai_class_mappings`, `dataset_images`, `diagnosis_history` |
| V7 | profil utilisateur, reset mot de passe, déconnexion JWT, favoris, conversations/feedback/connaissances chatbot, jardins (type, dimensions, conceptions, recommandations sauvegardées) |
| V8 | **données** : sources, 12 régions, 69 villes, zones climatiques, sols, catégories, climat indicatif |
| V9 | **données** : 73 plantes avec soins, eau, soleil, sol, saisons, calendrier, exigences climatiques |
| V10 | **données** : 28 maladies/ravageurs, liens avec 226 couples plante-maladie, modèles IA (inactifs), mapping des classes PlantVillage |
| V11 | **données** : 20 fiches de connaissance du chatbot (FR/AR/EN) |
| V12 | fonctions `recommend_plants()`, `watering_recommendation()`, vues `v_city_climate`, `v_disease_overview` |

## Installation

**Option A — recommandée (Flyway) :** créer une base vide, démarrer le backend ; Flyway applique tout.
```bash
docker compose up -d postgres          # ou : créer la base avec backend/database/00_create_db.sql
cd backend && mvn spring-boot:run
```
**Option B — sans le backend (pgAdmin / DataGrip / psql) :** `scripts/init-db.ps1` (Windows) applique V1→V12. La base n'étant alors pas gérée par Flyway, démarrez ensuite le backend avec `SPRING_FLYWAY_BASELINE_VERSION=12`.

Dans DataGrip ou pgAdmin : hôte `localhost`, port `5432`, base `morning_glory`, utilisateur `morning_glory` (mot de passe du `docker-compose.yml`).

## Tests
```bash
scripts/test_db.sh                       # base temporaire, V1→V12, 76 contrôles SQL (Git Bash / WSL / Linux)
python3 -I scripts/tests/test_imports.py # scripts d'import, hors-ligne
```
Les tests couvrent : comptages, intégrité, absence de dose chimique chiffrée, contraintes, recommandations (ex. Ifrane→cèdre, Tétouan sans cèdre ni dattier, Zagora→dattier, Dakhla sans plantes à besoin de froid), arrosage, cascade de suppression, scénario complet diagnostic/favoris/chat/jardin.
Testé aussi : démarrage du backend existant sur la base migrée (Hibernate `validate` OK), login, `/api/plants`, jardins et chat ; rôle non super-utilisateur ; scénario `baseline-version=12`.

## Schéma relationnel (principales relations)
```mermaid
erDiagram
  regions ||--o{ cities : contient
  climate_zones ||--o{ cities : classe
  cities ||--o{ climate_data : "mesures/estimations"
  data_sources ||--o{ climate_data : source
  plant_categories ||--o{ plants : categorie
  plants ||--|| plant_care : soins
  plants ||--|| plant_sunlight : soleil
  plants ||--|| plant_climate_requirements : "exigences climat"
  plants ||--o{ plant_water_requirements : "eau par saison"
  plants ||--o{ plant_soil_requirements : sols
  soil_types ||--o{ plant_soil_requirements : type
  plants ||--o{ plant_seasons : saisons
  plants ||--o{ plant_images : images
  plants }o--o{ regions : plant_regions
  plants }o--o{ diseases : plant_diseases
  diseases ||--o{ disease_symptoms : symptomes
  diseases ||--o{ disease_causes : causes
  diseases ||--o{ disease_solutions : solutions
  diseases ||--o{ disease_preventions : prevention
  ai_models ||--o{ ai_class_mappings : etiquettes
  ai_class_mappings }o--o| diseases : "vers fiche verifiee"
  ai_class_mappings }o--o| plants : "vers plante"
  users ||--o{ diagnosis_history : historique
  diagnosis_history }o--o| diseases : resultat
  diagnosis_history }o--o| plants : plante
  users }o--o{ plants : user_favorite_plants
  users ||--o{ chat_conversations : conversations
  chat_conversations ||--o{ chat_messages : messages
  chat_messages ||--o{ chatbot_feedback : feedback
  users ||--o{ gardens : jardins
  cities ||--o{ gardens : ville
  gardens ||--o{ garden_plants : plantes
  gardens ||--o{ garden_designs : conceptions
  gardens ||--o{ zones : zones
  zones ||--o{ devices : capteurs
  devices ||--o{ sensor_readings : mesures
  users ||--o{ saved_recommendations : sauvegardes
```
Les tables IoT et d'irrigation d'origine (`zones`, `devices`, `sensor_readings`, `irrigation_logs`, `alerts`, `gardener_requests`, `plants_catalog`) sont conservées ; `plants_catalog.plant_id` relie le catalogue commercial à la fiche botanique.

## Recommandations par ville
`SELECT * FROM recommend_plants('Tétouan', 'MEDIUM', 'FULL_SUN', 'CLAY', NULL, 20);` (ville, eau disponible LOW/MEDIUM/HIGH, soleil, sol, catégorie, limite).
- **Éliminatoires** : gel (min. du mois le plus froid − 3 °C), chaleur (max. du mois le plus chaud), besoin de froid hivernal ou de chaleur estivale (cèdre, pommier, dattier…), plante d'extérieur, eau disponible insuffisante pour une plante exigeante.
- **Score** : pluie, humidité, exposition, sol, marge de tolérance ; la présence régionale documentée n'est qu'un **bonus** (une région n'est jamais attribuée en bloc).
- Les résultats indiquent `climate_is_estimated` et `climate_is_fallback` (ville sans données : climat de la ville la plus proche de même zone).

`SELECT * FROM watering_recommendation('lavandula-dentata', 'Marrakech', 7, 'SANDY');` : intervalle de référence de la saison, ajusté selon sol, pluviométrie et chaleur. Sans météo temps réel, c'est une base ; le backend peut l'affiner avec Open-Meteo et les capteurs.

## Provenance des données et limites (à lire avant la démonstration)
- **Plantes, maladies, connaissances chatbot** : saisies à la main (`UNVERIFIED_SEED`), noms scientifiques de taxons réels, valeurs de culture = **ordres de grandeur** à faire valider par un agronome (INRA Maroc, ONSSA). Aucune dose de produit chimique n'est donnée : seulement des familles de matières actives, avec renvoi à l'étiquette d'un produit homologué ONSSA.
- **Climat** : les 31 valeurs actuelles sont des **estimations** (`is_estimated = TRUE`), remplaçables par les mesures Open-Meteo (ci-dessous). 38 villes n'ont pas de climat propre et utilisent le repli signalé.
- **Coordonnées** : approximatives (~0,01°). Altitudes : seulement quand l'ordre de grandeur est connu.
- **Images de plantes** : `plant_images` est vide, faute de source libre vérifiée ; le catalogue commercial garde ses URLs Unsplash.
- **Scanner IA** : aucun modèle actif, aucun faux diagnostic (voir `docs/AI_SCANNER.md`).
- **Mots de passe** : les comptes de démonstration restent hachés en bcrypt au premier démarrage (`DemoCredentialBootstrap`). Changez-les avant toute mise en ligne.

## Importer les vrais jeux de données (nécessite Internet)
```bash
python3 scripts/imports/import_gbif.py       --db morning_glory --apply    # confirme les noms scientifiques (GBIF, CC0)
python3 scripts/imports/import_open_meteo.py --db morning_glory --apply    # climat 2015-2024 par ville (CC BY 4.0, usage non commercial)
git clone --depth 1 https://github.com/spMohanty/PlantVillage-Dataset data/PlantVillage-Dataset
python3 scripts/imports/import_plant_images.py --db morning_glory --dataset PLANTVILLAGE --root data/PlantVillage-Dataset/raw/color --apply
```
Variables : `PGHOST PGPORT PGUSER PGPASSWORD` (défauts `localhost/5432/postgres/postgres` ; avec Docker, mettre `PGUSER=morning_glory` et le mot de passe du compose). Ces scripts ont été testés **hors-ligne** (réponses d'API simulées) ; leur premier lancement réel peut révéler un ajustement (format de réponse, quota). PlantDoc : même script avec `--dataset PLANTDOC`. Vérifiez les licences et citez les sources (Hughes & Salathé 2015 ; Singh et al. 2020).

## Régénérer les données de seed
Modifier `scripts/seed/data_*.py` puis `python3 scripts/seed/generate_seed.py` : V8–V11 sont réécrites (le script refuse les données incohérentes). **Avant le premier lancement uniquement** : une migration Flyway déjà appliquée ne doit plus être modifiée ; ensuite, ajouter V13+.
