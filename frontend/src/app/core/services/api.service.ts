import { Injectable } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';
import {
  AdminStatsDto,
  AdminUserDto,
  AiModelStatusDto,
  AlertDto,
  BotanicalDiseaseDto,
  BotanicalPlantDetailDto,
  BotanicalPlantSummaryDto,
  CameraDiagnosisResponse,
  ChatMessageDto,
  ChatReplyResponse,
  CityDto,
  CreateServiceRequestDto,
  DashboardResponse,
  DeviceDto,
  DiagnosisHistoryDto,
  ExtendedStatsDto,
  GardenDesignDto,
  GardenDto,
  GardenPlantDto,
  GardenerRequestDto,
  IrrigationLogDto,
  PlantDto,
  PlantExtrasDto,
  PlantV2SummaryDto,
  ProProfileDto,
  RegionDetailDto,
  RegionSummaryDto,
  SaveServiceRequest,
  ServiceDto,
  ServiceRequestDto,
  SoilDto,
  UpdateAdminServiceRequestDto,
  UpdateProProfileRequest,
  WaterReportResponse,
  ZoneTelemetryDto
} from '../models/api.models';

@Injectable({ providedIn: 'root' })
export class ApiService {
  constructor(private http: HttpClient) {}

  // Catalogue public
  getPlants(filters?: { category?: string; waterNeed?: string; q?: string }): Observable<PlantDto[]> {
    let params = new HttpParams();
    if (filters?.category) params = params.set('category', filters.category);
    if (filters?.waterNeed) params = params.set('waterNeed', filters.waterNeed);
    if (filters?.q) params = params.set('q', filters.q);
    return this.http.get<PlantDto[]>('/api/plants', { params });
  }

  // Espace Client
  getGardens(): Observable<GardenDto[]> {
    return this.http.get<GardenDto[]>('/api/client/gardens');
  }

  createGarden(payload: { name: string; city: string; surfaceM2: number }): Observable<GardenDto> {
    return this.http.post<GardenDto>('/api/client/gardens', payload);
  }

  createZone(gardenId: number, payload: { name: string; soilType: string; moistureThreshold: number; autoIrrigationEnabled: boolean }): Observable<ZoneTelemetryDto> {
    return this.http.post<ZoneTelemetryDto>(`/api/client/gardens/${gardenId}/zones`, payload);
  }

  updateZoneSettings(zoneId: number, payload: { moistureThreshold?: number; autoIrrigationEnabled?: boolean }): Observable<ZoneTelemetryDto> {
    return this.http.patch<ZoneTelemetryDto>(`/api/client/zones/${zoneId}`, payload);
  }

  getDashboard(gardenId: number): Observable<DashboardResponse> {
    return this.http.get<DashboardResponse>(`/api/client/dashboard/${gardenId}`);
  }

  irrigateZone(zoneId: number, durationSeconds: number): Observable<IrrigationLogDto> {
    return this.http.post<IrrigationLogDto>(`/api/client/zones/${zoneId}/irrigate`, { durationSeconds });
  }

  resolveAlert(alertId: number): Observable<AlertDto> {
    return this.http.patch<AlertDto>(`/api/client/alerts/${alertId}/resolve`, {});
  }

  getWaterReport(gardenId: number): Observable<WaterReportResponse> {
    return this.http.get<WaterReportResponse>(`/api/client/water-report/${gardenId}`);
  }

  getClientDevices(): Observable<DeviceDto[]> {
    return this.http.get<DeviceDto[]>('/api/client/devices');
  }

  addClientDevice(payload: {
    zoneId: number;
    deviceUid: string;
    deviceType: string;
    protocol: string;
    streamUrl?: string;
  }): Observable<DeviceDto> {
    return this.http.post<DeviceDto>('/api/client/devices', payload);
  }

  addPlantToGarden(payload: { gardenId: number; zoneId?: number; plantId: number; quantity: number }): Observable<GardenPlantDto> {
    return this.http.post<GardenPlantDto>('/api/client/garden-plants', payload);
  }

  getClientGardenerRequests(): Observable<GardenerRequestDto[]> {
    return this.http.get<GardenerRequestDto[]>('/api/client/gardener-requests');
  }

