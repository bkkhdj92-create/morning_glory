import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../core/services/api.service';
import { AdminStatsDto, ExtendedStatsDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { ChartCardComponent } from '../../../shared/components/chart-card/chart-card.component';

@Component({
  selector: 'app-admin-overview',
  standalone: true,
  imports: [CommonModule, TranslatePipe, ChartCardComponent],
  template: `
    <div class="space-y-6 fade-in-up">
      <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'ADMIN.OVERVIEW_TITLE' | translate }}</h1>

      @if (stats(); as s) {
        <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-4">
          <div class="mg-card p-5">
            <p class="text-xs text-[#6E6288]">{{ 'ADMIN.USERS_COUNT' | translate }}</p>
            <p class="font-display text-3xl font-bold text-[#59358F] mt-1">{{ s.totalUsers }}</p>
          </div>
          <div class="mg-card p-5">
            <p class="text-xs text-[#6E6288]">{{ 'ADMIN.GARDENS_COUNT' | translate }}</p>
            <p class="font-display text-3xl font-bold text-[#292044] mt-1">{{ s.totalGardens }}</p>
          </div>
          <div class="mg-card p-5">
            <p class="text-xs text-[#6E6288]">{{ 'ADMIN.ONLINE_SENSORS' | translate }}</p>
            <p class="font-display text-3xl font-bold text-[#4B8B59] mt-1">{{ s.onlineDevices }} / {{ s.totalDevices }}</p>
          </div>
          <div class="mg-card p-5">
            <p class="text-xs text-[#6E6288]">{{ 'ADMIN.CRITICAL_ALERTS' | translate }}</p>
            <p class="font-display text-3xl font-bold mt-1" [class]="s.criticalAlerts > 0 ? 'text-red-600' : 'text-[#4B8B59]'">{{ s.criticalAlerts }}</p>
            <p class="text-[11px] text-[#6E6288]">{{ s.openAlerts }} ouvertes</p>
          </div>
          <div class="mg-card p-5 col-span-2 sm:col-span-1">
            <p class="text-xs text-[#6E6288]">{{ 'ADMIN.WATER_SAVED' | translate }}</p>
            <p class="font-display text-3xl font-bold text-[#59358F] mt-1">{{ s.estimatedWaterSavedLiters }} L</p>
          </div>
        </div>
      }

      @if (ext(); as e) {
        <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-3">
          <div class="mg-card p-4 text-center bg-[#F3EDFC]/60">
            <p class="font-display text-2xl font-bold text-[#59358F]">{{ e.botanicalPlantsCount }}</p>
            <p class="text-[11px] text-[#6E6288]">Plantes</p>
          </div>
          <div class="mg-card p-4 text-center bg-[#EAF5EC]/70">
            <p class="font-display text-2xl font-bold text-[#4B8B59]">{{ e.diseasesCount }}</p>
            <p class="text-[11px] text-[#6E6288]">Maladies</p>
          </div>
          <div class="mg-card p-4 text-center bg-[#F3EDFC]/60">
            <p class="font-display text-2xl font-bold text-[#59358F]">{{ e.chatbotKnowledgeCount }}</p>
            <p class="text-[11px] text-[#6E6288]">Fiches Chatbot</p>
          </div>
          <div class="mg-card p-4 text-center bg-[#EAF5EC]/70">
            <p class="font-display text-2xl font-bold text-[#4B8B59]">{{ e.citiesCount }}</p>
            <p class="text-[11px] text-[#6E6288]">Villes</p>
          </div>
          <div class="mg-card p-4 text-center bg-[#F3EDFC]/60">
            <p class="font-display text-2xl font-bold text-[#59358F]">{{ e.gardenDesignsCount }}</p>
            <p class="text-[11px] text-[#6E6288]">Designs 3D</p>
          </div>
          <div class="mg-card p-4 text-center bg-[#FBF2D6]/60">
            <p class="font-display text-2xl font-bold text-[#6A5010]">{{ e.activeAiModelsCount }}</p>
            <p class="text-[11px] text-[#6A5010]">Modèles IA actifs</p>
          </div>
        </div>
      }

      @if (stats()) {
        <div class="grid lg:grid-cols-2 gap-6">
          <app-chart-card title="Croissance des jardins connectés" chartType="line" [labels]="growthLabels()" [datasets]="gardensDatasets()"></app-chart-card>
          <app-chart-card title="Eau économisée estimée (Litres)" chartType="bar" [labels]="growthLabels()" [datasets]="waterDatasets()"></app-chart-card>
        </div>
      }
    </div>
  `
})
export class AdminOverviewComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly stats = signal<AdminStatsDto | null>(null);
  readonly ext = signal<ExtendedStatsDto | null>(null);

  readonly growthLabels = computed(() => (this.stats()?.growthSeries ?? []).map((g) => g.label));
  readonly gardensDatasets = computed(() => [
    {
      label: 'Jardins actifs',
      data: (this.stats()?.growthSeries ?? []).map((g) => g.gardens),
      borderColor: '#59358F',
      backgroundColor: 'rgba(89, 53, 143, 0.14)',
      fill: true,
      tension: 0.35
    }
  ]);
  readonly waterDatasets = computed(() => [
    {
      label: 'Litres économisés',
      data: (this.stats()?.growthSeries ?? []).map((g) => g.litersSaved),
      backgroundColor: '#4B8B59',
      borderRadius: 10
    }
  ]);

  ngOnInit(): void {
    this.api.getAdminStats().subscribe((d) => this.stats.set(d));
    this.api.getAdminExtendedStats().subscribe((d) => this.ext.set(d));
  }
}
