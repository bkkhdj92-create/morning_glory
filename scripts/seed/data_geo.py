# -*- coding: utf-8 -*-
"""Données de référence : régions, villes, zones climatiques, climat indicatif.

IMPORTANT : les coordonnées sont approximatives (centre-ville) et les valeurs climatiques
ci-dessous sont des ORDRES DE GRANDEUR saisis à la main, marqués is_estimated = TRUE.
Le script scripts/import_open_meteo.py les remplace par des moyennes mesurées (Open-Meteo)
et renseigne l'altitude exacte.
"""

SOURCES = [
    # code, nom, url, licence, notes
    ("MG_SEED_PLANTS", "Saisie initiale Morning Glory — plantes et soins (connaissances horticoles générales)", None,
     "Contenu du projet",
     "Valeurs saisies à la main (déc. 2026), NON vérifiées par un agronome. Statut UNVERIFIED_SEED. "
     "À confirmer/remplacer via GBIF (noms) et sources agronomiques (INRA Maroc, fiches techniques)."),
    ("MG_SEED_DISEASES", "Saisie initiale Morning Glory — maladies, ravageurs et traitements", None,
     "Contenu du projet",
     "Synthèse de pratiques phytosanitaires courantes, NON vérifiée par un agronome. Aucune dose de produit chimique : "
     "suivre l'étiquette d'un produit homologué ONSSA."),
    ("MG_SEED_CLIMATE", "Ordres de grandeur climatiques Morning Glory (estimations)", None, "Contenu du projet",
     "Moyennes approximatives saisies à la main, à remplacer par l'import Open-Meteo (scripts/import_open_meteo.py)."),
    ("MG_SEED_GEO", "Régions et villes du Maroc — coordonnées approximatives", None, "Contenu du projet",
     "12 régions administratives (découpage de 2015). Coordonnées au centre-ville, précision ~ 0,01°. "
     "Altitude renseignée seulement lorsque l'ordre de grandeur est connu (altitude_is_approx = TRUE)."),
    ("GBIF", "GBIF — Global Biodiversity Information Facility (API species/match)", "https://www.gbif.org",
     "CC0 / CC BY selon le jeu de données (vérifier la licence de chaque média)",
     "Utilisé par scripts/import_gbif.py pour confirmer les noms scientifiques et récupérer la clé GBIF."),
    ("OPEN_METEO", "Open-Meteo Historical Weather API", "https://open-meteo.com",
     "Données CC BY 4.0 (attribution requise) ; usage commercial soumis aux conditions Open-Meteo",
     "Utilisé par scripts/import_open_meteo.py (archive-api.open-meteo.com)."),
    ("PLANTVILLAGE", "PlantVillage Dataset (Hughes & Salathé, 2015)",
     "https://github.com/spMohanty/PlantVillage-Dataset",
     "À vérifier avant redistribution (CC0 1.0 indiqué sur le dépôt) ; citer Hughes & Salathé 2015",
     "38 classes, feuilles isolées photographiées en laboratoire. Pas d'information de traitement."),
    ("PLANTDOC", "PlantDoc Dataset (Singh et al., 2020)", "https://github.com/pratikkayal/PlantDoc-Dataset",
     "CC BY 4.0 indiqué sur le dépôt (à vérifier) ; attribution requise",
     "Images réelles (fond non contrôlé) annotées par classes de maladies, 13 espèces. Pas d'information de traitement."),
    ("DGM_MAROC", "Direction Générale de la Météorologie du Maroc", "https://www.marocmeteo.ma", "Conditions du site DGM",
     "Source officielle recommandée pour valider les normales climatiques."),
    ("ONSSA", "ONSSA — Office National de Sécurité Sanitaire des produits Alimentaires", "https://www.onssa.gov.ma",
     "Conditions du site ONSSA", "Référence pour l'homologation des produits phytosanitaires au Maroc."),
    ("INRA_MAROC", "INRA Maroc — Institut National de la Recherche Agronomique", "https://www.inra.ma",
     "Conditions du site INRA", "Référence agronomique recommandée pour valider les fiches de culture."),
]