  createGardenerRequest(payload: {
    gardenId: number;
    serviceType: string;
    preferredDate: string;
    notes?: string;
  }): Observable<GardenerRequestDto> {
    return this.http.post<GardenerRequestDto>('/api/client/gardener-requests', payload);
  }

  // IoT Simulator & Camera AI
  simulateScenario(zoneId: number, scenario: 'DRY_SOIL' | 'WATER_LEAK'): Observable<unknown> {
    return this.http.post('/api/iot/simulate/scenario', { zoneId, scenario });
  }

  analyzePlantImage(gardenId: number, file?: File, frameSource?: string, zoneId?: number): Observable<CameraDiagnosisResponse> {
    const form = new FormData();
    form.append('gardenId', String(gardenId));
    if (zoneId) form.append('zoneId', String(zoneId));
    if (frameSource) form.append('frameSource', frameSource);
    if (file) form.append('image', file);
    return this.http.post<CameraDiagnosisResponse>('/api/iot/cameras/analyze', form);
  }

  // Chatbot IA
  getChatHistory(): Observable<ChatMessageDto[]> {
    return this.http.get<ChatMessageDto[]>('/api/chat/history');
  }

  getChatContext(gardenId?: number): Observable<{ primaryGardenName: string; zoneCount: number; summary: string }> {
    const params = gardenId ? new HttpParams().set('gardenId', gardenId) : undefined;
    return this.http.get<{ primaryGardenName: string; zoneCount: number; summary: string }>('/api/chat/context', { params });
  }

  sendChatMessage(message: string, gardenId?: number): Observable<ChatReplyResponse> {
    return this.http.post<ChatReplyResponse>('/api/chat/message', { message, gardenId });
  }

  // Admin
  getAdminStats(): Observable<AdminStatsDto> {
    return this.http.get<AdminStatsDto>('/api/admin/stats');
  }

  getAdminUsers(): Observable<AdminUserDto[]> {
    return this.http.get<AdminUserDto[]>('/api/admin/users');
  }

  updateAdminUser(id: number, payload: { role?: string; enabled?: boolean }): Observable<AdminUserDto> {
    return this.http.put<AdminUserDto>(`/api/admin/users/${id}`, payload);
  }

  deleteAdminUser(id: number): Observable<void> {
    return this.http.delete<void>(`/api/admin/users/${id}`);
  }

  createAdminPlant(payload: Omit<PlantDto, 'id'>): Observable<PlantDto> {
    return this.http.post<PlantDto>('/api/admin/plants', payload);
  }

  updateAdminPlant(id: number, payload: Omit<PlantDto, 'id'>): Observable<PlantDto> {
    return this.http.put<PlantDto>(`/api/admin/plants/${id}`, payload);
  }

  deleteAdminPlant(id: number): Observable<void> {
    return this.http.delete<void>(`/api/admin/plants/${id}`);
  }

  getAdminGardenerRequests(): Observable<GardenerRequestDto[]> {
    return this.http.get<GardenerRequestDto[]>('/api/admin/gardener-requests');
  }

  updateAdminGardenerRequest(id: number, payload: { status: string; assignedGardenerName?: string }): Observable<GardenerRequestDto> {
    return this.http.put<GardenerRequestDto>(`/api/admin/gardener-requests/${id}`, payload);
  }

  getAdminDevices(): Observable<DeviceDto[]> {
    return this.http.get<DeviceDto[]>('/api/admin/devices');
  }

  createAdminDevice(payload: {
    zoneId: number;
    deviceUid: string;
    deviceType: string;
    protocol: string;
    streamUrl?: string;
  }): Observable<DeviceDto> {
    return this.http.post<DeviceDto>('/api/admin/devices', payload);
  }

  updateAdminDevice(id: number, payload: { status?: string; protocol?: string; streamUrl?: string }): Observable<DeviceDto> {
    return this.http.put<DeviceDto>(`/api/admin/devices/${id}`, payload);
  }

  // Garden Extras (update/delete, plants delete, designs CRUD)
  updateGarden(id: number, payload: { name: string; city: string; surfaceM2: number }): Observable<GardenDto> {
    return this.http.put<GardenDto>(`/api/client/gardens/${id}`, payload);
  }

  deleteGarden(id: number): Observable<void> {
    return this.http.delete<void>(`/api/client/gardens/${id}`);
  }

