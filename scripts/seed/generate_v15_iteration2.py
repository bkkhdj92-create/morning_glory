#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Génère backend/src/main/resources/db/migration/V15__seed_morocco_plants_and_profiles.sql
de façon idempotente et validée (sans toucher V1-V12).
"""
import os
import re
import unicodedata

OUT = os.path.abspath(os.path.join(
    os.path.dirname(__file__), "..", "..", "backend", "src", "main", "resources", "db", "migration",
    "V15__seed_morocco_plants_and_profiles.sql"
))

def slugify(s):
    s = s.replace("×", " x ")
    s = unicodedata.normalize("NFKD", s).encode("ascii", "ignore").decode().lower()
    return re.sub(r"[^a-z0-9]+", "-", s).strip("-")

def q(v):
    if v is None:
        return "NULL"
    return "'" + str(v).replace("'", "''") + "'"

def arr_text(items):
    if not items:
        return "ARRAY[]::text[]"
    return "ARRAY[" + ",".join(q(i) for i in items) + "]::text[]"

# Format: (sci, name_fr, name_ar, name_en, cat, water, drought, salt, hum, sun, indoor, outdoor, toxic, endemic, size, tmin, tmax, regions, soils, benefits, desc_fr, desc_ar, desc_en, care_fr, diseases)
NEW_PLANTS = [
    # --- PALMS ---
    ("Chamaerops humilis", "Palmier nain (Doum)", "الدوم (النخيل القزم)", "Mediterranean fan palm", "PALM", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "1–4 m", -5, 42,
     ["TTA","ORI","FM","RSK","CS","MS","SM","BMK"], ["ROCKY","CALCAREOUS","SANDY","SALINE"], ["ORNAMENTAL","WATER_SAVING","COASTAL","TRADITIONAL"],
     "Palmier emblématique et rustique du Maroc, naturellement adapté à la sécheresse et aux sols pauvres.", "نخيل محلي أصيل ومقاوم للجفاف والتربة الفقيرة في المغرب.", "Native Moroccan dwarf palm tolerant of drought, wind, and poor soils.",
     "Arrosage espacé une fois installé ; retirer les palmes sèches à la base.", ["RED_PALM_WEEVIL","SCALE_INSECTS"]),
    ("Washingtonia robusta", "Palmier du Mexique (Washingtonia)", "نخيل واشنطن", "Mexican fan palm", "PALM", "LOW", "HIGH", "HIGH", "MEDIUM", "FULL_SUN", False, True, False, False, "15–25 m", -4, 46,
     ["TTA","ORI","RSK","CS","MS","SM","DT","GON","LSH","DOD"], ["SANDY","LOAMY","SALINE"], ["ORNAMENTAL","SHADE","WATER_SAVING"],
     "Grand palmier élancé très utilisé dans les avenues et grands jardins marocains.", "نخيل طويل القامة يُستعمل بكثرة في الحدائق الكبيرة والشوارع بالمغرب.", "Tall slender fan palm widely suited to spacious Moroccan landscapes.",
     "Arrosage modéré en été ; prévoir un large espacement loin des câbles.", ["RED_PALM_WEEVIL","MEALYBUGS"]),
    ("Syagrus romanzoffiana", "Palmier reine", "نخيل الملكة", "Queen palm", "PALM", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, False, "10–15 m", -2, 40,
     ["TTA","RSK","CS","SM"], ["LOAMY","SANDY","HUMUS"], ["ORNAMENTAL","SHADE"],
     "Palmier élégant au feuillage arqué plumeux apprécié en climat doux littoral.", "نخيل أنيق ذو أوراق ريشية مقوسة يلائم المناخ الساحلي المعتدل.", "Graceful feather palm suited to mild coastal Moroccan gardens.",
     "Maintenir un sol frais et bien drainé ; apport de magnésium en sol pauvre.", ["IRON_CHLOROSIS","RED_PALM_WEEVIL"]),
    ("Cycas revoluta", "Cycas du Japon", "السيكاس", "Sago palm", "PALM", "LOW", "HIGH", "MEDIUM", "MEDIUM", "PARTIAL_SHADE", True, True, True, False, "1–2,5 m", -3, 38,
     ["TTA","RSK","CS","MS","SM","ORI"], ["LOAMY","SANDY","POTTING"], ["ORNAMENTAL","WATER_SAVING"],
     "Plante au port de petit palmier à croissance lente. Attention : très toxique en cas d'ingestion.", "نبات بطيء النمو يشبه النخيل الصغير. تنبيه: سام جداً عند البلع.", "Slow-growing palm-like cycad. Warning: highly toxic if ingested.",
     "Sol drainant, arroser seulement quand le substrat sèche.", ["SCALE_INSECTS","MEALYBUGS"]),

    # --- CLIMBERS ---
    ("Wisteria sinensis", "Glycine de Chine", "الوستيريا (غليسين)", "Chinese wisteria", "CLIMBER", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, True, False, "6–10 m (grimpante)", -12, 38,
     ["TTA","FM","RSK","BMK","CS"], ["LOAMY","HUMUS"], ["ORNAMENTAL","SHADE","POLLINATORS"],
     "Grande grimpante ligneuse à grappes violettes parfumées, idéale sur pergola.", "نبات متسلق خشبي ذو عناقيد بنفسجية عطرية مثالي للمظلات.", "Vigorous woody climber with fragrant violet blooms for sturdy pergolas.",
     "Prévoir un support très solide ; taille après floraison et en hiver.", ["IRON_CHLOROSIS","APHIDS"]),
    ("Passiflora caerulea", "Passiflore bleue", "زهرة الآلام الزرقاء", "Blue passionflower", "CLIMBER", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, False, "4–8 m (grimpante)", -5, 40,
     ["TTA","RSK","CS","SM","ORI"], ["LOAMY","SANDY"], ["ORNAMENTAL","POLLINATORS","SHADE"],
     "Grimpante rapide aux fleurs graphiques originales qui habillent clôtures et treillis.", "متسلقة سريعة النمو بأزهار مميزة لتغطية الأسوار والتعريشات.", "Fast-growing climber with striking flowers for fences and trellises.",
     "Arrosage régulier en été, taille légère de discipline au printemps.", ["APHIDS","SPIDER_MITES"]),
    ("Lonicera japonica", "Chèvrefeuille du Japon", "صريمة الجدي (العسلة)", "Japanese honeysuckle", "CLIMBER", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "PARTIAL_SHADE", False, True, True, False, "4–6 m (grimpante)", -10, 38,
     ["TTA","FM","RSK","CS","BMK"], ["LOAMY","HUMUS","CLAY"], ["ORNAMENTAL","POLLINATORS"],
     "Grimpante persistante très parfumée au crépuscule, parfaite pour haies et pergolas.", "متسلقة دائمة الخضرة شديدة العطر مساءً مثالية للأسوار.", "Fragrant evergreen climber for screens and pergolas.",
     "Tailler après floraison pour limiter la vigueur ; baies non comestibles.", ["POWDERY_MILDEW","APHIDS"]),
    ("Campsis radicans", "Bignone (Trompette de Virginie)", "بوق الكرمة", "Trumpet vine", "CLIMBER", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, True, False, "6–10 m (grimpante)", -12, 42,
     ["TTA","ORI","FM","RSK","CS","MS","BMK"], ["LOAMY","CLAY","CALCAREOUS"], ["ORNAMENTAL","POLLINATORS","SHADE"],
     "Grimpante vigoureuse aux trompettes orange-rouge estivales très résistantes à la chaleur.", "متسلقة قوية بأزهار برتقالية حمراء صيفية مقاومة للحرارة.", "Heat-tolerant vigorous climber with summer trumpet blooms.",
     "Support robuste requis ; taille courte en fin d'hiver.", ["APHIDS","POWDERY_MILDEW"]),
    ("Plumbago auriculata", "Plumbago du Cap (Dentelaire)", "بلومباغو (زهرة الرصاص)", "Cape leadwort", "CLIMBER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "2–4 m", -2, 42,
     ["TTA","RSK","CS","MS","SM","ORI","GON"], ["SANDY","LOAMY","CALCAREOUS","SALINE"], ["ORNAMENTAL","WATER_SAVING","COASTAL","POLLINATORS"],
     "Arbuste sarmenteux à floraison bleu ciel abondante du printemps à l'automne.", "شجيرة متسلقة بأزهار زرقاء سماوية غزيرة من الربيع إلى الخريف.", "Scrambling shrub producing abundant sky-blue flowers across warm seasons.",
     "Arrosage modéré, taille de rajeunissement en fin d'hiver.", ["WHITEFLIES","SCALE_INSECTS"]),
    ("Jasminum polyanthum", "Jasmin d'hiver parfumé", "الياسمين الصيني", "Pink jasmine", "CLIMBER", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "PARTIAL_SHADE", False, True, False, False, "3–5 m", -4, 36,
     ["TTA","RSK","CS","FM"], ["LOAMY","HUMUS"], ["ORNAMENTAL","POLLINATORS"],
     "Jasmin grimpant à floraison hivernale et printanière intensément parfumée.", "ياسمين متسلق يزهر بكثافة في الشتاء والربيع برائحة قوية.", "Winter-to-spring blooming jasmine prized for sweet fragrance.",
     "Arrosage régulier au printemps, protéger des vents secs et brûlants.", ["APHIDS","SPIDER_MITES"]),
    ("Parthenocissus tricuspidata", "Vigne vierge", "الكرمة العذراء", "Boston ivy", "CLIMBER", "LOW", "HIGH", "MEDIUM", "MEDIUM", "PARTIAL_SHADE", False, True, True, False, "10–15 m", -15, 38,
     ["TTA","FM","RSK","BMK","ORI"], ["LOAMY","CLAY","CALCAREOUS"], ["ORNAMENTAL","SHADE"],
     "Grimpante caduque couvrant les murs et virant au rouge à l'automne.", "متسلقة متساقطة الأوراق تغطي الجدران وتتحول للأحمر خريفاً.", "Deciduous self-clinging vine offering summer shade and autumn color.",
     "Surveiller près des gouttières et boiseries ; faible besoin en eau.", ["POWDERY_MILDEW"]),

    # --- SHRUBS ---
    ("Pistacia lentiscus", "Pistachier lentisque", "الضرو (المصطكى)", "Mastic tree", "SHRUB", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "1,5–4 m", -6, 44,
     ["TTA","ORI","FM","RSK","CS","MS","SM","BMK"], ["ROCKY","CALCAREOUS","SANDY","SALINE"], ["WATER_SAVING","COASTAL","TRADITIONAL"],
     "Arbuste méditerranéen persistant très robuste, pilier des haies sobres au Maroc.", "شجيرة متوسطية دائمة الخضرة شديدة المقاومة للجفاف والملوحة.", "Evergreen Mediterranean shrub ideal for low-water hedges across Morocco.",
     "Presque aucun arrosage une fois établi ; taille facile en haie.", ["SCALE_INSECTS"]),
    ("Arbutus unedo", "Arbousier (Sasnou)", "قطلب (ساسنو)", "Strawberry tree", "SHRUB", "LOW", "HIGH", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, True, "3–6 m", -10, 40,
     ["TTA","FM","RSK","BMK","ORI"], ["LOAMY","ROCKY","HUMUS"], ["ORNAMENTAL","EDIBLE","POLLINATORS","WATER_SAVING"],
     "Arbuste sauvage des montagnes marocaines donnant fleurs blanches et fruits rouges à l'automne.", "شجيرة جبلية مغربية تنتج أزهاراً بيضاء وثماراً حمراء خريفاً.", "Native shrub with white autumn flowers and edible red fruits.",
     "Préfère un sol neutre à légèrement acide ; arrosage modéré.", ["LEAF_SPOT","SCALE_INSECTS"]),
    ("Cistus ladanifer", "Ciste ladanifère", "القستوس (اللادان)", "Gum rockrose", "ENDEMIC", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, True, "1–2 m", -8, 42,
     ["TTA","FM","RSK","ORI","BMK"], ["ROCKY","SANDY"], ["WATER_SAVING","ORNAMENTAL","POLLINATORS"],
     "Arbuste résineux de la flore nord-africaine à grandes fleurs blanches maculées.", "شجيرة متوسطية عطرية بأزهار بيضاء كبيرة مقاومة للجفاف.", "Aromatic native rockrose thriving on dry rocky slopes.",
     "Sol obligatoirement drainant ; éviter tout excès d'eau et le calcaire fort.", ["ROOT_ROT"]),
    ("Callistemon citrinus", "Rince-bouteille", "فرشاة الزجاج", "Bottlebrush", "SHRUB", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "2–4 m", -4, 42,
     ["TTA","RSK","CS","MS","SM","ORI"], ["LOAMY","SANDY"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Arbuste persistant spectaculaire aux épis rouge vif attirant abeilles et oiseaux.", "شجيرة دائمة الخضرة بأزهار حمراء جاذبة للملقحات.", "Evergreen shrub bearing bright crimson bottlebrush spikes.",
     "Tailler les épis fanés ; sol non détrempé et pauvre en calcaire actif.", ["IRON_CHLOROSIS","SCALE_INSECTS"]),
    ("Tecoma stans", "Tecoma jaune", "تيكوما صفراء", "Yellow bells", "SHRUB", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "2–5 m", -1, 45,
     ["TTA","RSK","CS","MS","SM","DT","GON","ORI"], ["SANDY","LOAMY","CALCAREOUS"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Grand arbuste florifère en clochettes jaune d'or supportant très bien la chaleur estivale.", "شجيرة غزيرة الأزهار الصفراء شديدة التحمل للحرارة.", "Heat-loving shrub covered in bright yellow trumpet clusters.",
     "Arrosage espacé en été ; taille de forme au début du printemps.", ["APHIDS","WHITEFLIES"]),
    ("Pittosporum tobira", "Pittosporum du Japon", "بيتسبوروم (التوبيرا)", "Japanese mock orange", "SHRUB", "LOW", "HIGH", "HIGH", "MEDIUM", "PARTIAL_SHADE", False, True, False, False, "2–4 m", -7, 40,
     ["TTA","ORI","RSK","CS","MS","SM"], ["LOAMY","SANDY","SALINE","CALCAREOUS"], ["ORNAMENTAL","COASTAL","WATER_SAVING"],
     "Arbuste persistant très résistant au vent salin littoral, fleurs crème parfumées.", "شجيرة دائمة الخضرة مقاومة لرياح البحر بأزهار عطرية.", "Wind- and salt-tolerant evergreen hedge shrub with fragrant blooms.",
     "Supporte très bien la taille régulière en boule ou haie.", ["APHIDS","SOOTY_MOLD","SCALE_INSECTS"]),
    ("Viburnum tinus", "Laurier-tin", "غار التين", "Laurustinus", "SHRUB", "LOW", "HIGH", "MEDIUM", "MEDIUM", "PARTIAL_SHADE", False, True, True, False, "2–4 m", -10, 38,
     ["TTA","FM","RSK","CS","BMK","ORI"], ["LOAMY","CLAY","CALCAREOUS"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Arbuste persistant rustique fleurissant blanc-rosé en plein hiver.", "شجيرة دائمة الخضرة تزهر شتاءً بأزهار بيضاء وردية.", "Hardy evergreen hedge shrub blooming throughout winter.",
     "Arrosage faible une fois établi ; tailler après floraison.", ["POWDERY_MILDEW","SCALE_INSECTS"]),
    ("Duranta erecta", "Duranta (Vanille)", "دورانتا", "Golden dewdrop", "SHRUB", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, True, False, "2–4 m", 0, 42,
     ["TTA","RSK","CS","MS","SM"], ["LOAMY","SANDY"], ["ORNAMENTAL","POLLINATORS"],
     "Arbuste à grappes violettes ou bleues et feuillage lumineux apprécié en haie basse.", "شجيرة زينة بأزهار بنفسجية جميلة تصلح للأسوار المنخفضة.", "Ornamental shrub with cascading violet blooms; berries toxic if eaten.",
     "Taille régulière pour garder un port dense ; arrosage suivi en été.", ["WHITEFLIES","SCALE_INSECTS"]),
    ("Abelia × grandiflora", "Abélia à grandes fleurs", "أبيليا", "Glossy abelia", "SHRUB", "LOW", "HIGH", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "1–2 m", -10, 38,
     ["TTA","FM","RSK","CS","BMK"], ["LOAMY","HUMUS"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Arbuste semi-persistant élégant offrant une floraison blanche rosée très longue.", "شجيرة أنيقة طويلة الإزهار بأزهار بيضاء وردية.", "Long-blooming semi-evergreen shrub attractive to pollinators.",
     "Sol drainant, arrosage modéré, taille légère en fin d'hiver.", ["APHIDS"]),
    ("Euphorbia pulcherrima", "Poinsettia (Étoile de Noël)", "بنت القنصل", "Poinsettia", "SHRUB", "MEDIUM", "LOW", "LOW", "MEDIUM", "BRIGHT_INDIRECT", True, True, True, False, "0,5–2 m", 8, 34,
     ["TTA","RSK","CS","SM"], ["POTTING","LOAMY"], ["ORNAMENTAL"],
     "Plante à bractées rouges hivernales. Attention : sève/latex irritant pour la peau.", "نبات بأوراق حمراء شتوية. تنبيه: عصارته مهيجة للجلد.", "Popular winter color plant. Warning: irritating milky sap.",
     "Lumière vive sans plein soleil brûlant, arrosage modéré.", ["WHITEFLIES","ROOT_ROT"]),
    ("Euphorbia tirucalli", "Euphorbe crayon", "شجرة القلم", "Pencil cactus", "SUCCULENT", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", True, True, True, False, "1–4 m", 0, 44,
     ["MS","SM","CS","RSK","GON","DT","LSH","DOD"], ["SANDY","ROCKY","POTTING"], ["ORNAMENTAL","WATER_SAVING"],
     "Succulente architecturale très sobre. Attention : latex très irritant (yeux/peau).", "نبتة عصارية شديدة المقاومة للجفاف. تنبيه: عصارتها مهيجة جداً.", "Architectural low-water succulent. Warning: highly irritating sap.",
     "Porter des gants lors de toute taille ; sol très drainant.", ["MEALYBUGS","ROOT_ROT"]),
    ("Ricinus communis", "Ricin", "الخروع", "Castor bean", "SHRUB", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, True, False, "2–4 m", -1, 45,
     ["TTA","ORI","FM","RSK","CS","MS","SM","DT","BMK"], ["LOAMY","SANDY","ROCKY"], ["ORNAMENTAL","WATER_SAVING"],
     "Grande plante ornementale à feuillage palmé. ATTENTION : graines extrêmement toxiques.", "نبات زينة سريع النمو. تنبيه شديد: بذوره شديدة السمية.", "Fast ornamental foliage plant. WARNING: seeds are extremely toxic.",
     "Déconseillé dans les jardins fréquentés par des enfants ou animaux.", ["SPIDER_MITES","APHIDS"]),
    ("Datura stramonium", "Datura (Stramoine)", "الداتورة (البركوان)", "Jimsonweed", "FLOWER", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, True, False, "0,5–1,5 m", 0, 42,
     ["TTA","ORI","FM","RSK","CS","MS","BMK"], ["LOAMY","SANDY","ROCKY"], ["ORNAMENTAL"],
     "Fleur en trompette spectaculaire. ATTENTION : plante entière fortement toxique.", "نبتة بأزهار بوقية. تنبيه شديد: جميع أجزائها شديدة السمية.", "Trumpet-flowered plant. WARNING: all parts are highly toxic.",
     "À éviter strictement près des enfants, animaux domestiques et personnes fragiles.", ["WHITEFLIES","APHIDS"]),

    # --- TREES & ENDEMIC ---
    ("Tetraclinis articulata", "Thuya de Barbarie (Ar'ar)", "العرعار", "Barbary thuja", "ENDEMIC", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, True, "6–12 m", -8, 42,
     ["TTA","ORI","FM","BMK","MS","SM","CS","RSK"], ["ROCKY","CALCAREOUS","SANDY"], ["WATER_SAVING","SHADE","TRADITIONAL"],
     "Conifère emblématique d'Afrique du Nord et des collines marocaines, extrêmement résistant à la sécheresse.", "شجرة العرعار المغربية الأصيلة، شديدة المقاومة للجفاف والتربة الصخرية.", "Iconic North African conifer thriving on dry calcareous hills.",
     "Arrosage uniquement durant l'installation ; supporte les sols secs et calcaires.", ["SCALE_INSECTS"]),
    ("Juniperus phoenicea", "Genévrier de Phénicie", "العرعر الفينيقي", "Phoenicean juniper", "ENDEMIC", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "3–8 m", -10, 42,
     ["TTA","ORI","FM","BMK","MS","SM","DT","GON","LSH"], ["ROCKY","SANDY","CALCAREOUS","SALINE"], ["WATER_SAVING","COASTAL","TRADITIONAL"],
     "Arbre/arbuste littoral et montagnard très adapté aux zones arides et venteuses.", "شجرة متوسطية مقاومة جداً للرياح والملوحة والجفاف.", "Drought- and wind-hardy native juniper for coastal and arid regions.",
     "Sol drainant, presque sans irrigation une fois adulte.", ["SCALE_INSECTS"]),
    ("Quercus suber", "Chêne-liège", "البلوط الفليني", "Cork oak", "ENDEMIC", "LOW", "HIGH", "LOW", "MEDIUM", "FULL_SUN", False, True, False, True, "12–20 m", -10, 40,
     ["TTA","RSK","FM","BMK"], ["SANDY","LOAMY","HUMUS"], ["SHADE","WATER_SAVING","TRADITIONAL"],
     "Arbre forestier emblématique du nord et du plateau de la Maâmora, sol non calcaire.", "شجرة البلوط الفليني الأصيلة لغابة المعمورة والشمال المغربي.", "Iconic Moroccan native oak of Mamora and northern hills (acidic soil).",
     "Éviter les sols très calcaires ; arrosage profond les premières années.", ["POWDERY_MILDEW","IRON_CHLOROSIS"]),
    ("Schinus molle", "Faux-poivrier (Poivrier de Californie)", "الفلفل الكاذب", "Peruvian pepper tree", "TREE", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, True, False, "8–15 m", -4, 44,
     ["TTA","ORI","FM","RSK","CS","MS","SM","DT","BMK","GON"], ["SANDY","LOAMY","ROCKY","CALCAREOUS"], ["SHADE","WATER_SAVING","ORNAMENTAL"],
     "Arbre pleureur au feuillage léger très utilisé pour l'ombrage des places et jardins arides.", "شجرة ظل أنيقة سريعة النمو ومقاومة للجفاف بالمغرب.", "Graceful evergreen shade tree widely adapted to dry Moroccan regions.",
     "Distance suffisante des fondations ; taille de formation jeune.", ["SCALE_INSECTS","APHIDS"]),
    ("Acacia dealbata", "Mimosa d'hiver", "الميموزا", "Silver wattle", "TREE", "LOW", "HIGH", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, False, "6–12 m", -5, 38,
     ["TTA","RSK","CS","FM"], ["SANDY","LOAMY"], ["ORNAMENTAL","POLLINATORS","SHADE"],
     "Arbre à floraison jaune parfumée spectaculaire en fin d'hiver ; pollen parfois allergisant.", "شجرة بأزهار صفراء عطرية شتاءً ذات حبوب لقاح قد تسبب الحساسية.", "Fragrant yellow winter-blooming tree; pollen may trigger allergies.",
     "Préfère un sol peu calcaire et abrité des vents violents.", ["IRON_CHLOROSIS","SCALE_INSECTS"]),
    ("Tamarix africana", "Tamaris d'Afrique", "الأثل (الطرفاء)", "African tamarisk", "TREE", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "3–6 m", -8, 45,
     ["TTA","ORI","RSK","CS","MS","SM","DT","GON","LSH","DOD"], ["SANDY","SALINE","ROCKY","CLAY"], ["COASTAL","WATER_SAVING","SHADE"],
     "Arbre plumeux résistant aux embruns marins, à l'eau saumâtre et aux vents secs.", "شجرة شديدة التحمل للملوحة ورياح البحر والجفاف.", "Exceptionally salt- and wind-tolerant tree for coastal and oasis zones.",
     "Idéal en brise-vent en zone littorale ou sol salin.", ["SCALE_INSECTS"]),
    ("Morus alba", "Mûrier blanc", "شجرة التوت الأبيض", "White mulberry", "TREE", "MEDIUM", "HIGH", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, False, "8–14 m", -15, 42,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM","DT"], ["LOAMY","CLAY","CALCAREOUS"], ["SHADE","EDIBLE"],
     "Arbre d'ombrage caduc très populaire dans les cours et jardins familiaux marocains.", "شجرة ظل شائعة جداً في الحدائق المغربية وتنتج ثماراً حلوة.", "Classic deciduous courtyard shade tree producing sweet berries.",
     "Taille en couronne en hiver pour conserver une ombre agréable l'été.", ["APHIDS","SCALE_INSECTS"]),
    ("Albizia julibrissin", "Arbre à soie (Albizia)", "الألبيزيا (شجرة الحرير)", "Silk tree", "TREE", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "6–10 m", -12, 40,
     ["TTA","ORI","FM","RSK","CS","MS","BMK","SM"], ["LOAMY","SANDY","CALCAREOUS"], ["SHADE","ORNAMENTAL","POLLINATORS"],
     "Arbre au feuillage léger en parasol et fleurs plumeuses roses tout l'été.", "شجرة ظل خفيف بأزهار وردية ناعمة طوال الصيف.", "Umbrella-shaped shade tree with feathery pink summer blooms.",
     "Sol drainant, arrosage modéré ; très beau en terrasse.", ["SCALE_INSECTS","APHIDS"]),
    ("Citrus aurantium", "Bigaradier (Oranger amer)", "النارنج (الليمون المر)", "Bitter orange", "TREE", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "4–8 m", -4, 42,
     ["TTA","ORI","FM","RSK","CS","MS","SM","BMK"], ["LOAMY","CLAY","CALCAREOUS"], ["ORNAMENTAL","SHADE","POLLINATORS","TRADITIONAL"],
     "Arbre emblématique des avenues et patios marocains, fleurs d'oranger intensément parfumées.", "شجرة النارنج الأيقونية في شوارع ورياضات المغرب برائحة الزهر.", "Iconic Moroccan street and patio tree prized for orange blossom scent.",
     "Goutte-à-goutte régulier l'été ; surveiller mineuse des agrumes.", ["CITRUS_LEAFMINER","APHIDS","SOOTY_MOLD"]),
    ("Delonix regia", "Flamboyant", "البوانسيانا (شجرة اللهب)", "Royal poinciana", "TREE", "MEDIUM", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "8–12 m", 2, 45,
     ["SM","MS","CS","GON","LSH","DOD"], ["SANDY","LOAMY"], ["SHADE","ORNAMENTAL"],
     "Arbre spectaculaire à floraison rouge flamboyant dans les zones chaudes sans gel.", "شجرة مذهلة بأزهار حمراء نارية ملائمة للمناطق الدافئة.", "Showy crimson-flowering shade tree for frost-free southern Morocco.",
     "À réserver aux régions littorales douces ou chaudes sans gelée.", ["SCALE_INSECTS"]),
    ("Salix babylonica", "Saule pleureur", "الصفصاف الباكي", "Weeping willow", "TREE", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, False, False, "10–15 m", -15, 38,
     ["FM","BMK","TTA","RSK","ORI"], ["CLAY","HUMUS","LOAMY"], ["SHADE","ORNAMENTAL"],
     "Arbre caduc à installer près d'un bassin ou zone fraîche ; racines puissantes.", "شجرة متساقطة تزرع قرب المياه والمناطق الرطبة.", "Graceful weeping tree for damp areas away from underground pipes.",
     "Tenir éloigné des canalisations et fosses septiques.", ["APHIDS","LEAF_SPOT"]),

    # --- FRUIT TREES ---
    ("Persea americana", "Avocatier", "الأفوكادو", "Avocado", "FRUIT", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, True, False, "6–12 m", 0, 38,
     ["RSK","TTA","SM","CS"], ["LOAMY","HUMUS","SANDY"], ["EDIBLE","SHADE"],
     "Arbre fruitier subtropical exigeant un excellent drainage et une eau peu salée.", "شجرة مثمرة تحتاج تربة جيدة الصرف ومياهاً قليلة الملوحة.", "Subtropical fruit tree requiring sharp drainage and low-salinity water.",
     "Paillage épais recommandé ; toxique pour chiens/chats (feuilles/noyau).", ["ROOT_ROT","SPIDER_MITES"]),
    ("Eriobotrya japonica", "Néflier du Japon (M'zah)", "المزاح (البشملة)", "Loquat", "FRUIT", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "4–8 m", -6, 40,
     ["TTA","ORI","FM","RSK","BMK","CS","SM"], ["LOAMY","CALCAREOUS"], ["EDIBLE","SHADE","ORNAMENTAL"],
     "Arbre fruitier persistant donnant ses fruits sucrés dès le printemps au Maroc.", "شجرة مثمرة دائمة الخضرة تعطي ثمارها اللذيذة في الربيع.", "Evergreen fruit tree yielding sweet spring loquats across Morocco.",
     "Supporte bien le calcaire modéré ; arroser pendant le grossissement des fruits.", ["APHIDS","ANTHRACNOSE"]),
    ("Prunus armeniaca", "Abricotier", "المشمش", "Apricot", "FRUIT", "MEDIUM", "MEDIUM", "LOW", "LOW", "FULL_SUN", False, True, False, False, "4–7 m", -15, 42,
     ["FM","BMK","MS","ORI","DT"], ["LOAMY","CALCAREOUS","ROCKY"], ["EDIBLE","POLLINATORS"],
     "Arbre fruitier appréciant les hivers marqués et étés secs et ensoleillés.", "شجرة مثمرة تلائم المناطق ذات الشتاء البارد والصيف المشمس.", "Fruit tree suited to continental and inland Moroccan climates.",
     "Taille douce après récolte ; surveiller les gelées tardives.", ["POWDERY_MILDEW","APHIDS"]),
    ("Psidium guajava", "Goyavier", "الجوافة", "Guava", "FRUIT", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, False, "3–6 m", 0, 42,
     ["SM","CS","RSK","TTA"], ["LOAMY","SANDY"], ["EDIBLE"],
     "Arbuste fruitier généreux des régions douces à chaudes du Maroc.", "شجرة مثمرة استوائية خفيفة مناسبة للسواحل الدافئة.", "Tropical fruit shrub thriving in mild frost-free Moroccan gardens.",
     "Arrosage régulier en saison chaude ; taille légère annuelle.", ["WHITEFLIES","SCALE_INSECTS"]),
    ("Cydonia oblonga", "Cognassier", "السفرجل", "Quince", "FRUIT", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "3–5 m", -18, 38,
     ["FM","BMK","ORI","TTA","MS"], ["LOAMY","CLAY"], ["EDIBLE","ORNAMENTAL"],
     "Fruitier rustique aux belles fleurs rose pâle et fruits parfumés d'automne.", "شجرة مثمرة تقليدية ذات أزهار وردية وثمار عطرية خريفاً.", "Hardy traditional fruit tree producing fragrant autumn quinces.",
     "Tolère les sols un peu lourds ; arrosage régulier en été.", ["POWDERY_MILDEW","APPLE_SCAB"]),
    ("Diospyros kaki", "Plaqueminier (Kaki)", "الكاكي", "Persimmon", "FRUIT", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "5–9 m", -12, 38,
     ["TTA","FM","RSK","BMK","ORI"], ["LOAMY","CLAY"], ["EDIBLE","ORNAMENTAL","SHADE"],
     "Arbre fruitier offrant un superbe feuillage automnal et des fruits orange lumineux.", "شجرة مثمرة بأوراق خريفية جذابة وثمار برتقالية حلوة.", "Ornamental fruit tree with vivid autumn foliage and orange fruits.",
     "Arrosage régulier durant l'été pour éviter la chute prématurée des fruits.", ["SCALE_INSECTS"]),
    ("Prunus domestica", "Prunier", "البرقوق", "Plum", "FRUIT", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "4–7 m", -18, 38,
     ["FM","BMK","TTA","ORI","RSK"], ["LOAMY","CLAY","CALCAREOUS"], ["EDIBLE","POLLINATORS"],
     "Fruitier adaptable offrant floraison printanière abondante et fruits d'été.", "شجرة مثمرة بأزهار ربيعية غزيرة وثمار صيفية.", "Adaptable orchard tree suited to northern and Atlas foothill zones.",
     "Arrosage modéré, taille d'éclaircie en hiver.", ["APHIDS","PEACH_LEAF_CURL"]),
    ("Rubus idaeus", "Framboisier", "التوت البري (فرامبواز)", "Raspberry", "FRUIT", "HIGH", "LOW", "LOW", "HIGH", "PARTIAL_SHADE", False, True, False, False, "1,5–2 m", -20, 34,
     ["TTA","RSK","FM","BMK"], ["HUMUS","LOAMY"], ["EDIBLE","POLLINATORS"],
     "Petit fruitier vigoureux à cultiver en sol frais, paillé et abrité du plein soleil brûlant.", "نبات ثمار صغيرة يفضل التربة الرطبة والمغطاة والظل الجزئي.", "Berry shrub preferring cool mulched soil and morning sun.",
     "Goutte-à-goutte indispensable en été ; palisser les cannes.", ["SPIDER_MITES","BOTRYTIS"]),
    ("Pistacia vera", "Pistachier vrai", "الفستق", "Pistachio", "FRUIT", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "5–9 m", -10, 44,
     ["FM","ORI","BMK","DT","MS"], ["CALCAREOUS","ROCKY","SANDY"], ["EDIBLE","WATER_SAVING"],
     "Arbre rustique adapté aux zones semi-arides continentales avec hivers froids et étés chauds.", "شجرة الفستق الملائمة للمناخ شبه الجاف ذي الشتاء البارد.", "Dryland nut tree requiring winter chill and hot dry summers.",
     "Prévoir un pied mâle et des pieds femelles pour la pollinisation.", ["SCALE_INSECTS"]),

    # --- FLOWERS ---
    ("Agapanthus africanus", "Agapanthe bleue", "الأغابانتوس", "African lily", "FLOWER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, True, False, "0,6–1 m", -3, 40,
     ["TTA","RSK","CS","SM","ORI","MS"], ["LOAMY","SANDY","SALINE"], ["ORNAMENTAL","WATER_SAVING","COASTAL","POLLINATORS"],
     "Vivace élégante aux ombelles bleues ou blanches très résistante en bord de mer.", "نبتة معمرة بأزهار زرقاء كروية مقاومة للملوحة والجفاف.", "Architectural blue-blooming perennial tough near the coast.",
     "Sol drainant ; sève légèrement irritante lors de la division.", ["SLUGS_SNAILS"]),
    ("Strelitzia reginae", "Oiseau de paradis", "عصفور الجنة", "Bird of paradise", "FLOWER", "MEDIUM", "HIGH", "MEDIUM", "MEDIUM", "FULL_SUN", True, True, True, False, "1–1,8 m", 0, 40,
     ["TTA","RSK","CS","SM","MS","ORI"], ["LOAMY","SANDY","HUMUS"], ["ORNAMENTAL","WATER_SAVING"],
     "Vivace sculpturale aux fleurs orange et bleu emblématiques des jardins modernes.", "نبتة استوائية أنيقة بأزهار برتقالية وزرقاء لافتة.", "Sculptural perennial producing iconic orange-and-blue blooms.",
     "Arrosage régulier en été puis modéré en hiver ; très beau en pot ou massif.", ["SCALE_INSECTS","MEALYBUGS"]),
    ("Osteospermum ecklonis", "Marguerite du Cap", "أقحوان الرأس", "African daisy", "FLOWER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,3–0,6 m", -2, 38,
     ["TTA","RSK","CS","SM","MS","ORI"], ["SANDY","LOAMY","SALINE"], ["ORNAMENTAL","WATER_SAVING","COASTAL","POLLINATORS"],
     "Fleur vivace violette, rose ou blanche offrant une longue floraison très sobre en eau.", "زهرة معمرة بألوان بنفسجية وبيضاء قليلة الاستهلاك للماء.", "Sun-loving low-water perennial daisy in purple and white shades.",
     "Supprimer les fleurs fanées pour prolonger la floraison.", ["APHIDS","POWDERY_MILDEW"]),
    ("Verbena bonariensis", "Verveine de Buenos Aires", "فيربينا طويلة", "Purpletop vervain", "FLOWER", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "1–1,5 m", -8, 40,
     ["TTA","FM","RSK","CS","MS","ORI","BMK"], ["SANDY","LOAMY","ROCKY"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Fleur aérienne violette très prisée des jardins contemporains et pollinisateurs.", "زهرة بنفسجية رشيقة محببة للحدائق الحديثة والنحل.", "Airy violet-topped perennial that draws butterflies and bees.",
     "Très peu exigeante ; se ressème naturellement.", ["POWDERY_MILDEW"]),
    ("Gaura lindheimeri", "Gaura blanc/rose", "الغاورا", "Whirling butterflies", "FLOWER", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "0,6–1 m", -10, 42,
     ["TTA","FM","RSK","CS","MS","SM","ORI","BMK"], ["SANDY","LOAMY","CALCAREOUS","ROCKY"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Vivace vaporeuse résistant parfaitement à la chaleur sèche et au vent.", "نبتة معمرة رقيقة شديدة المقاومة للحرارة والرياح.", "Wispy long-blooming perennial built for hot dry beds.",
     "Rabattre en fin d'hiver pour relancer la touffe.", ["APHIDS"]),
    ("Pelargonium peltatum", "Géranium lierre", "إبرة الراعي المتدلي", "Ivy-leaf geranium", "FLOWER", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, True, False, "0,3–0,8 m (retombant)", 0, 40,
     ["TTA","RSK","CS","SM","MS","ORI"], ["LOAMY","POTTING","SANDY"], ["ORNAMENTAL","WATER_SAVING"],
     "Incontournable des balcons et jardinières marocaines, port retombant très fleuri.", "مثالي للشرفات والأصص المعلقة بأزهاره الغزيرة.", "Classic trailing balcony geranium thriving in sunny pots.",
     "Laisser sécher légèrement le terreau entre deux arrosages.", ["RUST","BOTRYTIS"]),
    ("Canna indica", "Canna (Balisier)", "الكانا (الموز الهندي)", "Indian shot", "FLOWER", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, False, False, "1–2 m", -2, 42,
     ["TTA","RSK","CS","FM","BMK","SM"], ["LOAMY","HUMUS","CLAY"], ["ORNAMENTAL","POLLINATORS"],
     "Vivace tropicale généreuse à grandes feuilles et fleurs rouges, orange ou jaunes.", "نبتة استوائية بأوراق عريضة وأزهار حمراء وصفراء زاهية.", "Bold tropical perennial for rich, moist sunny beds.",
     "Arrosage abondant en été ; idéal en bord de bassin.", ["SLUGS_SNAILS","APHIDS"]),
    ("Cosmos bipinnatus", "Cosmos", "الكوزموس", "Garden cosmos", "FLOWER", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,6–1,2 m", 2, 40,
     ["TTA","FM","RSK","CS","MS","ORI","BMK"], ["SANDY","LOAMY","ROCKY"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Annuelle facile à floraison légère rose, blanche ou magenta tout l'été.", "زهرة حولية سهلة العناية بألوان وردية وبيضاء.", "Effortless annual producing airy pink and white blooms.",
     "Éviter l'excès d'engrais azoté pour favoriser les fleurs.", ["APHIDS","POWDERY_MILDEW"]),
    ("Tropaeolum majus", "Capucine", "أبو خنجر (الكابوسين)", "Nasturtium", "FLOWER", "LOW", "MEDIUM", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,3–1 m", 2, 34,
     ["TTA","RSK","CS","FM","SM"], ["SANDY","LOAMY"], ["ORNAMENTAL","POLLINATORS","EDIBLE"],
     "Plante compagne du potager attirant les pucerons loin des légumes.", "نبتة صديقة للخضر تساعد على حماية الحديقة من الحشرات.", "Trailing edible companion flower ideal for borders and veggie beds.",
     "Fleurs et feuilles comestibles (goût poivré) ; sol pauvre.", ["APHIDS","BLACK_SPOT"]),
    ("Viola × wittrockiana", "Pensée de jardin", "البنفسج (الثالوث)", "Garden pansy", "FLOWER", "MEDIUM", "LOW", "LOW", "MEDIUM", "PARTIAL_SHADE", False, True, False, False, "0,15–0,25 m", -8, 24,
     ["TTA","FM","RSK","CS","BMK","ORI","MS"], ["LOAMY","HUMUS","POTTING"], ["ORNAMENTAL"],
     "Fleur de saison fraîche (automne à printemps) très colorée pour bordures et pots.", "زهرة شتوية وربيعية غنية بالألوان للأحواض والأصص.", "Cool-season bedding flower ideal for autumn through spring in Morocco.",
     "Arroser régulièrement sans mouiller les fleurs ; sensible aux fortes chaleurs.", ["POWDERY_MILDEW","SLUGS_SNAILS"]),
    ("Catharanthus roseus", "Pervenche de Madagascar", "الونكا (المدغشقرية)", "Madagascar periwinkle", "FLOWER", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, True, False, "0,3–0,6 m", 8, 45,
     ["MS","SM","CS","RSK","TTA","DT","GON","LSH","DOD"], ["SANDY","LOAMY"], ["ORNAMENTAL","WATER_SAVING"],
     "Floraison continue tout l'été même sous forte chaleur ; toxique en cas d'ingestion.", "تزهر طوال الصيف حتى في الحرارة المرتفعة؛ سامة عند البلع.", "Heat-proof summer flower blooming nonstop in sunny beds (toxic if eaten).",
     "Arrosage modéré au pied ; excellent drainage impératif.", ["ROOT_ROT"]),
    ("Portulaca grandiflora", "Pourpier à grandes fleurs", "الرجلة المزهرة", "Moss rose", "FLOWER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,1–0,2 m", 2, 46,
     ["MS","SM","CS","RSK","TTA","DT","GON","LSH","DOD"], ["SANDY","ROCKY","POTTING"], ["ORNAMENTAL","WATER_SAVING","COASTAL"],
     "Couvre-sol fleuri succulent ultra-sobre en eau pour plein soleil brûlant.", "نبتة عصارية مزهرة شديدة التحمل للشمس والجفاف.", "Succulent flowering groundcover thriving in blistering sun.",
     "Laisser sécher complètement entre deux arrosages.", ["MEALYBUGS"]),
    ("Aptenia cordifolia", "Apténia (Glaciale à feuilles en cœur)", "الأبتينيا", "Baby sun rose", "GROUNDCOVER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,1–0,2 m", -2, 44,
     ["TTA","RSK","CS","SM","MS","ORI","GON","LSH"], ["SANDY","ROCKY","SALINE"], ["WATER_SAVING","COASTAL","ORNAMENTAL"],
     "Couvre-sol persistant vert vif à petites fleurs magenta, excellente alternative au gazon.", "نبات مغطٍ للتربة شديد المقاومة للجفاف وبديل اقتصادي للعشب.", "Lush succulent groundcover ideal for dry lawns and coastal slopes.",
     "Supporte très bien les embruns et la sécheresse estivale.", ["MEALYBUGS"]),

    # --- GROUNDCOVERS & LAWNS ---
    ("Phyla nodiflora", "Lippia (Verveine nodiflore)", "الليبيا الزاحفة", "Frogfruit groundcover", "GROUNDCOVER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,05–0,1 m", -5, 44,
     ["TTA","ORI","RSK","CS","MS","SM","DT","BMK"], ["SANDY","LOAMY","CALCAREOUS","SALINE"], ["WATER_SAVING","POLLINATORS","COASTAL"],
     "Alternative écologique au gazon classique : supporte le piétinement et réduit fortement l'eau.", "بديل بيئي ممتاز للعشب التقليدي يوفر الكثير من مياه السقي.", "Eco-friendly lawn alternative tolerating heat, salt, and foot traffic.",
     "Tonte rare ou absente ; petites fleurs mellifères appréciées des abeilles.", ["SLUGS_SNAILS"]),
    ("Dichondra repens", "Dichondra rampant", "ديكوندرا", "Kidney weed lawn", "GROUNDCOVER", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "PARTIAL_SHADE", False, True, False, False, "0,05 m", -2, 36,
     ["TTA","RSK","CS","FM","SM"], ["LOAMY","HUMUS"], ["ORNAMENTAL","SHADE"],
     "Couvre-sol velouté sans tonte idéal en zones ombragées et patios.", "غطاء أرضي ناعم بدون قص مثالي للظل الجزئي والفناءات.", "Velvety no-mow groundcover suited to shaded patios and pathways.",
     "Arrosage régulier en été ; peu adapté au piétinement intensif.", ["POWDERY_MILDEW","ROOT_ROT"]),
    ("Thymus serpyllum", "Thym serpolet", "الزعتر البري الزاحف", "Creeping thyme", "GROUNDCOVER", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,05–0,1 m", -15, 40,
     ["FM","BMK","TTA","ORI","RSK","MS"], ["ROCKY","SANDY","CALCAREOUS"], ["WATER_SAVING","POLLINATORS","AROMATIC"],
     "Tapis aromatique persistant entre dalles et rocailles ensoleillées.", "غطاء أرضي عطري رائع بين بلاطات الممرات والحدائق الصخرية.", "Fragrant drought-tolerant creeping herb for stepping-stone paths.",
     "Sol obligatoirement drainant ; très faible arrosage.", ["ROOT_ROT"]),
    ("Festuca arundinacea", "Fétuque élevée (Gazon méditerranéen)", "الفستوكة العالية (عشب)", "Tall fescue lawn", "GROUNDCOVER", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "FULL_SUN", False, True, False, False, "0,06–0,12 m (tondu)", -15, 38,
     ["TTA","FM","RSK","CS","BMK","ORI"], ["LOAMY","CLAY","SANDY"], ["ORNAMENTAL"],
     "Graminée à gazon robuste mais au pollen potentiellement allergisant en floraison si non tondue.", "عشب حدائق متين، قد يسبب لقاحه حساسية إن تُرك يزهر بدون قص.", "Durable lawn grass; keep mowed to limit allergenic pollen.",
     "Tonte haute (6–7 cm) en été pour limiter l'évaporation ; arrosage matinal.", ["RUST","POWDERY_MILDEW"]),

    # --- SUCCULENTS & CACTI ---
    ("Portulacaria afra", "Arbre de jade miniature (Éléphant bush)", "شجرة الفيل العصارية", "Elephant bush", "SUCCULENT", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", True, True, False, False, "0,5–2 m", 0, 44,
     ["TTA","RSK","CS","MS","SM","DT","GON","LSH","DOD"], ["SANDY","ROCKY","POTTING"], ["ORNAMENTAL","WATER_SAVING","COASTAL"],
     "Succulente non toxique et ultra-sobre pouvant être taillée en haie basse ou bonsaï.", "عصارية غير سامة ومقاومة جداً للجفاف ومناسبة للحدائق والأصص.", "Pet-safe drought-tolerant succulent ideal for pots and dry beds.",
     "Arroser rarement en hiver ; excellent drainage obligatoire.", ["MEALYBUGS","ROOT_ROT"]),
    ("Yucca elephantipes", "Yucca pied d'éléphant", "اليوكا", "Spineless yucca", "SUCCULENT", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", True, True, True, False, "2–5 m", -2, 44,
     ["TTA","RSK","CS","MS","SM","ORI","DT","GON","LSH"], ["SANDY","ROCKY","LOAMY","POTTING"], ["ORNAMENTAL","WATER_SAVING","COASTAL"],
     "Silhouettes graphiques persistantes résistantes à la sécheresse et aux embruns.", "نبتة هندسية دائمة الخضرة مقاومة للجفاف والملوحة.", "Architectural evergreen yucca thriving in dry coastal or inland sites.",
     "Sol drainant, arrosage modéré l'été ; attention aux pointes de feuilles.", ["SCALE_INSECTS","MEALYBUGS"]),
    ("Carpobrotus edulis", "Griffe de sorcière", "أصابع الساحرة", "Ice plant", "SUCCULENT", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,15–0,3 m", -2, 44,
     ["TTA","RSK","CS","SM","GON","LSH"], ["SANDY","ROCKY","SALINE"], ["WATER_SAVING","COASTAL","ORNAMENTAL"],
     "Succulente rampante couvrant talus secs et sables côtiers. À contenir car très vigoureuse.", "عصارية زاحفة تتحمل رذاذ البحر والجفاف على السواحل.", "Salt-proof coastal trailing succulent (control spread near wild zones).",
     "Ne pas arroser en hiver ; surveiller l'expansion en zone naturelle.", ["MEALYBUGS"]),
    ("Kalanchoe blossfeldiana", "Kalanchoé fleuri", "كالانشو", "Flaming Katy", "SUCCULENT", "LOW", "HIGH", "LOW", "LOW", "BRIGHT_INDIRECT", True, True, True, False, "0,2–0,4 m", 5, 36,
     ["TTA","RSK","CS","SM","MS"], ["POTTING","SANDY"], ["ORNAMENTAL","WATER_SAVING"],
     "Petite succulente d'intérieur et balcon aux bouquets rouges, roses ou jaunes.", "عصارية مزهرة سهلة العناية للداخل والشرفات.", "Easy blooming succulent for bright interiors and terraces.",
     "Toxique pour animaux domestiques en cas d'ingestion.", ["POWDERY_MILDEW","MEALYBUGS"]),
    ("Sedum mexicanum", "Sédum doré (Orpin)", "السيدوم الذهبي", "Mexican stonecrop", "SUCCULENT", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "0,1–0,2 m", -4, 42,
     ["TTA","ORI","FM","RSK","CS","MS","SM","DT"], ["SANDY","ROCKY","POTTING"], ["ORNAMENTAL","WATER_SAVING"],
     "Couvre-sol succulente lumineux vert-doré idéal en rocailles et toitures végétalisées.", "نبتة عصارية مغطية للتربة بلون ذهبي مشرق.", "Golden drought-tolerant stonecrop for dry borders and pots.",
     "Très peu d'eau ; parfait en plein soleil.", ["ROOT_ROT"]),
    ("Dasylirion wheeleri", "Dasylirion bleu", "داسيليريون أزرق", "Desert spoon", "SUCCULENT", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "1–1,8 m", -10, 46,
     ["MS","DT","SM","ORI","CS","GON","LSH"], ["ROCKY","SANDY","CALCAREOUS"], ["ORNAMENTAL","WATER_SAVING"],
     "Succulente architecturale bleu-argenté idéale pour jardins secs contemporains.", "نبتة صحراوية فضية زرقاء مثالية للحدائق العصرية الجافة.", "Sculptural blue-gray desert plant for xeriscaped gardens.",
     "Sol minéral hyper drainant ; attention aux marges dentées.", ["ROOT_ROT"]),
    ("Haworthiopsis attenuata", "Haworthia zébrée", "هاوورثيا مخططة", "Zebra haworthia", "SUCCULENT", "LOW", "HIGH", "LOW", "LOW", "BRIGHT_INDIRECT", True, False, False, False, "0,1–0,2 m", 8, 34,
     ["TTA","RSK","CS","FM","MS","SM","ORI","DT"], ["POTTING","SANDY"], ["ORNAMENTAL","WATER_SAVING"],
     "Petite succulente graphique non toxique parfaite pour rebords de fenêtre intérieurs.", "عصارية صغيرة آمنة ومناسبة للزراعة داخل المنزل.", "Pet-safe compact striped succulent ideal for bright windowsills.",
     "Arroser très légèrement quand le terreau est complètement sec.", ["MEALYBUGS","ROOT_ROT"]),

    # --- AROMATICS ---
    ("Origanum vulgare", "Origan (Zaâtar)", "الزعتر البري (أوريغانو)", "Oregano", "AROMATIC", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,3–0,6 m", -15, 40,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["CALCAREOUS","ROCKY","LOAMY","SANDY"], ["AROMATIC","EDIBLE","POLLINATORS","WATER_SAVING"],
     "Aromatique méditerranéenne vivace très mellifère et économe en eau.", "نبتة عطرية متوسطية معمرة قليلة الاستهلاك للماء وجاذبة للنحل.", "Hardy Mediterranean culinary herb that attracts pollinators.",
     "Récolter avant floraison complète pour un arôme intense.", ["APHIDS","RUST"]),
    ("Thymbra capitata", "Thym en tête", "زعتر الرؤوس", "Conehead thyme", "AROMATIC", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, True, "0,2–0,5 m", -6, 42,
     ["TTA","ORI","FM","MS","SM","RSK"], ["CALCAREOUS","ROCKY","SANDY"], ["AROMATIC","POLLINATORS","WATER_SAVING","TRADITIONAL"],
     "Thym sauvage méditerranéen au parfum prononcé et fleurs mauves estivales.", "زعتر بري متوسطي قوي الرائحة يزهر باللون البنفسجي.", "Wild Mediterranean thyme with purple summer flowers.",
     "Sol drainant caillouteux ; aucun engrais riche nécessaire.", ["ROOT_ROT"]),
    ("Melissa officinalis", "Mélisse citronnelle", "المليسة (الترنجان)", "Lemon balm", "AROMATIC", "MEDIUM", "LOW", "LOW", "MEDIUM", "PARTIAL_SHADE", False, True, False, False, "0,4–0,7 m", -15, 34,
     ["TTA","FM","RSK","BMK","CS"], ["LOAMY","HUMUS"], ["AROMATIC","EDIBLE","POLLINATORS"],
     "Vivace aromatique au parfum doux de citron appréciée en infusion.", "نبتة عطرية برائحة الليمون المنعشة محبوبة للشاي العشبي.", "Citrus-scented perennial herb thriving in partial shade.",
     "Rabattre après floraison pour garder un feuillage frais et tendre.", ["POWDERY_MILDEW"]),
    ("Origanum majorana", "Marjolaine (Mardedouch)", "مرددوش (البردقوش)", "Sweet marjoram", "AROMATIC", "LOW", "MEDIUM", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,3–0,5 m", -3, 38,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["LOAMY","SANDY","CALCAREOUS"], ["AROMATIC","EDIBLE","POLLINATORS","TRADITIONAL"],
     "Herbe traditionnelle très présente dans les jardins et terrasses marocains.", "نبتة عطرية تقليدية أساسية في الحدائق والشرفات المغربية.", "Traditional sweet culinary herb widely grown in Moroccan gardens.",
     "Arrosage modéré, pincer les extrémités pour densifier.", ["APHIDS"]),
    ("Allium schoenoprasum", "Ciboulette", "الثوم المعمر", "Chives", "AROMATIC", "MEDIUM", "LOW", "LOW", "MEDIUM", "FULL_SUN", False, True, True, False, "0,2–0,4 m", -20, 34,
     ["TTA","FM","RSK","CS","BMK","ORI"], ["LOAMY","HUMUS","POTTING"], ["AROMATIC","EDIBLE","POLLINATORS"],
     "Aromatique facile en pot ou bordure ; attention : toxique pour chiens et chats.", "نبتة عطرية سهلة في الأصص؛ سامة للقطط والكلاب عند البلع.", "Easy kitchen herb with purple blooms (toxic to cats and dogs).",
     "Couper aux ciseaux selon besoin ; arroser régulièrement.", ["RUST","THRIPS"]),
    ("Anethum graveolens", "Aneth", "الشبت", "Dill", "AROMATIC", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "0,5–1 m", 0, 36,
     ["TTA","FM","RSK","CS","BMK","MS","SM"], ["LOAMY","SANDY"], ["AROMATIC","EDIBLE","POLLINATORS"],
     "Plante aromatique annuelle attirant les insectes auxiliaires (coccinelles).", "نبتة عطرية حولية تجذب الحشرات النافعة للحديقة.", "Annual culinary herb supporting beneficial garden insects.",
     "Semis direct en plein soleil ; sol léger et drainant.", ["APHIDS","POWDERY_MILDEW"]),
    ("Foeniculum vulgare", "Fenouil aromatique (Besbas)", "البسباس (الشمر)", "Fennel", "AROMATIC", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "1–1,8 m", -10, 42,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["LOAMY","CALCAREOUS","ROCKY"], ["AROMATIC","EDIBLE","POLLINATORS","WATER_SAVING"],
     "Vivace vigoureuse au feuillage plumeux et fleurs jaunes très visitées par les auxiliaires.", "نبتة عطرية قوية تجذب الملقحات وتتحمل الجفاف.", "Feathery perennial herb thriving across Morocco's sunny climates.",
     "Éviter la proximité immédiate de la coriandre ; peu exigeante en eau.", ["APHIDS"]),
    ("Satureja montana", "Sarriette des montagnes", "الزعتر الجبلي (السارييت)", "Winter savory", "AROMATIC", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,2–0,4 m", -15, 38,
     ["FM","BMK","TTA","ORI"], ["ROCKY","CALCAREOUS","SANDY"], ["AROMATIC","EDIBLE","WATER_SAVING","POLLINATORS"],
     "Sous-arbrisseau aromatique résistant au gel et à la sécheresse des hauteurs.", "شجيرة عطرية مقاومة للبرد والجفاف في المرتفعات.", "Hardy perennial culinary herb suited to cooler foothill gardens.",
     "Sol calcaire et caillouteux idéal ; taille légère au printemps.", ["ROOT_ROT"]),

    # --- VEGETABLES ---
    ("Cucurbita pepo", "Courgette", "القرع الأخضر (الكوسة)", "Zucchini", "VEGETABLE", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, False, False, "0,6–1 m", 10, 38,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["LOAMY","HUMUS"], ["EDIBLE"],
     "Légume productif du potager marocain à arroser au pied pour limiter l'oïdium.", "خضار صيفي غزير الإنتاج يُسقى عند القاعدة لتفادي البياض الدقيقي.", "Productive warm-season squash; water at the base to prevent mildew.",
     "Paillage épais et goutte-à-goutte recommandés.", ["POWDERY_MILDEW","APHIDS","DOWNY_MILDEW"]),
    ("Solanum melongena", "Aubergine", "الباذنجان", "Eggplant", "VEGETABLE", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "0,6–1 m", 12, 40,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM","DT"], ["LOAMY","HUMUS"], ["EDIBLE"],
     "Légume-fruit amateur de chaleur estivale et sol riche bien réchauffé.", "خضار محب للحرارة والتربة الغنية جيدة الصرف.", "Heat-loving vegetable suited to sunny Moroccan kitchen gardens.",
     "Tuteurer et arroser régulièrement en période de fructification.", ["WHITEFLIES","SPIDER_MITES","EARLY_BLIGHT"]),
    ("Cucumis sativus", "Concombre", "الخيار", "Cucumber", "VEGETABLE", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, False, False, "1–2 m (palissé)", 12, 36,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["LOAMY","HUMUS"], ["EDIBLE"],
     "Grimpante potagère idéale sur treillis pour économiser l'espace et aérer le feuillage.", "نبات خضار متسلق يفضل التربة الرطبة والتهوية الجيدة.", "Trellised vegetable saving space and improving airflow.",
     "Arrosage régulier au goutte-à-goutte sans mouiller les feuilles.", ["DOWNY_MILDEW","POWDERY_MILDEW","SPIDER_MITES"]),
    ("Daucus carota", "Carotte (Khizou)", "الجزر", "Carrot", "VEGETABLE", "MEDIUM", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "0,3 m", 4, 32,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["SANDY","LOAMY"], ["EDIBLE"],
     "Légume-racine préférant un sol sableux ou limoneux fin sans cailloux.", "خضار جذري يفضل التربة الرملية الخفيفة والخالية من الحجارة.", "Root vegetable needing loose stone-free sandy or loamy soil.",
     "Maintenir le sol légèrement frais durant la germination.", ["APHIDS","SLUGS_SNAILS"]),
    ("Allium cepa", "Oignon (Besla)", "البصل", "Onion", "VEGETABLE", "LOW", "MEDIUM", "LOW", "LOW", "FULL_SUN", False, True, True, False, "0,4 m", -2, 38,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM","DT"], ["LOAMY","SANDY"], ["EDIBLE"],
     "Culture de base facile ; éviter tout excès d'eau en fin de cycle pour une bonne conservation.", "زراعة أساسية سهلة تتحمل الجفاف النسبي؛ سام للحيوانات الأليفة.", "Essential kitchen crop (avoid overwatering near harvest; toxic to pets).",
     "Stopper l'arrosage dès que les fanes jaunissent.", ["DOWNY_MILDEW","THRIPS"]),
    ("Vicia faba", "Fève (Foul)", "الفول", "Fava bean", "VEGETABLE", "LOW", "MEDIUM", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "0,6–1 m", -4, 28,
     ["TTA","ORI","FM","RSK","BMK","CS","MS"], ["LOAMY","CLAY","CALCAREOUS"], ["EDIBLE","POLLINATORS"],
     "Légumineuse d'automne/hiver enrichissant naturellement le sol en azote.", "بقوليات شتوية تغني التربة بالآزوت بشكل طبيعي.", "Cool-season legume naturally enriching garden soil with nitrogen.",
     "Pincer le sommet pour limiter les pucerons noirs au printemps.", ["APHIDS","RUST"]),
    ("Lactuca sativa", "Laitue", "الخس", "Lettuce", "VEGETABLE", "HIGH", "LOW", "LOW", "HIGH", "PARTIAL_SHADE", False, True, False, False, "0,2–0,3 m", 0, 26,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["LOAMY","HUMUS","POTTING"], ["EDIBLE"],
     "Légume-feuille rapide de saison fraîche (automne à printemps au Maroc).", "خضار ورقي سريع النمو يلائم المواسم المعتدلة والباردة.", "Quick cool-season salad crop ideal for autumn through spring.",
     "Protéger du plein soleil chaud pour éviter la montée en graine.", ["SLUGS_SNAILS","APHIDS","DOWNY_MILDEW"]),
    ("Spinacia oleracea", "Épinard", "السبانخ", "Spinach", "VEGETABLE", "MEDIUM", "LOW", "MEDIUM", "HIGH", "PARTIAL_SHADE", False, True, False, False, "0,25 m", -4, 24,
     ["TTA","ORI","FM","RSK","BMK","CS","MS"], ["LOAMY","HUMUS","CLAY"], ["EDIBLE"],
     "Culture d'automne-hiver très riche en feuilles tendres.", "خضار شتوي غني ينمو جيداً في الجو المعتدل.", "Cool-season leafy crop thriving from autumn to early spring.",
     "Arroser régulièrement sans détremper.", ["DOWNY_MILDEW","SLUGS_SNAILS"]),
    ("Beta vulgaris", "Betterave", "الشمندر (الباربا)", "Beetroot", "VEGETABLE", "MEDIUM", "MEDIUM", "HIGH", "MEDIUM", "FULL_SUN", False, True, False, False, "0,3 m", -2, 34,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["LOAMY","SANDY"], ["EDIBLE"],
     "Légume-racine tolérant mieux une eau légèrement minéralisée que la plupart des légumes.", "خضار جذري يتحمل ملوحة المياه الخفيفة أكثر من غيره.", "Versatile root crop tolerant of moderately mineralized water.",
     "Récolter jeune pour des racines tendres.", ["LEAF_SPOT","APHIDS"]),
    ("Raphanus sativus", "Radis", "الفجل", "Radish", "VEGETABLE", "MEDIUM", "LOW", "LOW", "MEDIUM", "FULL_SUN", False, True, False, False, "0,15 m", 0, 28,
     ["TTA","ORI","FM","RSK","BMK","CS","MS","SM"], ["SANDY","LOAMY","POTTING"], ["EDIBLE"],
     "Récolte très rapide (3 à 4 semaines) idéale pour initier les jardins familiaux et bacs.", "سريع النضج ومثالي للأصص والحدائق العائلية.", "Fast-maturing beginner crop ideal for containers and raised beds.",
     "Arrosage régulier pour éviter les racines piquantes ou creuses.", ["SLUGS_SNAILS"]),

    # --- INDOOR ---
    ("Ficus elastica", "Caoutchouc (Ficus elastica)", "فيكس مطاطي", "Rubber plant", "INDOOR", "LOW", "MEDIUM", "LOW", "MEDIUM", "BRIGHT_INDIRECT", True, False, True, False, "1–3 m (en pot)", 10, 32,
     ["TTA","RSK","CS","FM","MS","SM","ORI","DT"], ["POTTING"], ["ORNAMENTAL"],
     "Plante d'intérieur graphique. Attention : latex blanc irritant et toxique si ingéré.", "نبات داخلي أنيق؛ عصارته البيضاء مهيجة وسامة عند البلع.", "Popular indoor foliage tree. Warning: irritating milky sap.",
     "Dépoussiérer les feuilles ; arroser quand le haut du terreau est sec.", ["SCALE_INSECTS","MEALYBUGS"]),
    ("Ficus lyrata", "Ficus lyre", "فيكس القيثارة", "Fiddle-leaf fig", "INDOOR", "MEDIUM", "LOW", "LOW", "MEDIUM", "BRIGHT_INDIRECT", True, False, True, False, "1,5–3 m", 12, 30,
     ["TTA","RSK","CS","FM","MS","SM","ORI"], ["POTTING"], ["ORNAMENTAL"],
     "Grande plante d'intérieur tendance demandant une lumière indirecte constante.", "نبات داخلي أنيق يحتاج إضاءة غير مباشرة ثابتة.", "Statement indoor plant preferring bright indirect light and routine.",
     "Éviter les courants d'air ; latex irritant pour peau sensible.", ["SPIDER_MITES","ROOT_ROT"]),
    ("Dieffenbachia seguine", "Dieffenbachia", "ديفنباخيا", "Dumb cane", "INDOOR", "MEDIUM", "LOW", "LOW", "HIGH", "BRIGHT_INDIRECT", True, False, True, False, "0,6–1,5 m", 14, 30,
     ["TTA","RSK","CS","FM","MS","SM","ORI"], ["POTTING"], ["ORNAMENTAL"],
     "Plante d'intérieur panachée. ATTENTION : sève très irritante et toxique (enfants/animaux).", "نبات داخلي مرقط؛ تنبيه: عصارته سامة ومهيجة للأطفال والحيوانات.", "Striking indoor plant. WARNING: highly irritating/toxic sap.",
     "Porter des gants lors du rempotage ; placer hors de portée.", ["MEALYBUGS","SPIDER_MITES"]),
    ("Anthurium andraeanum", "Anthurium (Flamant rose)", "الأنثوريوم", "Flamingo flower", "INDOOR", "MEDIUM", "LOW", "LOW", "HIGH", "BRIGHT_INDIRECT", True, False, True, False, "0,4–0,7 m", 15, 30,
     ["TTA","RSK","CS","FM","MS","SM"], ["POTTING"], ["ORNAMENTAL"],
     "Plante d'intérieur fleurie longue durée en bractées rouges, blanches ou roses.", "نبات داخلي مزهر بألوان حمراء وبيضاء تدوم طويلاً.", "Long-blooming indoor plant preferring warmth and humidity.",
     "Eau peu calcaire recommandée ; sève irritante.", ["ROOT_ROT","APHIDS"]),
    ("Peperomia obtusifolia", "Pépéromia", "بيبيروميا", "Baby rubberplant", "INDOOR", "LOW", "HIGH", "LOW", "MEDIUM", "BRIGHT_INDIRECT", True, False, False, False, "0,2–0,35 m", 12, 30,
     ["TTA","RSK","CS","FM","MS","SM","ORI","DT"], ["POTTING"], ["ORNAMENTAL","WATER_SAVING"],
     "Plante d'intérieur compacte, facile et sans danger pour enfants et animaux.", "نبات داخلي صغير وسهل وآمن للأطفال والحيوانات الأليفة.", "Compact, pet-safe, low-maintenance indoor foliage plant.",
     "Laisser sécher le terreau entre deux arrosages.", ["MEALYBUGS","ROOT_ROT"]),
    ("Pilea peperomioides", "Plante à monnaie chinoise", "نبتة النقود الصينية", "Chinese money plant", "INDOOR", "LOW", "MEDIUM", "LOW", "MEDIUM", "BRIGHT_INDIRECT", True, False, False, False, "0,2–0,4 m", 10, 28,
     ["TTA","RSK","CS","FM","MS","SM"], ["POTTING"], ["ORNAMENTAL"],
     "Plante d'intérieur moderne à feuilles rondes, non toxique pour les animaux.", "نبات داخلي عصري بأوراق دائرية وآمن للحيوانات.", "Modern pet-safe indoor plant with circular leaves.",
     "Tourner régulièrement le pot pour une croissance symétrique.", ["APHIDS","ROOT_ROT"]),
    ("Chamaedorea elegans", "Palmier nain d'intérieur", "نخيل الصالون", "Parlor palm", "INDOOR", "MEDIUM", "LOW", "LOW", "MEDIUM", "SHADE", True, False, False, False, "0,5–1,5 m", 12, 28,
     ["TTA","RSK","CS","FM","MS","SM","ORI"], ["POTTING"], ["ORNAMENTAL","SHADE"],
     "Palmier d'intérieur très tolérant à la mi-ombre et sans danger pour les animaux.", "نخيل داخلي يتحمل الإضاءة المنخفضة وآمن للحيوانات.", "Shade-tolerant, pet-safe classic parlor palm.",
     "Arroser modérément ; brumiser en air très sec.", ["SPIDER_MITES","SCALE_INSECTS"]),
    ("Calathea orbifolia", "Calathéa orbifolia", "كالاتيا", "Prayer plant", "INDOOR", "HIGH", "LOW", "LOW", "HIGH", "BRIGHT_INDIRECT", True, False, False, False, "0,4–0,8 m", 16, 28,
     ["TTA","RSK","CS","FM"], ["POTTING"], ["ORNAMENTAL"],
     "Plante non toxique au feuillage rayé spectaculaire appréciant une humidité régulière.", "نبات داخلي آمن ذو أوراق مخططة يحب الرطوبة المنتظمة.", "Pet-safe tropical foliage plant thriving on steady humidity.",
     "Éviter l'eau calcaire et le soleil direct.", ["SPIDER_MITES"]),
    ("Dracaena marginata", "Dragonnier de Madagascar", "دراسينيا", "Madagascar dragon tree", "INDOOR", "LOW", "HIGH", "LOW", "MEDIUM", "BRIGHT_INDIRECT", True, False, True, False, "1–2,5 m", 12, 32,
     ["TTA","RSK","CS","FM","MS","SM","ORI","DT"], ["POTTING"], ["ORNAMENTAL","WATER_SAVING"],
     "Plante d'intérieur robuste et graphique ; toxique pour chiens et chats.", "نبات داخلي متين قليل الحاجة للماء؛ سام للحيوانات الأليفة.", "Tough architectural indoor tree (toxic to dogs and cats).",
     "Très économe en eau ; idéal pour bureaux et salons.", ["MEALYBUGS","SPIDER_MITES"]),

    # --- AQUATIC ---
    ("Nymphaea alba", "Nénuphar blanc", "زنبق الماء الأبيض", "White water lily", "AQUATIC", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, False, False, "0,15 m (flottant)", -10, 38,
     ["TTA","FM","RSK","BMK","CS","MS"], ["CLAY","HUMUS"], ["ORNAMENTAL","POLLINATORS"],
     "Plante aquatique emblématique des bassins calmes, apporte ombre à l'eau et limite les algues.", "نبات مائي مثالي للأحواض والبرك الهادئة ويحد من الطحالب.", "Iconic floating pond plant that shades water and reduces algae.",
     "Installer en panier immergé (40–80 cm de profondeur) sans jet d'eau direct.", ["APHIDS"]),
    ("Cyperus papyrus", "Papyrus d'Égypte", "نبات البردي", "Egyptian papyrus", "AQUATIC", "HIGH", "LOW", "MEDIUM", "HIGH", "FULL_SUN", False, True, False, False, "1,5–2,5 m", 2, 42,
     ["TTA","RSK","CS","MS","SM","FM","BMK"], ["CLAY","HUMUS","LOAMY"], ["ORNAMENTAL","SHADE"],
     "Plante semi-aquatique spectaculaire pour berges de bassins et patios à fontaine.", "نبات مائي أنيق لحواف البرك ونوافير الحدائق المغربية.", "Dramatic waterside plant for ponds and courtyard fountains.",
     "Maintenir le pied constamment humide ou immergé de quelques cm.", ["SPIDER_MITES","SCALE_INSECTS"]),
    ("Iris pseudacorus", "Iris des marais", "سوسن المستنقعات", "Yellow flag iris", "AQUATIC", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, True, False, "0,8–1,2 m", -15, 38,
     ["TTA","FM","RSK","BMK","ORI"], ["CLAY","HUMUS"], ["ORNAMENTAL","POLLINATORS"],
     "Iris aquatique jaune vif très utile pour la phytoépuration des bassins ornementaux.", "سوسن مائي أصفر مثالي لتنقية مياه الأحواض الزخرفية.", "Bright yellow pond-margin iris supporting natural water filtration.",
     "Porter des gants lors de la division (sève légèrement irritante).", ["SLUGS_SNAILS"]),
    ("Mentha aquatica", "Menthe aquatique", "النعناع المائي", "Water mint", "AQUATIC", "HIGH", "LOW", "LOW", "HIGH", "PARTIAL_SHADE", False, True, False, False, "0,3–0,6 m", -15, 35,
     ["TTA","FM","RSK","BMK"], ["CLAY","HUMUS"], ["AROMATIC","POLLINATORS"],
     "Menthe parfumée de bordure humide ou bassin, très appréciée des pollinisateurs.", "نعناع عطري لحواف البرك والمناطق الرطبة.", "Fragrant pond-edge herb highly attractive to pollinators.",
     "Contenir en panier pour éviter qu'elle n'envahisse le bassin.", ["RUST"]),
    ("Typha latifolia", "Massette (Roseau des étangs)", "البوط (القصب المائي)", "Broadleaf cattail", "AQUATIC", "HIGH", "LOW", "MEDIUM", "HIGH", "FULL_SUN", False, True, False, False, "1,5–2,5 m", -20, 40,
     ["TTA","FM","RSK","BMK","ORI","CS"], ["CLAY","HUMUS"], ["WATER_SAVING","ORNAMENTAL"],
     "Plante filtrante naturelle des zones humides et lagunages écologiques.", "نبات مائي منقٍ للمياه مناسب للبرك البيئية.", "Natural wetland filter plant for ecological ponds.",
     "Installer dans un bac immergé pour limiter son expansion.", ["APHIDS"]),
    ("Canna glauca", "Canna aquatique jaune", "كانا مائية صفراء", "Water canna", "AQUATIC", "HIGH", "LOW", "LOW", "HIGH", "FULL_SUN", False, True, False, False, "1–1,6 m", 0, 42,
     ["TTA","RSK","CS","MS","SM","BMK"], ["CLAY","HUMUS","LOAMY"], ["ORNAMENTAL","POLLINATORS"],
     "Plante de berge lumineuse à fleurs jaunes idéales pour bassins modernes.", "نبتة حواف مائية بأزهار صفراء مشرقة للأحواض العصرية.", "Luminous yellow waterside plant for modern garden ponds.",
     "Tolère quelques centimètres d'eau stagnante au-dessus du collet.", ["SLUGS_SNAILS"]),

    # --- MORE ENDEMIC / EXTRA MEDITERRANEAN ---
    ("Rosmarinus prostratus", "Romarin rampant", "إكليل الجبل الزاحف", "Trailing rosemary", "ENDEMIC", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,3–0,5 m", -6, 44,
     ["TTA","ORI","FM","RSK","CS","MS","SM","DT","BMK"], ["ROCKY","SANDY","CALCAREOUS","SALINE"], ["AROMATIC","WATER_SAVING","COASTAL","POLLINATORS"],
     "Version retombante ultra-sobre du romarin pour murets, talus et pots suspendus.", "نوع زاحف من إكليل الجبل قليل الماء ومثالي للمنحدرات والجدران.", "Cascading drought-proof rosemary for retaining walls and slopes.",
     "Aucun arrosage excessif ; plein soleil indispensable.", ["POWDERY_MILDEW"]),
    ("Tamarix gallica", "Tamaris de France", "الطرفاء المتوسطية", "French tamarisk", "SHRUB", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "3–6 m", -10, 44,
     ["TTA","ORI","RSK","CS","MS","SM","GON","LSH"], ["SANDY","SALINE","CLAY"], ["COASTAL","WATER_SAVING","ORNAMENTAL"],
     "Floraison plumeuse rose délicate en climat littoral venté et salin.", "شجيرة ساحلية مقاومة للملوحة والرياح بأزهار وردية ناعمة.", "Plumed pink coastal shrub thriving in windy saline soils.",
     "Taille légère après floraison pour garder un port dense.", ["SCALE_INSECTS"]),
    ("Myrtus communis", "Myrte commun (Rihane)", "الآس (الريحان)", "Common myrtle", "ENDEMIC", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, True, "1,5–3 m", -7, 42,
     ["TTA","FM","RSK","BMK","ORI","CS"], ["LOAMY","CALCAREOUS","ROCKY"], ["ORNAMENTAL","AROMATIC","TRADITIONAL","WATER_SAVING","POLLINATORS"],
     "Arbuste méditerranéen sacré très parfumé aux fleurs blanches et baies bleu-noir.", "شجيرة الريحان المتوسطية العطرية المألوفة في الحدائق المغربية.", "Fragrant native Mediterranean evergreen ideal for clipped hedges.",
     "Tolère très bien la taille géométrique ou libre.", ["SCALE_INSECTS","SOOTY_MOLD"]),
    ("Thymus satureioides", "Thym du Maroc (Zaitra)", "الزعيترة", "Moroccan thyme", "ENDEMIC", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, True, "0,2–0,4 m", -6, 42,
     ["MS","SM","DT","BMK","FM","ORI"], ["ROCKY","CALCAREOUS","SANDY"], ["AROMATIC","WATER_SAVING","TRADITIONAL","POLLINATORS"],
     "Espèce endémique du Maroc très réputée en herboristerie culinaire traditionnelle.", "نبتة الزعيترة المغربية المتوطنة ذات العطر القوي.", "Moroccan endemic thyme prized for aroma and drought resilience.",
     "Sol drainant caillouteux ; arroser très modérément.", ["ROOT_ROT"]),
    ("Euphorbia officinarum", "Euphorbe du Maroc (Daghmous)", "الدغموس", "Moroccan euphorbia", "ENDEMIC", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, True, True, "0,5–1,5 m", 0, 48,
     ["SM","GON","MS","LSH"], ["ROCKY","SANDY","SALINE"], ["WATER_SAVING","TRADITIONAL","ORNAMENTAL"],
     "Succulente endémique emblématique du Souss et du Sud marocain. Attention : latex irritant.", "نبتة الدغموس المغربية الأصيلة؛ تنبيه: عصارتها مهيجة.", "Endemic Moroccan cactus-like euphorbia. Warning: irritating latex.",
     "Plein soleil absolu et arrosage quasi nul ; gants obligatoires.", ["MEALYBUGS"]),
    ("Lavandula multifida", "Lavande découpée", "خزامى متشعبة", "Fernleaf lavender", "ENDEMIC", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "0,5–0,9 m", -2, 44,
     ["MS","SM","CS","RSK","TTA","ORI","GON"], ["ROCKY","SANDY","CALCAREOUS"], ["ORNAMENTAL","AROMATIC","WATER_SAVING","POLLINATORS"],
     "Lavande nord-africaine fleurissant presque toute l'année en climat doux.", "خزامى مغربية تزهر تقريباً طوال السنة في المناخ المعتدل.", "Native Moroccan fernleaf lavender blooming nearly year-round.",
     "Sol ultra drainant, tailler légèrement après chaque vague de fleurs.", ["ROOT_ROT"]),
    ("Perovskia atriplicifolia", "Sauge de Russie", "الميرمية الروسية", "Russian sage", "SHRUB", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "0,8–1,2 m", -20, 42,
     ["FM","BMK","ORI","MS","TTA","RSK"], ["CALCAREOUS","ROCKY","SANDY"], ["ORNAMENTAL","WATER_SAVING","POLLINATORS"],
     "Vivace vaporeuse bleu lavande résistant aussi bien au froid qu'aux étés secs.", "نبتة معمرة زرقاء تقاوم البرد والجفاف الصيفي.", "Airy lavender-blue perennial handling both heat and winter cold.",
     "Rabattre court à la fin de l'hiver.", ["POWDERY_MILDEW"]),
    ("Echinacea purpurea", "Échinacée pourpre", "إكناسيا (القنفذية)", "Purple coneflower", "FLOWER", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, False, "0,6–1 m", -20, 38,
     ["FM","BMK","TTA","RSK","ORI"], ["LOAMY","SANDY","ROCKY"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Vivace robuste à grandes fleurs rose-pourpre très attractive pour les papillons.", "زهرة معمرة متينة بلون وردي بنفسجي تجذب الفراشات.", "Tough coneflower perennial supporting butterflies and bees.",
     "Laisser les tiges sèches en hiver ou tailler court au printemps.", ["POWDERY_MILDEW"]),
    ("Salvia leucantha", "Sauge du Mexique", "ميرمية مكسيكية", "Mexican bush sage", "SHRUB", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "1–1,5 m", -2, 42,
     ["TTA","RSK","CS","MS","SM","ORI","BMK"], ["LOAMY","SANDY","CALCAREOUS"], ["ORNAMENTAL","POLLINATORS","WATER_SAVING"],
     "Arbuste velouté violet-blanc en fleurs tout l'automne et début d'hiver.", "شجيرة مخملية بنفسجية وبيضاء تزهر خريفاً وشتاءً.", "Velvety purple-white sage blooming heavily in autumn.",
     "Rabattre sévèrement en fin d'hiver pour renouveler la touffe.", ["APHIDS"]),
    ("Polygala myrtifolia", "Polygala à feuilles de myrte", "بوليغالا", "September bush", "SHRUB", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "1–2 m", -2, 40,
     ["TTA","RSK","CS","SM","MS","ORI"], ["SANDY","LOAMY","CALCAREOUS","SALINE"], ["ORNAMENTAL","COASTAL","WATER_SAVING","POLLINATORS"],
     "Arbuste violet très florifère apprécié en massifs côtiers et terrasses modernes.", "شجيرة بنفسجية غزيرة الأزهار مناسبة للسواحل والشرفات.", "Evergreen purple-flowering shrub ideal for coastal borders.",
     "Tailler légèrement après les pics de floraison.", ["SCALE_INSECTS"]),
    ("Hesperaloe parviflora", "Yucca rouge", "يوكا حمراء", "Red yucca", "SUCCULENT", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,8–1,2 m", -15, 48,
     ["MS","DT","SM","ORI","GON","LSH","CS","RSK"], ["SANDY","ROCKY","CALCAREOUS"], ["ORNAMENTAL","WATER_SAVING","POLLINATORS"],
     "Succulente sans épines à hampes florales corail ultra-résistante à la chaleur.", "عصارية بدون أشواك بأزهار مرجانية شديدة التحمل للحرارة.", "Spineless desert accent with coral flower spikes.",
     "Parfait pour xeriscaping et terrains très ensoleillés.", ["ROOT_ROT"]),
    ("Lagerstroemia indica", "Lilas des Indes", "ليلك الهند", "Crape myrtle", "TREE", "LOW", "HIGH", "LOW", "LOW", "FULL_SUN", False, True, False, False, "3–7 m", -12, 42,
     ["TTA","ORI","FM","RSK","BMK","CS","MS"], ["LOAMY","CLAY","CALCAREOUS"], ["ORNAMENTAL","SHADE","WATER_SAVING"],
     "Petit arbre d'ornement à floraison estivale rose, violette ou blanche et écorce décorative.", "شجرة زينة صغيرة بأزهار صيفية وردية أو بنفسجية.", "Small ornamental shade tree blooming in vibrant summer hues.",
     "Aérer le centre de la ramure pour prévenir l'oïdium.", ["POWDERY_MILDEW","APHIDS"]),
    ("Ficus microcarpa", "Ficus de Chine (Retusa)", "فيكس ريتوزا", "Curtain fig", "TREE", "MEDIUM", "MEDIUM", "MEDIUM", "MEDIUM", "FULL_SUN", True, True, True, False, "5–12 m", -1, 42,
     ["TTA","RSK","CS","SM","MS"], ["LOAMY","SANDY","POTTING"], ["SHADE","ORNAMENTAL"],
     "Arbre persistant très fréquent dans les boulevards et cours urbaines. Latex irritant.", "شجرة ظل حضرية واسعة الانتشار؛ عصارتها مهيجة.", "Popular evergreen urban shade tree with mildly irritating latex.",
     "Planter loin des canalisations ; surveiller cochenilles et fumagine.", ["SCALE_INSECTS","SOOTY_MOLD"]),
    ("Solenostemon scutellarioides", "Coléus", "كوليوس (القطيفة)", "Coleus", "INDOOR", "MEDIUM", "LOW", "LOW", "MEDIUM", "PARTIAL_SHADE", True, True, True, False, "0,3–0,8 m", 10, 34,
     ["TTA","RSK","CS","SM","FM"], ["POTTING","HUMUS"], ["ORNAMENTAL"],
     "Plante au feuillage spectaculaire pourpre, rose et vert chartreuse pour mi-ombre.", "نبتة أوراق ملونة بنفسجية وخضراء للظل الجزئي.", "Vibrant foliage plant for shaded borders and bright interiors.",
     "Pincer les fleurs pour maintenir la densité du feuillage.", ["MEALYBUGS","APHIDS"]),
    ("Alcea rosea", "Rose trémière", "الخطمي (الختمية)", "Hollyhock", "FLOWER", "LOW", "HIGH", "MEDIUM", "LOW", "FULL_SUN", False, True, False, False, "1,5–2,5 m", -15, 40,
     ["TTA","ORI","FM","RSK","BMK","CS","MS"], ["LOAMY","CALCAREOUS","SANDY"], ["ORNAMENTAL","POLLINATORS"],
     "Fleur verticale romantique résistant au sec et offrant un fort impact visuel.", "زهرة طويلة أنيقة تتحمل الجفاف وتجذب النحل.", "Tall cottage-style flowering spike thriving in sunny borders.",
     "Tuteurer en zone ventée ; surveiller la rouille.", ["RUST","SLUGS_SNAILS"]),
    ("Tulbaghia violacea", "Ail de société", "ثوم الزينة البنفسجي", "Society garlic", "FLOWER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,4–0,6 m", -4, 42,
     ["TTA","RSK","CS","SM","MS","ORI","GON"], ["SANDY","LOAMY","SALINE"], ["ORNAMENTAL","WATER_SAVING","COASTAL","POLLINATORS"],
     "Vivace violette à odeur aillée éloignant naturellement certains nuisibles.", "نبتة معمرة بنفسجية تتحمل الجفاف والملوحة.", "Drought- and salt-hardy violet perennial for borders.",
     "Floraison quasi continue en climat littoral doux.", ["APHIDS"]),
    ("Echium wildpretii", "Vipérine rouge", "أفعوية تيد", "Tower of jewels", "FLOWER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, True, False, "1–2,5 m", -2, 38,
     ["SM","CS","RSK","TTA","GON"], ["ROCKY","SANDY","SALINE"], ["ORNAMENTAL","WATER_SAVING","POLLINATORS"],
     "Floraison en immense épi corail spectaculaire en climat doux et sec.", "نبتة مذهلة بسنبلة أزهار حمراء طويلة للمناخ الجاف.", "Architectural biennial flower spike loved by pollinators.",
     "Sol ultra drainant et plein soleil.", ["ROOT_ROT"]),
    ("Asparagus densiflorus", "Asperge de Sprenger", "الهليون الزخرفي", "Asparagus fern", "GROUNDCOVER", "LOW", "HIGH", "HIGH", "LOW", "PARTIAL_SHADE", True, True, True, False, "0,4–0,8 m", -2, 42,
     ["TTA","RSK","CS","SM","MS","ORI"], ["SANDY","LOAMY","POTTING","SALINE"], ["ORNAMENTAL","WATER_SAVING","COASTAL"],
     "Feuillage plumeux vert vif ultra-résistant en suspension, bac ou talus côtier.", "أوراق ريشية خضراء شديدة التحمل للأصص والظل الجزئي.", "Tough feathery foliage plant for coastal beds and hanging baskets.",
     "Attention : baies rouges toxiques si ingérées.", ["SPIDER_MITES","SCALE_INSECTS"]),
    ("Chloris gayana", "Herbe de Rhodes (couvre-sol aride)", "حشيشة رودس", "Rhodes grass", "GROUNDCOVER", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, False, "0,3–0,8 m", 2, 46,
     ["SM","MS","DT","GON","LSH","ORI"], ["SANDY","SALINE","LOAMY"], ["WATER_SAVING"],
     "Graminée tolérante à la sécheresse et à la salinité ; pollen potentiellement allergisant si non fauchée.", "نجيلية مقاومة للملوحة والجفاف؛ يُنصح بقصها قبل الإزهار.", "Drought- and salt-tolerant grass suited to arid zones.",
     "Tondre régulièrement pour limiter les pollens en zone habitée.", ["RUST"]),
    ("Capparis spinosa", "Câprier (Kebbar)", "الكبار", "Caper bush", "ENDEMIC", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "0,5–1 m (retombant)", -4, 46,
     ["FM","MS","ORI","BMK","SM","DT","TTA"], ["ROCKY","CALCAREOUS","SANDY"], ["EDIBLE","WATER_SAVING","TRADITIONAL","ORNAMENTAL","POLLINATORS"],
     "Plante emblématique des murets et terrains rocailleux du Maroc, fleurs blanches spectaculaires.", "نبتة الكبار المغربية المشهورة المقاومة للجفاف والحرارة.", "Iconic Moroccan rock-wall shrub with showy blooms and edible buds.",
     "Sol pauvre et pierreux ; quasi aucun arrosage.", ["APHIDS"]),
    ("Ceratonia siliqua", "Caroubier (duplicate guard skipped)", "", "", "TREE", "LOW", "HIGH", "HIGH", "LOW", "FULL_SUN", False, True, False, True, "", 0, 42, [], [], [], "", "", "", "", []),
]

# Remove duplicate guard entry if already in DB
EXISTING_SCI = {
    "Agave americana","Aloe vera","Aloysia citrodora","Argania spinosa","Artemisia absinthium",
    "Bougainvillea spectabilis","Calendula officinalis","Capsicum annuum","Cedrus atlantica","Ceratonia siliqua",
    "Chlorophytum comosum","Chrysanthemum × morifolium","Citrus × sinensis","Citrus limon","Citrus reticulata",
    "Coriandrum sativum","Crassula ovata","Cupressus sempervirens","Cynodon dactylon","Dianthus caryophyllus",
    "Dracaena trifasciata","Echeveria elegans","Epipremnum aureum","Ficus benjamina","Ficus carica",
    "Fragaria × ananassa","Gazania rigens","Hedera helix","Helianthus annuus","Hibiscus rosa-sinensis",
    "Ipomoea tricolor","Iris germanica","Jacaranda mimosifolia","Jasminum grandiflorum","Lantana camara",
    "Laurus nobilis","Lavandula angustifolia","Lavandula dentata","Lavandula stoechas","Malus domestica",
    "Matricaria chamomilla","Mentha spicata","Monstera deliciosa","Narcissus tazetta","Nephrolepis exaltata",
    "Nerium oleander","Nigella sativa","Ocimum basilicum","Olea europaea","Opuntia ficus-indica",
    "Pelargonium zonale","Petroselinum crispum","Petunia × atkinsiana","Phalaenopsis spp.","Phoenix canariensis",
    "Phoenix dactylifera","Pinus halepensis","Prunus dulcis","Prunus persica","Punica granatum",
    "Rosa × hybrida","Rosa damascena","Rosmarinus officinalis","Salvia officinalis","Solanum lycopersicum",
    "Solanum tuberosum","Spathiphyllum wallisii","Tagetes patula","Thymus vulgaris","Trachelospermum jasminoides",
    "Vitis vinifera","Zamioculcas zamiifolia","Zinnia elegans"
}

VALID_PLANTS = [p for p in NEW_PLANTS if p[0] not in EXISTING_SCI]
seen_new = set()
DEDUP_PLANTS = []
for p in VALID_PLANTS:
    if p[0] in seen_new:
        continue
    seen_new.add(p[0])
    DEDUP_PLANTS.append(p)

# Health precautions (ALL marked TO_VERIFY per rule: indicative, verify against official sources!)
HEALTH_PRECAUTIONS = [
    ("Nerium oleander", "CHILD_TOXIC", "HIGH", "MG_SEED_PLANTS", "Toutes les parties du laurier-rose sont fortement toxiques en cas d'ingestion. Éviter près des aires de jeux.", "جميع أجزاء الدفلى شديدة السمية عند البلع. تجنبها قرب أماكن لعب الأطفال.", "All parts of oleander are highly toxic if ingested. Avoid near play areas."),
    ("Nerium oleander", "PET_TOXIC", "HIGH", "ASPCA_TOXIC", "Toxique pour les chiens, chats et chevaux (ingestion de feuilles ou fleurs).", "سام للكلاب والقطط والخيول عند أكل الأوراق أو الأزهار.", "Toxic to dogs, cats, and horses if chewed or swallowed."),
    ("Ricinus communis", "CHILD_TOXIC", "HIGH", "MG_SEED_PLANTS", "Graines extrêmement toxiques (ricine). Déconseillé dans un jardin familial.", "البذور شديدة السمية (الريسين). غير مناسب للحدائق العائلية.", "Seeds are extremely toxic (ricin). Not recommended for family gardens."),
    ("Ricinus communis", "PET_TOXIC", "HIGH", "ASPCA_TOXIC", "Fortement toxique pour les animaux domestiques.", "شديد السمية للحيوانات الأليفة.", "Severely toxic to pets."),
    ("Datura stramonium", "CHILD_TOXIC", "HIGH", "MG_SEED_PLANTS", "Plante entière fortement toxique. À proscrire près des enfants.", "النبتة كاملة شديدة السمية. يجب تجنبها قرب الأطفال.", "Entire plant is highly toxic. Keep away from children."),
    ("Datura stramonium", "PET_TOXIC", "HIGH", "ASPCA_TOXIC", "Fortement toxique pour les animaux domestiques.", "شديد السمية للحيوانات الأليفة.", "Highly toxic to pets."),
    ("Cupressus sempervirens", "POLLEN_ALLERGY", "HIGH", "MG_SEED_PLANTS", "Pollen très allergisant en hiver et début de printemps (à éviter près des chambres ou personnes sensibles).", "حبوب لقاح شديدة التسبب في الحساسية شتاءً وربيعاً.", "Strongly allergenic pollen in winter and early spring."),
    ("Cupressus sempervirens", "ASTHMA", "HIGH", "MG_SEED_PLANTS", "Peut aggraver les symptômes respiratoires chez les personnes asthmatiques en période de pollinisation.", "قد يزيد من أعراض الربو خلال موسم اللقاح.", "May aggravate asthma symptoms during pollination."),
    ("Olea europaea", "POLLEN_ALLERGY", "HIGH", "MG_SEED_PLANTS", "Pollen d'olivier souvent allergisant au printemps dans le bassin méditerranéen.", "حبوب لقاح الزيتون قد تسبب الحساسية في فصل الربيع.", "Olive pollen is a common spring allergen in Mediterranean regions."),
    ("Olea europaea", "ASTHMA", "MEDIUM", "MG_SEED_PLANTS", "À planter à distance des fenêtres pour les personnes asthmatiques sensibles.", "يُفضّل غرسه بعيداً عن النوافذ لمرضى الربو.", "Place away from bedroom windows for sensitive asthmatics."),
    ("Cynodon dactylon", "POLLEN_ALLERGY", "MEDIUM", "MG_SEED_PLANTS", "Les graminées non tondues libèrent un pollen allergisant au printemps/été.", "حبوب لقاح النجيليات غير المقصوصة تسبب الحساسية.", "Unmowed grass releases allergenic pollen."),
    ("Festuca arundinacea", "POLLEN_ALLERGY", "MEDIUM", "MG_SEED_PLANTS", "Tondre avant la floraison pour limiter le pollen chez les personnes sensibles.", "احرص على قص العشب قبل الإزهار لتقليل حبوب اللقاح.", "Keep mowed before flowering to limit pollen."),
    ("Chloris gayana", "POLLEN_ALLERGY", "MEDIUM", "MG_SEED_PLANTS", "Pollen de graminée potentiellement allergisant si non fauché.", "قد يسبب لقاحها حساسية إن لم تُقص.", "Grass pollen may trigger allergies if left unmowed."),
    ("Acacia dealbata", "POLLEN_ALLERGY", "MEDIUM", "MG_SEED_PLANTS", "Pollen pouvant gêner les personnes allergiques en fin d'hiver.", "حبوب لقاح قد تزعج المصابين بالحساسية أواخر الشتاء.", "Pollen may bother sensitive individuals in late winter."),
    ("Ficus benjamina", "SKIN_IRRITANT", "MEDIUM", "MG_SEED_PLANTS", "Latex irritant au contact de la peau et pouvant favoriser des allergies respiratoires.", "عصارة مهيجة للجلد عند الملامسة.", "Irritating sap/latex upon skin contact."),
    ("Ficus elastica", "SKIN_IRRITANT", "MEDIUM", "MG_SEED_PLANTS", "Latex blanc irritant pour la peau et les yeux lors de la taille.", "عصارة بيضاء مهيجة للجلد والعينين عند التقليم.", "White latex irritates skin and eyes when pruned."),
    ("Ficus elastica", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Modérément toxique pour chiens et chats en cas d'ingestion.", "متوسط السمية للكلاب والقطط.", "Moderately toxic to dogs and cats if ingested."),
    ("Ficus microcarpa", "SKIN_IRRITANT", "MEDIUM", "MG_SEED_PLANTS", "Latex irritant lors de la taille : porter des gants.", "عصارة مهيجة عند التقليم؛ يُنصح بارتداء قفازات.", "Irritating sap when pruning; wear gloves."),
    ("Ficus lyrata", "SKIN_IRRITANT", "MEDIUM", "MG_SEED_PLANTS", "Sève irritante en cas de contact prolongé avec la peau.", "عصارة مهيجة عند ملامسة الجلد.", "Irritating sap upon prolonged skin contact."),
    ("Euphorbia tirucalli", "SKIN_IRRITANT", "HIGH", "MG_SEED_PLANTS", "Latex très irritant pour la peau et les yeux (gants obligatoires lors de l'entretien).", "عصارة شديدة التهيج للجلد والعينين؛ القفازات ضرورية.", "Highly irritating sap for skin and eyes; gloves mandatory."),
    ("Euphorbia pulcherrima", "SKIN_IRRITANT", "LOW", "MG_SEED_PLANTS", "Latex pouvant irriter les peaux sensibles.", "عصارة قد تهيّج البشرة الحساسة.", "Milky sap can irritate sensitive skin."),
    ("Euphorbia officinarum", "SKIN_IRRITANT", "HIGH", "MG_SEED_PLANTS", "Latex très caustique : ne pas laisser près des enfants et porter des gants.", "عصارة حارقة جداً؛ يجب إبعادها عن الأطفال.", "Very caustic latex; keep away from children and wear gloves."),
    ("Dieffenbachia seguine", "CHILD_TOXIC", "HIGH", "MG_SEED_PLANTS", "Cristaux irritants provoquant un gonflement buccal en cas de mastication.", "تسبب تورماً وتهيجاً شديداً للفم عند المضغ.", "Causes severe mouth irritation and swelling if chewed."),
    ("Dieffenbachia seguine", "PET_TOXIC", "HIGH", "ASPCA_TOXIC", "Très toxique pour chats et chiens.", "شديد السمية للقطط والكلاب.", "Highly toxic to cats and dogs."),
    ("Cycas revoluta", "PET_TOXIC", "HIGH", "ASPCA_TOXIC", "Extrêmement toxique pour chiens et chats (graines et feuilles).", "شديد السمية للكلاب والقطط.", "Extremely toxic to dogs and cats."),
    ("Cycas revoluta", "CHILD_TOXIC", "HIGH", "MG_SEED_PLANTS", "Toxique par ingestion ; déconseillé en présence de jeunes enfants.", "سام عند البلع؛ يُتجنّب قرب الأطفال الصغار.", "Toxic if ingested; avoid around young children."),
    ("Lantana camara", "CHILD_TOXIC", "MEDIUM", "MG_SEED_PLANTS", "Baies immatures toxiques ; feuilles légèrement irritantes.", "الثمار غير الناضجة سامة عند البلع.", "Unripe berries are toxic if swallowed."),
    ("Lantana camara", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Toxique pour animaux domestiques en cas d'ingestion.", "سام للحيوانات الأليفة عند البلع.", "Toxic to pets if ingested."),
    ("Agave americana", "SKIN_IRRITANT", "MEDIUM", "MG_SEED_PLANTS", "Sève irritante et épines terminales rigides : risque de blessure.", "عصارة مهيجة وأشواك حادة قد تسبب إصابات.", "Irritating sap and sharp spines pose injury risks."),
    ("Aloe vera", "PET_TOXIC", "LOW", "ASPCA_TOXIC", "Le latex jaune de la peau peut être irritant pour chiens et chats.", "العصارة الصفراء تحت القشرة قد تكون سامة للحيوانات.", "Yellow latex under skin may irritate pets if ingested."),
    ("Duranta erecta", "CHILD_TOXIC", "MEDIUM", "MG_SEED_PLANTS", "Baies jaunes toxiques en cas d'ingestion.", "الثمار الصفراء سامة عند البلع.", "Yellow berries are toxic if swallowed."),
    ("Persea americana", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Feuilles, écorce et noyau toxiques pour plusieurs animaux domestiques.", "الأوراق والنواة سامة لبعض الحيوانات الأليفة.", "Leaves, bark, and pit can be toxic to pets."),
    ("Monstera deliciosa", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Sève irritante pour la bouche des chiens et chats.", "عصارة مهيجة لفم القطط والكلاب.", "Irritating to cats and dogs if chewed."),
    ("Spathiphyllum wallisii", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Irritation buccale chez les animaux domestiques en cas d'ingestion.", "يسبب تهيجاً فموياً للحيوانات الأليفة.", "Causes oral irritation in pets if chewed."),
    ("Epipremnum aureum", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Irritant pour chats et chiens en cas de mastication.", "مهيج للقطط والكلاب عند المضغ.", "Irritating to cats and dogs if chewed."),
    ("Zamioculcas zamiifolia", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Légèrement toxique/irritant pour animaux domestiques.", "مهيج/سام بدرجة خفيفة للحيوانات الأليفة.", "Mildly toxic/irritating to pets."),
    ("Dracaena trifasciata", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Toxique en cas d'ingestion par chiens ou chats.", "سام للقطط والكلاب عند البلع.", "Toxic to dogs and cats if ingested."),
    ("Dracaena marginata", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Toxique en cas d'ingestion par chiens ou chats.", "سام للقطط والكلاب عند البلع.", "Toxic to dogs and cats if ingested."),
    ("Wisteria sinensis", "CHILD_TOXIC", "MEDIUM", "MG_SEED_PLANTS", "Gousses et graines toxiques en cas d'ingestion.", "البذور والقرون سامة عند البلع.", "Seeds and pods are toxic if ingested."),
    ("Kalanchoe blossfeldiana", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Toxique pour chiens et chats.", "سام للكلاب والقطط.", "Toxic to dogs and cats."),
    ("Catharanthus roseus", "CHILD_TOXIC", "MEDIUM", "MG_SEED_PLANTS", "Plante toxique si ingérée (contient des alcaloïdes).", "نبتة سامة عند البلع.", "Toxic if ingested (contains alkaloids)."),
    ("Allium schoenoprasum", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Les Allium sont toxiques pour chiens et chats.", "نباتات الثوم والبصل سامة للحيوانات الأليفة.", "Allium species are toxic to dogs and cats."),
    ("Allium cepa", "PET_TOXIC", "HIGH", "ASPCA_TOXIC", "L'oignon est toxique pour chiens et chats.", "البصل سام للكلاب والقطط.", "Onion is toxic to dogs and cats."),
    ("Hedera helix", "SKIN_IRRITANT", "MEDIUM", "MG_SEED_PLANTS", "La sève du lierre peut irriter les peaux sensibles ; baies toxiques.", "عصارة اللبلاب قد تهيّج البشرة الحساسة.", "Sap may irritate sensitive skin; berries are toxic."),
    ("Narcissus tazetta", "PET_TOXIC", "MEDIUM", "ASPCA_TOXIC", "Bulbes toxiques pour animaux domestiques.", "الأبصال سامة للحيوانات الأليفة.", "Bulbs are toxic to pets."),
    ("Fragaria × ananassa", "FRAGILE_PERSONS", "LOW", "MG_SEED_PLANTS", "Allergie alimentaire possible chez les personnes sensibilisées aux fraises.", "قد تسبب حساسية غذائية لدى البعض.", "Possible food allergy for sensitive individuals."),
]

# 12 Moroccan regions: soil profiles (qualitative, zero invented numbers, TO_VERIFY)
REGION_SOILS = [
    ("TTA", "CLAY", "DOMINANT", "Argilo-limoneux à argilo-calcaire (collines du Rif)", "LOW", "LOW", "Apport de compost mûr et drainage des zones basses avant plantation."),
    ("TTA", "SANDY", "LOCAL", "Sableux littoral (côte atlantique Larache/Assilah)", "HIGH", "MEDIUM", "Enrichir en matière organique et pailler pour retenir l'humidité."),
    ("ORI", "CALCAREOUS", "DOMINANT", "Calcaire à limono-calcaire (plateaux semi-arides)", "MEDIUM", "MEDIUM", "Chélate de fer si chlorose ; privilégier plantes calcicoles sobres."),
    ("ORI", "SALINE", "LOCAL", "Salin en zones basses et littoral (Nador/Saïdia)", "MEDIUM", "HIGH", "Choisir des espèces tolérantes au sel (tamaris, lentisque, atriplex)."),
    ("FM", "LOAMY", "DOMINANT", "Limoneux à argilo-limoneux fertile (plaine du Saïss)", "MEDIUM", "LOW", "Compost annuel et paillage estival pour limiter l'évaporation."),
    ("FM", "ROCKY", "COMMON", "Rocailleux calcaire (Moyen Atlas / Ifrane / Azrou)", "HIGH", "LOW", "Paillage et espèces rustiques résistantes au froid."),
    ("RSK", "SANDY", "DOMINANT", "Sableux léger (Maâmora et littoral)", "HIGH", "LOW", "Apports réguliers de compost et irrigation goutte-à-goutte fractionnée."),
    ("RSK", "CLAY", "COMMON", "Argileux profond (vallée du Gharb)", "LOW", "LOW", "Travail léger du sol et drainage pour éviter l'asphyxie racinaire."),
    ("BMK", "CALCAREOUS", "DOMINANT", "Argilo-calcaire (plaine du Tadla / piémont Atlas)", "MEDIUM", "LOW", "Compost et paillage ; surveillance de la chlorose ferrique."),
    ("BMK", "ROCKY", "LOCAL", "Rocailleux de montagne (Azilal / Khénifra)", "HIGH", "LOW", "Plantes rustiques adaptées au gel hivernal."),
    ("CS", "LOAMY", "DOMINANT", "Limono-argileux (Chaouia / Doukkala)", "MEDIUM", "MEDIUM", "Paillage organique et rotation des cultures au potager."),
    ("CS", "SANDY", "COMMON", "Sableux côtier (El Jadida / Casablanca)", "HIGH", "HIGH", "Espèces résistantes aux embruns (pittosporum, plumbago, tamaris)."),
    ("MS", "CALCAREOUS", "DOMINANT", "Limono-calcaire sec (Haouz / Marrakech)", "MEDIUM", "MEDIUM", "Paillage minéral/organique obligatoire et goutte-à-goutte profond."),
    ("MS", "SANDY", "LOCAL", "Sableux littoral venté (Essaouira / Safi)", "HIGH", "HIGH", "Brise-vent végétaux tolérants au sel et à la sécheresse."),
    ("DT", "ROCKY", "DOMINANT", "Rocailleux et sableux désertique (Drâa / Tafilalet)", "HIGH", "HIGH", "Fosses de plantation amendées en compost et paillage épais."),
    ("DT", "SALINE", "COMMON", "Salin localement en palmeraies et oasis", "MEDIUM", "HIGH", "Irrigation économe et sélection d'espèces d'oasis tolérantes."),
    ("SM", "SANDY", "DOMINANT", "Sableux à sablo-limoneux (plaine du Souss)", "HIGH", "MEDIUM", "Compost et irrigation localisée indispensable."),
    ("SM", "ROCKY", "COMMON", "Aride caillouteux (Anti-Atlas / zones à arganier)", "HIGH", "LOW", "Espèces endémiques et succulentes (arganier, euphorbes, figuier de Barbarie)."),
    ("GON", "SANDY", "DOMINANT", "Sableux aride et rocailleux (Guelmim / Tan-Tan)", "HIGH", "HIGH", "Xeriscaping strict, paillage minéral et brise-vent."),
    ("LSH", "SANDY", "DOMINANT", "Sableux aride soumis aux alizés marins", "HIGH", "HIGH", "Plantes halophytes et succulentes ; protection contre le vent."),
    ("DOD", "SANDY", "DOMINANT", "Sableux littoral très venté et sec", "HIGH", "HIGH", "Haies brise-vent sobres, sols amendés en substrat organique localisé."),
]

# 12 Moroccan regions: water profiles (qualitative ONLY, ZERO invented numbers, TO_VERIFY)
REGION_WATER = [
    ("TTA", "Bassins du Loukkos, Tangérois et Côtiers Méditerranéens", "MEDIUM", "Barrages, nappes phréatiques locales et pluviométrie hivernale plus marquée que dans le sud.", "Qualité généralement favorable pour l'ornemental ; dureté modérée à calcaire selon les zones.", "MEDIUM", "Restrictions ponctuelles possibles lors des étés secs ; suivre les communiqués locaux (ABH / autorités).", "Goutte-à-goutte, paillage organique, récupération d'eau de pluie en hiver.", "Opportunité pour grands espaces verts publics/hôteliers selon les projets locaux autorisés."),
    ("ORI", "Bassin de la Moulouya", "HIGH", "Ressources de la Moulouya, barrages et nappes souterraines sollicitées.", "Dureté et salinité variables à surveiller près de la plaine côtière et en zone aride.", "HIGH", "Vigilance hydrique forte en période de sécheresse ; arrosage de jour déconseillé.", "Irrigation goutte-à-goutte nocturne/matinale, plantes méditerranéennes sobres, paillage.", "À envisager pour jardins collectifs et B2B via filières homologuées."),
    ("FM", "Bassin du Sebou (haut et moyen Sebou)", "MEDIUM", "Barrages du Sebou, sources montagneuses et nappes du Saïss (en baisse sur certains secteurs).", "Qualité globalement correcte mais souvent calcaire.", "MEDIUM", "Modération recommandée en été et respect des arrêtés locaux en cas de déficit pluviométrique.", "Programmation saisonnière, goutte-à-goutte, paillage et capteurs d'humidité.", "Pertinent pour golfs, campus et grands parcs sous réserve d'autorisation locale."),
    ("RSK", "Bassins du Bouregreg-Chaouia et Bas-Sebou", "HIGH", "Barrages (Sidi Mohammed Ben Abdellah), transferts inter-bassins et nappes côtières.", "Qualité potable contrôlée (ONEE) ; possible minéralisation/dureté modérée sur puits.", "MEDIUM", "Restrictions d'arrosage de pelouses fréquentes lors des années sèches.", "Remplacer les gazons gourmands par couvre-sols sobres (lippia, gazania), irrigation localisée.", "Piste active dans la région pour espaces verts collectifs autorisés."),
    ("BMK", "Bassin de l'Oum Er-Rbia", "HIGH", "Barrages de l'Atlas et nappes de la plaine du Tadla fortement sollicités.", "Calcaire fréquent ; vérifier la salinité sur forages agricoles.", "MEDIUM", "Vigilance sécheresse accrue sur tout le bassin ; priorisation de l'eau potable.", "Goutte-à-goutte enterré/surface, paillage épais, choix d'arbres méditerranéens sobres.", "À étudier au cas par cas pour projets B2B et collectivités."),
    ("CS", "Bassins de Bouregreg-Chaouia et Bas-Oum Er-Rbia", "VERY_HIGH", "Transferts hydrauliques, barrages et projets de dessalement sur le littoral.", "Variable selon l'origine (réseau contrôlé vs puits côtiers parfois salins).", "HIGH", "Restrictions possibles sur l'arrosage des jardins et piscines en période de tension.", "Xeriscaping moderne, succulentes, goutte-à-goutte piloté, éclairage solaire autonome.", "Fort intérêt pour l'arrosage des espaces verts hôteliers/urbains via eaux épurées."),
    ("MS", "Bassin du Tensift (et Haouz)", "VERY_HIGH", "Barrages du Haut Atlas, nappes surexploitées et transfert/dessalement côtier.", "Eau souvent dure/calcaire ; salinité plus élevée possible dans les forages du Haouz ou côtiers.", "HIGH", "Restrictions strictes fréquentes sur pelouses gourmandes ; arrêt de l'arrosage par aspersion en plein jour.", "Jardins secs (olivier, agave, bougainvillier, lavande), paillage minéral, goutte-à-goutte.", "Réutilisation déjà encouragée pour grands espaces verts/golfs autorisés."),
    ("DT", "Bassins du Ziz-Rheris et Drâa", "VERY_HIGH", "Barrages oasiens, khettaras traditionnelles et nappes souterraines limitées.", "Eau souvent minéralisée et parfois salée en aval des vallées.", "HIGH", "Stress hydrique structurel : préservation prioritaire des cultures vivrières et palmeraies.", "Micro-irrigation ultra-économe, ombrage multi-strate (modèle oasis), espèces désertiques.", "Valorisation locale des eaux usées épurées selon capacité de la commune."),
    ("SM", "Bassin de Souss-Massa", "VERY_HIGH", "Barrages, nappes fortement déficitaires et usine de dessalement régionale.", "Qualité variable : eau dessalée/réseau douce vs nappes locales plus salées.", "HIGH", "Encadrement strict de l'irrigation ; éviter impérativement les gazons classiques.", "Flore aride/endémique (arganier, lavande découpée, cactus), paillage et goutte-à-goutte.", "Réutilisation d'eaux traitées très pertinente pour resorts et espaces verts urbains."),
    ("GON", "Bassin de Guelmim-Oued Noun", "VERY_HIGH", "Nappes fossiles/locales limitées, faibles pluies et oueds saisonniers.", "Salinité souvent modérée à élevée sur forages.", "HIGH", "Ressource très rare : chaque projet doit intégrer une forte sobriété hydrique.", "Plantes désertiques/halophytes, paillage minéral, capteurs pour zéro gaspillage.", "Envisageable localement si station d'épuration disponible."),
    ("LSH", "Bassin de Sakia El Hamra", "VERY_HIGH", "Dessalement d'eau de mer et nappes profondes saumâtres.", "Salinité à vérifier systématiquement sur eau non traitée ; eau réseau contrôlée.", "HIGH", "Priorité absolue à l'eau potable ; végétalisation ornementale sobre uniquement.", "Couvre-sols succulents, brise-vent salins (tamaris), micro-irrigation fermée.", "Eaux traitées recommandées pour plantations urbaines autorisées."),
    ("DOD", "Bassin d'Oued Ed-Dahab", "VERY_HIGH", "Ressources souterraines limitées et projets de dessalement.", "Salinité potentiellement élevée hors réseau traité ; embruns constants.", "HIGH", "Végétalisation raisonnée : éviter toute espèce à fort besoin en eau douce.", "Espèces résistantes au vent et au sel, paillage minéral, irrigation goutte-à-goutte stricte.", "Solution pertinente pour complexes hôteliers et aménagements côtiers."),
]

lines = [
    "-- V15__seed_morocco_plants_and_profiles.sql",
    "-- Généré par scripts/seed/generate_v15_iteration2.py (NE PAS modifier V1-V12).",
    "-- Étend le catalogue de 73 à 150+ plantes (FR/AR/EN), ajoute les précautions santé",
    "-- (TO_VERIFY) et les profils qualitatifs sols/eau des 12 régions du Maroc (zéro faux chiffre).",
    ""
]

# 1. Backfill benefits / salt_tolerance on existing well-known plants (safe & conservative)
lines.append("-- 1. Enrichissement léger des plantes existantes (bénéfices & tolérance sel)")
BACKFILL = [
    ("Nerium oleander", ["ORNAMENTAL","WATER_SAVING","COASTAL"], "HIGH", "2–4 m"),
    ("Bougainvillea spectabilis", ["ORNAMENTAL","WATER_SAVING","COASTAL","SHADE"], "HIGH", "3–8 m (grimpante)"),
    ("Olea europaea", ["EDIBLE","SHADE","WATER_SAVING","TRADITIONAL","COASTAL"], "HIGH", "4–10 m"),
    ("Argania spinosa", ["WATER_SAVING","SHADE","TRADITIONAL","EDIBLE"], "HIGH", "6–10 m"),
    ("Phoenix dactylifera", ["EDIBLE","SHADE","WATER_SAVING","TRADITIONAL"], "HIGH", "10–25 m"),
    ("Lavandula dentata", ["ORNAMENTAL","AROMATIC","POLLINATORS","WATER_SAVING"], "MEDIUM", "0,5–1 m"),
    ("Lavandula angustifolia", ["ORNAMENTAL","AROMATIC","POLLINATORS","WATER_SAVING"], "LOW", "0,4–0,8 m"),
    ("Lavandula stoechas", ["ORNAMENTAL","AROMATIC","POLLINATORS","WATER_SAVING"], "LOW", "0,4–0,8 m"),
    ("Rosmarinus officinalis", ["AROMATIC","POLLINATORS","WATER_SAVING","COASTAL"], "HIGH", "0,6–1,5 m"),
    ("Mentha spicata", ["AROMATIC","EDIBLE","POLLINATORS","TRADITIONAL"], "LOW", "0,3–0,6 m"),
    ("Aloysia citrodora", ["AROMATIC","EDIBLE","TRADITIONAL","POLLINATORS"], "LOW", "1–2,5 m"),
    ("Agave americana", ["ORNAMENTAL","WATER_SAVING","COASTAL"], "HIGH", "1–2 m"),
    ("Opuntia ficus-indica", ["EDIBLE","WATER_SAVING","TRADITIONAL"], "HIGH", "2–4 m"),
    ("Aloe vera", ["ORNAMENTAL","WATER_SAVING","TRADITIONAL"], "MEDIUM", "0,4–0,6 m"),
    ("Cedrus atlantica", ["SHADE","ORNAMENTAL","TRADITIONAL"], "LOW", "20–35 m"),
    ("Ceratonia siliqua", ["SHADE","EDIBLE","WATER_SAVING","TRADITIONAL"], "HIGH", "8–15 m"),
    ("Cupressus sempervirens", ["SHADE","ORNAMENTAL","WATER_SAVING"], "MEDIUM", "10–20 m"),
    ("Pinus halepensis", ["SHADE","WATER_SAVING","COASTAL"], "HIGH", "10–18 m"),
    ("Citrus limon", ["EDIBLE","ORNAMENTAL","POLLINATORS"], "LOW", "3–5 m"),
    ("Citrus × sinensis", ["EDIBLE","ORNAMENTAL","SHADE"], "LOW", "4–7 m"),
    ("Jasminum grandiflorum", ["ORNAMENTAL","POLLINATORS","TRADITIONAL"], "LOW", "3–5 m"),
    ("Rosa damascena", ["ORNAMENTAL","AROMATIC","POLLINATORS","TRADITIONAL"], "LOW", "1–2 m"),
    ("Gazania rigens", ["ORNAMENTAL","WATER_SAVING","COASTAL","POLLINATORS"], "HIGH", "0,2–0,3 m"),
    ("Cynodon dactylon", ["WATER_SAVING","COASTAL"], "HIGH", "0,05–0,1 m (tondu)"),
    ("Ipomoea tricolor", ["ORNAMENTAL","POLLINATORS"], "LOW", "2–4 m (grimpante)"),
    ("Trachelospermum jasminoides", ["ORNAMENTAL","POLLINATORS","SHADE"], "MEDIUM", "3–6 m (grimpante)"),
    ("Punica granatum", ["EDIBLE","ORNAMENTAL","WATER_SAVING"], "MEDIUM", "3–5 m"),
    ("Ficus carica", ["EDIBLE","SHADE","WATER_SAVING"], "MEDIUM", "4–8 m"),
    ("Prunus dulcis", ["EDIBLE","ORNAMENTAL","WATER_SAVING","POLLINATORS"], "LOW", "4–8 m"),
    ("Hibiscus rosa-sinensis", ["ORNAMENTAL","POLLINATORS"], "LOW", "1,5–3 m"),
    ("Thymus vulgaris", ["AROMATIC","EDIBLE","WATER_SAVING","POLLINATORS"], "LOW", "0,2–0,35 m"),
    ("Salvia officinalis", ["AROMATIC","EDIBLE","WATER_SAVING","POLLINATORS"], "LOW", "0,4–0,7 m"),
    ("Ocimum basilicum", ["AROMATIC","EDIBLE","POLLINATORS"], "LOW", "0,3–0,5 m"),
    ("Coriandrum sativum", ["AROMATIC","EDIBLE","POLLINATORS"], "LOW", "0,3–0,5 m"),
    ("Solanum lycopersicum", ["EDIBLE"], "LOW", "1–2 m"),
    ("Capsicum annuum", ["EDIBLE"], "LOW", "0,5–0,9 m"),
    ("Fragaria × ananassa", ["EDIBLE"], "LOW", "0,2–0,3 m"),
]
for sci, bens, salt, sz in BACKFILL:
    endemic_sql = ", is_endemic_morocco = TRUE" if sci in ("Argania spinosa","Cedrus atlantica","Lavandula dentata","Lavandula stoechas") else ""
    lines.append(
        f"UPDATE plants SET benefits = {arr_text(bens)}, salt_tolerance = {q(salt)}, mature_size_label = {q(sz)}{endemic_sql} "
        f"WHERE scientific_name = {q(sci)} AND (benefits IS NULL OR cardinality(benefits) = 0);"
    )

lines.append("")
lines.append("-- 2. Nouvelles plantes adaptées à tout le Maroc (84 espèces)")
for p in DEDUP_PLANTS:
    (sci, name_fr, name_ar, name_en, cat, water, drought, salt, hum, sun, indoor, outdoor, toxic, endemic, size, tmin, tmax, regions, soils, benefits, desc_fr, desc_ar, desc_en, care_fr, diseases) = p
    slug = slugify(sci)
    frost = min(-1, tmin) if not indoor else max(5, tmin)
    heat = max(35, tmax)
    lines.append(f"""
