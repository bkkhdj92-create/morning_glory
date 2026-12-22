# État réel des fonctionnalités — Morning Glory

Ce document distingue honnêtement ce qui est **opérationnel**, **simulé**, **non disponible** ou **à compléter**.

## 1. Fonctionnalités opérationnelles (persistantes en PostgreSQL)

- **Authentification & RBAC** : inscription B2C (`ROLE_USER`) et B2B (`ROLE_PRO` avec création de `professional_profiles` sans jardin de départ), connexion JWT HS256, validation stricte de `APP_JWT_SECRET` (>= 32 octets), déconnexion, `GET /api/auth/config`, `POST /api/auth/demo-login` (bloqué si `APP_DEMO_MODE=false`), guards Angular et autorisations Spring Security.
- **Séparation réelle B2C / B2B / Admin** : trois layouts distincts (`/b2c/**`, `/b2b/**`, `/admin/**`), profil professionnel en PostgreSQL (aucun stockage `localStorage`), demandes unifiées `service_requests` (`customer_type = B2C | B2B`) avec `service_request_status_history`.
- **Catalogue botanique V2** : `194` plantes, filtres (recherche, catégorie, région, sol, eau, soleil, bénéfices, allergies/asthme, enfants, animaux), fiches complètes (`GET /api/botanical/plants/{id}` + `/extras`), maladies, précautions santé, plantes liées, **`192 / 194` photos locales Wikimedia Commons**.
- **Régions du Maroc (`/regions`, `/b2c/regions`, `/b2b/regions`)** : `12` régions administratives, profils eau/bassins hydrauliques, sols dominants, `69` villes, recommandations/exclusions calculées côté backend, indication explicite des sources et du statut `TO_VERIFY`.
- **Services & Technologies & équipements** : `8` services en base (`FR`/`AR`/`EN`), modale détaillée des services (tarif indiqué honnêtement « sur devis »), section **Technologies & équipements** de `12` équipements filtrables par catégorie avec modale détaillée et lien vers le service associé.
- **Gestion de jardins** : CRUD jardins, zones et plantes du jardin (`MyGardenComponent`).
- **Design 3D WebGL (Three.js)** : scène interactive Three.js chargée en lazy-loading (`loadComponent`), modèles low-poly procéduraux (arbres, fleurs, pelouse, pergola, capteur, éclairage solaire, goutte-à-goutte), ajout de plantes du catalogue réel, déplacement sur le sol via Raycaster, échelle/rotation, `OrbitControls`, sauvegarde/chargement/mise à jour/suppression en JSON dans `garden_designs`.
- **Administration** : KPIs globaux & étendus, gestion des utilisateurs (`ROLE_USER` / `ROLE_PRO` / `ROLE_ADMIN`), CRUD services (`FR`/`AR`/`EN`), gestion et filtrage des demandes `B2C`/`B2B` avec historique, CRUD plantes, CRUD maladies.
- **Internationalisation FR / AR / EN & RTL** : `151+` clés synchronisées dans `fr.json`, `ar.json` et `en.json`, sélecteur visible dans chaque espace, direction `dir="rtl"` pour l'arabe, persistance de la préférence de langue via `PATCH /api/auth/language`.
- **PWA installable** : `manifest.webmanifest` complet, 11 icônes PNG officielles, Service Worker `/sw.js`, page `offline.html`, bannière hors ligne et invite d'installation (`beforeinstallprompt`), configuration Nginx dédiée.

## 2. Fonctionnalités simulées (identifiées clairement dans l'interface)

- **Capteurs IoT & télémétrie (Jardin intelligent)** : humidité du sol, température, humidité de l'air et débit d'eau sont générés par `IoTSimulatorService` (aucun capteur physique raccordé). Les scénarios `DRY_SOIL` et `WATER_LEAK`, la création d'alertes et l'arrosage manuel/automatique fonctionnent réellement en base sur ces mesures simulées.
- **Chatbot (mode `MOCK` par défaut)** : réponses générées depuis les tables PostgreSQL (`plants`, `diseases`, `regions`, `services`, `plant_health_precautions`, `chatbot_knowledge`) en FR/AR/EN. Ce n'est **pas** un LLM externe tant que `APP_CHAT_MODE=GEMINI`, `GEMINI_API_KEY` et `GEMINI_MODEL` ne sont pas configurés.
- **11 des 12 visuels d'équipements** : illustrations réalistes générées spécifiquement pour chaque équipement (seule `water-pump.jpg` est une photo réelle Wikimedia Commons) ; mentionné dans chaque fiche détaillée et dans `docs/SOURCES_IMAGES.md`.

## 3. Fonctionnalités non disponibles / externes non configurées

- **Diagnostic photo par IA (vision)** : aucun modèle entraîné (`plantvillage-cnn`, `plantid-api`) n'est actif (`is_active = FALSE` dans `ai_models`). L'API retourne honnêtement `MODEL_UNAVAILABLE` et enregistre la vérification dans `diagnosis_history` (voir `docs/AI_SCANNER.md`). Le questionnaire guidé par symptômes fonctionne en mode informatif.
- **Connexion Google OAuth** : non configurée ; le bouton est affiché comme *« Bientôt disponible »*.
- **Intégration Gemini API (chatbot externe)** : optionnelle ; désactivée par défaut (`APP_CHAT_MODE=MOCK`).

## 4. Éléments restant à compléter / vérifier

- **2 plantes sans photo Wikimedia Commons exacte** : `#175 Romarin rampant` (*Rosmarinus prostratus*) et `#178 Thym du Maroc (Zaitra)` (*Thymus satureioides*). Affichées avec une carte botanique spécifique indiquant nom commun, nom scientifique et catégorie.
- **Données régionales / précautions santé `TO_VERIFY`** : à valider avec les sources officielles locales (ABH, INRA Maroc, DGM, ONSSA, etc.) avant toute exploitation professionnelle.
- **Vérification finale en environnement HTTPS public** : validation du Service Worker, de l'installation mobile/desktop et du fonctionnement hors ligne hors `localhost`.
