import { Component, OnDestroy, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { DashboardResponse, DeviceDto, GardenDto, ZoneTelemetryDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { ChartCardComponent } from '../../../shared/components/chart-card/chart-card.component';

@Component({
  selector: 'app-client-devices',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe, ChartCardComponent],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#FBF2D6] text-[#6A5010] mb-2">⚠️ Données capteurs simulées (Simulateur IoT backend)</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'CLIENT.DEVICES_TITLE' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">Surveillance de l'humidité du sol, température, luminosité estimée et contrôle d'arrosage.</p>
        </div>

        <div class="flex flex-wrap gap-2">
          @if (gardens().length > 0) {
            <select [ngModel]="selectedGardenId()" (ngModelChange)="onSelectGarden($event)" class="mg-input w-auto py-2 min-h-[42px] font-semibold text-[#59358F]">
              @for (g of gardens(); track g.id) {
                <option [ngValue]="g.id">{{ g.name }}</option>
              }
            </select>
          }
          <button (click)="showAddForm.set(!showAddForm())" class="mg-btn-primary text-xs">
            + {{ 'CLIENT.ADD_DEVICE' | translate }}
          </button>
        </div>
      </div>

      @if (toastMessage()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium flex justify-between items-center">
          <span>✓ {{ toastMessage() }}</span>
          <button (click)="toastMessage.set('')" class="text-xs font-bold px-2">✕</button>
        </div>
      }

      @if (dashboard(); as d) {
        <!-- Primary Sensor Highlight Card (faithful to bottom-center mockup) -->
        <div class="grid md:grid-cols-3 gap-5">
          <div class="mg-card p-6 flex items-center gap-5 bg-gradient-to-br from-white to-[#F3EDFC]/70">
            <div class="relative w-24 h-24 shrink-0 flex items-center justify-center">
              <svg class="w-24 h-24 -rotate-90" viewBox="0 0 100 100">
                <circle cx="50" cy="50" r="40" stroke="#E9DDF7" stroke-width="10" fill="none" />
                <circle cx="50" cy="50" r="40"
                        [attr.stroke]="avgMoisture() < 30 ? '#D9B24C' : '#4B8B59'"
                        stroke-width="10" stroke-linecap="round" fill="none"
                        [attr.stroke-dasharray]="251.2"
                        [attr.stroke-dashoffset]="251.2 - (251.2 * Math.min(100, avgMoisture())) / 100" />
              </svg>
              <span class="absolute text-2xl">🌱</span>
            </div>
            <div>
              <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.SOIL_MOISTURE' | translate }}</p>
              <p class="font-display text-4xl font-bold text-[#292044]">{{ avgMoisture() }}%</p>
              <span class="mg-pill mt-1"
                    [class]="avgMoisture() < 30 ? 'bg-[#FBF2D6] text-[#6A5010]' : 'bg-[#EAF5EC] text-[#4B8B59]'">
                {{ avgMoisture() < 30 ? 'Sol sec — À arroser' : 'Optimal' }}
              </span>
            </div>
          </div>

          <div class="mg-card p-6 flex items-center gap-4">
            <div class="w-14 h-14 rounded-2xl bg-[#F3EDFC] text-3xl flex items-center justify-center">🌡️</div>
            <div>
              <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.TEMPERATURE' | translate }}</p>
              <p class="font-display text-4xl font-bold text-[#292044]">{{ avgTemp() }}°C</p>
              <p class="text-xs text-[#6E6288] mt-0.5">Humidité air : {{ avgAir() }}%</p>
            </div>
          </div>

          <div class="mg-card p-6 flex items-center gap-4">
            <div class="w-14 h-14 rounded-2xl bg-[#FBF2D6] text-3xl flex items-center justify-center">☀️</div>
            <div>
              <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.LUMINOSITY' | translate }}</p>
              <p class="font-display text-4xl font-bold text-[#292044]">{{ simulatedLuminosity() }}%</p>
              <p class="text-xs text-[#6E6288] mt-0.5">Estimation simulée selon l'heure</p>
            </div>
          </div>
        </div>

        <!-- Alerts Banner -->
        @if (d.activeAlerts.length > 0) {
          <div class="mg-card p-5 space-y-2.5 border-red-200">
            <h3 class="font-display text-lg font-bold text-red-700">🚨 Alertes actives ({{ d.activeAlerts.length }})</h3>
            @for (alert of d.activeAlerts; track alert.id) {
              <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2 p-3.5 rounded-2xl border"
                   [class]="alert.severity === 'CRITICAL' ? 'bg-red-50 border-red-200' : 'bg-[#FBF2D6]/60 border-[#D9B24C]/40'">
                <div>
                  <span class="mg-pill text-[10px] me-2"
                        [class]="alert.severity === 'CRITICAL' ? 'bg-red-600 text-white' : 'bg-[#D9B24C] text-[#292044]'">
                    {{ alert.alertType }}
                  </span>
                  <span class="text-sm text-[#292044]">{{ alert.message }}</span>
                </div>
                <button (click)="resolveAlert(alert.id)" class="mg-btn-sage text-xs shrink-0">Résoudre</button>
              </div>
            }
          </div>
        }

        <!-- Zone Controls & Irrigation -->
        <div class="grid lg:grid-cols-2 gap-5">
          @for (zone of d.zones; track zone.id) {
            <div class="mg-card p-6 space-y-4">
              <div class="flex items-start justify-between gap-2">
                <div>
                  <h3 class="font-display text-xl font-bold text-[#292044]">{{ zone.name }}</h3>
                  <p class="text-xs text-[#6E6288]">{{ zone.soilType }} · Seuil : {{ zone.moistureThreshold }}% · Débit : {{ zone.latestWaterFlowLpm }} L/min</p>
                </div>
                <label class="flex items-center gap-2 text-xs font-semibold text-[#59358F] bg-[#F3EDFC] px-3 py-1.5 rounded-full cursor-pointer">
                  <input type="checkbox" [checked]="zone.autoIrrigationEnabled" (change)="toggleAuto(zone)" class="w-4 h-4 accent-[#59358F]">
                  Auto
                </label>
              </div>

              <div class="flex items-center gap-3">
                <div class="flex bg-[#F3EDFC] p-1 rounded-full shrink-0">
                  @for (sec of [30, 60, 120]; track sec) {
                    <button type="button" (click)="irrigationDurations[zone.id] = sec"
                            [class]="(irrigationDurations[zone.id] || 60) === sec
                              ? 'px-3 py-1.5 rounded-full bg-[#59358F] text-white text-xs font-semibold'
                              : 'px-3 py-1.5 rounded-full text-[#59358F] text-xs font-medium'">
                      {{ sec }}s
                    </button>
                  }
                </div>
                <button (click)="irrigate(zone.id)" class="mg-btn-primary flex-1 text-xs">
                  💧 {{ 'CLIENT.IRRIGATE_NOW' | translate }}
                </button>
              </div>

              <div class="grid grid-cols-2 gap-2 pt-2 border-t border-[#59358F]/10">
                <button (click)="simulate(zone.id, 'DRY_SOIL')" class="mg-btn-amber text-xs py-2 min-h-[38px]">
                  🌵 {{ 'CLIENT.SIM_DRY' | translate }}
                </button>
                <button (click)="simulate(zone.id, 'WATER_LEAK')" class="min-h-[38px] rounded-full bg-red-50 hover:bg-red-100 text-red-700 border border-red-200 text-xs font-semibold">
                  🚨 {{ 'CLIENT.SIM_LEAK' | translate }}
                </button>
              </div>
            </div>
          }
        </div>

        <!-- Evolution Chart -->
        <app-chart-card
          title="Évolution de l'humidité & température (24h — données simulées)"
          chartType="line"
          [labels]="historyLabels()"
          [datasets]="historyDatasets()">
        </app-chart-card>

        <!-- Measurements History Table -->
        <div class="mg-card overflow-hidden">
          <div class="p-5 border-b border-[#59358F]/10 flex items-center justify-between">
            <h3 class="font-display text-lg font-bold text-[#292044]">Historique récent des mesures</h3>
            <span class="mg-pill bg-[#F3EDFC] text-[#59358F]">Simulé / ESP32</span>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full text-sm">
              <thead class="bg-[#F3EDFC] text-[#59358F] text-xs uppercase">
                <tr>
                  <th class="px-5 py-3 text-start">Heure</th>
                  <th class="px-5 py-3 text-start">Zone</th>
                  <th class="px-5 py-3 text-start">Humidité sol</th>
                  <th class="px-5 py-3 text-start">Température</th>
                  <th class="px-5 py-3 text-start">Débit</th>
                </tr>
              </thead>
              <tbody class="divide-y divide-[#59358F]/10">
                @for (p of recentHistory(); track $index) {
                  <tr class="hover:bg-[#F3EDFC]/40">
                    <td class="px-5 py-3 text-xs text-[#6E6288]">{{ p.recordedAt | date:'short' }}</td>
                    <td class="px-5 py-3 font-medium text-[#292044]">{{ p.zoneName }}</td>
                    <td class="px-5 py-3 font-semibold text-[#59358F]">{{ p.soilMoisturePct }}%</td>
                    <td class="px-5 py-3">{{ p.temperatureC }}°C</td>
                    <td class="px-5 py-3 text-[#4B8B59]">{{ p.waterFlowLpm }} L/m</td>
                  </tr>
                }
              </tbody>
            </table>
          </div>
        </div>
      }

      <!-- Add Device Form -->
      @if (showAddForm()) {
        <form (ngSubmit)="addDevice()" class="mg-card p-5 grid sm:grid-cols-5 gap-3 items-end">
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Zone</label>
            <select [(ngModel)]="newZoneId" name="newZoneId" required class="mg-input py-2 min-h-[42px]">
              @for (z of zones(); track z.id) {
                <option [ngValue]="z.id">{{ z.name }}</option>
              }
            </select>
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">UID Capteur</label>
            <input [(ngModel)]="newUid" name="newUid" required placeholder="MG-ESP32-010" class="mg-input py-2 min-h-[42px]">
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Type</label>
            <select [(ngModel)]="newType" name="newType" class="mg-input py-2 min-h-[42px]">
              <option value="SOIL_MOISTURE">SOIL_MOISTURE</option>
              <option value="FLOW_METER">FLOW_METER</option>
              <option value="WEATHER_STATION">WEATHER_STATION</option>
              <option value="IP_CAMERA">IP_CAMERA</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Protocole</label>
            <select [(ngModel)]="newProtocol" name="newProtocol" class="mg-input py-2 min-h-[42px]">
              <option value="HTTP_REST">HTTP_REST</option>
              <option value="MQTT_BRIDGE">MQTT_BRIDGE</option>
              <option value="RTSP_STREAM">RTSP_STREAM</option>
            </select>
          </div>
          <button type="submit" class="mg-btn-primary text-xs">Enregistrer</button>
        </form>
      }

      <!-- Devices List -->
      <div class="mg-card overflow-hidden">
        <div class="p-5 border-b border-[#59358F]/10">
          <h3 class="font-display text-lg font-bold text-[#292044]">Appareils connectés ({{ devices().length }})</h3>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full text-sm">
            <thead class="bg-[#F3EDFC] text-[#59358F] text-xs uppercase">
              <tr>
                <th class="px-5 py-3 text-start">UID</th>
                <th class="px-5 py-3 text-start">Type</th>
                <th class="px-5 py-3 text-start">Protocole</th>
                <th class="px-5 py-3 text-start">Zone</th>
                <th class="px-5 py-3 text-start">Statut</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-[#59358F]/10">
              @for (dev of devices(); track dev.id) {
                <tr class="hover:bg-[#F3EDFC]/40">
                  <td class="px-5 py-3 font-semibold text-[#59358F]">{{ dev.deviceUid }}</td>
                  <td class="px-5 py-3">{{ dev.deviceType }}</td>
                  <td class="px-5 py-3 text-xs">{{ dev.protocol }}</td>
                  <td class="px-5 py-3">{{ dev.zoneName }}</td>
                  <td class="px-5 py-3">
                    <span class="mg-pill" [class]="dev.status === 'ONLINE' ? 'bg-[#EAF5EC] text-[#4B8B59]' : 'bg-red-50 text-red-700'">
                      ● {{ dev.status }}
                    </span>
                  </td>
                </tr>
              }
            </tbody>
          </table>
        </div>
      </div>
    </div>
  `
})
export class ClientDevicesComponent implements OnInit, OnDestroy {
  private readonly api = inject(ApiService);
  readonly Math = Math;

  readonly devices = signal<DeviceDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly dashboard = signal<DashboardResponse | null>(null);
  readonly zones = signal<ZoneTelemetryDto[]>([]);
  readonly showAddForm = signal(false);
  readonly toastMessage = signal('');

  newZoneId?: number;
  newUid = '';
  newType = 'SOIL_MOISTURE';
  newProtocol = 'HTTP_REST';
  irrigationDurations: Record<number, number> = {};
  private timer?: ReturnType<typeof setInterval>;

  readonly historyLabels = computed(() =>
    (this.dashboard()?.history24h ?? []).slice(-14).map((p) =>
      new Date(p.recordedAt).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
    )
  );

  readonly historyDatasets = computed(() => {
    const pts = (this.dashboard()?.history24h ?? []).slice(-14);
    return [
      {
        label: 'Humidité du sol (%)',
        data: pts.map((p) => p.soilMoisturePct),
        borderColor: '#59358F',
        backgroundColor: 'rgba(89, 53, 143, 0.14)',
        fill: true,
        tension: 0.4
      },
      {
        label: 'Température (°C)',
        data: pts.map((p) => p.temperatureC),
        borderColor: '#4B8B59',
        backgroundColor: 'rgba(75, 139, 89, 0.1)',
        tension: 0.4
      }
    ];
  });

  readonly recentHistory = computed(() => [...(this.dashboard()?.history24h ?? [])].reverse().slice(0, 10));

  ngOnInit(): void {
    this.loadDevices();
    this.api.getGardens().subscribe((gs) => {
      this.gardens.set(gs);
      if (gs.length > 0) {
        this.onSelectGarden(gs[0].id);
      }
    });
    this.timer = setInterval(() => {
      const id = this.selectedGardenId();
      if (id) this.loadDashboard(id);
    }, 15000);
  }

  ngOnDestroy(): void {
    if (this.timer) clearInterval(this.timer);
  }

  onSelectGarden(id: number): void {
    this.selectedGardenId.set(id);
    this.loadDashboard(id);
  }

  loadDashboard(id: number): void {
    this.api.getDashboard(id).subscribe((d) => {
      this.dashboard.set(d);
      this.zones.set(d.zones);
      if (d.zones.length > 0 && !this.newZoneId) this.newZoneId = d.zones[0].id;
    });
  }

  loadDevices(): void {
    this.api.getClientDevices().subscribe((list) => this.devices.set(list));
  }

  addDevice(): void {
    if (!this.newZoneId) return;
    this.api.addClientDevice({
      zoneId: this.newZoneId,
      deviceUid: this.newUid,
      deviceType: this.newType,
      protocol: this.newProtocol
    }).subscribe(() => {
      this.showAddForm.set(false);
      this.newUid = '';
      this.toastMessage.set('Capteur enregistré.');
      this.loadDevices();
    });
  }

  toggleAuto(z: ZoneTelemetryDto): void {
    const id = this.selectedGardenId();
    this.api.updateZoneSettings(z.id, { autoIrrigationEnabled: !z.autoIrrigationEnabled }).subscribe(() => {
      if (id) this.loadDashboard(id);
    });
  }

  irrigate(zoneId: number): void {
    const id = this.selectedGardenId();
    const duration = this.irrigationDurations[zoneId] || 60;
    this.api.irrigateZone(zoneId, duration).subscribe((log) => {
      this.toastMessage.set(`Arrosage manuel lancé (${log.durationSeconds}s, ${log.waterUsedLiters} L).`);
      if (id) this.loadDashboard(id);
    });
  }

  simulate(zoneId: number, scenario: 'DRY_SOIL' | 'WATER_LEAK'): void {
    const id = this.selectedGardenId();
    this.api.simulateScenario(zoneId, scenario).subscribe(() => {
      this.toastMessage.set(scenario === 'DRY_SOIL'
        ? 'Sol sec simulé (18%) : alerte DRY_SOIL générée.'
        : 'Fuite simulée (17.5 L/min) : alerte CRITICAL générée.');
      if (id) this.loadDashboard(id);
    });
  }

  resolveAlert(alertId: number): void {
    const id = this.selectedGardenId();
    this.api.resolveAlert(alertId).subscribe(() => {
      if (id) this.loadDashboard(id);
    });
  }

  avgMoisture(): number {
    const zs = this.dashboard()?.zones ?? [];
    if (!zs.length) return 0;
    return Math.round(zs.reduce((s, z) => s + Number(z.latestSoilMoisturePct || 0), 0) / zs.length);
  }

  avgTemp(): number {
    const zs = this.dashboard()?.zones ?? [];
    if (!zs.length) return 0;
    return Math.round((zs.reduce((s, z) => s + Number(z.latestTemperatureC || 0), 0) / zs.length) * 10) / 10;
  }

  avgAir(): number {
    const zs = this.dashboard()?.zones ?? [];
    if (!zs.length) return 0;
    return Math.round(zs.reduce((s, z) => s + Number(z.latestAirHumidityPct || 0), 0) / zs.length);
  }

  simulatedLuminosity(): number {
    const hour = new Date().getHours();
    if (hour >= 10 && hour <= 16) return 85;
    if (hour >= 7 && hour <= 19) return 60;
    return 12;
  }
}
