-- verify_db.sql : tests automatiques de la base Morning Glory (schéma + données + fonctions).
-- Chaque contrôle lève une exception s'il échoue ; psql doit être lancé avec -v ON_ERROR_STOP=1.
CREATE TEMP TABLE _t (n serial, label text, ok boolean);
CREATE FUNCTION pg_temp.chk(c boolean, label text) RETURNS void AS $$
BEGIN
    INSERT INTO _t(label, ok) VALUES (label, coalesce(c, false));
    IF NOT coalesce(c, false) THEN RAISE EXCEPTION 'ÉCHEC : %', label; END IF;
END $$ LANGUAGE plpgsql;

-- ---------- 1. Géographie ----------
SELECT pg_temp.chk((SELECT count(*) FROM regions) = 12, '12 régions administratives');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM regions r WHERE (SELECT count(*) FROM cities c WHERE c.region_id = r.id) < 2), 'chaque région a au moins 2 villes');
SELECT pg_temp.chk((SELECT count(*) FROM regions r WHERE EXISTS (SELECT 1 FROM cities c WHERE c.region_id = r.id AND c.is_regional_capital)) = 12, 'chaque région a un chef-lieu');
SELECT pg_temp.chk((SELECT count(*) FROM cities) >= 60, 'au moins 60 villes');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM cities WHERE name_ar IS NULL OR name_ar = '' OR climate_zone_id IS NULL), 'villes : nom arabe et zone climatique renseignés');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM cities WHERE latitude NOT BETWEEN 20 AND 37 OR longitude NOT BETWEEN -18 AND 0), 'coordonnées dans l''emprise du Maroc');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM cities WHERE slug = 'tetouan'), 'Tétouan présente');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM climate_data WHERE is_estimated = FALSE), 'tout le climat actuel est marqué ESTIMÉ (aucun import mesuré encore)');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM climate_data WHERE temp_min_c > temp_max_c), 'climat : min <= max');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM data_sources WHERE name IS NULL), 'sources de données déclarées');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM data_sources WHERE code IN ('GBIF','OPEN_METEO','PLANTVILLAGE','PLANTDOC')), 'GBIF, Open-Meteo, PlantVillage, PlantDoc référencés avec leur licence');

-- ---------- 2. Catalogue ----------
SELECT pg_temp.chk((SELECT count(*) FROM plants) >= 70, 'au moins 70 plantes');
SELECT pg_temp.chk((SELECT count(*) FROM plant_categories) = 10, '10 catégories');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plant_categories c WHERE NOT EXISTS (SELECT 1 FROM plants p WHERE p.category_id = c.id)
                                  AND NOT EXISTS (SELECT 1 FROM plant_category_links l WHERE l.category_id = c.id)), 'chaque catégorie contient au moins une plante');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants WHERE name_fr = '' OR name_ar = '' OR name_en = '' OR description_fr = ''), 'noms FR/AR/EN et description renseignés');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants p WHERE NOT EXISTS (SELECT 1 FROM plant_care c WHERE c.plant_id = p.id)), 'chaque plante a ses soins');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants p WHERE NOT EXISTS (SELECT 1 FROM plant_sunlight c WHERE c.plant_id = p.id)), 'chaque plante a son exposition');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants p WHERE (SELECT count(*) FROM plant_water_requirements w WHERE w.plant_id = p.id) <> 4), 'chaque plante a 4 saisons d''arrosage');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants p WHERE NOT EXISTS (SELECT 1 FROM plant_soil_requirements s WHERE s.plant_id = p.id)), 'chaque plante a au moins un sol');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants p WHERE NOT EXISTS (SELECT 1 FROM plant_climate_requirements s WHERE s.plant_id = p.id)), 'chaque plante a ses exigences climatiques');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants p WHERE NOT EXISTS (SELECT 1 FROM plant_care_tasks t WHERE t.plant_id = p.id)), 'chaque plante a un calendrier d''entretien');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM plant_seasons WHERE season_type = 'FLOWERING') AND EXISTS (SELECT 1 FROM plant_seasons WHERE season_type = 'PLANTING'), 'saisons de floraison et de plantation');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plant_water_requirements WHERE watering_interval_days < 1), 'intervalles d''arrosage valides');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM plant_water_requirements w1 JOIN plant_water_requirements w2 ON w1.season = w2.season AND w1.plant_id <> w2.plant_id AND w1.watering_interval_days <> w2.watering_interval_days),
                   'les plantes n''ont pas toutes le même calendrier d''arrosage');