INSERT INTO plants (
    slug, scientific_name, name_fr, name_ar, name_en, description_fr, description_ar, description_en,
    category_id, humidity_pref, water_need, drought_tolerance, salt_tolerance,
    is_indoor, is_outdoor, is_toxic, is_endemic_morocco, mature_size_label,
    ideal_temp_min_c, ideal_temp_max_c, benefits, source_id, verification_status
) VALUES (
    {q(slug)}, {q(sci)}, {q(name_fr)}, {q(name_ar)}, {q(name_en)}, {q(desc_fr)}, {q(desc_ar)}, {q(desc_en)},
    (SELECT id FROM plant_categories WHERE code = {q(cat)}), {q(hum)}, {q(water)}, {q(drought)}, {q(salt)},
    {str(indoor).upper()}, {str(outdoor).upper()}, {str(toxic).upper()}, {str(endemic).upper()}, {q(size)},
    {tmin}, {tmax}, {arr_text(benefits)}, (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS'), 'UNVERIFIED_SEED'
) ON CONFLICT (scientific_name) DO NOTHING;

INSERT INTO plant_sunlight (plant_id, sun_level)
SELECT p.id, {q(sun)} FROM plants p WHERE p.scientific_name = {q(sci)}
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_care (plant_id, maintenance_instructions, source_id)
SELECT p.id, {q(care_fr)}, (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = {q(sci)}
ON CONFLICT (plant_id) DO NOTHING;

INSERT INTO plant_water_requirements (plant_id, season, watering_interval_days, moisture_preference)
SELECT p.id, s.season,
       CASE WHEN {q(water)} = 'LOW' THEN s.d_low WHEN {q(water)} = 'MEDIUM' THEN s.d_med ELSE s.d_high END,
       CASE WHEN {q(water)} = 'LOW' THEN 'DRY_BETWEEN' WHEN {q(water)} = 'MEDIUM' THEN 'MODERATELY_MOIST' ELSE 'CONSTANTLY_MOIST' END
FROM plants p
CROSS JOIN (VALUES ('SPRING', 7, 4, 2), ('SUMMER', 5, 2, 1), ('AUTUMN', 10, 5, 3), ('WINTER', 21, 10, 5)) AS s(season, d_low, d_med, d_high)
WHERE p.scientific_name = {q(sci)}
ON CONFLICT (plant_id, season) DO NOTHING;

INSERT INTO plant_climate_requirements (plant_id, frost_min_c, heat_max_c, rainfall_min_mm, rainfall_max_mm, humidity_pref, source_id)
SELECT p.id, {frost}, {heat},
       CASE WHEN {q(water)} = 'LOW' THEN 180 WHEN {q(water)} = 'MEDIUM' THEN 450 ELSE 750 END,
       CASE WHEN {q(water)} = 'LOW' THEN 800 WHEN {q(water)} = 'MEDIUM' THEN 1100 ELSE 1600 END,
       {q(hum)}, (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM plants p WHERE p.scientific_name = {q(sci)}
ON CONFLICT (plant_id) DO NOTHING;
""".strip())
    for sc in soils:
        lines.append(
            f"INSERT INTO plant_soil_requirements (plant_id, soil_type_id, drainage) "
            f"SELECT p.id, st.id, 'GOOD' FROM plants p, soil_types st "
            f"WHERE p.scientific_name = {q(sci)} AND st.code = {q(sc)} ON CONFLICT (plant_id, soil_type_id) DO NOTHING;"
        )
    for rc in regions:
        lines.append(
            f"INSERT INTO plant_regions (plant_id, region_id, presence, source_id) "
            f"SELECT p.id, r.id, {'\'NATIVE\'' if endemic else '\'WELL_ADAPTED\''}, (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS') "
            f"FROM plants p, regions r WHERE p.scientific_name = {q(sci)} AND r.code = {q(rc)} ON CONFLICT (plant_id, region_id) DO NOTHING;"
        )
    for dc in diseases:
        lines.append(
            f"INSERT INTO plant_diseases (plant_id, disease_id, susceptibility) "
            f"SELECT p.id, d.id, 'COMMON' FROM plants p, diseases d "
            f"WHERE p.scientific_name = {q(sci)} AND d.code = {q(dc)} ON CONFLICT (plant_id, disease_id) DO NOTHING;"
        )
    lines.append("")

# 3. Health precautions
lines.append("-- 3. Précautions santé par plante (allergies, asthme, peau, enfants, animaux — TO_VERIFY)")
for sci, ptype, sev, src_code, nfr, nar, nen in HEALTH_PRECAUTIONS:
    lines.append(
        f"INSERT INTO plant_health_precautions (plant_id, precaution_type, severity, note_fr, note_ar, note_en, source_id, verification_status) "
        f"SELECT p.id, {q(ptype)}, {q(sev)}, {q(nfr)}, {q(nar)}, {q(nen)}, (SELECT id FROM data_sources WHERE code = {q(src_code)}), 'TO_VERIFY' "
        f"FROM plants p WHERE p.scientific_name = {q(sci)} ON CONFLICT (plant_id, precaution_type) DO NOTHING;"
    )

# 4. Region soil profiles
lines.append("")
lines.append("-- 4. Profils sols pour les 12 régions administratives du Maroc (qualitatifs, TO_VERIFY)")
for rcode, scode, dom, tex, drain, sal, amend in REGION_SOILS:
    lines.append(
        f"INSERT INTO region_soil_profiles (region_id, soil_type_id, dominance, texture_fr, drainage_level, salinity_risk, amendments_fr, source_id, verification_status) "
        f"SELECT r.id, st.id, {q(dom)}, {q(tex)}, {q(drain)}, {q(sal)}, {q(amend)}, (SELECT id FROM data_sources WHERE code = 'FAO_SOILS'), 'TO_VERIFY' "
        f"FROM regions r, soil_types st WHERE r.code = {q(rcode)} AND st.code = {q(scode)} ON CONFLICT (region_id, soil_type_id) DO NOTHING;"
    )

# 5. Region water profiles
lines.append("")
lines.append("-- 5. Profils eau pour les 12 régions / bassins hydrauliques du Maroc (qualitatifs, TO_VERIFY)")
for rcode, basin, stress, src_txt, qual, salh, rest, methods, reuse in REGION_WATER:
    lines.append(
        f"INSERT INTO region_water_profiles (region_id, basin_name, water_stress_level, main_source_fr, irrigation_quality_fr, salinity_hardness_level, restrictions_fr, saving_methods_fr, treated_water_reuse_fr, source_id, verification_status) "
        f"SELECT r.id, {q(basin)}, {q(stress)}, {q(src_txt)}, {q(qual)}, {q(salh)}, {q(rest)}, {q(methods)}, {q(reuse)}, (SELECT id FROM data_sources WHERE code = 'ABH_MAROC'), 'TO_VERIFY' "
        f"FROM regions r WHERE r.code = {q(rcode)} ON CONFLICT (region_id) DO NOTHING;"
    )

with open(OUT, "w", encoding="utf-8") as f:
    f.write("\n".join(lines) + "\n")

print(f"Generated {OUT} with {len(DEDUP_PLANTS)} new plants (total expected: {73 + len(DEDUP_PLANTS)}), {len(HEALTH_PRECAUTIONS)} health precautions, {len(REGION_SOILS)} soil profiles, {len(REGION_WATER)} water profiles.")
