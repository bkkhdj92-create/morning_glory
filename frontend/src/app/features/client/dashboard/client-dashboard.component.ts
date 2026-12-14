import { Component, OnDestroy, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { DashboardResponse, GardenDto, ZoneTelemetryDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { ChartCardComponent } from '../../../shared/components/chart-card/chart-card.component';

@Component({
  selector: 'app-client-dashboard',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe, ChartCardComponent],
  template: `
    <div class="space-y-4 sm:space-y-6">
      <!-- Top Bar: Garden Selector & Creation -->
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div class="flex items-center gap-2.5">
          <label class="font-data text-[11px] font-semibold uppercase tracking-wider text-[#7371AD] shrink-0">
            {{ 'CLIENT.SELECT_GARDEN' | translate }}
          </label>
          <select [ngModel]="selectedGardenId()" (ngModelChange)="onSelectGarden($event)"
                  class="flex-1 sm:flex-none min-h-[44px] bg-white border border-[#3B3689]/20 rounded-xl px-3.5 py-2 font-sans font-semibold text-sm text-[#3B3689] focus:outline-none">
            @for (g of gardens(); track g.id) {
              <option [ngValue]="g.id">{{ g.name }} ({{ g.city }})</option>
            }
          </select>
        </div>

        <div class="grid grid-cols-2 sm:flex gap-2">
          <button (click)="showNewGarden.set(!showNewGarden())" class="mg-btn-secondary text-xs">
            + {{ 'CLIENT.NEW_GARDEN' | translate }}
          </button>
          @if (selectedGardenId()) {
            <button (click)="showNewZone.set(!showNewZone())" class="mg-btn-primary text-xs">
              + {{ 'CLIENT.NEW_ZONE' | translate }}
            </button>
          }
        </div>
      </div>

      <!-- Create Garden Panel -->
      @if (showNewGarden()) {
        <form (ngSubmit)="createGarden()" class="mg-card p-4 sm:p-5 grid sm:grid-cols-4 gap-3 items-end">
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Nom du jardin</label>
            <input [(ngModel)]="newGardenName" name="newGardenName" required placeholder="Ex: Riad Martil"
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Ville</label>
            <input [(ngModel)]="newGardenCity" name="newGardenCity" required
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Surface (m²)</label>
            <input [(ngModel)]="newGardenSurface" name="newGardenSurface" type="number" required min="5"
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <button type="submit" class="mg-btn-primary text-sm w-full">Enregistrer</button>
        </form>
      }

      <!-- Create Zone Panel -->
      @if (showNewZone()) {
        <form (ngSubmit)="createZone()" class="mg-card p-4 sm:p-5 grid sm:grid-cols-4 gap-3 items-end">
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Nom de la zone</label>
            <input [(ngModel)]="newZoneName" name="newZoneName" required placeholder="Ex: Zone 3 - Agrumes"
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Type de sol</label>
            <input [(ngModel)]="newZoneSoil" name="newZoneSoil" required
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Seuil humidité (%)</label>
            <input [(ngModel)]="newZoneThreshold" name="newZoneThreshold" type="number" min="10" max="80"
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <button type="submit" class="mg-btn-primary text-sm w-full">Créer zone</button>
        </form>
      }

      @if (toastMessage()) {
        <div class="p-3.5 rounded-xl bg-[#9AA781]/20 border border-[#9AA781] text-[#231f58] font-data text-xs sm:text-sm flex justify-between items-center gap-2">
          <span>✅ {{ toastMessage() }}</span>
          <button (click)="toastMessage.set('')" class="text-xs font-bold px-2 py-1">✕</button>
        </div>
      }

      @if (dashboard(); as d) {
        <!-- Compact 2x2 KPI Strip on Mobile -->
        <div class="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">Zones actives</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#3B3689] mt-1">{{ d.zones.length }}</p>
            <p class="text-[11px] text-[#9AA781] font-data mt-0.5 truncate">{{ d.garden.surfaceM2 }} m² · {{ d.garden.city }}</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'CLIENT.WATER_7D' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#3B3689] mt-1">{{ d.totalWater7dLiters }} L</p>
            <p class="text-[11px] text-[#7371AD] font-data mt-0.5">Goutte-à-goutte IA</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'CLIENT.SAVINGS_EST' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#9AA781] mt-1">-{{ d.waterSavingsPercent }}%</p>
            <p class="text-[11px] text-slate-500 font-data mt-0.5">≈ {{ d.estimatedSavingsMad }} MAD</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'CLIENT.ACTIVE_ALERTS' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold mt-1" [class]="d.activeAlerts.length > 0 ? 'text-red-600' : 'text-[#9AA781]'">
              {{ d.activeAlerts.length }}
            </p>
            <p class="text-[11px] text-slate-500 font-data mt-0.5">Temps réel</p>
          </div>
        </div>

        <!-- Alerts Banner -->
        <div class="mg-card p-4 sm:p-5">
          <h3 class="font-display text-base sm:text-lg text-[#3B3689] mb-2.5">{{ 'CLIENT.ACTIVE_ALERTS' | translate }}</h3>
          @if (d.activeAlerts.length === 0) {
            <p class="text-xs sm:text-sm text-[#9AA781] font-data font-medium">✓ {{ 'CLIENT.NO_ALERTS' | translate }}</p>
          } @else {
            <div class="space-y-2.5">
              @for (alert of d.activeAlerts; track alert.id) {
                <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2.5 p-3.5 rounded-xl border"
                     [class]="alert.severity === 'CRITICAL' ? 'bg-red-50 border-red-200' : 'bg-[#E7C34A]/15 border-[#E7C34A]'">
                  <div>
                    <span class="inline-block font-data text-[10px] font-bold px-2 py-0.5 rounded-full me-2 mb-1 sm:mb-0"
                          [class]="alert.severity === 'CRITICAL' ? 'bg-red-600 text-white' : 'bg-[#E7C34A] text-[#231f58]'">
                      {{ alert.alertType }} · {{ alert.severity }}
                    </span>
                    <span class="text-xs sm:text-sm font-data text-slate-800 block sm:inline">{{ alert.message }}</span>
                  </div>
                  <button (click)="resolveAlert(alert.id)" class="mg-btn-sage text-xs w-full sm:w-auto">
                    {{ 'CLIENT.RESOLVE' | translate }}
                  </button>
                </div>
              }
            </div>
          }
        </div>

        <!-- Mobile-First Zone Telemetry Cards -->
        <div class="grid lg:grid-cols-2 gap-4 sm:gap-6">
          @for (zone of d.zones; track zone.id) {
            <div class="mg-card p-4 sm:p-6 space-y-4">
              <div class="flex items-start justify-between gap-2">
                <div>
                  <h3 class="font-display text-lg sm:text-xl text-[#3B3689]">{{ zone.name }}</h3>
                  <p class="font-data text-xs text-slate-500">{{ zone.soilType }} · {{ 'CLIENT.THRESHOLD' | translate }}: {{ zone.moistureThreshold }}%</p>
                </div>
                <label class="flex items-center gap-2 cursor-pointer font-data text-xs font-medium text-[#3B3689] bg-[#F3F0F8] px-2.5 py-1.5 rounded-full shrink-0">
                  <input type="checkbox" [checked]="zone.autoIrrigationEnabled" (change)="toggleAutoIrrigation(zone)"
                         class="w-4 h-4 accent-[#3B3689]">
                  <span>Auto IA</span>
                </label>
              </div>

              <!-- Circular Moisture Gauge + 3 Mini Metric Pills -->
              <div class="flex flex-col sm:grid sm:grid-cols-4 gap-3 items-center">
                <div class="flex flex-col items-center">
                  <svg class="w-24 h-24 -rotate-90" viewBox="0 0 100 100">
                    <circle cx="50" cy="50" r="40" stroke="#F3F0F8" stroke-width="10" fill="none" />
                    <circle cx="50" cy="50" r="40"
                            [attr.stroke]="zone.latestSoilMoisturePct < zone.moistureThreshold ? '#E7C34A' : '#3B3689'"
                            stroke-width="10" stroke-linecap="round" fill="none"
                            [attr.stroke-dasharray]="251.2"
                            [attr.stroke-dashoffset]="251.2 - (251.2 * Math.min(100, zone.latestSoilMoisturePct || 0)) / 100" />
                  </svg>
                  <p class="font-data text-lg font-bold text-[#3B3689] -mt-14 mb-8">{{ zone.latestSoilMoisturePct }}%</p>
                  <p class="font-data text-[11px] text-slate-500">{{ 'CLIENT.SOIL_MOISTURE' | translate }}</p>
                </div>

                <div class="w-full grid grid-cols-3 sm:contents gap-2">
                  <div class="bg-[#F3F0F8] rounded-xl p-2.5 sm:p-3 text-center">
                    <p class="font-data text-[10px] sm:text-[11px] text-slate-500">{{ 'CLIENT.TEMPERATURE' | translate }}</p>
                    <p class="font-data text-base sm:text-xl font-bold text-[#3B3689] mt-0.5">{{ zone.latestTemperatureC }}°C</p>
                  </div>
                  <div class="bg-[#F3F0F8] rounded-xl p-2.5 sm:p-3 text-center">
                    <p class="font-data text-[10px] sm:text-[11px] text-slate-500">{{ 'CLIENT.AIR_HUMIDITY' | translate }}</p>
                    <p class="font-data text-base sm:text-xl font-bold text-[#7371AD] mt-0.5">{{ zone.latestAirHumidityPct }}%</p>
                  </div>
                  <div class="bg-[#F3F0F8] rounded-xl p-2.5 sm:p-3 text-center">
                    <p class="font-data text-[10px] sm:text-[11px] text-slate-500">{{ 'CLIENT.WATER_FLOW' | translate }}</p>
                    <p class="font-data text-base sm:text-xl font-bold text-[#9AA781] mt-0.5">{{ zone.latestWaterFlowLpm }} L/m</p>
                  </div>
                </div>
              </div>

              <!-- Thumb-Friendly Duration Pills + Irrigate Button -->
              <div class="space-y-2.5 pt-2 border-t border-slate-100">
                <div class="flex items-center gap-2">
                  <div class="flex bg-[#F3F0F8] p-1 rounded-xl shrink-0">
                    @for (sec of [30, 60, 120]; track sec) {
                      <button type="button" (click)="irrigationDurations[zone.id] = sec"
                              [class]="(irrigationDurations[zone.id] || 60) === sec
                                ? 'px-2.5 py-1.5 rounded-lg bg-[#3B3689] text-white font-data text-xs font-semibold'
                                : 'px-2.5 py-1.5 rounded-lg text-[#3B3689] font-data text-xs'">
                        {{ sec }}s
                      </button>
                    }
                  </div>
                  <button (click)="irrigate(zone.id)" class="mg-btn-primary flex-1 text-xs sm:text-sm">
                    💧 {{ 'CLIENT.IRRIGATE_NOW' | translate }}
                  </button>
                </div>

                <!-- Discreet Demo Simulator Bar -->
                <div class="grid grid-cols-2 gap-2">
                  <button (click)="simulate(zone.id, 'DRY_SOIL')"
                          class="min-h-[40px] text-xs font-data px-3 py-1.5 rounded-xl bg-[#E7C34A]/25 active:bg-[#E7C34A]/50 text-[#231f58] font-medium">
                    🌵 {{ 'CLIENT.SIM_DRY' | translate }}
                  </button>
                  <button (click)="simulate(zone.id, 'WATER_LEAK')"
                          class="min-h-[40px] text-xs font-data px-3 py-1.5 rounded-xl bg-red-100 active:bg-red-200 text-red-700 font-medium">
                    🚨 {{ 'CLIENT.SIM_LEAK' | translate }}
                  </button>
                </div>
              </div>
            </div>
          }
        </div>

        <!-- Charts -->
        <div class="grid lg:grid-cols-2 gap-4 sm:gap-6">
          <app-chart-card
            [title]="'CLIENT.CHART_24H' | translate"
            chartType="line"
            [labels]="historyLabels()"
            [datasets]="historyDatasets()">
          </app-chart-card>

          <app-chart-card
            [title]="'CLIENT.CHART_7D' | translate"
            chartType="bar"
            [labels]="waterLabels()"
            [datasets]="waterDatasets()">
          </app-chart-card>
        </div>
      }
    </div>
  `
})
export class ClientDashboardComponent implements OnInit, OnDestroy {
  private readonly api = inject(ApiService);
  readonly Math = Math;

  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly dashboard = signal<DashboardResponse | null>(null);
  readonly toastMessage = signal('');

  readonly showNewGarden = signal(false);
  readonly showNewZone = signal(false);

  newGardenName = '';
  newGardenCity = 'Tétouan';
  newGardenSurface = 180;

  newZoneName = '';
  newZoneSoil = 'Argilo-calcaire';
  newZoneThreshold = 30;

  irrigationDurations: Record<number, number> = {};
  private refreshHandle?: ReturnType<typeof setInterval>;

  readonly historyLabels = computed(() => {
    const pts = this.dashboard()?.history24h ?? [];
    return pts.slice(-16).map((p) => {
      const dt = new Date(p.recordedAt);
      return dt.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
    });
  });

  readonly historyDatasets = computed(() => {
    const pts = (this.dashboard()?.history24h ?? []).slice(-16);
    return [
      {
        label: 'Humidité sol (%)',
        data: pts.map((p) => p.soilMoisturePct),
        borderColor: '#3B3689',
        backgroundColor: 'rgba(59, 54, 137, 0.14)',
        fill: true,
        tension: 0.35
      },
      {
        label: 'Température (°C)',
        data: pts.map((p) => p.temperatureC),
        borderColor: '#E7C34A',
        backgroundColor: 'rgba(231, 195, 74, 0.15)',
        tension: 0.35
      }
    ];
  });

  readonly waterLabels = computed(() => (this.dashboard()?.water7d ?? []).map((w) => `${w.day} (${w.zoneName.split(' ')[0]})`));
  readonly waterDatasets = computed(() => [
    {
      label: 'Litres consommés',
      data: (this.dashboard()?.water7d ?? []).map((w) => w.liters),
      backgroundColor: '#9AA781',
      borderRadius: 8
    }
  ]);

  ngOnInit(): void {
    this.loadGardens();
    this.refreshHandle = setInterval(() => {
      const id = this.selectedGardenId();
      if (id) this.loadDashboard(id);
    }, 15000);
  }

  ngOnDestroy(): void {
    if (this.refreshHandle) clearInterval(this.refreshHandle);
  }

  loadGardens(): void {
    this.api.getGardens().subscribe((list) => {
      this.gardens.set(list);
      if (list.length > 0 && !this.selectedGardenId()) {
        this.selectedGardenId.set(list[0].id);
        this.loadDashboard(list[0].id);
      }
    });
  }

  onSelectGarden(id: number): void {
    this.selectedGardenId.set(id);
    this.loadDashboard(id);
  }

  loadDashboard(gardenId: number): void {
    this.api.getDashboard(gardenId).subscribe((res) => {
      this.dashboard.set(res);
      for (const z of res.zones) {
        if (!this.irrigationDurations[z.id]) this.irrigationDurations[z.id] = 60;
      }
    });
  }

  createGarden(): void {
    this.api.createGarden({
      name: this.newGardenName,
      city: this.newGardenCity,
      surfaceM2: this.newGardenSurface
    }).subscribe((g) => {
      this.showNewGarden.set(false);
      this.newGardenName = '';
      this.loadGardens();
      this.onSelectGarden(g.id);
    });
  }

  createZone(): void {
    const gId = this.selectedGardenId();
    if (!gId) return;
    this.api.createZone(gId, {
      name: this.newZoneName,
      soilType: this.newZoneSoil,
      moistureThreshold: this.newZoneThreshold,
      autoIrrigationEnabled: true
    }).subscribe(() => {
      this.showNewZone.set(false);
      this.newZoneName = '';
      this.loadDashboard(gId);
    });
  }

  toggleAutoIrrigation(zone: ZoneTelemetryDto): void {
    const gId = this.selectedGardenId();
    if (!gId) return;
    this.api.updateZoneSettings(zone.id, { autoIrrigationEnabled: !zone.autoIrrigationEnabled }).subscribe(() => {
      this.loadDashboard(gId);
    });
  }

  irrigate(zoneId: number): void {
    const gId = this.selectedGardenId();
    const duration = this.irrigationDurations[zoneId] || 60;
    this.api.irrigateZone(zoneId, duration).subscribe((log) => {
      this.toastMessage.set(`Arrosage manuel lancé (${log.durationSeconds}s, ${log.waterUsedLiters} L).`);
      if (gId) this.loadDashboard(gId);
    });
  }

  simulate(zoneId: number, scenario: 'DRY_SOIL' | 'WATER_LEAK'): void {
    const gId = this.selectedGardenId();
    this.api.simulateScenario(zoneId, scenario).subscribe(() => {
      this.toastMessage.set(scenario === 'DRY_SOIL'
        ? 'Scénario Sol Sec simulé (18%) : alerte créée et règle automatique évaluée.'
        : 'Scénario Fuite d’eau simulé (17.5 L/min) : alerte CRITICAL générée !');
      if (gId) this.loadDashboard(gId);
    });
  }

  resolveAlert(alertId: number): void {
    const gId = this.selectedGardenId();
    this.api.resolveAlert(alertId).subscribe(() => {
      if (gId) this.loadDashboard(gId);
    });
  }
}