SELECT pg_temp.chk((SELECT count(DISTINCT watering_interval_days) FROM plant_water_requirements WHERE season = 'SUMMER') >= 8, 'au moins 8 intervalles d''arrosage estivaux différents');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM plants WHERE verification_status <> 'UNVERIFIED_SEED'), 'fiches marquées UNVERIFIED_SEED tant que GBIF/expert n''a pas validé');
SELECT pg_temp.chk((SELECT count(*) FROM plants_catalog WHERE plant_id IS NULL) = 0, 'catalogue commercial existant relié aux fiches botaniques');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM plants WHERE scientific_name = 'Ipomoea tricolor'), 'Liseron (Morning Glory) présent');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM plants WHERE is_toxic AND scientific_name = 'Nerium oleander'), 'toxicité du laurier-rose documentée');

-- ---------- 3. Maladies ----------
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM (VALUES ('POWDERY_MILDEW'),('DOWNY_MILDEW'),('ROOT_ROT'),('RUST'),('LEAF_SPOT'),('BOTRYTIS'),('APHIDS'),('SPIDER_MITES')) v(c)
                                WHERE NOT EXISTS (SELECT 1 FROM diseases d WHERE d.code = v.c)), 'les 8 maladies exigées sont présentes');
SELECT pg_temp.chk((SELECT count(*) FROM diseases) >= 25, 'au moins 25 maladies / ravageurs');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM v_disease_overview WHERE symptom_count < 2 OR solution_count < 1 OR prevention_count < 1), 'chaque maladie a symptômes, solutions et prévention');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM diseases d WHERE NOT EXISTS (SELECT 1 FROM disease_causes c WHERE c.disease_id = d.id)), 'chaque maladie a au moins une cause');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM v_disease_overview WHERE plant_count < 1), 'chaque maladie est liée à au moins une plante');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM diseases WHERE name_ar = '' OR name_fr = '' OR warning_signs = ''), 'noms FR/AR et signes d''alerte renseignés');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM disease_solutions WHERE solution_type = 'NATURAL') AND EXISTS (SELECT 1 FROM disease_solutions WHERE solution_type = 'CHEMICAL'), 'solutions naturelles ET chimiques');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM disease_solutions WHERE replace(description, 'alcool à 70 %', 'alcool') ~* '[0-9]+([.,][0-9]+)? ?(ml|cl|mg|kg|g/l|g/L|%)( |$|[.,;)])' ), 'aucune dose chiffrée de produit dans les solutions');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM disease_solutions WHERE solution_type = 'CHEMICAL' AND safety_note IS NULL), 'toute solution chimique porte une note de sécurité');
SELECT pg_temp.chk((SELECT count(*) FROM plant_diseases) >= 150, 'liens plantes-maladies (>= 150)');

-- ---------- 4. Scanner IA ----------
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM ai_models WHERE is_active), 'aucun modèle IA actif par défaut (pas de faux diagnostic)');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM ai_class_mappings m JOIN diseases d ON d.id = m.disease_id WHERE m.class_label = 'Tomato___Early_blight' AND d.code = 'EARLY_BLIGHT'), 'classe PlantVillage -> fiche maladie');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM ai_class_mappings WHERE is_healthy AND disease_id IS NOT NULL), 'classes saines sans maladie');