CLIMATE_ZONES = [
    ("Csa", "Méditerranéen à été chaud", "متوسطي بصيف حار", "Hot-summer Mediterranean",
     "Hivers doux et humides, étés chauds et secs (température moyenne du mois le plus chaud ≥ 22 °C)."),
    ("Csb", "Méditerranéen à été tempéré", "متوسطي بصيف معتدل", "Warm-summer Mediterranean",
     "Hivers frais et humides (neige possible en altitude), étés secs et tempérés (mois le plus chaud < 22 °C)."),
    ("BSh", "Semi-aride chaud (steppe)", "شبه جاف حار", "Hot semi-arid",
     "Précipitations faibles à modérées, températures moyennes annuelles ≥ 18 °C."),
    ("BSk", "Semi-aride froid (steppe)", "شبه جاف بارد", "Cold semi-arid",
     "Précipitations faibles à modérées, hivers plus froids (moyenne annuelle < 18 °C)."),
    ("BWh", "Désertique chaud", "صحراوي حار", "Hot desert",
     "Précipitations très faibles (souvent < 150 mm/an) et températures élevées."),
]

# code, nom fr, nom ar, nom en, chef-lieu
REGIONS = [
    ("TTA", "Tanger-Tétouan-Al Hoceïma", "طنجة-تطوان-الحسيمة", "Tangier-Tetouan-Al Hoceima", "Tanger"),
    ("ORI", "Oriental", "الجهة الشرقية", "Oriental", "Oujda"),
    ("FM", "Fès-Meknès", "فاس-مكناس", "Fez-Meknes", "Fès"),
    ("RSK", "Rabat-Salé-Kénitra", "الرباط-سلا-القنيطرة", "Rabat-Sale-Kenitra", "Rabat"),
    ("BMK", "Béni Mellal-Khénifra", "بني ملال-خنيفرة", "Beni Mellal-Khenifra", "Béni Mellal"),
    ("CS", "Casablanca-Settat", "الدار البيضاء-سطات", "Casablanca-Settat", "Casablanca"),
    ("MS", "Marrakech-Safi", "مراكش-آسفي", "Marrakech-Safi", "Marrakech"),
    ("DT", "Drâa-Tafilalet", "درعة-تافيلالت", "Draa-Tafilalet", "Errachidia"),
    ("SM", "Souss-Massa", "سوس-ماسة", "Souss-Massa", "Agadir"),
    ("GON", "Guelmim-Oued Noun", "كلميم-واد نون", "Guelmim-Oued Noun", "Guelmim"),
    ("LSH", "Laâyoune-Sakia El Hamra", "العيون-الساقية الحمراء", "Laayoune-Sakia El Hamra", "Laâyoune"),
    ("DOD", "Dakhla-Oued Ed-Dahab", "الداخلة-وادي الذهب", "Dakhla-Oued Ed-Dahab", "Dakhla"),
]

