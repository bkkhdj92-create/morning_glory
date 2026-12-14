export type Role = 'ROLE_USER' | 'ROLE_ADMIN';
export type LanguagePref = 'FR' | 'AR';

export interface AuthResponse {
  token: string;
  role: Role;
  fullName: string;
  email: string;
  languagePref: LanguagePref;
}

export interface GardenDto {
  id: number;
  name: string;
  city: string;
  surfaceM2: number;
  zoneCount: number;
  activeAlertsCount: number;
  createdAt: string;
}

export interface DeviceDto {
  id: number;
  zoneId: number;
  zoneName: string;
  gardenName: string;
  ownerEmail: string;
  deviceUid: string;
  deviceType: 'SOIL_MOISTURE' | 'FLOW_METER' | 'WEATHER_STATION' | 'IP_CAMERA';
  protocol: 'HTTP_REST' | 'MQTT_BRIDGE' | 'RTSP_STREAM';
  streamUrl?: string;
  deviceApiKey?: string;
  status: 'ONLINE' | 'OFFLINE' | 'MAINTENANCE';
  lastSeenAt?: string;
}

export interface ZoneTelemetryDto {
  id: number;
  name: string;
  soilType: string;
  moistureThreshold: number;
  autoIrrigationEnabled: boolean;
  latestSoilMoisturePct: number;
  latestTemperatureC: number;
  latestAirHumidityPct: number;
  latestWaterFlowLpm: number;
  lastReadingAt: string;
  devices: DeviceDto[];
}

export interface AlertDto {
  id: number;
  gardenId: number;
  zoneId?: number;
  zoneName?: string;
  alertType: 'DRY_SOIL' | 'WATER_LEAK' | 'DEVICE_OFFLINE' | 'PLANT_DISEASE';
  severity: 'INFO' | 'WARNING' | 'CRITICAL';
  message: string;
  resolved: boolean;
  createdAt: string;
}

export interface SensorPointDto {
  recordedAt: string;
  zoneId: number;
  zoneName: string;
  soilMoisturePct: number;
  temperatureC: number;
  airHumidityPct: number;
  waterFlowLpm: number;
}

export interface DailyWaterPointDto {
  day: string;
  zoneName: string;
  liters: number;
}

export interface IrrigationLogDto {
  id: number;
  zoneId: number;
  zoneName: string;
  triggerType: 'MANUAL' | 'AUTO_RULE' | 'AI_RECOMMENDATION';
  durationSeconds: number;
  waterUsedLiters: number;
  createdAt: string;
}

export interface GardenPlantDto {
  id: number;
  plantId: number;
  nameFr: string;
  nameAr: string;
  scientificName: string;
  imageUrl: string;
  zoneName?: string;
  quantity: number;
  plantedAt: string;
}

export interface DashboardResponse {
  garden: GardenDto;
  zones: ZoneTelemetryDto[];
  activeAlerts: AlertDto[];
  history24h: SensorPointDto[];
  water7d: DailyWaterPointDto[];
  recentIrrigations: IrrigationLogDto[];
  gardenPlants: GardenPlantDto[];
  totalWater7dLiters: number;
  estimatedSavingsMad: number;
  waterSavingsPercent: number;
}

export interface WaterReportResponse {
  gardenId: number;
  gardenName: string;
  smartWaterUsedLiters: number;
  traditionalEstimatedLiters: number;
  litersSaved: number;
  savingsPercent: number;
  estimatedSavingsMad: number;
  dailyBreakdown: DailyWaterPointDto[];
  logs: IrrigationLogDto[];
}

export interface PlantDto {
  id: number;
  nameFr: string;
  nameAr: string;
  scientificName: string;
  category: 'FLEUR' | 'ARBUSTE' | 'ARBRE' | 'AROMATIQUE' | 'GAZON';
  waterNeed: 'FAIBLE' | 'MOYEN' | 'ELEVE';
  sunExposure: string;
  climateSuitability: string;
  description: string;
  careTips: string;
  imageUrl: string;
  priceMad: number;
}

export interface GardenerRequestDto {
  id: number;
  userId: number;
  clientName: string;
  clientPhone?: string;
  gardenId: number;
  gardenName: string;
  gardenCity: string;
  serviceType: 'INSTALLATION_IOT' | 'ENTRETIEN' | 'DIAGNOSTIC_TERRAIN' | 'PLANTATION';
  preferredDate: string;
  notes?: string;
  status: 'PENDING' | 'ASSIGNED' | 'IN_PROGRESS' | 'COMPLETED' | 'CANCELLED';
  assignedGardenerName?: string;
  createdAt: string;
}

export interface ChatMessageDto {
  id: number;
  sender: 'USER' | 'BOT';
  messageText: string;
  createdAt: string;
}

export interface ChatReplyResponse {
  userMessage: ChatMessageDto;
  botMessage: ChatMessageDto;
  gardenContextSummary: string;
  suggestGardenerAction: boolean;
}

export interface CameraDiagnosisResponse {
  status: string;
  healthLabel: string;
  detectedCondition: string;
  confidencePct: number;
  treatmentAdvice: string;
  alertCreated: boolean;
  analyzedAt: string;
}

export interface AdminStatsDto {
  totalUsers: number;
  totalGardens: number;
  onlineDevices: number;
  totalDevices: number;
  criticalAlerts: number;
  openAlerts: number;
  pendingGardenerRequests: number;
  totalWaterManagedLiters: number;
  estimatedWaterSavedLiters: number;
  growthSeries: { label: string; gardens: number; litersSaved: number }[];
}

export interface AdminUserDto {
  id: number;
  fullName: string;
  email: string;
  phone?: string;
  city: string;
  role: Role;
  enabled: boolean;
  gardenCount: number;
  createdAt: string;
}
