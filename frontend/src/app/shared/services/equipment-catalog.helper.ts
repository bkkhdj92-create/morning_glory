export type EquipmentCategory = 'CAPTEURS' | 'IRRIGATION' | 'ECLAIRAGE' | 'COMMUNICATION';
export type EquipmentStatus = 'UTILISE' | 'TESTE' | 'PROPOSE';

export interface EquipmentItem {
  id: string;
  nameFr: string;
  nameAr: string;
  nameEn: string;
  category: EquipmentCategory;
  categoryLabelFr: string;
  status: EquipmentStatus;
  statusLabelFr: string;
  statusDetailFr: string;
  image: string;
  imageCaptionFr: string;
  shortDescFr: string;
  functionFr: string;
  howItWorksFr: string;
  gardenUsefulnessFr: string;
  advantagesFr: string[];
  communicationFr: string;
  serviceCode: string;
  serviceNameFr: string;
}

export const EQUIPMENT_CATEGORIES: { code: '' | EquipmentCategory; labelFr: string; icon: string }[] = [
  { code: '', labelFr: 'Tous', icon: '✨' },
  { code: 'CAPTEURS', labelFr: 'Capteurs', icon: '📡' },
  { code: 'IRRIGATION', labelFr: 'Irrigation', icon: '💧' },
  { code: 'ECLAIRAGE', labelFr: 'Éclairage', icon: '☀️' },
  { code: 'COMMUNICATION', labelFr: 'Communication', icon: '📶' }
];