# slug, région, nom fr, nom ar, lat, lon, altitude (None si inconnue), zone Köppen estimée, chef-lieu de région
CITIES = [
    # Tanger-Tétouan-Al Hoceïma
    ("tanger", "TTA", "Tanger", "طنجة", 35.7595, -5.8340, None, "Csa", True),
    ("tetouan", "TTA", "Tétouan", "تطوان", 35.5785, -5.3684, None, "Csa", False),
    ("al-hoceima", "TTA", "Al Hoceïma", "الحسيمة", 35.2517, -3.9372, None, "Csa", False),
    ("larache", "TTA", "Larache", "العرائش", 35.1932, -6.1557, None, "Csa", False),
    ("chefchaouen", "TTA", "Chefchaouen", "شفشاون", 35.1688, -5.2636, 600, "Csa", False),
    ("ouezzane", "TTA", "Ouezzane", "وزان", 34.7967, -5.5786, None, "Csa", False),
    ("assilah", "TTA", "Assilah", "أصيلة", 35.4650, -6.0340, None, "Csa", False),
    ("fnideq", "TTA", "Fnideq", "الفنيدق", 35.8483, -5.3563, None, "Csa", False),
    ("mdiq", "TTA", "M'diq", "المضيق", 35.6850, -5.3250, None, "Csa", False),
    # Oriental
    ("oujda", "ORI", "Oujda", "وجدة", 34.6814, -1.9086, 470, "BSk", True),
    ("nador", "ORI", "Nador", "الناظور", 35.1681, -2.9335, None, "BSk", False),
    ("berkane", "ORI", "Berkane", "بركان", 34.9200, -2.3200, None, "BSk", False),
    ("taourirt", "ORI", "Taourirt", "تاوريرت", 34.4070, -2.8970, None, "BSk", False),
    ("figuig", "ORI", "Figuig", "فجيج", 32.1090, -1.2290, 900, "BWh", False),
    ("guercif", "ORI", "Guercif", "جرسيف", 34.2260, -3.3530, None, "BSk", False),
    ("jerada", "ORI", "Jerada", "جرادة", 34.3100, -2.1600, None, "BSk", False),
    ("saidia", "ORI", "Saïdia", "السعيدية", 35.0870, -2.2330, None, "BSk", False),
    # Fès-Meknès
    ("fes", "FM", "Fès", "فاس", 34.0331, -5.0003, 410, "Csa", True),
    ("meknes", "FM", "Meknès", "مكناس", 33.8935, -5.5473, 530, "Csa", False),
    ("ifrane", "FM", "Ifrane", "إفران", 33.5228, -5.1110, 1665, "Csb", False),
    ("azrou", "FM", "Azrou", "أزرو", 33.4344, -5.2214, 1250, "Csb", False),
    ("taza", "FM", "Taza", "تازة", 34.2100, -4.0100, 510, "Csa", False),
    ("sefrou", "FM", "Sefrou", "صفرو", 33.8300, -4.8300, 840, "Csa", False),
    ("el-hajeb", "FM", "El Hajeb", "الحاجب", 33.6900, -5.3700, 1000, "Csa", False),
    # Rabat-Salé-Kénitra
    ("rabat", "RSK", "Rabat", "الرباط", 34.0209, -6.8416, None, "Csa", True),
    ("sale", "RSK", "Salé", "سلا", 34.0531, -6.7985, None, "Csa", False),
    ("kenitra", "RSK", "Kénitra", "القنيطرة", 34.2610, -6.5802, None, "Csa", False),
    ("temara", "RSK", "Témara", "تمارة", 33.9280, -6.9060, None, "Csa", False),
    ("khemisset", "RSK", "Khémisset", "الخميسات", 33.8244, -6.0660, None, "Csa", False),
    ("sidi-kacem", "RSK", "Sidi Kacem", "سيدي قاسم", 34.2260, -5.7070, None, "Csa", False),
    ("sidi-slimane", "RSK", "Sidi Slimane", "سيدي سليمان", 34.2650, -5.9260, None, "Csa", False),
    # Béni Mellal-Khénifra
    ("beni-mellal", "BMK", "Béni Mellal", "بني ملال", 32.3373, -6.3498, 520, "Csa", True),
    ("khenifra", "BMK", "Khénifra", "خنيفرة", 32.9340, -5.6680, 800, "Csa", False),
    ("khouribga", "BMK", "Khouribga", "خريبكة", 32.8811, -6.9063, 800, "Csa", False),
    ("fquih-ben-salah", "BMK", "Fquih Ben Salah", "الفقيه بن صالح", 32.5000, -6.6900, None, "BSh", False),
    ("azilal", "BMK", "Azilal", "أزيلال", 31.9600, -6.5700, 1400, "Csa", False),
    # Casablanca-Settat
    ("casablanca", "CS", "Casablanca", "الدار البيضاء", 33.5731, -7.5898, None, "Csa", True),
    ("mohammedia", "CS", "Mohammedia", "المحمدية", 33.6861, -7.3829, None, "Csa", False),
    ("el-jadida", "CS", "El Jadida", "الجديدة", 33.2316, -8.5007, None, "Csa", False),
    ("settat", "CS", "Settat", "سطات", 33.0010, -7.6166, 400, "BSh", False),
    ("berrechid", "CS", "Berrechid", "برشيد", 33.2655, -7.5875, None, "BSh", False),
    ("benslimane", "CS", "Benslimane", "بنسليمان", 33.6180, -7.1210, None, "Csa", False),
    ("sidi-bennour", "CS", "Sidi Bennour", "سيدي بنور", 32.6530, -8.4260, None, "BSh", False),
    # Marrakech-Safi
    ("marrakech", "MS", "Marrakech", "مراكش", 31.6295, -7.9811, 460, "BSh", True),
    ("safi", "MS", "Safi", "آسفي", 32.2994, -9.2372, None, "BSh", False),
    ("essaouira", "MS", "Essaouira", "الصويرة", 31.5085, -9.7595, None, "BSh", False),
    ("el-kelaa-des-sraghna", "MS", "El Kelaâ des Sraghna", "قلعة السراغنة", 32.0520, -7.4080, None, "BSh", False),
    ("chichaoua", "MS", "Chichaoua", "شيشاوة", 31.5400, -8.7600, None, "BSh", False),
    ("youssoufia", "MS", "Youssoufia", "اليوسفية", 32.2460, -8.5290, None, "BSh", False),
    # Drâa-Tafilalet
    ("errachidia", "DT", "Errachidia", "الرشيدية", 31.9314, -4.4244, 1060, "BWh", True),
    ("ouarzazate", "DT", "Ouarzazate", "ورزازات", 30.9189, -6.8934, 1130, "BWh", False),
    ("zagora", "DT", "Zagora", "زاكورة", 30.3324, -5.8384, 700, "BWh", False),
    ("tinghir", "DT", "Tinghir", "تنغير", 31.5147, -5.5328, 1340, "BWh", False),
    ("midelt", "DT", "Midelt", "ميدلت", 32.6800, -4.7420, 1500, "BSk", False),
    # Souss-Massa
    ("agadir", "SM", "Agadir", "أكادير", 30.4278, -9.5981, None, "BSh", True),
    ("inezgane", "SM", "Inezgane", "إنزكان", 30.3560, -9.5370, None, "BSh", False),
    ("taroudant", "SM", "Taroudant", "تارودانت", 30.4727, -8.8749, 260, "BSh", False),
    ("tiznit", "SM", "Tiznit", "تيزنيت", 29.6974, -9.7316, None, "BSh", False),
    ("tata", "SM", "Tata", "طاطا", 29.7430, -7.9720, None, "BWh", False),
    # Guelmim-Oued Noun
    ("guelmim", "GON", "Guelmim", "كلميم", 28.9870, -10.0574, None, "BWh", True),
    ("sidi-ifni", "GON", "Sidi Ifni", "سيدي إفني", 29.3800, -10.1730, None, "BWh", False),
    ("tan-tan", "GON", "Tan-Tan", "طانطان", 28.4380, -11.1030, None, "BWh", False),
    ("assa", "GON", "Assa", "أسا", 28.6100, -9.4300, None, "BWh", False),
    # Laâyoune-Sakia El Hamra
    ("laayoune", "LSH", "Laâyoune", "العيون", 27.1536, -13.2033, None, "BWh", True),
    ("smara", "LSH", "Smara", "السمارة", 26.7384, -11.6719, None, "BWh", False),
    ("boujdour", "LSH", "Boujdour", "بوجدور", 26.1259, -14.4840, None, "BWh", False),
    ("tarfaya", "LSH", "Tarfaya", "طرفاية", 27.9370, -12.9230, None, "BWh", False),
    # Dakhla-Oued Ed-Dahab
    ("dakhla", "DOD", "Dakhla", "الداخلة", 23.6848, -15.9580, None, "BWh", True),
    ("aousserd", "DOD", "Aousserd", "أوسرد", 22.5540, -14.3290, None, "BWh", False),
]

