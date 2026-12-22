# Sources des données — Morning Glory

## 1. Sources enregistrées en base PostgreSQL (`data_sources` — 17 entrées)

| Code | Nom | URL | Statut de collecte |
|---|---|---|---|
| `MG_SEED_PLANTS` | Saisie initiale Morning Glory — plantes et soins (connaissances horticoles générales) | — | Seed interne (`TO_VERIFY`) |
| `MG_SEED_DISEASES` | Saisie initiale Morning Glory — maladies, ravageurs et traitements | — | Seed interne (`TO_VERIFY`) |
| `MG_SEED_CLIMATE` | Ordres de grandeur climatiques Morning Glory (estimations) | — | Estimations (`TO_VERIFY`) |
| `MG_SEED_GEO` | Régions et villes du Maroc — coordonnées approximatives | — | Seed interne (`TO_VERIFY`) |
| `GBIF` | GBIF — Global Biodiversity Information Facility (API species/match) | https://www.gbif.org | Référence enregistrée (`retrieved_at` vide) |
| `OPEN_METEO` | Open-Meteo Historical Weather API | https://open-meteo.com | Référence enregistrée (`retrieved_at` vide) |
| `PLANTVILLAGE` | PlantVillage Dataset (Hughes & Salathé, 2015) | https://github.com/spMohanty/PlantVillage-Dataset | Référence modèle futur |
| `PLANTDOC` | PlantDoc Dataset (Singh et al., 2020) | https://github.com/pratikkayal/PlantDoc-Dataset | Référence modèle futur |
| `DGM_MAROC` | Direction Générale de la Météorologie du Maroc | https://www.marocmeteo.ma | Référence officielle (`TO_VERIFY`) |
| `ONSSA` | Office National de Sécurité Sanitaire des produits Alimentaires | https://www.onssa.gov.ma | Référence officielle (`TO_VERIFY`) |
| `INRA_MAROC` | Institut National de la Recherche Agronomique | https://www.inra.ma | Référence officielle (`TO_VERIFY`) |
| `HCP_MAROC` | Haut-Commissariat au Plan (HCP Maroc) | https://www.hcp.ma | Référence officielle (`TO_VERIFY`) |
| `MIN_AGRI_MAROC` | Ministère de l'Agriculture, de la Pêche Maritime, du Développement Rural et des Eaux et Forêts | https://www.agriculture.gov.ma | Référence officielle (`TO_VERIFY`) |
| `ABH_MAROC` | Agences de Bassins Hydrauliques du Maroc (Ministère de l'Équipement et de l'Eau) | https://www.equipement.gov.ma | Référence officielle (`TO_VERIFY`) |
| `ONEE_MAROC` | Office National de l'Électricité et de l'Eau Potable | http://www.onee.ma | Référence officielle (`TO_VERIFY`) |
| `FAO_SOILS` | FAO — Soils Portal & EcoCrop / Irrigation Water Quality | https://www.fao.org/soils-portal | Référence officielle (`TO_VERIFY`) |
| `ASPCA_TOXIC` | ASPCA Animal Poison Control — Toxic & Non-Toxic Plants | https://www.aspca.org/pet-care/animal-poison-control/toxic-and-non-toxic-plants | Référence toxicité (`TO_VERIFY`) |

> **Règle de transparence** : aucune donnée régionale chiffrée n'a été inventée. Les profils `region_soil_profiles`, `region_water_profiles` et `plant_health_precautions` utilisent des niveaux qualitatifs et portent le statut `TO_VERIFY` tant qu'une vérification documentaire ligne par ligne n'a pas été réalisée par l'équipe.

## 2. Images et ressources visuelles

- **Plantes (`192 / 194`)** : photos locales sous licences libres téléchargées depuis **Wikimedia Commons** dans `frontend/src/assets/plants/`. Détail complet (auteur, licence, URL source) : [docs/SOURCES_IMAGES.md](SOURCES_IMAGES.md).
- **Équipements (`12 / 12`)** : stockés dans `frontend/src/assets/equipment/` :
  - `water-pump.jpg` : photo réelle libre (`Wikimedia Commons`, auteur `SeppVei`, domaine public).
  - 11 autres visuels : illustrations réalistes générées spécifiquement par équipement (identifiées comme telles dans l'interface).
- **Identité graphique** : `morning-glory-logo.svg` et 11 icônes PNG PWA dérivées dans `frontend/src/assets/icons/`.

## 3. Avertissement permanent

Les informations botaniques, précautions santé (allergies, asthme, toxicité enfants/animaux) et pistes par symptômes sont fournies **à titre indicatif uniquement** et ne remplacent ni l'avis d'un médecin/allergologue ni celui d'un expert agronome.