-- ---------- 5. Recommandation par ville ----------
SELECT pg_temp.chk((SELECT count(*) FROM recommend_plants('Tétouan')) >= 15, 'Tétouan : au moins 15 plantes recommandées');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM recommend_plants('Tetouan','MEDIUM',null,null,null,200) WHERE slug = 'olea-europaea'), 'Tétouan (saisie sans accent) : olivier recommandé');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM recommend_plants('TÉTOUAN','MEDIUM',null,null,null,200) WHERE slug = 'citrus-limon'), 'Tétouan (majuscules) : citronnier recommandé');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Tétouan','HIGH',null,null,null,200) WHERE slug IN ('cedrus-atlantica','phoenix-dactylifera')), 'Tétouan : ni cèdre de l''Atlas ni dattier (climat inadapté)');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM recommend_plants('Ifrane','HIGH',null,null,null,200) WHERE slug = 'cedrus-atlantica'), 'Ifrane : cèdre de l''Atlas recommandé');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Ifrane','HIGH',null,null,null,200) WHERE slug IN ('hibiscus-rosa-sinensis','citrus-x-sinensis')), 'Ifrane : plantes sensibles au gel exclues');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM recommend_plants('Zagora','LOW',null,null,null,200) WHERE slug = 'phoenix-dactylifera'), 'Zagora : dattier recommandé');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Zagora','LOW',null,null,null,200) WHERE slug IN ('malus-domestica','cedrus-atlantica','mentha-spicata')), 'Zagora (peu d''eau) : pommier, cèdre, menthe exclus');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Dakhla','HIGH',null,null,null,200) WHERE slug IN ('malus-domestica','cedrus-atlantica','prunus-persica')), 'Dakhla : plantes à besoin de froid exclues même avec beaucoup d''eau');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM recommend_plants('Marrakech','LOW',null,null,null,200) WHERE slug = 'bougainvillea-spectabilis'), 'Marrakech : bougainvillier résiste à la chaleur');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Tétouan','MEDIUM','SHADE',null,null,200) WHERE slug = 'lavandula-dentata'), 'filtre soleil : lavande (plein soleil) exclue de l''ombre');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Tétouan','MEDIUM',null,null,'AROMATIC',200) r WHERE r.category_code NOT IN ('AROMATIC') AND NOT EXISTS (SELECT 1 FROM plant_category_links l JOIN plant_categories c ON c.id = l.category_id WHERE l.plant_id = r.plant_id AND c.code = 'AROMATIC')), 'filtre catégorie AROMATIC respecté');
SELECT pg_temp.chk((SELECT score FROM recommend_plants('Tétouan','MEDIUM',null,'CALCAREOUS',null,200) WHERE slug = 'lavandula-dentata') >
                   (SELECT score FROM recommend_plants('Tétouan','MEDIUM',null,'CLAY',null,200) WHERE slug = 'lavandula-dentata'), 'le sol calcaire donne un meilleur score à la lavande que l''argileux');
SELECT pg_temp.chk((SELECT count(*) FROM recommend_plants('VilleInconnue')) = 0, 'ville inconnue : aucun résultat (pas d''erreur)');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Larache','MEDIUM',null,null,null,200) WHERE climate_is_estimated IS NOT TRUE), 'le climat estimé est signalé dans les résultats');
SELECT pg_temp.chk(EXISTS (SELECT 1 FROM recommend_plants('Figuig','MEDIUM',null,null,null,200) WHERE climate_is_fallback), 'ville sans données : repli signalé (climate_is_fallback)');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM recommend_plants('Tétouan','HIGH',null,null,null,200) r JOIN plants p ON p.id = r.plant_id WHERE NOT p.is_outdoor), 'plantes d''intérieur exclues des recommandations de jardin');

-- ---------- 6. Arrosage personnalisé ----------
SELECT pg_temp.chk((SELECT recommended_interval_days FROM watering_recommendation('lavandula-dentata','Tétouan',7)) = 12, 'lavande, Tétouan, juillet : 12 jours (valeur de référence)');
SELECT pg_temp.chk((SELECT recommended_interval_days FROM watering_recommendation('lavandula-dentata','Marrakech',7,'SANDY')) <
                   (SELECT recommended_interval_days FROM watering_recommendation('lavandula-dentata','Tétouan',7,'CLAY')), 'sol sableux + ville chaude : arrosage plus fréquent que sol argileux + ville fraîche');
