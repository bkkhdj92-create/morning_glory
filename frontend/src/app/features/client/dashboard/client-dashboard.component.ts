import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AuthService } from '../../../core/services/auth.service';
import { DashboardResponse, GardenDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-dashboard',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <!-- Greeting header faithful to mockup -->
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">
            {{ 'CLIENT.WELCOME' | translate }}, {{ firstName() }} ! 👋
          </h1>
          <p class="text-[#6E6288] mt-1">{{ 'CLIENT.WELCOME_SUB' | translate }}</p>
        </div>

        @if (gardens().length > 0) {
          <div class="flex items-center gap-2">
            <span class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.SELECT_GARDEN' | translate }}</span>
            <select [ngModel]="selectedGardenId()" (ngModelChange)="onSelectGarden($event)"
                    class="mg-input w-auto py-2 px-4 min-h-[42px] text-sm font-semibold text-[#59358F]">
              @for (g of gardens(); track g.id) {
                <option [ngValue]="g.id">{{ g.name }} ({{ g.city }})</option>
              }
            </select>
          </div>
        }
      </div>

      <!-- Loading state -->
      @if (loading()) {
        <div class="mg-card p-10 text-center text-[#6E6288]">Chargement de votre espace jardin...</div>
      }

      <!-- Empty state when user has no garden -->
      @if (!loading() && gardens().length === 0) {
        <div class="mg-card p-8 sm:p-12 text-center space-y-4">
          <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-20 h-20 mx-auto">
          <h2 class="font-display text-2xl font-bold text-[#292044]">Créez votre premier jardin connecté</h2>
          <p class="text-sm text-[#6E6288] max-w-md mx-auto">
            Ajoutez votre jardin pour suivre vos zones, vos plantes et planifier votre conception 3D.
          </p>
          <a routerLink="/b2c/my-garden" class="mg-btn-primary">🌿 Aller à Mon Jardin</a>
        </div>
      }

      <!-- Hero Garden Card matching mockup top-right -->
      <div class="grid lg:grid-cols-12 gap-6">
        <a routerLink="/b2c/my-garden"
           class="lg:col-span-7 relative rounded-[2rem] overflow-hidden shadow-[0_18px_45px_-16px_rgba(89,53,143,0.28)] border-2 border-white group min-h-[240px] sm:min-h-[290px] flex flex-col justify-end">
          <img src="/assets/images/hero-garden.jpg" alt="Mon Jardin"
               class="absolute inset-0 w-full h-full object-cover group-hover:scale-105 transition-transform duration-500">
          <div class="absolute inset-0 bg-gradient-to-t from-[#292044]/80 via-[#292044]/25 to-transparent"></div>
          <div class="relative z-10 p-6 flex items-end justify-between gap-4 text-white">
            <div>
              @if (dashboard(); as d) {
                <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-[#4B8B59] text-white text-xs font-semibold mb-2">
                  ● {{ d.zones.length }} zone(s) · {{ d.garden.surfaceM2 }} m²
                </span>
                <h2 class="font-display text-2xl sm:text-3xl font-bold">{{ d.garden.name }}</h2>
                <p class="text-sm text-[#E9DDF7]">📍 {{ d.garden.city }} · {{ d.gardenPlants.length }} plante(s)</p>
              } @else {
                <h2 class="font-display text-2xl sm:text-3xl font-bold">Mon Jardin</h2>
                <p class="text-sm text-[#E9DDF7]">Gérez vos espaces, zones et plantes</p>
              }
            </div>
            <span class="w-11 h-11 rounded-full bg-white/20 backdrop-blur flex items-center justify-center text-xl group-hover:bg-white group-hover:text-[#59358F] transition">
              →
            </span>
          </div>
        </a>

        <!-- 4 Iconic Shortcut Cards faithful to mockup -->
        <div class="lg:col-span-5 grid grid-cols-2 gap-4">
          <a routerLink="/b2c/design-3d" class="mg-card-hover p-5 flex flex-col items-center justify-center text-center gap-2.5 bg-gradient-to-br from-white to-[#F3EDFC]/70">
            <div class="w-12 h-12 rounded-2xl bg-[#E9DDF7] text-[#59358F] flex items-center justify-center text-2xl">🏡</div>
            <p class="font-semibold text-sm text-[#292044]">Design 3D</p>
            <p class="text-[11px] text-[#6E6288]">Conception interactive</p>
          </a>

          <a routerLink="/b2c/devices" class="mg-card-hover p-5 flex flex-col items-center justify-center text-center gap-2.5 bg-gradient-to-br from-white to-[#EAF5EC]/60">
            <div class="w-12 h-12 rounded-2xl bg-[#EAF5EC] text-[#4B8B59] flex items-center justify-center text-2xl">💧</div>
            <p class="font-semibold text-sm text-[#292044]">Arrosage Automatique</p>
            <p class="text-[11px] text-[#6E6288]">Manuel & règles auto</p>
          </a>

          <a routerLink="/b2c/analysis" class="mg-card-hover p-5 flex flex-col items-center justify-center text-center gap-2.5 bg-gradient-to-br from-white to-[#F3EDFC]/70">
            <div class="w-12 h-12 rounded-2xl bg-[#E9DDF7] text-[#59358F] flex items-center justify-center text-2xl">🔬</div>
            <p class="font-semibold text-sm text-[#292044]">Analyse des Plantes</p>
            <p class="text-[11px] text-[#6E6288]">Diagnostic & 28 maladies</p>
          </a>

          <a routerLink="/b2c/devices" class="mg-card-hover p-5 flex flex-col items-center justify-center text-center gap-2.5 bg-gradient-to-br from-white to-[#EAF5EC]/60">
            <div class="w-12 h-12 rounded-2xl bg-[#EAF5EC] text-[#4B8B59] flex items-center justify-center text-2xl">📊</div>
            <p class="font-semibold text-sm text-[#292044]">Capteurs & Suivi</p>
            <p class="text-[11px] text-[#6E6288]">Humidité, temp., alertes</p>
          </a>
        </div>
      </div>

      <!-- KPI Summary Strip -->
      @if (dashboard(); as d) {
        <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
          <div class="mg-card p-5">
            <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.SOIL_MOISTURE' | translate }} moy.</p>
            <p class="font-display text-3xl font-bold text-[#59358F] mt-1">{{ avgMoisture() }}%</p>
            <p class="text-xs text-[#4B8B59] mt-1 font-medium">● Données simulées IoT</p>
          </div>
          <div class="mg-card p-5">
            <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.TEMPERATURE' | translate }} moy.</p>
            <p class="font-display text-3xl font-bold text-[#292044] mt-1">{{ avgTemp() }}°C</p>
            <p class="text-xs text-[#6E6288] mt-1">{{ d.garden.city }}</p>
          </div>
          <div class="mg-card p-5">
            <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.WATER_7D' | translate }}</p>
            <p class="font-display text-3xl font-bold text-[#4B8B59] mt-1">{{ d.totalWater7dLiters }} L</p>
            <p class="text-xs text-[#6E6288] mt-1">Économie est. {{ d.estimatedSavingsMad }} MAD</p>
          </div>
          <div class="mg-card p-5">
            <p class="text-xs font-semibold text-[#6E6288]">{{ 'CLIENT.ACTIVE_ALERTS' | translate }}</p>
            <p class="font-display text-3xl font-bold mt-1" [class]="d.activeAlerts.length > 0 ? 'text-red-600' : 'text-[#4B8B59]'">
              {{ d.activeAlerts.length }}
            </p>
            <p class="text-xs text-[#6E6288] mt-1">Surveillance temps réel</p>
          </div>
        </div>

        <!-- Notifications & Alerts + Quick Actions -->
        <div class="grid lg:grid-cols-3 gap-6">
          <div class="lg:col-span-2 mg-card p-6 space-y-4">
            <div class="flex items-center justify-between">
              <h3 class="font-display text-xl font-bold text-[#292044]">🔔 {{ 'CLIENT.ACTIVE_ALERTS' | translate }}</h3>
              <a routerLink="/b2c/devices" class="text-xs font-semibold text-[#59358F] hover:underline">Voir capteurs →</a>
            </div>
            @if (d.activeAlerts.length === 0) {
              <div class="p-4 rounded-2xl bg-[#EAF5EC] text-[#2F6A3C] text-sm font-medium flex items-center gap-2">
                <span>✓</span>
                <span>{{ 'CLIENT.NO_ALERTS' | translate }}</span>
              </div>
            } @else {
              <div class="space-y-3">
                @for (alert of d.activeAlerts; track alert.id) {
                  <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3 p-4 rounded-2xl border"
                       [class]="alert.severity === 'CRITICAL' ? 'bg-red-50 border-red-200' : 'bg-[#FBF2D6]/60 border-[#D9B24C]/40'">
                    <div>
                      <span class="mg-pill text-[10px] mb-1"
                            [class]="alert.severity === 'CRITICAL' ? 'bg-red-600 text-white' : 'bg-[#D9B24C] text-[#292044]'">
                        {{ alert.alertType }} · {{ alert.severity }}
                      </span>
                      <p class="text-sm font-medium text-[#292044]">{{ alert.message }}</p>
                    </div>
                    <button (click)="resolveAlert(alert.id)" class="mg-btn-sage text-xs shrink-0">
                      {{ 'CLIENT.RESOLVE' | translate }}
                    </button>
                  </div>
                }
              </div>
            }
          </div>

          <div class="mg-card p-6 space-y-3 bg-gradient-to-br from-white to-[#F3EDFC]">
            <h3 class="font-display text-xl font-bold text-[#292044]">Raccourcis utiles</h3>
            <a routerLink="/b2c/catalog" class="flex items-center justify-between p-3.5 rounded-2xl bg-white border border-[#59358F]/10 hover:border-[#59358F]/30 transition">
              <span class="text-sm font-semibold">🌺 Catalogue (194 plantes)</span>
              <span class="text-[#59358F]">→</span>
            </a>
            <a routerLink="/b2c/assistant" class="flex items-center justify-between p-3.5 rounded-2xl bg-white border border-[#59358F]/10 hover:border-[#59358F]/30 transition">
              <span class="text-sm font-semibold">💬 Assistant Morning Glory</span>
              <span class="text-[#59358F]">→</span>
            </a>
            <a routerLink="/b2c/services" class="flex items-center justify-between p-3.5 rounded-2xl bg-white border border-[#59358F]/10 hover:border-[#59358F]/30 transition">
              <span class="text-sm font-semibold">🛠️ Demander un service</span>
              <span class="text-[#59358F]">→</span>
            </a>
            <a routerLink="/b2c/notifications" class="flex items-center justify-between p-3.5 rounded-2xl bg-white border border-[#59358F]/10 hover:border-[#59358F]/30 transition">
              <span class="text-sm font-semibold">🔔 Notifications & suivis</span>
              <span class="text-[#59358F]">→</span>
            </a>
          </div>
        </div>
      }
    </div>
  `
})
export class ClientDashboardComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly auth = inject(AuthService);

  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly dashboard = signal<DashboardResponse | null>(null);
  readonly loading = signal(true);

  ngOnInit(): void {
    this.api.getGardens().subscribe({
      next: (list) => {
        this.gardens.set(list);
        this.loading.set(false);
        if (list.length > 0) {
          this.selectedGardenId.set(list[0].id);
          this.loadDashboard(list[0].id);
        }
      },
      error: () => this.loading.set(false)
    });
  }

  firstName(): string {
    return (this.auth.currentUser()?.fullName || 'Jardinier').split(' ')[0];
  }

  onSelectGarden(id: number): void {
    this.selectedGardenId.set(id);
    this.loadDashboard(id);
  }

  loadDashboard(gardenId: number): void {
    this.api.getDashboard(gardenId).subscribe({
      next: (res) => this.dashboard.set(res),
      error: () => {}
    });
  }

  resolveAlert(id: number): void {
    const gId = this.selectedGardenId();
    this.api.resolveAlert(id).subscribe(() => {
      if (gId) this.loadDashboard(gId);
    });
  }

  avgMoisture(): number {
    const zs = this.dashboard()?.zones ?? [];
    if (!zs.length) return 0;
    return Math.round(zs.reduce((sum, z) => sum + Number(z.latestSoilMoisturePct || 0), 0) / zs.length);
  }

  avgTemp(): number {
    const zs = this.dashboard()?.zones ?? [];
    if (!zs.length) return 0;
    return Math.round((zs.reduce((sum, z) => sum + Number(z.latestTemperatureC || 0), 0) / zs.length) * 10) / 10;
  }
}