# slug -> (temp moyenne annuelle, moy. des minimums du mois le plus froid, moy. des maximums du mois le plus chaud,
#          pluie annuelle mm, humidité relative moyenne %)   — ORDRES DE GRANDEUR (estimés)
CLIMATE_ESTIMATES = {
    "tanger": (18.0, 8.0, 28.5, 800, 76),
    "tetouan": (18.0, 6.5, 30.5, 750, 70),
    "al-hoceima": (18.5, 8.0, 29.5, 330, 70),
    "larache": (18.0, 8.0, 28.0, 650, 76),
    "chefchaouen": (16.5, 4.5, 30.5, 900, 62),
    "oujda": (17.5, 4.0, 33.5, 340, 58),
    "nador": (18.0, 7.0, 30.5, 340, 66),
    "fes": (18.0, 4.5, 35.5, 540, 60),
    "meknes": (17.0, 3.5, 35.0, 560, 60),
    "ifrane": (11.5, -1.0, 27.0, 1000, 70),
    "taza": (17.5, 4.5, 35.0, 520, 58),
    "rabat": (17.5, 8.0, 28.0, 520, 77),
    "kenitra": (18.0, 7.5, 31.0, 580, 75),
    "casablanca": (18.0, 8.5, 27.0, 400, 78),
    "el-jadida": (18.0, 8.0, 27.0, 380, 75),
    "settat": (17.5, 5.5, 33.0, 370, 65),
    "beni-mellal": (19.0, 5.0, 37.5, 410, 55),
    "khouribga": (17.5, 4.5, 34.5, 400, 58),
    "marrakech": (19.5, 5.5, 37.5, 250, 52),
    "safi": (18.5, 8.0, 28.5, 300, 72),
    "essaouira": (18.0, 9.0, 25.0, 300, 78),
    "ouarzazate": (19.5, 2.5, 38.5, 110, 38),
    "errachidia": (19.0, 1.5, 38.0, 120, 35),
    "zagora": (23.0, 6.0, 42.0, 60, 30),
    "agadir": (20.0, 9.0, 28.5, 250, 70),
    "taroudant": (20.0, 6.0, 36.5, 250, 55),
    "tiznit": (19.5, 7.5, 30.0, 200, 68),
    "guelmim": (20.5, 8.0, 33.0, 130, 60),
    "laayoune": (21.0, 12.0, 30.5, 40, 70),
    "dakhla": (21.5, 15.0, 29.0, 30, 75),
    "tata": (23.0, 8.0, 41.0, 70, 30),
}

