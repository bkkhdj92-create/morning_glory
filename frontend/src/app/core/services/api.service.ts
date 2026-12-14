import { Injectable } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';
import {
  AdminStatsDto,
  AdminUserDto,
  AlertDto,
  CameraDiagnosisResponse,
  ChatMessageDto,
  ChatReplyResponse,
  DashboardResponse,
  DeviceDto,
  GardenDto,
  GardenPlantDto,
  GardenerRequestDto,
  IrrigationLogDto,
  PlantDto,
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
}
