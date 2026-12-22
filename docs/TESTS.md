# Rapport de tests — Morning Glory (Étapes 7 & 8)

Date d'exécution : **21 décembre 2026**.

## 1. Tests unitaires backend (`mvn test package`)

- Classe : `ma.morningglory.security.JwtServiceTest` (4 tests JUnit 5)
  - `rejectsEmptyOrBlankSecret` : ✅ PASS
  - `rejectsPlaceholderSecret` : ✅ PASS
  - `rejectsShortOrInvalidBase64Secret` : ✅ PASS
  - `acceptsValidSecretAndRoundTripsToken` : ✅ PASS
- **Résultat** : `Tests run: 4, Failures: 0, Errors: 0, Skipped: 0` — JAR `backend/target/morning-glory-backend-1.0.0.jar` généré.

## 2. Tests fonctionnels end-to-end API (sur `http://localhost:8080` + PostgreSQL 17)

Exécutés avec des comptes isolés (`qa.stage7.user@example.invalid`, `qa.stage7.pro@example.invalid`) supprimés immédiatement après vérification.

| Domaine | Test exécuté | Résultat réel |
|---|---|---|
| Config Auth | `GET /api/auth/config` | ✅ `demoMode=False` |
| Services | `GET /api/services` | ✅ `count=8` |
| Régions Maroc | `GET /api/botanical/regions` + `/MS` | ✅ `12` régions ; `MS`: `stress=VERY_HIGH`, `soils=2`, `rec=12`, `avoid=10` |
| Catalogue V2 | `GET /api/botanical/v2/plants` | ✅ `total=194`, `withImg=192` |
| Détail plante | `GET /api/botanical/plants/93` (`Abélia`) | ✅ `img=/assets/plants/abelia-x-grandiflora.jpg`, `diseases=1` |
| Extras plante | `GET /api/botanical/v2/plants/12/extras` (`Laurier-rose`) | ✅ `precautions=2`, `related=6` |
| Statut IA | `GET /api/botanical/ai-status` | ✅ `models=3`, `active=0` |
| Inscription B2C/B2B | `POST /api/auth/register` (`USER` & `PRO`) | ✅ `ROLE_USER` et `ROLE_PRO` créés |
| Connexion & erreurs | Bon mot de passe / mauvais mot de passe / sans token | ✅ `200` / `401` / `403` |
| Mode démo | `POST /api/auth/demo-login` (`APP_DEMO_MODE=false`) | ✅ `403` |
| RBAC | `USER→/api/pro/profile`, `USER→/api/admin/users`, `PRO→/api/admin/service-requests` | ✅ `403` / `403` / `403` |
| Jardin de départ | `GET /api/client/gardens` (`USER`) | ✅ `1` jardin créé |
| Design 3D CRUD | `POST` → `GET` → `PUT` → `DELETE` `/api/client/garden-designs` | ✅ `created=2`, `listed=1`, `afterDelete=0` |
| Dashboard & IoT simulé | `dashboard` → `DRY_SOIL` → `resolve alert` | ✅ `zones=1`, `alertsTriggered=1`, `resolved=True` |
| Demandes B2C/B2B | `POST` B2C & B2B → lecture croisée PRO→B2C → `cancel` B2B | ✅ `crossRead=403`, `status=CANCELLED`, `history=2` |
| Chatbot | Services FR, `laurier-rose` FR, `water today?` EN | ✅ Réponses retournées (`341` car.) ; bug d'appariement `laurier-rose` → `laurier-sauce` **détecté et corrigé** dans `MockChatModel.java` |
| Nettoyage BDD | Compteurs finaux après `DELETE` des lignes QA | ✅ `users=3`, `gardens=2`, `zones=3`, `garden_designs=0`, `service_requests=1`, `professional_profiles=0` |

## 3. Bug réel détecté et corrigé pendant les tests

- **`MockChatModel.java` (`searchPlant`)** : lors d'une question sur `laurier-rose`, la recherche par premier mot (`laurier`) pouvait retourner un autre laurier avant `Laurier-rose` (qui porte les précautions `CHILD_TOXIC` / `PET_TOXIC`). Corrigé en priorisant la **correspondance exacte sur le nom complet** (FR/EN/scientifique, trié par longueur décroissante) avant tout repli sur le premier mot.
- **Vérification sur le JAR packagé (`morning-glory-backend-1.0.0.jar`, port temporaire `18094`)** :
  - `GET /api/auth/config` → ✅ `demoMode=False`
  - Chatbot `laurier-rose` → ✅ `Nerium oleander=True`, précautions `CHILD_TOXIC` + `PET_TOXIC=True`
  - Chatbot services en arabe → ✅ réponse `489` caractères
  - Chatbot région Marrakech → ✅ `VERY_HIGH=True`
  - `GET /api/botanical/regions` → ✅ `count=12`
  - Nettoyage vérifié : `users=3`, `gardens=2`, `zones=3`, `service_requests=1`, `garden_designs=0`.

## 4. Vérifications HTTP des assets locaux (`http://localhost:4200`)

- `/assets/plants/abelia-x-grandiflora.jpg`, `prunus-armeniaca.jpg`, `artemisia-absinthium.jpg`, `phalaenopsis-spp.jpg` → ✅ `200 OK (image/jpeg)`.
- `/assets/equipment/soil-moisture-sensor.jpg`, `rain-sensor.jpg`, `solenoid-valve.jpg`, `smart-irrigation-controller.jpg`, `weather-station.jpg`, `water-pump.jpg` → ✅ `200 OK (image/jpeg)`.

## 5. Parité i18n

- `fr.json`, `ar.json`, `en.json` : clés vérifiées synchronisées (FR/AR/EN incluant `NAV.REGIONS`).

## 6. Vérifications manuelles restantes (non automatisées ici)

- Contrôle visuel complet dans un navigateur réel (desktop & mobile `390×844`, mode RTL arabe) des modales plantes/équipements, de la scène WebGL Three.js (glisser-déposer Raycaster tactile), et de la page **Régions du Maroc**.
- Test d'installation PWA réel (Chrome/Edge PC, Android Chrome, iOS Safari) et mode hors ligne (`offline.html`) sur hébergement **HTTPS** en production.
- Tests unitaires frontend Angular (`Karma/Jasmine`) non présents dans le dépôt initial.
