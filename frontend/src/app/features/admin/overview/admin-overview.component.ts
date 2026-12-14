import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../core/services/api.service';
import { AdminStatsDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { ChartCardComponent } from '../../../shared/components/chart-card/chart-card.component';

@Component({
  selector: 'app-admin-overview',
  standalone: true,
  imports: [CommonModule, TranslatePipe, ChartCardComponent],
  template: `
    <div class="space-y-5">
      <h2 class="font-display text-xl sm:text-2xl text-[#3B3689]">{{ 'ADMIN.OVERVIEW_TITLE' | translate }}</h2>

      @if (stats(); as s) {
        <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-5 gap-3 sm:gap-4">
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'ADMIN.USERS_COUNT' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#3B3689] mt-1">{{ s.totalUsers }}</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'ADMIN.GARDENS_COUNT' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#3B3689] mt-1">{{ s.totalGardens }}</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'ADMIN.ONLINE_SENSORS' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#9AA781] mt-1">{{ s.onlineDevices }} / {{ s.totalDevices }}</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'ADMIN.CRITICAL_ALERTS' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold mt-1" [class]="s.criticalAlerts > 0 ? 'text-red-600' : 'text-[#9AA781]'">
              {{ s.criticalAlerts }}
            </p>
            <p class="font-data text-[10px] sm:text-[11px] text-slate-500">{{ s.openAlerts }} ouvertes</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5 col-span-2 sm:col-span-1">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">{{ 'ADMIN.WATER_SAVED' | translate }}</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#E7C34A] mt-1">{{ s.estimatedWaterSavedLiters }} L</p>
            <p class="font-data text-[10px] sm:text-[11px] text-slate-500">{{ s.totalWaterManagedLiters }} L gérés</p>
          </div>
        </div>

        <div class="grid lg:grid-cols-2 gap-4 sm:gap-6">
          <app-chart-card
            title="Croissance des jardins connectés (Maroc)"
            chartType="line"
            [labels]="growthLabels()"
            [datasets]="gardensDatasets()">
          </app-chart-card>

          <app-chart-card
            title="Volume cumulé d'eau économisée (Litres)"
            chartType="bar"
            [labels]="growthLabels()"
            [datasets]="waterDatasets()">
          </app-chart-card>
        </div>
      }
    </div>
  `
})
export class AdminOverviewComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly stats = signal<AdminStatsDto | null>(null);

  readonly growthLabels = computed(() => (this.stats()?.growthSeries ?? []).map((g) => g.label));
  readonly gardensDatasets = computed(() => [
    {
      label: 'Jardins actifs',
      data: (this.stats()?.growthSeries ?? []).map((g) => g.gardens),
      borderColor: '#3B3689',
      backgroundColor: 'rgba(59, 54, 137, 0.15)',
      fill: true,
      tension: 0.35
    }
  ]);
  readonly waterDatasets = computed(() => [
    {
      label: 'Litres économisés',
      data: (this.stats()?.growthSeries ?? []).map((g) => g.litersSaved),
      backgroundColor: '#9AA781',
      borderRadius: 8
    }
  ]);

  ngOnInit(): void {
    this.api.getAdminStats().subscribe((data) => this.stats.set(data));
  }
}
