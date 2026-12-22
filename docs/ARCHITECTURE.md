# Architecture — The Morning Glory

## 1. Vue d'ensemble

```mermaid
flowchart LR
    Browser["Navigateur / PWA (Desktop & Mobile)"]
    SW["Service Worker (/sw.js)"]
    NG["Angular 17 Standalone + Tailwind + Three.js"]
    API["Spring Boot 3.2.5 (REST + JWT + RBAC)"]
    PG["PostgreSQL 17 (Flyway V1-V16)"]
    AI["Modele IA Vision (Inactif / MODEL_UNAVAILABLE)"]
    LLM["Gemini API (Optionnel via env var)"]

    Browser --> SW
    SW --> NG
    NG -- "/api/** (JSON + Bearer JWT)" --> API
    API --> PG
    API -. "Si is_active=TRUE" .-> AI
    API -. "Si APP_CHAT_MODE=GEMINI + cle" .-> LLM
```

## 2. Espaces frontend & contrôle d'accès

| Espace | Préfixe URL | Guard Angular | Rôle backend | Fonctionnalités clés |
|---|---|---|---|---|
| Public | `/`, `/catalog`, `/regions`, `/auth` | Aucun | Public | Accueil, services + équipements, catalogue V2 en lecture, régions du Maroc, connexion / inscription B2C ou B2B |
| Particulier (B2C) | `/b2c/**` | `b2cGuard` | `ROLE_USER` | Dashboard, Mon jardin, Catalogue, Régions, Design 3D (lazy-loaded Three.js), Jardin intelligent (simulé), Analyse informative, Chatbot, Services & Demandes, Rapports d'eau, Notifications, Profil |
| Professionnel (B2B) | `/b2b/**` | `b2bGuard` | `ROLE_PRO` | Dashboard pro, Profil entreprise (`professional_profiles`), Services technologiques + équipements, Demandes projets clients (`service_requests` `B2B`), Projets clients, Design 3D, Capteurs (simulé), Catalogue, Régions, Chatbot, Compte |
| Administration | `/admin/**` | `adminGuard` | `ROLE_ADMIN` | Vue globale & KPIs, Utilisateurs (`USER`/`PRO`/`ADMIN`), Services (`FR`/`AR`/`EN`), Demandes B2C & B2B filtrables + historique, Catalogue plantes, Maladies, Parc IoT |

Les guards frontend redirigent tout utilisateur authentifié vers son propre espace s'il tente d'ouvrir un espace d'un autre rôle. La sécurité réelle est appliquée côté backend par Spring Security (`SecurityConfig` + `@PreAuthorize`).

## 3. Architecture backend (`backend/src/main/java/ma/morningglory/`)

- **Contrôleurs REST** :
  - `AuthController` (`/api/auth/register`, `/login`, `/config`, `/demo-login`, `/language`)
  - `ServiceController` (`/api/services`, public)
  - `ProProfileController` (`/api/pro/profile`, `ROLE_PRO`)
  - `ServiceRequestController` (`/api/requests/**`, authentifié avec isolation par `user_id`)
  - `BotanicalController` (`/api/botanical/**`, public : plantes V1/V2, extras, régions, sols, villes, maladies, `ai-status`)
  - `ClientController` & `GardenExtrasController` (`/api/client/**`, `ROLE_USER`, `ROLE_PRO`, `ROLE_ADMIN` — jardins, zones, plantes du jardin, `garden_designs` JSON, dashboard, alertes, rapports d'eau, appareils)
  - `IotController` (`/api/iot/**` — simulateur de scénarios, historique caméras, analyse honnête `MODEL_UNAVAILABLE`)
  - `ChatController` (`/api/chat/**` — contexte jardin, historique, envoi message)
  - `AdminController` (`/api/admin/**`, `ROLE_ADMIN`)
- **Sécurité** :
  - Authentification stateless par JWT HS256 (`JwtService` exige une clé décodée >= 32 octets via `APP_JWT_SECRET`, rejette toute clé vide, trop courte ou `change-me...`).
  - Mots de passe hachés via BCrypt.
  - Aucun secret en dur dans `application.properties`, `application-prod.properties` ou le code source.
- **Profils Spring** :
  - Défaut (local) : importe optionnellement `.env` via `spring.config.import`.
  - Production (`SPRING_PROFILES_ACTIVE=prod`) : `application-prod.properties` désactive le mode démo, Swagger UI, le simulateur IoT par défaut et les stacktraces HTTP.

## 4. Architecture PWA

- `frontend/src/assets/manifest.webmanifest` : nom, couleurs (`#59358F` / `#F3EDFC`), mode `standalone`, 10 icônes (`any` + `maskable`), raccourcis.
- `frontend/src/assets/icons/` : 11 icônes PNG officielles générées depuis `morning-glory-logo.svg` (`72` à `512` px + `apple-touch-icon.png`).
- `frontend/src/sw.js` : pré-cache minimal (`offline.html`, manifest, logo, placeholder SVG, icônes). Les appels `/api/**` restent strictement en **network-only** (retour HTTP `503` hors ligne).
- `frontend/src/offline.html` : écran de secours clair sans aucune donnée fictive.
- `frontend/src/app/app.component.ts` : enregistrement de `/sw.js`, bandeau hors ligne et invite d'installation `beforeinstallprompt`.