  deleteZone(zoneId: number): Observable<void> {
    return this.http.delete<void>(`/api/client/zones/${zoneId}`);
  }

  deleteGardenPlant(id: number): Observable<void> {
    return this.http.delete<void>(`/api/client/garden-plants/${id}`);
  }

  getGardenDesigns(gardenId?: number): Observable<GardenDesignDto[]> {
    const params = gardenId ? new HttpParams().set('gardenId', gardenId) : undefined;
    return this.http.get<GardenDesignDto[]>('/api/client/garden-designs', { params });
  }

  createGardenDesign(payload: { gardenId: number; name: string; notes?: string; layout: any }): Observable<GardenDesignDto> {
    return this.http.post<GardenDesignDto>('/api/client/garden-designs', payload);
  }

  updateGardenDesign(id: number, payload: { name?: string; notes?: string; layout?: any }): Observable<any> {
    return this.http.put(`/api/client/garden-designs/${id}`, payload);
  }

  deleteGardenDesign(id: number): Observable<void> {
    return this.http.delete<void>(`/api/client/garden-designs/${id}`);
  }

  // Botanical Knowledge Base (PostgreSQL V4-V12 tables)
  getBotanicalPlants(filters?: { category?: string; waterNeed?: string; sunLevel?: string; q?: string }): Observable<BotanicalPlantSummaryDto[]> {
    let params = new HttpParams();
    if (filters?.category) params = params.set('category', filters.category);
    if (filters?.waterNeed) params = params.set('waterNeed', filters.waterNeed);
    if (filters?.sunLevel) params = params.set('sunLevel', filters.sunLevel);
    if (filters?.q) params = params.set('q', filters.q);
    return this.http.get<BotanicalPlantSummaryDto[]>('/api/botanical/plants', { params });
  }

  getBotanicalPlantDetail(id: number): Observable<BotanicalPlantDetailDto> {
    return this.http.get<BotanicalPlantDetailDto>(`/api/botanical/plants/${id}`);
  }

  getBotanicalCategories(): Observable<{ code: string; nameFr: string; nameAr: string; nameEn: string }[]> {
    return this.http.get<{ code: string; nameFr: string; nameAr: string; nameEn: string }[]>('/api/botanical/categories');
  }

  getBotanicalCities(): Observable<CityDto[]> {
    return this.http.get<CityDto[]>('/api/botanical/cities');
  }

  getBotanicalDiseases(q?: string): Observable<BotanicalDiseaseDto[]> {
    const params = q ? new HttpParams().set('q', q) : undefined;
    return this.http.get<BotanicalDiseaseDto[]>('/api/botanical/diseases', { params });
  }

  getAiModelsStatus(): Observable<AiModelStatusDto[]> {
    return this.http.get<AiModelStatusDto[]>('/api/botanical/ai-status');
  }

  getDiagnosisHistory(): Observable<DiagnosisHistoryDto[]> {
    return this.http.get<DiagnosisHistoryDto[]>('/api/iot/cameras/history');
  }

  // Admin Diseases & Extended Stats
  getAdminExtendedStats(): Observable<ExtendedStatsDto> {
    return this.http.get<ExtendedStatsDto>('/api/admin/extended-stats');
  }

  getAdminDiseases(q?: string): Observable<BotanicalDiseaseDto[]> {
    const params = q ? new HttpParams().set('q', q) : undefined;
    return this.http.get<BotanicalDiseaseDto[]>('/api/admin/diseases', { params });
  }

  createAdminDisease(payload: Partial<BotanicalDiseaseDto>): Observable<any> {
    return this.http.post('/api/admin/diseases', payload);
  }

  updateAdminDisease(id: number, payload: Partial<BotanicalDiseaseDto>): Observable<any> {
    return this.http.put(`/api/admin/diseases/${id}`, payload);
  }

  deleteAdminDisease(id: number): Observable<void> {
    return this.http.delete<void>(`/api/admin/diseases/${id}`);
  }

  // === Iteration 2 Endpoints ===

  // Services (public)
  getServices(audience?: 'B2C' | 'B2B' | 'BOTH'): Observable<ServiceDto[]> {
    const params = audience ? new HttpParams().set('audience', audience) : undefined;
    return this.http.get<ServiceDto[]>('/api/services', { params });
  }