SOIL_TYPES = [
    ("SANDY", "Sableux", "رملية", "Sol léger et très drainant, retient peu l'eau et les nutriments ; se réchauffe vite."),
    ("LOAMY", "Limoneux / franc", "طينية رملية (غرينية)", "Sol équilibré (sable, limon, argile), bon compromis drainage / rétention."),
    ("CLAY", "Argileux", "طينية", "Sol lourd qui retient l'eau, lent à se réchauffer, risque d'asphyxie racinaire s'il est mal drainé."),
    ("CALCAREOUS", "Calcaire", "كلسية", "Sol riche en calcaire, pH élevé (souvent > 7,5), risque de chlorose ferrique pour les plantes sensibles."),
    ("ROCKY", "Rocailleux", "صخرية", "Sol caillouteux et très drainant, pauvre en matière organique."),
    ("HUMUS", "Riche en humus", "غنية بالدبال", "Sol riche en matière organique (compost, terreau), frais et fertile."),
    ("POTTING", "Terreau / substrat en pot", "تربة الأصص", "Substrat léger pour plantes en pot ou d'intérieur ; la composition (écorce, perlite…) varie selon l'espèce."),
]

CATEGORIES = [
    ("FLOWER", "Fleurs", "زهور", "Flowers"),
    ("INDOOR", "Plantes d'intérieur", "نباتات داخلية", "Indoor plants"),
    ("OUTDOOR", "Plantes d'extérieur", "نباتات خارجية", "Outdoor plants"),
    ("TREE", "Arbres", "أشجار", "Trees"),
    ("FRUIT", "Plantes fruitières", "نباتات مثمرة", "Fruit plants"),
    ("AROMATIC", "Plantes aromatiques", "نباتات عطرية", "Aromatic plants"),
    ("MEDICINAL", "Plantes médicinales", "نباتات طبية", "Medicinal plants"),
    ("SUCCULENT", "Plantes grasses (succulentes)", "نباتات عصارية", "Succulents"),
    ("DECORATIVE", "Plantes décoratives", "نباتات للزينة", "Decorative plants"),
    ("VEGETABLE", "Légumes (potager)", "خضروات", "Vegetables"),
]
