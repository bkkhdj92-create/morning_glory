import { ServiceDto } from '../../core/models/api.models';

export interface ServiceDisplayExtra {
  image: string;
  imageLabel: string;
  howItWorks: string[];
  benefits: string[];
  equipment: string[];
}

const SERVICE_EXTRAS_BY_CODE: Record<string, ServiceDisplayExtra> = {
  GARDEN_CREATION: {
    image: '/assets/images/hero-garden.jpg',
    imageLabel: 'Illustration de jardin aménagé',
    howItWorks: [
      'Analyse du terrain, de l’exposition et des préférences esthétiques.',
      'Conception du plan (compatible avec l’éditeur 3D Three.js).',
      'Sélection de plantes adaptées à votre région et plantation soignée.'
    ],
    benefits: [
      'Espace vert cohérent, durable et facile à entretenir.',
      'Choix végétal réfléchi pour limiter la consommation d’eau.'
    ],
    equipment: ['Plan d’aménagement numérique', 'Sélection botanique régionale', 'Pré-équipement irrigation & capteurs']
  },
  GARDEN_MODERNIZATION: {
    image: '/assets/images/garden-3d-preview.jpg',
    imageLabel: 'Illustration de réaménagement',
    howItWorks: [
      'Audit de l’existant (plantes, irrigation, zones sèches ou ombragées).',
      'Proposition d’optimisation esthétique et technique.',
      'Remplacement ciblé et ajout progressif de solutions connectées.'
    ],
    benefits: [
      'Valorisation d’un jardin existant sans tout refaire.',
      'Meilleur confort d’usage et gestion hydrique simplifiée.'
    ],
    equipment: ['Zonage numérique', 'Paillage & amendements', 'Modules d’automatisation']
  },
  SMART_IRRIGATION: {
    image: '/assets/images/hero-garden.jpg',
    imageLabel: 'Illustration d’arrosage par zones',
    howItWorks: [
      'Découpage du jardin en zones selon les besoins en eau des plantes.',
      'Mise en place d’un réseau goutte-à-goutte adapté.',
      'Pilotage manuel ou automatique selon l’humidité du sol mesurée.'
    ],
    benefits: [
      'Réduction du gaspillage d’eau et arrosage ciblé au pied des plantes.',
      'Suivi clair depuis le tableau de bord Morning Glory.'
    ],
    equipment: ['Lignes goutte-à-goutte', 'Électrovannes de zone', 'Programmateur / passerelle connectée']
  },
  SENSORS_MONITORING: {
    image: '/assets/images/garden-3d-preview.jpg',
    imageLabel: 'Illustration de suivi connecté',
    howItWorks: [
      'Implantation des sondes aux emplacements représentatifs de chaque zone.',
      'Connexion des capteurs au tableau de bord Morning Glory.',
      'Alertes de sol sec ou d’anomalie de débit et suivi des courbes.'
    ],
    benefits: [
      'Visibilité continue sur l’état réel de vos zones vertes.',
      'Aide à la décision pour arroser au bon moment.'
    ],
    equipment: ['Sondes d’humidité du sol', 'Capteurs température / air', 'Débitmètre et passerelle ESP32']
  },
  SOLAR_LIGHTING: {
    image: '/assets/images/hero-garden.jpg',
    imageLabel: 'Illustration d’éclairage extérieur',
    howItWorks: [
      'Repérage des allées, terrasses et massifs à mettre en valeur.',
      'Positionnement de balises solaires selon l’ensoleillement diurne.',
      'Mise en service autonome sans lourds travaux de câblage.'
    ],
    benefits: [
      'Ambiance élégante en soirée et sécurité des cheminements.',
      'Consommation électrique réduite grâce à l’énergie solaire.'
    ],
    equipment: ['Balises LED solaires extérieures', 'Capteurs crépusculaires', 'Panneaux photovoltaïques intégrés']
  },
  TECH_INTEGRATION: {
    image: '/assets/images/garden-3d-preview.jpg',
    imageLabel: 'Illustration d’intégration B2B',
    howItWorks: [
      'Échange technique sur le projet de votre client et ses contraintes terrain.',
      'Définition de l’architecture (irrigation, capteurs, solaire, monitoring).',
      'Accompagnement à l’installation et suivi des demandes depuis l’espace B2B.'
    ],
    benefits: [
      'Complément technologique clé en main pour les paysagistes, bureaux d’études et pépinières.',
      'Suivi centralisé des statuts et de l’historique de chaque projet client.'
    ],
    equipment: ['Kit capteurs multi-zones', 'Architecture irrigation intelligente', 'Accès espace Pro B2B & conception 3D']
  },
  MAINTENANCE: {
    image: '/assets/images/plant-hydrangea.jpg',
    imageLabel: 'Illustration d’entretien végétal',
    howItWorks: [
      'Planification d’une visite adaptée à la saison et aux espèces présentes.',
      'Taille, nettoyage, désherbage et contrôle des goutteurs.',
      'Compte rendu synthétique des points d’attention.'
    ],
    benefits: [
      'Préservation de la santé des plantes et de l’esthétique du jardin.',
      'Vérification préventive du bon fonctionnement de l’irrigation.'
    ],
    equipment: ['Outillage de taille adapté', 'Contrôle goutte-à-goutte', 'Recommandations botaniques']
  },
  SITE_DIAGNOSIS: {
    image: '/assets/images/plant-hydrangea.jpg',
    imageLabel: 'Illustration de diagnostic terrain',
    howItWorks: [
      'Visite sur site pour observer le sol, le drainage et l’ensoleillement.',
      'Évaluation des ressources en eau et des plantes existantes.',
      'Remise de recommandations prioritaires pour le projet.'
    ],
    benefits: [
      'Base fiable avant tout investissement en plantation ou technologie.',
      'Orientation vers les plantes les plus adaptées au contexte local.'
    ],
    equipment: ['Grille d’observation terrain', 'Fiche de recommandations', 'Pré-dimensionnement des équipements']
  }
};

const DEFAULT_EXTRA: ServiceDisplayExtra = {
  image: '/assets/images/hero-garden.jpg',
  imageLabel: 'Illustration Morning Glory',
  howItWorks: [
    'Prise de connaissance de votre besoin via le formulaire de demande.',
    'Étude technique par l’équipe Morning Glory.',
    'Planification et suivi complet depuis votre espace.'
  ],
  benefits: ['Accompagnement personnalisé adapté à votre espace vert.'],
  equipment: ['Définis selon les caractéristiques du terrain.']
};

export function resolveServiceIcon(icon?: string | null): string {
  if (!icon) return '🌿';
  const trimmed = icon.trim();
  const map: Record<string, string> = {
    trees: '🌳',
    sparkles: '✨',
    droplets: '💧',
    radio: '📡',
    sun: '☀️',
    cpu: '🤝',
    wrench: '🛠️',
    search: '🔍'
  };
  return map[trimmed.toLowerCase()] || trimmed;
}

export function getServiceExtra(service: ServiceDto): ServiceDisplayExtra {
  return SERVICE_EXTRAS_BY_CODE[service.code] || DEFAULT_EXTRA;
}
