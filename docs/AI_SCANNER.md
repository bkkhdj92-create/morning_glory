# Scanner IA — contrat d'intégration

La base ne produit **aucun diagnostic simulé**. Tant qu'aucun modèle n'est actif (`ai_models.is_active = FALSE`),
le scanner doit enregistrer le statut `MODEL_UNAVAILABLE` et afficher « diagnostic IA indisponible » — jamais un résultat aléatoire
ni déduit du nom du fichier (c'est ce que fait aujourd'hui `CameraAiService`, à remplacer lors du module backend « scanner »).

## Tables concernées
| Table | Rôle |
|---|---|
| `ai_models` | Registre des modèles : code, fournisseur (`LOCAL_MODEL` / `EXTERNAL_API`), variable d'environnement de l'URL/clé, seuil `min_confidence`, `is_active`. |
| `ai_class_mappings` | Relie chaque étiquette renvoyée par un modèle (ex. `Tomato___Early_blight`) à une `plants.id` et/ou `diseases.id` **vérifiées**. Une étiquette non mappée = « maladie détectée mais sans fiche vérifiée ». |
| `dataset_images` | Métadonnées des images PlantVillage/PlantDoc (split train/val/test) pour entraîner/évaluer. |
| `diagnosis_history` | Résultat enregistré : `status`, `confidence_score`, `model_code`, `model_version`, `top_predictions` (JSON), `recommendations`. |

## Contrat HTTP du service de modèle (`AI_DISEASE_MODEL_URL`)
```
POST {AI_DISEASE_MODEL_URL}/predict         Content-Type: multipart/form-data   champ « image »
→ 200 { "model_version": "1.0", "predictions": [ {"label": "Tomato___Early_blight", "score": 0.91}, ... ] }   (top-k, scores 0..1)
```

## Algorithme de décision (à implémenter dans `DiagnosisService`)
1. Aucun modèle actif → `MODEL_UNAVAILABLE`.
2. Appeler le modèle ; prendre la meilleure prédiction.
3. `score < ai_models.min_confidence` → `LOW_CONFIDENCE` (afficher les 3 meilleures hypothèses, demander une meilleure photo).
4. Étiquette absente de `ai_class_mappings` → `NOT_IDENTIFIED` (afficher l'étiquette brute, aucun traitement inventé).
5. `is_healthy` → `HEALTHY`.
6. Sinon → `DISEASE_FOUND` : charger depuis PostgreSQL `disease_symptoms`, `disease_causes`, `disease_solutions`, `disease_preventions` de `disease_id`, et enregistrer dans `diagnosis_history`.

## Options pour obtenir un vrai modèle
- **Entraîner** un classifieur (ex. MobileNetV3/EfficientNet, PyTorch) sur PlantVillage + PlantDoc (voir `docs/DATABASE.md`, section jeux de données). Attention : PlantVillage = feuilles isolées en laboratoire ; PlantDoc = photos réelles mais peu nombreuses. Prévoir un GPU et valider sur des photos locales.
- **API hébergée** d'identification/diagnostic : renseigner `provider = EXTERNAL_API` et la clé via variable d'environnement.
Les classes couvertes par le modèle doivent être mappées dans `ai_class_mappings` avant d'activer `is_active`.