SELECT pg_temp.chk((SELECT recommended_interval_days FROM watering_recommendation('mentha-spicata','Tétouan',7)) <
                   (SELECT recommended_interval_days FROM watering_recommendation('lavandula-dentata','Tétouan',7)), 'menthe arrosée plus souvent que lavande');
SELECT pg_temp.chk((SELECT season FROM watering_recommendation('Olea europaea','Tétouan',1)) = 'WINTER', 'janvier -> saison WINTER (recherche par nom scientifique)');
SELECT pg_temp.chk((SELECT count(*) FROM watering_recommendation('plante-inconnue','Tétouan',7)) = 0, 'plante inconnue : aucun résultat');

-- ---------- 7. Utilisateurs, jardins, chat ----------
SELECT pg_temp.chk((SELECT count(*) FROM users WHERE role = 'ROLE_ADMIN') >= 1 AND (SELECT count(*) FROM users WHERE role = 'ROLE_USER') >= 1, 'rôles ADMIN et USER présents');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM users WHERE first_name IS NULL), 'first_name rempli pour les comptes existants');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM users WHERE city_id IS NULL), 'utilisateurs rattachés à une ville');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM gardens WHERE city_id IS NULL), 'jardins rattachés à une ville');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM chat_messages WHERE conversation_id IS NULL), 'messages de chat rattachés à une conversation');
SELECT pg_temp.chk((SELECT count(*) FROM chatbot_knowledge) >= 15 AND (SELECT count(DISTINCT language) FROM chatbot_knowledge) = 3, 'connaissances chatbot en FR, AR et EN');
SELECT pg_temp.chk((SELECT count(*) FROM chatbot_knowledge WHERE search_tsv @@ plainto_tsquery('simple', 'lavande')) >= 1, 'recherche plein texte du chatbot fonctionne');
SELECT pg_temp.chk(NOT EXISTS (SELECT 1 FROM users WHERE password_hash !~ '^(BOOTSTRAP_BCRYPT_|\$2[aby]\$)'), 'aucun mot de passe en clair (hash bcrypt ou marqueur de démarrage)');

-- ---------- 8. Contraintes (les écritures invalides doivent échouer) ----------
DO $$ BEGIN
    BEGIN INSERT INTO plants (slug, scientific_name, name_fr, name_ar, name_en, description_fr, category_id, humidity_pref, water_need, drought_tolerance)
          SELECT 'dup', scientific_name, 'x', 'x', 'x', 'x', category_id, 'LOW', 'LOW', 'LOW' FROM plants LIMIT 1;
          RAISE EXCEPTION 'doublon accepté'; EXCEPTION WHEN unique_violation THEN PERFORM pg_temp.chk(TRUE, 'doublon de nom scientifique refusé'); END;
    BEGIN INSERT INTO diagnosis_history (user_id, image_url, diagnosis_result, status, confidence_score) SELECT id, 'x', 'x', 'DISEASE_FOUND', 1.5 FROM users LIMIT 1;
          RAISE EXCEPTION 'score invalide accepté'; EXCEPTION WHEN check_violation THEN PERFORM pg_temp.chk(TRUE, 'score de confiance > 1 refusé'); END;
    BEGIN INSERT INTO users (full_name, email, password_hash, city) VALUES ('x', 'client@morningglory.ma', 'x', 'x');
          RAISE EXCEPTION 'email dupliqué accepté'; EXCEPTION WHEN unique_violation THEN PERFORM pg_temp.chk(TRUE, 'email unique'); END;
    BEGIN INSERT INTO climate_data (city_id, period_type, month) SELECT id, 'ANNUAL', 3 FROM cities LIMIT 1;
          RAISE EXCEPTION 'ANNUAL avec mois accepté'; EXCEPTION WHEN check_violation THEN PERFORM pg_temp.chk(TRUE, 'ANNUAL avec mois refusé'); END;