export const EQUIPMENT_CATALOG: EquipmentItem[] = [
  {
    id: 'soil-moisture-sensor',
    nameFr: 'Capteur d’humidité du sol',
    nameAr: 'مستشعر رطوبة التربة',
    nameEn: 'Soil Moisture Sensor',
    category: 'CAPTEURS',
    categoryLabelFr: 'Capteurs',
    status: 'UTILISE',
    statusLabelFr: 'Intégré (simulation active)',
    statusDetailFr: 'Modélisé dans la base PostgreSQL (type SOIL_MOISTURE) et suivi en direct via données simulées dans le tableau de bord.',
    image: '/assets/equipment/soil-moisture-sensor.jpg',
    imageCaptionFr: 'Illustration réaliste d’une sonde d’humidité plantée en pleine terre.',
    shortDescFr: 'Mesure le taux d’humidité de la terre au niveau des racines pour guider l’arrosage.',
    functionFr: 'Évaluer en continu l’humidité disponible dans le sol pour chaque zone du jardin.',
    howItWorksFr: 'La sonde est placée directement dans la terre près des racines. Elle mesure la teneur en eau du sol et envoie la valeur à la plateforme, qui la compare au seuil configuré pour la zone.',
    gardenUsefulnessFr: 'Permet d’éviter d’arroser une zone déjà humide et déclenche une alerte « sol sec » lorsque le seuil critique est franchi.',
    advantagesFr: [
      'Aide concrète à la décision avant chaque cycle d’arrosage',
      'Alertes automatiques en cas de sécheresse du sol',
      'Suivi de l’évolution sur 24 h par zone'
    ],
    communicationFr: 'Compatible avec l’API REST (/api/iot/...) et le pont MQTT prévu sur la plateforme (données actuellement simulées).',
    serviceCode: 'SENSORS_MONITORING',
    serviceNameFr: 'Capteurs et monitoring'
  },
  {
    id: 'temp-air-humidity-sensor',
    nameFr: 'Capteur de température et d’humidité de l’air',
    nameAr: 'مستشعر الحرارة ورطوبة الهواء',
    nameEn: 'Temperature & Air Humidity Sensor',
    category: 'CAPTEURS',
    categoryLabelFr: 'Capteurs',
    status: 'TESTE',
    statusLabelFr: 'Simulé / testé en logiciel',
    statusDetailFr: 'Les champs température (°C) et humidité relative (%) sont intégrés aux relevés de zone et affichés dans le suivi 24 h.',
    image: '/assets/equipment/temp-air-humidity-sensor.jpg',
    imageCaptionFr: 'Illustration réaliste d’un capteur thermo-hygrométrique d’extérieur.',
    shortDescFr: 'Surveille les conditions ambiantes du jardin pour mieux adapter les soins et l’arrosage.',
    functionFr: 'Suivre la température ambiante et l’humidité de l’air au fil de la journée.',
    howItWorksFr: 'Installé à l’abri du rayonnement direct, le boîtier relève périodiquement la température et le taux d’humidité atmosphérique, puis transmet ces mesures au tableau de bord.',
    gardenUsefulnessFr: 'Aide à repérer les pics de chaleur ou l’air trop sec afin d’arroser tôt le matin ou en fin de journée.',
    advantagesFr: [
      'Visualisation claire des conditions climatiques locales',
      'Meilleure anticipation du stress thermique des plantes',
      'Historique couplé aux courbes d’humidité du sol'
    ],
    communicationFr: 'Transmission HTTP REST / MQTT via une passerelle connectée (relevés actuellement simulés en mode démo).',
    serviceCode: 'SENSORS_MONITORING',
    serviceNameFr: 'Capteurs et monitoring'
  },
  {
    id: 'rain-sensor',
    nameFr: 'Capteur de pluie',
    nameAr: 'مستشعر الأمطار',
    nameEn: 'Rain Sensor',
    category: 'CAPTEURS',
    categoryLabelFr: 'Capteurs',
    status: 'PROPOSE',
    statusLabelFr: 'Proposé',
    statusDetailFr: 'Équipement proposé pour les installations réelles ; non encore modélisé comme entité dédiée dans le simulateur actuel.',
    image: '/assets/equipment/rain-sensor.jpg',
    imageCaptionFr: 'Illustration réaliste d’un capteur de pluie extérieur.',
    shortDescFr: 'Détecte les précipitations afin de suspendre ou reporter les cycles d’arrosage inutiles.',
    functionFr: 'Signaler la présence de pluie pour économiser l’eau lors des épisodes pluvieux.',
    howItWorksFr: 'Exposé à ciel ouvert, le capteur détecte l’eau de pluie (par contact ou godet basculant) et envoie un signal d’arrêt temporaire au contrôleur d’irrigation.',
    gardenUsefulnessFr: 'Empêche le déclenchement d’un arrosage automatique pendant ou juste après une averse.',
    advantagesFr: [
      'Réduction immédiate des arrosages superflus',
      'Protection contre l’excès d’eau au niveau des racines',
      'Complément simple à une irrigation par zones'
    ],
    communicationFr: 'Raccordement direct au contrôleur d’irrigation ou envoi sans fil via la passerelle Wi-Fi (en option).',
    serviceCode: 'SMART_IRRIGATION',
    serviceNameFr: 'Irrigation intelligente'
  },
  {
    id: 'water-level-sensor',
    nameFr: 'Capteur de niveau d’eau',
    nameAr: 'مستشعر مستوى المياه',
    nameEn: 'Water Level Sensor',
    category: 'CAPTEURS',
    categoryLabelFr: 'Capteurs',
    status: 'PROPOSE',
    statusLabelFr: 'Proposé',
    statusDetailFr: 'Technologie proposée pour les jardins équipés d’une citerne, d’un puits ou d’une réserve d’eau.',
    image: '/assets/equipment/water-level-sensor.jpg',
    imageCaptionFr: 'Illustration réaliste d’un capteur de niveau dans une cuve d’eau.',
    shortDescFr: 'Surveille la réserve d’eau disponible pour anticiper le remplissage et protéger la pompe.',
    functionFr: 'Mesurer la hauteur d’eau dans une cuve, un réservoir ou un récupérateur d’eau de pluie.',
    howItWorksFr: 'Placé en haut ou à l’intérieur de la réserve, le capteur évalue la distance jusqu’à la surface de l’eau et remonte le niveau observé vers la solution de suivi.',
    gardenUsefulnessFr: 'Évite de manquer d’eau en plein été et de faire fonctionner une pompe à vide.',
    advantagesFr: [
      'Meilleure gestion des réserves d’eau pluviale ou de stockage',
      'Prévention de la marche à sec des pompes',
      'Planification sereine de l’arrosage en période sèche'
    ],
    communicationFr: 'Peut être relié à une passerelle Wi-Fi ou au contrôleur d’irrigation pour déclencher des alertes de niveau bas.',
    serviceCode: 'SENSORS_MONITORING',
    serviceNameFr: 'Capteurs et monitoring'
  },
  {
    id: 'solenoid-valve',
    nameFr: 'Électrovanne connectée',
    nameAr: 'صمام كهرومغناطيسي ذكي',
    nameEn: 'Smart Solenoid Valve',
    category: 'IRRIGATION',
    categoryLabelFr: 'Irrigation',
    status: 'PROPOSE',
    statusLabelFr: 'Proposé',
    statusDetailFr: 'Composant matériel recommandé pour automatiser l’ouverture et la fermeture des zones sur site réel.',
    image: '/assets/equipment/solenoid-valve.jpg',
    imageCaptionFr: 'Illustration réaliste d’une électrovanne sur réseau de jardin.',
    shortDescFr: 'Ouvre ou ferme automatiquement l’arrivée d’eau d’une zone selon les consignes d’arrosage.',
    functionFr: 'Contrôler physiquement le passage de l’eau vers chaque circuit goutte-à-goutte.',
    howItWorksFr: 'Pilotée électriquement par un contrôleur d’irrigation, la vanne s’ouvre pendant la durée programmée puis se referme hermétiquement.',
    gardenUsefulnessFr: 'Permet de gérer indépendamment une pelouse, un potager et des arbustes avec des durées adaptées.',
    advantagesFr: [
      'Automatisation fiable par zone',
      'Coupure rapide en cas d’anomalie détectée',
      'Adaptée aux réseaux basse pression de jardin'
    ],
    communicationFr: 'Commandée par le contrôleur d’irrigation connecté à l’application Morning Glory.',
    serviceCode: 'SMART_IRRIGATION',
    serviceNameFr: 'Irrigation intelligente'
  },
  {
    id: 'smart-irrigation-controller',
    nameFr: 'Contrôleur d’irrigation intelligent',
    nameAr: 'وحدة تحكم ذكية في السقي',
    nameEn: 'Smart Irrigation Controller',
    category: 'IRRIGATION',
    categoryLabelFr: 'Irrigation',
    status: 'TESTE',
    statusLabelFr: 'Logique testée (simulation)',
    statusDetailFr: 'Les règles d’arrosage manuel/automatique et les seuils par zone sont implémentés en logiciel ; le boîtier physique reste en option.',
    image: '/assets/equipment/smart-irrigation-controller.jpg',
    imageCaptionFr: 'Illustration réaliste d’un boîtier contrôleur d’irrigation mural.',
    shortDescFr: 'Orchestre les cycles d’arrosage manuels et automatiques sur une ou plusieurs zones.',
    functionFr: 'Piloter la durée et le déclenchement des électrovannes à partir des règles définies.',
    howItWorksFr: 'Il reçoit les consignes (programmation ou ordre manuel depuis l’application) ainsi que les seuils d’humidité des capteurs pour décider quand ouvrir chaque zone.',
    gardenUsefulnessFr: 'Centralise l’arrosage du jardin et conserve l’historique des cycles exécutés.',
    advantagesFr: [
      'Pilotage manuel ou basé sur des seuils d’humidité',
      'Historique des volumes et durées d’arrosage',
      'Gestion multi-zones depuis une interface unique'
    ],
    communicationFr: 'Wi-Fi / HTTP REST vers le backend Morning Glory (logique active côté serveur, boîtier physique en option).',
    serviceCode: 'SMART_IRRIGATION',
    serviceNameFr: 'Irrigation intelligente'
  },
  {
    id: 'drip-irrigation',
    nameFr: 'Système d’irrigation goutte-à-goutte',
    nameAr: 'نظام السقي بالتنقيط',
    nameEn: 'Drip Irrigation System',
    category: 'IRRIGATION',
    categoryLabelFr: 'Irrigation',
    status: 'UTILISE',
    statusLabelFr: 'Recommandé & intégré au Design 3D',
    statusDetailFr: 'Élément présent dans le concepteur 3D Three.js et au cœur des prestations d’irrigation intelligente Morning Glory.',
    image: '/assets/equipment/drip-irrigation.jpg',
    imageCaptionFr: 'Illustration réaliste d’une ligne goutte-à-goutte au pied des plantes.',
    shortDescFr: 'Apporte l’eau lentement et directement au pied des plantes pour limiter l’évaporation.',
    functionFr: 'Distribuer l’eau de façon ciblée au niveau racinaire sur chaque massif ou haie.',
    howItWorksFr: 'Un réseau de tuyaux fins munis de goutteurs délivre de faibles débits réguliers directement au sol, sans mouiller le feuillage.',
    gardenUsefulnessFr: 'Particulièrement adapté au climat marocain et aux jardins soucieux de réduire les pertes d’eau.',
    advantagesFr: [
      'Limite l’évaporation et le ruissellement',
      'Réduit les risques de maladies liées au feuillage humide',
      'Facilement adaptable aux massifs, arbres et potagers'
    ],
    communicationFr: 'Équipement hydraulique passif, piloté en amont par un contrôleur et des électrovannes connectées.',
    serviceCode: 'SMART_IRRIGATION',
    serviceNameFr: 'Irrigation intelligente'
  },
  {
    id: 'water-leak-detector',
    nameFr: 'Détecteur de fuite d’eau (débitmètre)',
    nameAr: 'كاشف تسرب المياه (عداد التدفق)',
    nameEn: 'Water Leak Detector (Flow Meter)',
    category: 'IRRIGATION',
    categoryLabelFr: 'Irrigation',
    status: 'UTILISE',
    statusLabelFr: 'Intégré (simulation active)',
    statusDetailFr: 'Modélisé dans le backend (type FLOW_METER et alerte WATER_LEAK) avec scénario de simulation testable depuis le tableau de bord.',
    image: '/assets/equipment/water-leak-detector.jpg',
    imageCaptionFr: 'Illustration réaliste d’un détecteur de fuite et débitmètre de jardin.',
    shortDescFr: 'Repère un débit d’eau anormal hors cycle d’arrosage et génère une alerte critique.',
    functionFr: 'Détecter les fuites sur les canalisations d’irrigation ou les raccords défectueux.',
    howItWorksFr: 'Installé sur la conduite principale, le débitmètre compare le débit mesuré aux cycles d’arrosage autorisés et alerte en cas d’écoulement inattendu.',
    gardenUsefulnessFr: 'Évite les pertes d’eau invisibles et prévient les dégâts sur le terrain ou les murs.',
    advantagesFr: [
      'Alerte rapide en cas de débit anormal',
      'Suivi indicatif des volumes consommés',
      'Scénario déjà testable dans l’espace Jardin intelligent'
    ],
    communicationFr: 'Envoi vers l’API REST / MQTT de la plateforme (scénario simulé actuellement dans le logiciel).',
    serviceCode: 'SMART_IRRIGATION',
    serviceNameFr: 'Irrigation intelligente'
  },
  {
    id: 'water-pump',
    nameFr: 'Pompe à eau',
    nameAr: 'مضخة المياه',
    nameEn: 'Water Pump',
    category: 'IRRIGATION',
    categoryLabelFr: 'Irrigation',
    status: 'PROPOSE',
    statusLabelFr: 'Proposé',
    statusDetailFr: 'Équipement optionnel dimensionné uniquement lorsque le site dispose d’un puits, d’une citerne ou d’une faible pression.',
    image: '/assets/equipment/water-pump.jpg',
    imageCaptionFr: 'Photo réelle de pompe de jardin — SeppVei, domaine public (Wikimedia Commons).',
    shortDescFr: 'Assure la circulation et la mise en pression de l’eau depuis une réserve ou un puits.',
    functionFr: 'Alimenter le réseau d’irrigation lorsque la pression gravitaire ne suffit pas.',
    howItWorksFr: 'La pompe aspire l’eau d’une réserve ou d’un forage et la refoule vers les lignes d’irrigation selon le besoin du circuit.',
    gardenUsefulnessFr: 'Indispensable sur les grands terrains, les jardins en pente ou alimentés par une citerne.',
    advantagesFr: [
      'Pression adaptée au goutte-à-goutte sur plusieurs zones',
      'Exploitation facilitée des réserves d’eau stockées',
      'Peut être couplée à une sécurité de niveau d’eau'
    ],
    communicationFr: 'Pilotable via un relais ou contrôleur connecté (non encore intégré au simulateur logiciel).',
    serviceCode: 'SMART_IRRIGATION',
    serviceNameFr: 'Irrigation intelligente'
  },
  {
    id: 'solar-light',
    nameFr: 'Éclairage solaire intelligent',
    nameAr: 'إنارة شمسية ذكية',
    nameEn: 'Smart Solar Lighting',
    category: 'ECLAIRAGE',
    categoryLabelFr: 'Éclairage',
    status: 'UTILISE',
    statusLabelFr: 'Intégré au Design 3D & Services',
    statusDetailFr: 'Modèle 3D interactif disponible dans l’éditeur Three.js et prestation active dans le catalogue des services.',
    image: '/assets/equipment/solar-light.jpg',
    imageCaptionFr: 'Illustration réaliste de balises solaires LED pour allées et terrasses.',
    shortDescFr: 'Met en valeur les allées et terrasses grâce à des balises LED alimentées par le soleil.',
    functionFr: 'Éclairer les extérieurs la nuit de manière autonome et économe en énergie.',
    howItWorksFr: 'Un mini-panneau solaire recharge la batterie intégrée le jour. Au crépuscule, la balise s’allume automatiquement grâce à un capteur de luminosité.',
    gardenUsefulnessFr: 'Améliore le confort, la sécurité des cheminements et l’ambiance botanique en soirée.',
    advantagesFr: [
      'Installation simple sans tranchées électriques lourdes',
      'Recharge naturelle à l’énergie solaire',
      'Prévisualisable dans le concepteur de jardin 3D'
    ],
    communicationFr: 'Généralement autonome (détecteur crépusculaire) ; pilotage groupé possible en option selon le modèle choisi.',
    serviceCode: 'SOLAR_LIGHTING',
    serviceNameFr: 'Éclairage solaire'
  },
  {
    id: 'wifi-gateway',
    nameFr: 'Passerelle de communication Wi-Fi',
    nameAr: 'بوابة اتصال Wi-Fi',
    nameEn: 'Wi-Fi Communication Gateway',
    category: 'COMMUNICATION',
    categoryLabelFr: 'Communication',
    status: 'TESTE',
    statusLabelFr: 'Architecture testée en API',
    statusDetailFr: 'Le backend accepte les protocoles HTTP_REST et MQTT_BRIDGE avec clé d’authentification deviceApiKey.',
    image: '/assets/equipment/wifi-gateway.jpg',
    imageCaptionFr: 'Illustration réaliste d’une passerelle Wi-Fi / ESP32 pour jardin connecté.',
    shortDescFr: 'Relie les capteurs et contrôleurs du jardin à l’application Morning Glory.',
    functionFr: 'Centraliser et transmettre de façon sécurisée les relevés et commandes entre le terrain et le serveur.',
    howItWorksFr: 'Placée à portée du réseau Wi-Fi, la passerelle collecte les données des sondes du jardin puis les envoie vers l’API sécurisée Morning Glory.',
    gardenUsefulnessFr: 'Permet de suivre le jardin et d’envoyer des commandes à distance depuis son téléphone ou ordinateur.',
    advantagesFr: [
      'Point de connexion unique pour plusieurs capteurs',
      'Authentification par clé d’appareil prévue côté serveur',
      'Évolutive pour ajouter de nouvelles zones'
    ],
    communicationFr: 'Wi-Fi vers API HTTPS REST ou pont MQTT (authentifié par clé appareil).',
    serviceCode: 'TECH_INTEGRATION',
    serviceNameFr: 'Intégration technologique'
  },
  {
    id: 'weather-station',
    nameFr: 'Station météo connectée',
    nameAr: 'محطة طقس متصلة',
    nameEn: 'Connected Weather Station',
    category: 'CAPTEURS',
    categoryLabelFr: 'Capteurs',
    status: 'PROPOSE',
    statusLabelFr: 'Proposé',
    statusDetailFr: 'Type WEATHER_STATION pris en charge par le schéma backend ; matériel proposé en option pour grands jardins et projets B2B.',
    image: '/assets/equipment/weather-station.jpg',
    imageCaptionFr: 'Illustration réaliste d’une station météo extérieure compacte.',
    shortDescFr: 'Regroupe les mesures climatiques locales (vent, pluie, température, luminosité) pour affiner la gestion.',
    functionFr: 'Fournir un suivi météo localisé utile aux grands espaces verts, hôtels et domaines.',
    howItWorksFr: 'Installée sur un mât dégagé, la station combine plusieurs capteurs météo et transmet les observations locales vers la plateforme.',
    gardenUsefulnessFr: 'Permet d’adapter l’entretien et l’arrosage au microclimat réel du site plutôt qu’à une prévision générique.',
    advantagesFr: [
      'Données locales précises pour les grands projets B2B et villas',
      'Anticipation du vent, des fortes chaleurs et de la pluie',
      'Intégration prévue dans le modèle DeviceDto du backend'
    ],
    communicationFr: 'HTTP REST / MQTT via Wi-Fi ou passerelle dédiée (en option sur devis).',
    serviceCode: 'SENSORS_MONITORING',
    serviceNameFr: 'Capteurs et monitoring'
  }
];
