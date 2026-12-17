#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Génère les migrations Flyway de données (V8 à V11) à partir des fichiers data_*.py.

Usage : python3 scripts/seed/generate_seed.py
Les fichiers sont écrits dans backend/src/main/resources/db/migration/.
Le script s'arrête avec une erreur si les données sont incohérentes (mauvais nombre de colonnes,
code de maladie inconnu, nom de plante inconnu...).
"""
import os
import re
import sys
import unicodedata

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import data_geo as G          # noqa: E402
import data_plants as P       # noqa: E402
import data_diseases as DD    # noqa: E402

OUT = os.path.abspath(os.path.join(HERE, "..", "..", "backend", "src", "main", "resources", "db", "migration"))

PLANT_FIELDS = 34
LHM = {"L": "LOW", "M": "MEDIUM", "H": "HIGH"}
SUN = {"FULL": ("FULL_SUN", 6, None), "PART": ("PARTIAL_SHADE", 3, 6), "SHADE": ("SHADE", 1, 3), "IND": ("BRIGHT_INDIRECT", None, None)}
MOIST = {"DRY": "DRY_BETWEEN", "MOD": "MODERATELY_MOIST", "WET": "CONSTANTLY_MOIST"}
SUSC = {"": "COMMON", "O": "OCCASIONAL", "R": "RARE"}


def q(v):
    if v is None:
        return "NULL"
    return "'" + str(v).replace("'", "''") + "'"


def num(v):
    return "NULL" if v is None else str(v)


def arr_text(items):
    if not items:
        return "ARRAY[]::text[]"
    return "ARRAY[" + ",".join(q(i) for i in items) + "]::text[]"


def arr_int(items):
    return "ARRAY[" + ",".join(str(i) for i in items) + "]::smallint[]"


def slugify(s):
    s = s.replace("×", " x ")  # notation des hybrides, à traiter AVANT la conversion ASCII
    s = unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode().lower()
    return re.sub(r"[^a-z0-9]+", "-", s).strip("-")


def months(spec):
    """'4-11' -> [4..11] ; '11-2' -> [11,12,1,2] ; '3-5,9-10' -> liste ; '-' ou '' -> []."""
    spec = (spec or "").strip()
    if spec in ("", "-"):
        return []
    out = []
    for part in spec.split(","):
        part = part.strip()
        if "-" in part:
            a, b = (int(x) for x in part.split("-"))
            m = a
            while True:
                out.append(m)
                if m == b:
                    break
                m = m % 12 + 1
        else:
            out.append(int(part))
    seen, res = set(), []
    for m in out:
        if not 1 <= m <= 12:
            raise ValueError(f"mois invalide: {spec}")
        if m not in seen:
            seen.add(m)
            res.append(m)
    return res


def src(code):
    return f"(SELECT id FROM data_sources WHERE code = {q(code)})"


def plant_id(sci):
    return f"(SELECT id FROM plants WHERE scientific_name = {q(sci)})"


def write(name, lines):
    path = os.path.join(OUT, name)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines).rstrip() + "\n")
    print(f"  {name}: {len(lines)} lignes")


# ---------------------------------------------------------------------------
def v8():
    L = ["-- V8__seed_reference_data.sql",
         "-- GÉNÉRÉ par scripts/seed/generate_seed.py (ne pas modifier à la main).",
         "-- Sources, zones climatiques, régions, villes, sols, catégories et climat indicatif.",
         "-- Les valeurs climatiques sont des ESTIMATIONS (is_estimated = TRUE) à remplacer par scripts/import_open_meteo.py.", ""]
    L.append("INSERT INTO data_sources (code, name, url, license, retrieved_at, notes) VALUES")
    L.append(",\n".join(f"({q(c)}, {q(n)}, {q(u)}, {q(lic)}, NULL, {q(notes)})" for c, n, u, lic, notes in G.SOURCES) + ";")
    L.append("")
    L.append("INSERT INTO climate_zones (code, name_fr, name_ar, name_en, description_fr) VALUES")
    L.append(",\n".join(f"({q(c)}, {q(fr)}, {q(ar)}, {q(en)}, {q(d)})" for c, fr, ar, en, d in G.CLIMATE_ZONES) + ";")
    L.append("")
    L.append("INSERT INTO regions (code, name_fr, name_ar, name_en, capital_city) VALUES")
    L.append(",\n".join(f"({q(c)}, {q(fr)}, {q(ar)}, {q(en)}, {q(cap)})" for c, fr, ar, en, cap in G.REGIONS) + ";")
    L.append("")
    zone_codes = {z[0] for z in G.CLIMATE_ZONES}
    region_codes = {r[0] for r in G.REGIONS}
    L.append("INSERT INTO cities (region_id, slug, name_fr, name_ar, latitude, longitude, altitude_m, altitude_is_approx, climate_zone_id, climate_zone_is_estimated, is_regional_capital) VALUES")
    rows = []
    for slug, reg, fr, ar, lat, lon, alt, zone, cap in G.CITIES:
        assert reg in region_codes, f"région inconnue {reg}"
        assert zone in zone_codes, f"zone inconnue {zone}"
        rows.append(f"((SELECT id FROM regions WHERE code = {q(reg)}), {q(slug)}, {q(fr)}, {q(ar)}, {lat}, {lon}, {num(alt)}, TRUE, "
                    f"(SELECT id FROM climate_zones WHERE code = {q(zone)}), TRUE, {'TRUE' if cap else 'FALSE'})")
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("INSERT INTO soil_types (code, name_fr, name_ar, description_fr) VALUES")
    L.append(",\n".join(f"({q(c)}, {q(fr)}, {q(ar)}, {q(d)})" for c, fr, ar, d in G.SOIL_TYPES) + ";")
    L.append("")
    L.append("INSERT INTO plant_categories (code, name_fr, name_ar, name_en) VALUES")
    L.append(",\n".join(f"({q(c)}, {q(fr)}, {q(ar)}, {q(en)})" for c, fr, ar, en in G.CATEGORIES) + ";")
    L.append("")
    L.append("-- Climat annuel indicatif (ESTIMÉ) : moyenne annuelle, moyenne des minimums du mois le plus froid, "
             "moyenne des maximums du mois le plus chaud, pluie annuelle, humidité relative moyenne.")
    L.append("INSERT INTO climate_data (city_id, period_type, temp_mean_c, temp_min_c, temp_max_c, rainfall_mm, humidity_pct, reference_period, is_estimated, source_id, notes) VALUES")
    slugs = {c[0] for c in G.CITIES}
    rows = []
    for slug, (mean, tmin, tmax, rain, hum) in G.CLIMATE_ESTIMATES.items():
        assert slug in slugs, f"ville inconnue pour le climat: {slug}"
        rows.append(f"((SELECT id FROM cities WHERE slug = {q(slug)}), 'ANNUAL', {mean}, {tmin}, {tmax}, {rain}, {hum}, "
                    f"'ordre de grandeur', TRUE, {src('MG_SEED_CLIMATE')}, 'Estimation manuelle, à remplacer par Open-Meteo.')")
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("-- Rattacher les utilisateurs et jardins de démonstration à la table des villes")
    L.append("UPDATE users u SET city_id = c.id, region = r.name_fr FROM cities c JOIN regions r ON r.id = c.region_id WHERE c.name_fr = u.city;")
    L.append("UPDATE gardens g SET city_id = c.id FROM cities c WHERE c.name_fr = g.city;")
    write("V8__seed_reference_data.sql", L)
    return len(G.CITIES), len(G.CLIMATE_ESTIMATES)


def parse_plants():
    plants = []
    for ln, line in enumerate(P.PLANTS_RAW.strip().splitlines(), 1):
        f = line.split("|")
        if len(f) != PLANT_FIELDS:
            raise SystemExit(f"data_plants ligne {ln}: {len(f)} champs au lieu de {PLANT_FIELDS} -> {f[0]}")
        plants.append(f)
    return plants


def v9(plants):
    L = ["-- V9__seed_plants.sql",
         "-- GÉNÉRÉ par scripts/seed/generate_seed.py. Statut des fiches : UNVERIFIED_SEED (à valider ; GBIF via scripts/import_gbif.py).", ""]
    cats = {c[0] for c in G.CATEGORIES}
    soils = {s[0] for s in G.SOIL_TYPES}
    names = set()
    for f in plants:
        (sci, fr, ar, en, cat, extra, colors, m_flower, m_plant, m_harvest, wneed, s_int, w_int, moist, sun, soil_list,
         tmin, tmax, rmin, rmax, hum, drought, ideal_min, ideal_max, growth, desc, care, fert, m_fert, prune, m_prune,
         indoor, tox, origin) = f
        assert sci not in names, f"doublon {sci}"
        names.add(sci)
        assert cat in cats, f"catégorie {cat} ({sci})"
        for c in filter(None, extra.split(",")):
            assert c in cats, f"catégorie {c} ({sci})"
        for s in soil_list.split(","):
            assert s in soils, f"sol {s} ({sci})"
        assert sun in SUN and moist in MOIST and wneed in LHM and hum in LHM and drought in LHM, sci
        assert indoor in ("0", "1", "2"), sci
        is_in, is_out = indoor in ("1", "2"), indoor in ("0", "2")
        colors_l = [] if colors in ("", "-") else [c.strip() for c in colors.split(",")]
        L.append(f"-- {sci}")
        L.append("INSERT INTO plants (slug, scientific_name, name_fr, name_ar, name_en, description_fr, category_id, flower_colors, growth_duration, "
                 "ideal_temp_min_c, ideal_temp_max_c, humidity_pref, water_need, drought_tolerance, is_indoor, is_outdoor, is_toxic, toxicity_note, origin_note, source_id) VALUES")
        toxic = tox not in ("", "-")
        L.append(f"({q(slugify(sci))}, {q(sci)}, {q(fr)}, {q(ar)}, {q(en)}, {q(desc)}, (SELECT id FROM plant_categories WHERE code = {q(cat)}), "
                 f"{arr_text(colors_l)}, {q(growth)}, {ideal_min}, {ideal_max}, {q(LHM[hum])}, {q(LHM[wneed])}, {q(LHM[drought])}, "
                 f"{'TRUE' if is_in else 'FALSE'}, {'TRUE' if is_out else 'FALSE'}, {'TRUE' if toxic else 'FALSE'}, {q(tox) if toxic else 'NULL'}, "
                 f"{q(origin) if origin not in ('', '-') else 'NULL'}, {src('MG_SEED_PLANTS')});")
        pid = plant_id(sci)
        for c in filter(None, extra.split(",")):
            L.append(f"INSERT INTO plant_category_links (plant_id, category_id) SELECT {pid}, id FROM plant_categories WHERE code = {q(c)};")
        L.append(f"INSERT INTO plant_care (plant_id, maintenance_instructions, fertilizer_recommendation, pruning_instructions, source_id) VALUES "
                 f"({pid}, {q(care)}, {q(fert)}, {q(prune)}, {src('MG_SEED_PLANTS')});")
        sun_level, hmin, hmax = SUN[sun]
        L.append(f"INSERT INTO plant_sunlight (plant_id, sun_level, min_hours, max_hours) VALUES ({pid}, {q(sun_level)}, {num(hmin)}, {num(hmax)});")
        # eau par saison : été et hiver (hors pluie) saisis ; printemps/automne = moyenne (dérivée)
        s_i, w_i = int(s_int), int(w_int)
        mid = max(1, round((s_i + w_i) / 2))
        note_d = "Intervalle de référence hors pluie ; espacer après une pluie utile."
        for season, iv, n in (("WINTER", w_i, note_d), ("SPRING", mid, note_d + " Valeur intermédiaire dérivée."),
                              ("SUMMER", s_i, note_d), ("AUTUMN", mid, note_d + " Valeur intermédiaire dérivée.")):
            L.append(f"INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference, notes) "
                     f"VALUES ({pid}, {q(season)}, {iv}, {q(MOIST[moist])}, {q(n)});")
        for s in soil_list.split(","):
            drainage = "GOOD" if moist == "DRY" else "MODERATE"
            L.append(f"INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) SELECT {pid}, id, {q(drainage)} FROM soil_types WHERE code = {q(s)};")
        for stype, spec in (("FLOWERING", m_flower), ("PLANTING", m_plant), ("PRUNING", m_prune), ("HARVEST", m_harvest)):
            ms = months(spec)
            if ms:
                L.append(f"INSERT INTO plant_seasons (plant_id, season_type, months) VALUES ({pid}, {q(stype)}, {arr_int(ms)});")
        for ttype, spec, det in (("PLANT", m_plant, "Période de plantation ou de semis."), ("FERTILIZE", m_fert, fert),
                                 ("PRUNE", m_prune, prune), ("HARVEST", m_harvest, "Période de récolte.")):
            ms = months(spec)
            if ms:
                L.append(f"INSERT INTO plant_care_tasks (plant_id, task_type, months, details) VALUES ({pid}, {q(ttype)}, {arr_int(ms)}, {q(det)});")
        L.append(f"INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, needs_irrigation_below_mm, source_id, notes) "
                 f"VALUES ({pid}, {tmin}, {tmax}, {rmin}, {rmax}, {q(LHM[hum])}, {rmin}, {src('MG_SEED_PLANTS')}, "
                 f"'Ordres de grandeur horticoles, à valider ; varie selon la variété.');")
        L.append("")
    L.append("-- Exigences de froid hivernal / chaleur estivale")
    for sci, (chill, heat) in P.CLIMATE_EXTRA.items():
        assert sci in names, f"CLIMATE_EXTRA: plante inconnue {sci}"
        L.append(f"UPDATE plant_climate_requirements SET chill_required_below_c = {num(chill)}, heat_required_above_c = {num(heat)} WHERE plant_id = {plant_id(sci)};")
    L.append("")
    # présence régionale documentée
    L.append("-- Présence régionale documentée (bonus de recommandation, ne remplace pas le calcul climatique par ville)")
    reg_codes = {r[0] for r in G.REGIONS}
    for sci, reg, pres, note in P.PLANT_REGIONS:
        assert sci in names, f"PLANT_REGIONS: plante inconnue {sci}"
        assert reg in reg_codes, reg
        L.append(f"INSERT INTO plant_regions (plant_id, region_id, presence, notes, source_id) VALUES ({plant_id(sci)}, "
                 f"(SELECT id FROM regions WHERE code = {q(reg)}), {q(pres)}, {q(note)}, {src('MG_SEED_PLANTS')});")
    L.append("")
    L.append("-- Lier le catalogue commercial existant (V3) aux fiches botaniques")
    L.append("UPDATE plants_catalog pc SET plant_id = p.id FROM plants p WHERE p.scientific_name = pc.scientific_name;")
    write("V9__seed_plants.sql", L)
    return names


def v10(plant_names):
    L = ["-- V10__seed_diseases.sql",
         "-- GÉNÉRÉ par scripts/seed/generate_seed.py. Contenu UNVERIFIED_SEED : à relire par un agronome. Aucune dose de produit chimique.", ""]
    for code, d in DD.D.items():
        L.append(f"-- {code}")
        L.append("INSERT INTO diseases (code, disease_type, name_fr, name_ar, name_en, scientific_name, description_fr, affected_parts, warning_signs, severity_level, source_id) VALUES")
        L.append(f"({q(code)}, {q(d['type'])}, {q(d['fr'])}, {q(d['ar'])}, {q(d['en'])}, {q(d['sci'])}, {q(d['desc'])}, "
                 f"{arr_text(d['parts'])}, {q(d['warn'])}, {q(d['sev'])}, {src('MG_SEED_DISEASES')});")
        did = f"(SELECT id FROM diseases WHERE code = {q(code)})"
        for i, (part, text) in enumerate(d["symptoms"], 1):
            L.append(f"INSERT INTO disease_symptoms (disease_id, affected_part, symptom_text, sort_order) VALUES ({did}, {q(part)}, {q(text)}, {i});")
        for i, (cat, text) in enumerate(d["causes"], 1):
            L.append(f"INSERT INTO disease_causes (disease_id, category, cause_text, sort_order) VALUES ({did}, {q(cat)}, {q(text)}, {i});")
        for i, (stype, text, note) in enumerate(d["solutions"], 1):
            L.append(f"INSERT INTO disease_solutions (disease_id, solution_type, description, safety_note, priority) VALUES ({did}, {q(stype)}, {q(text)}, {q(note)}, {i});")
        for i, text in enumerate(d["prev"], 1):
            L.append(f"INSERT INTO disease_preventions (disease_id, prevention_text, sort_order) VALUES ({did}, {q(text)}, {i});")
        L.append("")
    L.append("-- Plantes touchées par chaque maladie")
    for sci, spec in P.PLANT_DISEASES.items():
        assert sci in plant_names, f"PLANT_DISEASES: plante inconnue {sci}"
        for item in spec.split(","):
            code, _, level = item.partition(":")
            assert code in DD.D, f"maladie inconnue {code} ({sci})"
            L.append(f"INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) VALUES ({plant_id(sci)}, "
                     f"(SELECT id FROM diseases WHERE code = {q(code)}), {q(SUSC[level])});")
    L.append("")
    L.append("-- Modèles d'IA : AUCUN n'est actif tant qu'un vrai modèle ou une vraie clé API n'est pas configuré (voir docs/AI_SCANNER.md).")
    L.append("INSERT INTO ai_models (code, name, task, provider, endpoint_env, version, training_data, license_note, min_confidence, is_active, notes) VALUES")
    L.append("('plantvillage-cnn', 'Classifieur de maladies (PlantVillage / PlantDoc)', 'DISEASE_CLASSIFICATION', 'LOCAL_MODEL', 'AI_DISEASE_MODEL_URL', NULL, "
             "'PlantVillage (38 classes) ; PlantDoc en complément', 'Vérifier les licences PlantVillage/PlantDoc avant redistribution du modèle entraîné.', 0.700, FALSE, "
             "'Service HTTP à déployer (POST image -> top-k classes). Voir docs/AI_SCANNER.md.'),")
    L.append("('plantid-api', 'API d''identification d''espèces (hébergée)', 'SPECIES_IDENTIFICATION', 'EXTERNAL_API', 'AI_SPECIES_API_KEY', NULL, "
             "NULL, 'Respecter les conditions du fournisseur choisi.', 0.600, FALSE, 'Clé API requise.'),")
    L.append("('gemini-chat', 'Assistant conversationnel (Gemini)', 'CHAT', 'EXTERNAL_API', 'GEMINI_API_KEY', NULL, NULL, "
             "'Conditions Google AI.', 0.000, FALSE, 'Utilisé uniquement pour reformuler des réponses issues de la base.');")
    L.append("")
    L.append("-- Correspondance des classes PlantVillage -> fiches vérifiées. Les classes sans maladie correspondante "
             "dans la base (ex. tavelure, esca) restent NON mappées : le scanner répond alors « maladie détectée mais sans fiche vérifiée ».")
    mp = [
        ("Tomato___Early_blight", "Solanum lycopersicum", "EARLY_BLIGHT", False),
        ("Tomato___Late_blight", "Solanum lycopersicum", "DOWNY_MILDEW", False),
        ("Tomato___Septoria_leaf_spot", "Solanum lycopersicum", "LEAF_SPOT", False),
        ("Tomato___Spider_mites Two-spotted_spider_mite", "Solanum lycopersicum", "SPIDER_MITES", False),
        ("Tomato___healthy", "Solanum lycopersicum", None, True),
        ("Potato___Early_blight", "Solanum tuberosum", "EARLY_BLIGHT", False),
        ("Potato___Late_blight", "Solanum tuberosum", "DOWNY_MILDEW", False),
        ("Potato___healthy", "Solanum tuberosum", None, True),
        ("Apple___Apple_scab", "Malus domestica", "APPLE_SCAB", False),
        ("Apple___healthy", "Malus domestica", None, True),
        ("Grape___healthy", "Vitis vinifera", None, True),
        ("Peach___healthy", "Prunus persica", None, True),
        ("Pepper,_bell___healthy", "Capsicum annuum", None, True),
        ("Strawberry___healthy", "Fragaria × ananassa", None, True),
        ("Squash___Powdery_mildew", None, "POWDERY_MILDEW", False),
        ("Cherry_(including_sour)___Powdery_mildew", None, "POWDERY_MILDEW", False),
        ("Corn_(maize)___Common_rust_", None, "RUST", False),
    ]
    L.append("INSERT INTO ai_class_mappings (model_code, class_label, plant_id, disease_id, is_healthy, mapping_note) VALUES")
    rows = []
    for label, sci, code, healthy in mp:
        if sci:
            assert sci in plant_names, sci
        if code:
            assert code in DD.D, code
        rows.append(f"('plantvillage-cnn', {q(label)}, {plant_id(sci) if sci else 'NULL'}, "
                    f"{('(SELECT id FROM diseases WHERE code = ' + q(code) + ')') if code else 'NULL'}, {'TRUE' if healthy else 'FALSE'}, "
                    f"{q('Le « mildiou » de la tomate et de la pomme de terre (Phytophthora infestans) correspond à la fiche Mildiou.') if code == 'DOWNY_MILDEW' else 'NULL'})")
    L.append(",\n".join(rows) + ";")
    write("V10__seed_diseases.sql", L)


KNOW = [
    # topic, lang, titre, contenu, tags, plante (nom scientifique) ou None, maladie ou None
    ("WATERING", "FR", "Arroser en profondeur plutôt que souvent",
     "Un arrosage profond et espacé encourage des racines profondes et des plantes plus résistantes à la sécheresse. Un arrosage léger et fréquent mouille seulement la surface et favorise des racines superficielles. Arrosez tôt le matin pour limiter l'évaporation et les maladies fongiques, et visez le pied plutôt que le feuillage.",
     ["arrosage", "eau", "profondeur", "matin"], None, None),
    ("WATERING", "FR", "Comment savoir s'il faut arroser",
     "Enfoncez un doigt de 3 à 5 cm dans le sol : s'il est sec à cette profondeur, la plupart des plantes en pleine terre ont besoin d'eau. Pour les plantes en pot, soupesez-les (un pot sec est nettement plus léger). Les plantes méditerranéennes (lavande, romarin, olivier) préfèrent un sol qui sèche entre deux arrosages.",
     ["arrosage", "sol", "test du doigt", "pot"], None, None),
    ("WATERING", "FR", "Arrosage et saisons au Maroc",
     "En été, l'évaporation est forte : arrosez moins souvent mais plus abondamment et le matin ou le soir. En hiver, les pluies suffisent souvent dans le nord du Maroc ; adaptez l'arrosage à la pluie réelle. Les besoins dépendent de l'espèce, du sol (un sol sableux sèche vite, un sol argileux retient l'eau) et de l'exposition.",
     ["saison", "été", "hiver", "pluie", "sol"], None, None),
    ("SOIL", "FR", "Reconnaître son type de sol",
     "Un sol sableux est léger et drainant, un sol argileux est lourd, collant et retient l'eau, un sol limoneux est intermédiaire. Le test du boudin : un sol humide qui se roule en boudin fin est riche en argile. Un sol calcaire fait souvent mousser un peu de vinaigre. L'ajout de compost améliore presque tous les sols.",
     ["sol", "sableux", "argileux", "calcaire", "compost"], None, None),
    ("SUNLIGHT", "FR", "Exposition au soleil : définitions",
     "Plein soleil : au moins 6 heures de soleil direct par jour. Mi-ombre : environ 3 à 6 heures, de préférence le matin. Ombre : moins de 3 heures de soleil direct. Observez votre jardin à différentes heures avant de choisir les plantes.",
     ["soleil", "ombre", "exposition", "lumière"], None, None),
    ("SEASONAL", "FR", "Calendrier de jardinage au Maroc (repères généraux)",
     "L'automne (octobre-novembre) est une très bonne période pour planter arbres, arbustes et vivaces en climat méditerranéen, car le sol est encore chaud et les pluies arrivent. Le printemps convient aux semis de légumes d'été et d'annuelles. Évitez de planter en plein été. Ces repères sont généraux : l'altitude et la région modifient les dates.",
     ["calendrier", "plantation", "automne", "printemps", "saison"], None, None),
    ("GARDEN_DESIGN", "FR", "Organiser un petit jardin",
     "Regroupez les plantes ayant les mêmes besoins en eau et en soleil. Utilisez la hauteur (grimpantes sur treillis, pots suspendus) pour gagner de la place. Choisissez des plantes à fort intérêt (aromatiques, arbustes à floraison longue) et laissez des passages d'au moins 40 cm pour l'entretien.",
     ["petit jardin", "balcon", "organisation", "treillis"], None, None),
    ("DISEASE_PREVENTION", "FR", "Les bases de la prévention des maladies",
     "La plupart des maladies se préviennent par de bonnes pratiques : choisir des plantes adaptées au climat, espacer, aérer, arroser au pied, éviter l'excès d'azote, ramasser les feuilles tombées, désinfecter les outils de taille et surveiller régulièrement. Un traitement ne remplace jamais ces mesures.",
     ["prévention", "hygiène", "aération", "maladies"], None, None),
    ("DISEASE_PREVENTION", "FR", "Feuilles jaunes : causes possibles",
     "Le jaunissement des feuilles peut venir d'un excès d'eau ou d'un drainage insuffisant (pourriture des racines), d'un manque d'eau, d'une carence (azote ; fer entre les nervures dans les sols calcaires), d'un ravageur (pucerons, araignées rouges, cochenilles) ou d'une maladie. Pour savoir laquelle, regardez la position des feuilles touchées (basses ou jeunes), le revers des feuilles et l'humidité du sol avant de traiter.",
     ["jaunissement", "feuilles jaunes", "diagnostic", "rosier", "carence"], None, None),
    ("IDENTIFICATION", "FR", "Bien photographier une plante malade pour le scanner",
     "Prenez la photo en lumière naturelle, sans flash, avec la zone atteinte nette et occupant une grande partie de l'image. Ajoutez une deuxième photo de la plante entière. Évitez les photos floues, très sombres ou avec trop d'arrière-plan. Un diagnostic par image reste une aide : en cas de doute, demandez l'avis d'un technicien agricole.",
     ["photo", "scanner", "diagnostic", "identification"], None, None),
    ("CLIMATE_MOROCCO", "FR", "Le climat du nord du Maroc (Tétouan, Tanger)",
     "Le littoral du nord du Maroc a un climat méditerranéen à hivers doux et humides et étés secs. Les pluies sont plus abondantes que dans le sud et les gelées sont rares sur la côte. L'humidité de l'air favorise l'oïdium et le mildiou ; arrosez au pied et aérez les plantations. Les valeurs chiffrées de la base sont des estimations tant que l'import Open-Meteo n'a pas été exécuté.",
     ["Tétouan", "Tanger", "climat", "nord", "méditerranéen"], None, None),
    ("CLIMATE_MOROCCO", "FR", "Plantes résistantes à la chaleur (Marrakech, sud)",
     "Dans les régions chaudes et sèches, choisissez des plantes méditerranéennes ou d'oasis : olivier, laurier-rose, bougainvillier, lavande, romarin, agave, figuier de Barbarie, palmier dattier. Paillez le sol, arrosez en profondeur le soir ou tôt le matin et évitez de planter en plein été. Utilisez la fonction de recommandation par ville pour une liste calculée sur le climat.",
     ["Marrakech", "chaleur", "sécheresse", "résistantes"], None, None),
    ("WATERING", "FR", "Arroser la lavande",
     "La lavande demande un sol très drainant et un arrosage faible. Une fois installée, elle se contente souvent des pluies en climat méditerranéen ; en été chaud, un arrosage d'appoint toutes les 2 à 3 semaines suffit. L'excès d'eau provoque la pourriture des racines.",
     ["lavande", "arrosage"], "Lavandula dentata", None),
    ("DISEASE_PREVENTION", "FR", "Rosiers : jaunissement et maladies",
     "Sur rosier, des feuilles jaunes avec taches noires indiquent souvent les taches noires (Diplocarpon rosae) ; un feutrage blanc indique l'oïdium ; des pustules orange indiquent la rouille ; des insectes verts sur les jeunes pousses sont des pucerons. Un jaunissement général peut venir d'un excès ou d'un manque d'eau ou d'une carence : vérifiez avant de traiter.",
     ["rosier", "jaunissement", "taches noires", "oïdium"], "Rosa × hybrida", None),
    ("DISEASE_PREVENTION", "FR", "Traiter l'oïdium sans produit chimique",
     "Retirez les parties atteintes, aérez, arrosez au pied. En traitement préventif ou débutant, le lait dilué ou le bicarbonate de potassium peuvent aider ; le soufre mouillable est utilisable selon l'étiquette hors forte chaleur. Les produits chimiques ne doivent être utilisés que homologués ONSSA, selon l'étiquette.",
     ["oïdium", "traitement", "naturel"], None, "POWDERY_MILDEW"),
    ("GENERAL", "FR", "Limites de l'assistant",
     "Les réponses de l'assistant s'appuient sur la base de données Morning Glory. Quand une information n'y figure pas ou n'est pas vérifiée, l'assistant doit le dire clairement. Pour les traitements phytosanitaires, suivez l'étiquette d'un produit homologué ONSSA et consultez un technicien agricole en cas de doute.",
     ["assistant", "limites", "incertitude"], None, None),
    ("WATERING", "AR", "السقي العميق",
     "يُفضَّل السقي العميق والمتباعد على السقي الخفيف والمتكرر لأنه يشجع الجذور على التعمق ويجعل النبات أكثر مقاومة للجفاف. اسقِ صباحًا باكرًا وعند قاعدة النبات وليس على الأوراق لتقليل الأمراض الفطرية.",
     ["سقي", "ماء", "جذور"], None, None),
    ("DISEASE_PREVENTION", "AR", "الوقاية من أمراض النباتات",
     "تُمنع معظم الأمراض بالممارسات الجيدة: اختيار نباتات مناسبة للمناخ، وترك مسافات بين النباتات، والتهوية، والسقي عند القاعدة، وجمع الأوراق المتساقطة، وتعقيم أدوات التقليم، والمراقبة المنتظمة. استعمل المبيدات المرخصة من ONSSA فقط وفق الملصق.",
     ["وقاية", "أمراض", "تهوية"], None, None),
    ("SUNLIGHT", "EN", "Understanding sun exposure",
     "Full sun means at least 6 hours of direct sun a day; partial shade is roughly 3–6 hours, preferably in the morning; shade is less than 3 hours. Observe your garden at different times of day before choosing plants.",
     ["sun", "shade", "exposure"], None, None),
    ("WATERING", "EN", "Water deeply, less often",
     "Deep, infrequent watering encourages deep roots and more drought-tolerant plants; shallow, frequent watering keeps roots near the surface. Water early in the morning at the base of the plant, not on the leaves, to reduce fungal disease.",
     ["watering", "roots", "morning"], None, None),
]


def v11(plant_names):
    L = ["-- V11__seed_chatbot_knowledge.sql",
         "-- GÉNÉRÉ par scripts/seed/generate_seed.py. Base de connaissances générale du chatbot (UNVERIFIED_SEED).",
         "-- Les réponses botaniques précises viennent des tables plants / diseases ; cette table complète avec des conseils généraux.", ""]
    L.append("INSERT INTO chatbot_knowledge (topic, language, title, content, tags, plant_id, disease_id, source_id) VALUES")
    rows = []
    for topic, lang, title, content, tags, sci, dis in KNOW:
        if sci:
            assert sci in plant_names, sci
        if dis:
            assert dis in DD.D, dis
        rows.append(f"({q(topic)}, {q(lang)}, {q(title)}, {q(content)}, {arr_text(tags)}, "
                    f"{plant_id(sci) if sci else 'NULL'}, {('(SELECT id FROM diseases WHERE code = ' + q(dis) + ')') if dis else 'NULL'}, {src('MG_SEED_PLANTS')})")
    L.append(",\n".join(rows) + ";")
    write("V11__seed_chatbot_knowledge.sql", L)
    return len(KNOW)


def main():
    print("Génération des migrations dans", OUT)
    n_cities, n_clim = v8()
    plants = parse_plants()
    names = v9(plants)
    v10(names)
    n_know = v11(names)
    print(f"OK : {len(G.REGIONS)} régions, {n_cities} villes ({n_clim} avec climat estimé), {len(plants)} plantes, "
          f"{len(DD.D)} maladies/ravageurs, {n_know} fiches de connaissance.")


if __name__ == "__main__":
    main()
