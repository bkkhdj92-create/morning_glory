# 🌸 Morning Glory — Jardinage Intelligent IA & IoT (Tétouan, Maroc)

> **Concept :** Comme le liseron (*Morning Glory*) qui s'ouvre chaque matin à la lumière, votre jardin s'éveille, s'analyse et s'irrigue intelligemment tout en préservant les ressources hydriques du Maroc.

---

## 1. Architecture du projet

```text
morning_glory/
├── docker-compose.yml
├── README.md
├── backend/
│   ├── Dockerfile
│   ├── pom.xml
│   └── src/main/
│       ├── java/ma/morningglory/
│       │   ├── MorningGloryApplication.java
│       │   ├── config/OpenApiConfig.java
│       │   ├── controller/ (Auth, Client, Iot, Plant, Chat, Admin)
│       │   ├── dto/
│       │   ├── exception/
│       │   ├── model/ & model/enums/
│       │   ├── repository/
│       │   ├── security/ (JWT, SecurityConfig, DemoCredentialBootstrap)
│       │   └── service/ (IoTSimulator, IotRuleEngine, CameraAi, ChatModel Mock/Gemini, Client, Admin)
│       └── resources/
│           ├── application.properties
│           └── db/migration/
│               ├── V1__init_schema.sql
│               ├── V2__iot_and_plants.sql
│               └── V3__chatbot_and_seed.sql
└── frontend/
    ├── Dockerfile
    ├── nginx.conf
    ├── package.json
    ├── angular.json
    ├── tailwind.config.js
    └── src/
        ├── assets/i18n/ (fr.json, ar.json)
        └── app/
            ├── core/ (guards, interceptors, models, pipes, services)
            ├── shared/components/ (chart-card, chatbot-widget)
            └── features/
                ├── landing/
                ├── auth/
                ├── client/ (dashboard, devices, catalog, water-reports, gardeners, assistant)
                └── admin/ (overview, requests, catalog, iot-fleet, users)
```

---

## 2. Démarrage rapide (Docker Compose)

Lancez PostgreSQL 15, le backend Spring Boot 3.2 et le frontend Angular (Nginx) en une seule commande :

```bash
docker compose up --build
```

Accès aux services :
- **Frontend Angular :** http://localhost:4200
- **Backend API :** http://localhost:8080
- **Swagger / OpenAPI :** http://localhost:8080/swagger-ui.html

### Activer le mode IA Google Gemini (optionnel)

Par défaut, `APP_CHAT_MODE=MOCK` fonctionne hors ligne en lisant les données réelles du jardin en base. Pour activer Google Gemini :

```bash
APP_CHAT_MODE=GEMINI GEMINI_API_KEY=votre_cle_gemini docker compose up --build
```

---

## 3. Démarrage local (sans Docker)

1. **Base de données :** Créez une base PostgreSQL `morning_glory` (utilisateur `morning_glory`, mot de passe `morning_glory_secret`).
2. **Backend :**
   ```bash
   cd backend
   mvn spring-boot:run
   ```
3. **Frontend :**
   ```bash
   cd frontend
   npm install
   npm start
   ```

---

## 4. Comptes de démonstration

| Rôle | Email | Mot de passe | Redirection |
| --- | --- | --- | --- |
| **Client** | `client@morningglory.ma` | `Client123!` | `/app/dashboard` |
| **Administrateur** | `admin@morningglory.ma` | `Admin123!` | `/admin/overview` |

Des boutons **« Démo Client »** et **« Démo Admin »** sont également disponibles directement sur `/auth`.

---

## 5. Tester l'ingestion IoT depuis un ESP32 (`curl`)

L'endpoint `POST /api/iot/ingest` accepte la clé globale `X-Device-Key: MG-TETOUAN-IOT-KEY-2026` ou la clé propre au capteur (`mg-key-sens-001`).

### A. Mesure nominale ESP32
```bash
curl -X POST http://localhost:8080/api/iot/ingest \
  -H "Content-Type: application/json" \
  -H "X-Device-Key: MG-TETOUAN-IOT-KEY-2026" \
  -d '{
    "deviceUid": "MG-SENS-001",
    "soilMoisturePct": 42.5,
    "temperatureC": 23.4,
    "airHumidityPct": 61.0,
    "waterFlowLpm": 0.0
  }'
```

### B. Déclencher un scénario Sol Sec (Alerte `DRY_SOIL` + Arrosage Auto 60s)
```bash
curl -X POST http://localhost:8080/api/iot/ingest \
  -H "Content-Type: application/json" \
  -H "X-Device-Key: MG-TETOUAN-IOT-KEY-2026" \
  -d '{
    "deviceUid": "MG-SENS-001",
    "soilMoisturePct": 18.0,
    "temperatureC": 29.1,
    "airHumidityPct": 43.0,
    "waterFlowLpm": 0.0
  }'
```

### C. Déclencher une Fuite d'Eau Critique (`WATER_LEAK`)
```bash
curl -X POST http://localhost:8080/api/iot/ingest \
  -H "Content-Type: application/json" \
  -H "X-Device-Key: MG-TETOUAN-IOT-KEY-2026" \
  -d '{
    "deviceUid": "MG-FLOW-002",
    "soilMoisturePct": 44.0,
    "temperatureC": 22.8,
    "airHumidityPct": 60.0,
    "waterFlowLpm": 16.8
  }'
```

---

## 6. Scénario de démonstration complet

1. **Vitrine & i18n (`/`):** Parcourez la Landing Page, filtrez le catalogue marocain et cliquez sur `FR | AR` pour vérifier la bascule instantanée **LTR / RTL**.
2. **Authentification dynamique (`/auth`):** Testez la bascule Connexion / Inscription, puis cliquez sur **Démo Client**.
3. **Dashboard temps réel (`/app/dashboard`):**
   - Observez les jauges des 2 zones du jardin **Villa Liseron - Tétouan**.
   - Cliquez sur **Simuler sol sec** : une alerte `DRY_SOIL` apparaît, l'arrosage automatique de 60s se déclenche et l'humidité remonte.
   - Cliquez sur **Simuler fuite d'eau** : une alerte `CRITICAL` `WATER_LEAK` apparaît, puis résolvez-la.
4. **Caméras & Diagnostic IA (`/app/devices`):** Lancez **Tester détection Oïdium** ou importez une photo de feuille pour obtenir un diagnostic et une recommandation de traitement.
5. **Assistant IA (`/app/assistant` ou widget flottant):** Demandez *« Dois-je arroser aujourd'hui ? »* — le bot lit l'humidité réelle de vos zones en base. Demandez *« Feuilles jaunes sur mes rosiers »* pour voir apparaître le bouton **« Faire intervenir un jardinier »**.
6. **Jardiniers & Rapports d'Eau (`/app/water-reports`, `/app/gardeners`):** Consultez les économies en litres et MAD, exportez le CSV, puis réservez une intervention terrain.
7. **Console Admin (`/admin/overview`):** Déconnectez-vous et cliquez sur **Démo Admin** pour piloter les KPIs globaux, assigner un jardinier à la demande créée, gérer le catalogue plantes et provisionner de nouveaux capteurs ESP32.

---

## Base de données complète (V4–V12)

Régions et villes du Maroc, 73 plantes, 28 maladies et ravageurs, recommandations par ville, arrosage personnalisé, historique de diagnostics, favoris, chatbot et projets de jardin : voir **[docs/DATABASE.md](docs/DATABASE.md)** (installation, schéma, tests, provenance des données) et **[docs/AI_SCANNER.md](docs/AI_SCANNER.md)** (scanner IA). Tests : `scripts/test_db.sh`.
