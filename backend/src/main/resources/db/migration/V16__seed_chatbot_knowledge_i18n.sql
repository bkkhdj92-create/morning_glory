-- V16__seed_chatbot_knowledge_i18n.sql
-- Itération 2 : enrichissement équilibré FR / AR / EN de chatbot_knowledge
-- (identité Morning Glory, services B2C/B2B, régions/sols/eau, précautions santé, 3D, limites IA).
-- Idempotent : n'insère pas si un titre identique dans la même langue existe déjà.

INSERT INTO chatbot_knowledge (topic, language, title, content, tags, source_id)
SELECT v.topic, v.language, v.title, v.content, v.tags, (SELECT id FROM data_sources WHERE code = 'MG_SEED_PLANTS')
FROM (VALUES
    ('GENERAL', 'FR', 'Identité Morning Glory (Nature Meets Technology)',
     'Morning Glory est un projet de paysagisme soutenu par la technologie dans tout le Maroc. Nous combinons création de jardins, irrigation intelligente, capteurs d''humidité du sol, éclairage solaire, gestion numérique, informations botaniques et design 3D interactif pour particuliers (B2C) et professionnels (B2B).',
     ARRAY['morning glory','identité','maroc','services','b2c','b2b']::text[]),
    ('GENERAL', 'AR', 'هوية مورنينغ غلوري (الطبيعة تلتقي بالتكنولوجيا)',
     'مورنينغ غلوري مشروع لتنسيق الحدائق مدعوم بالتكنولوجيا في جميع أنحاء المغرب. نجمع بين إنشاء الحدائق، السقي الذكي، مستشعرات رطوبة التربة، الإنارة الشمسية، الإدارة الرقمية، معلومات النباتات والتصميم ثلاثي الأبعاد التفاعلي للأفراد (B2C) والشركات (B2B).',
     ARRAY['هوية','مورنينغ','المغرب','خدمات','b2c','b2b']::text[]),
    ('GENERAL', 'EN', 'Morning Glory identity (Nature Meets Technology)',
     'Morning Glory is a technology-enabled landscaping platform serving all of Morocco. We combine garden creation, smart irrigation, soil moisture sensors, solar lighting, digital management, plant knowledge, and interactive 3D garden design for homeowners (B2C) and professionals (B2B).',
     ARRAY['identity','morocco','services','b2c','b2b','about']::text[]),

    ('GARDEN_DESIGN', 'FR', 'Collaboration B2B pour professionnels du paysage',
     'Les entreprises de paysagisme, bureaux d''études, pépinières et hôtels disposent d''un espace B2B dédié (/b2b). Morning Glory intervient comme partenaire technologique pour équiper les projets de leurs clients : irrigation intelligente, capteurs, monitoring, éclairage solaire et suivi numérique.',
     ARRAY['b2b','professionnel','paysagiste','pépinière','projet','intégration']::text[]),
    ('GARDEN_DESIGN', 'AR', 'التعاون B2B لمهنيي الحدائق',
     'توفر المنصة فضاءً مخصصاً للمحترفين (B2B) لشركات تنسيق الحدائق ومكاتب الدراسات والمشاتل والفنادق. تتدخل مورنينغ غلوري كشريك تكنولوجي لتجهيز مشاريع عملائكم بالسقي الذكي والمستشعرات والمراقبة والإنارة الشمسية.',
     ARRAY['شركات','مهني','b2b','مشاريع','تكامل','سقي']::text[]),
    ('GARDEN_DESIGN', 'EN', 'B2B collaboration for landscaping professionals',
     'Landscaping firms, design studios, nurseries, and hospitality operators have a dedicated B2B workspace (/b2b). Morning Glory acts as a technology integration partner supplying smart irrigation, sensors, monitoring, and solar lighting for your clients'' projects.',
     ARRAY['b2b','professional','landscaper','nursery','integration','project']::text[]),

    ('GARDEN_DESIGN', 'FR', 'Utiliser l''éditeur Design 3D interactif',
     'L''éditeur Design 3D utilise Three.js (WebGL) : réglez les dimensions du jardin, ajoutez des plantes du catalogue, arbres, pergola, capteurs, zones d''irrigation et lampes solaires. Déplacez les éléments à la souris ou au doigt, tournez la caméra et sauvegardez le plan dans votre compte.',
     ARRAY['design 3d','threejs','plan','sauvegarde','navigation','webgl']::text[]),
    ('GARDEN_DESIGN', 'AR', 'استخدام مصمم الحدائق ثلاثي الأبعاد',
     'يعتمد مصمم الحدائق 3D على Three.js (WebGL): حدّد أبعاد الحديقة، أضف النباتات والأشجار والمظلة والمستشعرات ونقاط السقي والإنارة الشمسية، حرّك العناصر ودوّر الكاميرا ثم احفظ التصميم في حسابك.',
     ARRAY['تصميم','3d','خريطة','حفظ','تنقل']::text[]),
    ('GARDEN_DESIGN', 'EN', 'Using the interactive 3D garden designer',
     'The 3D Designer runs in WebGL with Three.js: set garden dimensions, add plants from the catalog, trees, pergola, sensors, irrigation zones, and solar lights. Drag elements to reposition, orbit the camera, and save your layout to PostgreSQL.',
     ARRAY['3d','design','threejs','layout','save','navigation']::text[]),

    ('CLIMATE_MOROCCO', 'FR', 'Sols et eau dans les 12 régions du Maroc',
     'La rubrique « Mon terrain / Régions du Maroc » présente les 12 régions administratives : zone climatique, sols dominants (texture, drainage, salinité), stress hydrique qualitatif, sources principales et méthodes d''économie d''eau (goutte-à-goutte, paillage). Les fiches non encore validées sur source officielle portent la mention « À vérifier ».',
     ARRAY['régions','maroc','sol','eau','bassins','stress hydrique']::text[]),
    ('CLIMATE_MOROCCO', 'AR', 'التربة والمياه في جهات المغرب الاثنتي عشرة',
     'يعرض قسم «أرضي / جهات المغرب» الجهات الـ 12: المناخ، أنواع التربة السائدة (القوام، الصرف، الملوحة)، الإجهاد المائي، مصادر المياه وطرق التوفير مثل السقي بالتنقيط. البيانات غير الموثقة بعد تحمل وسم «قيد التحقق».',
     ARRAY['جهات','المغرب','تربة','ماء','سقي بالتنقيط']::text[]),
    ('CLIMATE_MOROCCO', 'EN', 'Soils and water across Morocco''s 12 regions',
     'The "My land / Morocco regions" page covers all 12 administrative regions: climate zone, dominant soils (texture, drainage, salinity), qualitative water stress, main sources, and water-saving methods (drip irrigation, mulching). Entries not yet verified against official documents are marked "To verify".',
     ARRAY['regions','morocco','soil','water','stress','drip']::text[]),

    ('GENERAL', 'FR', 'Précautions santé, allergies et toxicité des plantes',
     'Certaines plantes ornementales présentent des risques : pollens allergisants (cyprès, olivier, graminées), latex irritant (euphorbes, ficus) ou toxicité par ingestion (laurier-rose, ricin, datura). Consultez les badges d''avertissement sur chaque fiche. Ces informations sont indicatives et ne remplacent jamais l''avis d''un médecin ou allergologue.',
     ARRAY['santé','allergie','asthme','toxique','enfants','animaux','pollen','latex']::text[]),
    ('GENERAL', 'AR', 'احتياطات الصحة والحساسية وسمية النباتات',
     'بعض نباتات الزينة قد تشكل مخاطر: حبوب اللقاح المسببة للحساسية (السرو، الزيتون، النجيليات)، العصارة المهيجة (الفربيون، الفيكس) أو السمية عند البلع (الدفلى، الخروع، الداتورة). راجع شارات التحذير في كل بطاقة. هذه المعلومات إرشادية ولا تعوّض أبداً رأي الطبيب.',
     ARRAY['صحة','حساسية','ربو','سمية','أطفال','حيوانات']::text[]),
    ('GENERAL', 'EN', 'Plant health precautions, allergies, and toxicity',
     'Some ornamental plants carry risks: allergenic pollen (cypress, olive, grasses), irritating sap/latex (euphorbia, ficus), or ingestion toxicity (oleander, castor bean, datura). Check warning badges on each plant page. This information is indicative and never replaces medical or allergy advice.',
     ARRAY['health','allergy','asthma','toxic','children','pets','pollen','latex']::text[]),

    ('IDENTIFICATION', 'FR', 'Analyse des plantes : mode informatif sans diagnostic IA actif',
     'Aucun modèle de vision IA n''est actuellement activé sur le serveur : le statut affiché reste MODEL_UNAVAILABLE et aucun diagnostic n''est inventé. Vous pouvez choisir une plante du catalogue ou utiliser le questionnaire guidé par symptômes pour obtenir une orientation informative.',
     ARRAY['analyse','scanner','ia','symptômes','model_unavailable','maladie']::text[]),
    ('IDENTIFICATION', 'AR', 'تحليل النباتات: وضع معلوماتي بدون تشخيص ذكاء اصطناعي مفعّل',
     'لا يوجد نموذج رؤية بالذكاء الاصطناعي مفعّل حالياً على الخادم، لذلك تبقى الحالة MODEL_UNAVAILABLE ولا يتم اختراع أي تشخيص. يمكنك اختيار نبتة من الدليل أو استخدام استبيان الأعراض للحصول على توجيه إرشادي.',
     ARRAY['تحليل','فحص','ذكاء','أعراض','مرض']::text[]),
    ('IDENTIFICATION', 'EN', 'Plant analysis: honest informational mode',
     'No AI vision model is currently active on the server, so the status stays MODEL_UNAVAILABLE and no diagnosis is ever fabricated. Select a catalog plant or use the guided symptom questionnaire for informational guidance only.',
     ARRAY['analysis','scanner','ai','symptoms','model_unavailable','disease']::text[]),

    ('SOIL', 'AR', 'التعرف على نوع التربة وتحسينها',
     'التربة الرملية خفيفة وجيدة الصرف، الطينية ثقيلة وتحتفظ بالماء، والطمية متوازنة. إضافة السماد العضوي (الكومبوست) تحسّن بنية أغلب أنواع التربة وتساعد على الاحتفاظ بالرطوبة بشكل متوازن.',
     ARRAY['تربة','رملية','طينية','كلسية','كومبوست']::text[]),
    ('SOIL', 'EN', 'Identifying and improving your soil',
     'Sandy soil is light and fast-draining, clay soil is heavy and retains water, and loamy soil balances both. Adding mature compost improves structure and moisture balance in almost every garden soil.',
     ARRAY['soil','sandy','clay','loamy','compost','drainage']::text[])
) AS v(topic, language, title, content, tags)
WHERE NOT EXISTS (
    SELECT 1 FROM chatbot_knowledge ck
    WHERE ck.language = v.language AND ck.title = v.title
);