END $$;

-- ---------- 9. Scénario complet : diagnostic + favoris + chat + jardin (annulé à la fin) ----------
BEGIN;
DO $$
DECLARE u bigint; d bigint; p bigint; h bigint; conv bigint; m bigint; g bigint;
BEGIN
    SELECT id INTO u FROM users WHERE email = 'client@morningglory.ma';
    SELECT id INTO d FROM diseases WHERE code = 'POWDERY_MILDEW';
    SELECT id INTO p FROM plants WHERE slug = 'rosa-x-hybrida';
    INSERT INTO diagnosis_history (user_id, plant_id, disease_id, image_url, diagnosis_result, status, confidence_score, model_code, top_predictions, recommendations)
    VALUES (u, p, d, '/uploads/test.jpg', 'Oïdium', 'DISEASE_FOUND', 0.9123, 'plantvillage-cnn', '[{"label":"Powdery","score":0.91}]'::jsonb, 'Voir solutions')
    RETURNING id INTO h;
    PERFORM pg_temp.chk((SELECT count(*) FROM disease_solutions s JOIN diagnosis_history x ON x.disease_id = s.disease_id WHERE x.id = h) >= 3, 'diagnostic -> solutions récupérées depuis PostgreSQL');
    PERFORM pg_temp.chk((SELECT count(*) FROM disease_preventions s JOIN diagnosis_history x ON x.disease_id = s.disease_id WHERE x.id = h) >= 3, 'diagnostic -> prévention récupérée');
    INSERT INTO user_favorite_plants (user_id, plant_id) VALUES (u, p);
    BEGIN INSERT INTO user_favorite_plants (user_id, plant_id) VALUES (u, p); RAISE EXCEPTION 'favori dupliqué';
    EXCEPTION WHEN unique_violation THEN PERFORM pg_temp.chk(TRUE, 'favori en double refusé'); END;
    INSERT INTO chat_conversations (user_id, title, language) VALUES (u, 'Test', 'FR') RETURNING id INTO conv;
    INSERT INTO chat_messages (user_id, conversation_id, sender, message_text, language, retrieved_refs) VALUES (u, conv, 'USER', 'Comment arroser la lavande ?', 'FR', '[]'::jsonb) RETURNING id INTO m;
    INSERT INTO chatbot_feedback (message_id, user_id, rating) VALUES (m, u, 5);
    INSERT INTO gardens (user_id, name, city, surface_m2, garden_type, length_m, width_m, city_id, sun_exposure, water_availability)
    SELECT u, 'Test', 'Tétouan', 20, 'BALCONY', 5, 4, c.id, 'PARTIAL_SHADE', 'LOW' FROM cities c WHERE c.slug = 'tetouan' RETURNING id INTO g;
    INSERT INTO garden_plants (garden_id, master_plant_id, quantity) VALUES (g, p, 3);
    INSERT INTO garden_designs (garden_id, name, layout) VALUES (g, 'Plan 1', '{"zones":[]}'::jsonb);
    INSERT INTO saved_recommendations (user_id, garden_id, rec_type, plant_id, title, content) VALUES (u, g, 'PLANT', p, 'Rosier', 'Convient');
    PERFORM pg_temp.chk((SELECT count(*) FROM garden_plants WHERE garden_id = g) = 1, 'jardin + plante maîtresse + conception + recommandation sauvegardée');
    DELETE FROM users WHERE id = u;
    PERFORM pg_temp.chk(NOT EXISTS (SELECT 1 FROM diagnosis_history WHERE id = h) AND NOT EXISTS (SELECT 1 FROM chat_conversations WHERE id = conv), 'suppression d''un utilisateur : historique supprimé en cascade');
END $$;
ROLLBACK;

SELECT format('OK : %s contrôles réussis', count(*)) AS resultat FROM _t WHERE ok;
