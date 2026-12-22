# THE MORNING GLORY — Nature Meets Technology

> *« Votre jardin, notre passion, votre confort. »*

Plateforme web full-stack (PWA installable) de **jardinage intelligent et d'aménagement paysager soutenu par la technologie** couvrant les **12 régions du Maroc**. Elle propose trois espaces séparés par rôle (**B2C Particuliers**, **B2B Professionnels** et **Administration**), un catalogue botanique documenté (**194 espèces**, **192 photos locales sous licence**), un éditeur **3D WebGL (Three.js)**, un guide **Technologies & équipements** (12 équipements), un **suivi IoT simulé**, une **analyse informative des plantes** et un **chatbot trilingue (FR/AR/EN)**.

---

## 1. Technologies utilisées

- **Frontend** : Angular 17 (standalone), Tailwind CSS, Three.js (`0.169.0`), Chart.js (`4.4.3`), PWA (Service Worker `sw.js`, `manifest.webmanifest`, 11 icônes PNG officielles).
- **Backend** : Java 17 (cible Maven, compatible JDK 21), Spring Boot `3.2.5`, Spring Security + JWT (`jjwt 0.12.5`), Spring Data JPA + `JdbcTemplate`, Flyway (`V1`–`V16`).
- **Base de données** : PostgreSQL 17 (`morning_glory`).
- **Internationalisation** : Français (`FR`), Arabe (`AR`, RTL complet), Anglais (`EN`).

---

## 2. Prérequis

- **Java JDK 17+** (testé avec Eclipse Temurin JDK 21)
- **Maven 3.9+**
- **Node.js 20+** (testé avec Node 24) & npm
- **PostgreSQL 17** avec la base `morning_glory` et le rôle associé

---

## 3. Configuration des variables d'environnement (sécurité)

**Aucun mot de passe, clé JWT ou clé API n'est codé en dur dans le dépôt.**

1. Copier le modèle :
   ```powershell
   cd C:\Users\XPRISTO\Desktop\morning_glory
   Copy-Item .env.example .env
   ```
2. Générer une clé JWT HS256 aléatoire (48 octets / 384 bits) :
   ```powershell
   $bytes = New-Object byte[] 48
   [System.Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($bytes)
   "base64:" + [Convert]::ToBase64String($bytes)
   ```
3. Renseigner dans `.env` (ignoré par Git) :
   - `SPRING_DATASOURCE_URL=jdbc:postgresql://localhost:5432/morning_glory`
   - `SPRING_DATASOURCE_USERNAME=morning_glory`
   - `SPRING_DATASOURCE_PASSWORD=<votre_mot_de_passe>`
   - `APP_JWT_SECRET=<votre_cle_base64>`
   - `APP_DEMO_MODE=false` (ou `true` uniquement en démo locale avec mots de passe `DEMO_*_PASSWORD` définis)
   - `APP_CHAT_MODE=MOCK` (mode par défaut : base de connaissances PostgreSQL). Optionnel : `GEMINI_API_KEY` + `GEMINI_MODEL`.

---

## 4. Lancement en développement (Windows PowerShell)

### Backend Spring Boot (`http://localhost:8080`)
```powershell
cd C:\Users\XPRISTO\Desktop\morning_glory\backend
mvn spring-boot:run
```
Flyway valide et applique automatiquement les migrations `V1`–`V16`. Le fichier `.env` à la racine du dépôt est chargé automatiquement via `spring.config.import`.

### Frontend Angular (`http://localhost:4200`)
```powershell
cd C:\Users\XPRISTO\Desktop\morning_glory\frontend
npm install
npm start
```
Le proxy `frontend/proxy.conf.json` redirige `/api/**` vers `http://localhost:8080`.

---

## 5. Builds de production & livraison

### Backend (JAR exécutable)
```powershell
cd C:\Users\XPRISTO\Desktop\morning_glory\backend
mvn test package
```
Artefact généré : `backend/target/morning-glory-backend-1.0.0.jar`.

Lancement en production (profil `prod` : mode démo forcé à `false`, Swagger désactivé, simulateur IoT désactivé par défaut, pas de stacktraces exposées) :
```powershell
$env:SPRING_PROFILES_ACTIVE = "prod"
# Définir SPRING_DATASOURCE_URL, SPRING_DATASOURCE_USERNAME, SPRING_DATASOURCE_PASSWORD, APP_JWT_SECRET, APP_CORS_ALLOWED_ORIGINS
java -jar target\morning-glory-backend-1.0.0.jar
```

### Frontend (PWA optimisée)
```powershell
cd C:\Users\XPRISTO\Desktop\morning_glory\frontend
npm run build
```
Artefact généré : `frontend/dist/morning-glory-frontend/browser/` (inclut `sw.js`, `offline.html`, `assets/manifest.webmanifest`, `assets/icons/`, `assets/plants/`, `assets/equipment/`).

---

## 6. Installation PWA (PC et smartphone)

- **En local** : accessible sur `http://localhost:4200` (contexte sécurisé accepté par les navigateurs pour les Service Workers).
- **En production publique** : un **hébergement HTTPS est obligatoire** pour l'activation du Service Worker, du mode hors ligne (`offline.html`) et de l'invite d'installation (`beforeinstallprompt`).
- **Nginx fourni** : [frontend/nginx.conf](frontend/nginx.conf) configure `Cache-Control: no-cache` sur `/sw.js`, le type MIME `application/manifest+json` sur `/assets/manifest.webmanifest` et la réécriture SPA (`try_files`).
- **Comportement hors ligne** : `/api/**` retourne HTTP `503` (JSON `{ offline: true }`) ; aucune fausse donnée n'est mise en cache ni affichée.

---

## 7. Sauvegarde et restauration PostgreSQL

### Sauvegarde (`pg_dump`)
```powershell
& "C:\Program Files\PostgreSQL\17\bin\pg_dump.exe" -h localhost -U morning_glory -d morning_glory -F p -f "backup_morning_glory.sql"
```

### Restauration (sur base vide)
```powershell
& "C:\Program Files\PostgreSQL\17\bin\psql.exe" -h localhost -U morning_glory -d morning_glory -f "backup_morning_glory.sql"
```

---

## 8. Documentation détaillée

- [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) — Architecture Angular / Spring Boot / PostgreSQL / PWA / Sécurité
- [docs/DATABASE.md](docs/DATABASE.md) — Schéma PostgreSQL complet et migrations `V1`–`V16`
- [docs/STATUS.md](docs/STATUS.md) — État honnête de chaque fonctionnalité (opérationnelle / simulée / non disponible)
- [docs/SOURCES_DONNEES.md](docs/SOURCES_DONNEES.md) — Sources officielles, données `TO_VERIFY` et provenance
- [docs/SOURCES_IMAGES.md](docs/SOURCES_IMAGES.md) — Crédits et licences des 192 photos plantes et 12 visuels équipements
- [docs/TESTS.md](docs/TESTS.md) — Tests réels exécutés, résultats et vérifications manuelles restantes
- [docs/AI_SCANNER.md](docs/AI_SCANNER.md) — Procédure de raccordement d'un futur modèle IA de vision