  // Pro profile (ROLE_PRO)
  getProProfile(): Observable<ProProfileDto> {
    return this.http.get<ProProfileDto>('/api/pro/profile');
  }

  updateProProfile(payload: UpdateProProfileRequest): Observable<ProProfileDto> {
    return this.http.put<ProProfileDto>('/api/pro/profile', payload);
  }

  // Service requests (authenticated)
  createServiceRequest(payload: CreateServiceRequestDto): Observable<ServiceRequestDto> {
    return this.http.post<ServiceRequestDto>('/api/requests', payload);
  }

  getMyServiceRequests(): Observable<ServiceRequestDto[]> {
    return this.http.get<ServiceRequestDto[]>('/api/requests');
  }

  getServiceRequest(id: number): Observable<ServiceRequestDto> {
    return this.http.get<ServiceRequestDto>(`/api/requests/${id}`);
  }

  cancelServiceRequest(id: number): Observable<ServiceRequestDto> {
    return this.http.patch<ServiceRequestDto>(`/api/requests/${id}/cancel`, {});
  }

  // Admin service requests & services
  getAdminServiceRequests(filters?: {
    status?: string;
    region?: string;
    customerType?: string;
  }): Observable<ServiceRequestDto[]> {
    let params = new HttpParams();
    if (filters?.status) params = params.set('status', filters.status);
    if (filters?.region) params = params.set('region', filters.region);
    if (filters?.customerType) params = params.set('customerType', filters.customerType);
    return this.http.get<ServiceRequestDto[]>('/api/admin/service-requests', { params });
  }

  updateAdminServiceRequest(id: number, payload: UpdateAdminServiceRequestDto): Observable<ServiceRequestDto> {
    return this.http.patch<ServiceRequestDto>(`/api/admin/service-requests/${id}`, payload);
  }

  getAdminServices(): Observable<ServiceDto[]> {
    return this.http.get<ServiceDto[]>('/api/admin/services');
  }

  createAdminService(payload: SaveServiceRequest): Observable<ServiceDto> {
    return this.http.post<ServiceDto>('/api/admin/services', payload);
  }

  updateAdminService(id: number, payload: SaveServiceRequest): Observable<ServiceDto> {
    return this.http.put<ServiceDto>(`/api/admin/services/${id}`, payload);
  }

  // Botanical V2 (public)
  getBotanicalPlantsV2(filters?: {
    q?: string;
    category?: string;
    region?: string;
    soil?: string;
    water?: string;
    sun?: string;
    benefit?: string;
    allergySafe?: boolean;
    kidsSafe?: boolean;
    petsSafe?: boolean;
    lang?: string;
  }): Observable<PlantV2SummaryDto[]> {
    let params = new HttpParams();
    if (filters?.q) params = params.set('q', filters.q);
    if (filters?.category) params = params.set('category', filters.category);
    if (filters?.region) params = params.set('region', filters.region);
    if (filters?.soil) params = params.set('soil', filters.soil);
    if (filters?.water) params = params.set('water', filters.water);
    if (filters?.sun) params = params.set('sun', filters.sun);
    if (filters?.benefit) params = params.set('benefit', filters.benefit);
    if (filters?.allergySafe !== undefined) params = params.set('allergySafe', String(filters.allergySafe));
    if (filters?.kidsSafe !== undefined) params = params.set('kidsSafe', String(filters.kidsSafe));
    if (filters?.petsSafe !== undefined) params = params.set('petsSafe', String(filters.petsSafe));
    if (filters?.lang) params = params.set('lang', filters.lang);
    return this.http.get<PlantV2SummaryDto[]>('/api/botanical/v2/plants', { params });
  }

  getBotanicalPlantExtras(id: number): Observable<PlantExtrasDto> {
    return this.http.get<PlantExtrasDto>(`/api/botanical/v2/plants/${id}/extras`);
  }

  getRegions(): Observable<RegionSummaryDto[]> {
    return this.http.get<RegionSummaryDto[]>('/api/botanical/regions');
  }

  getRegionDetail(code: string): Observable<RegionDetailDto> {
    return this.http.get<RegionDetailDto>(`/api/botanical/regions/${encodeURIComponent(code)}`);
  }

  getBotanicalSoils(): Observable<SoilDto[]> {
    return this.http.get<SoilDto[]>('/api/botanical/soils');
  }
}
