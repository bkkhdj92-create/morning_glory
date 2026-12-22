import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { GardenDto, WaterReportResponse } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { ChartCardComponent } from '../../../shared/components/chart-card/chart-card.component';

@Component({
  selector: 'app-water-reports',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe, ChartCardComponent],
  template: `
    <div class="space-y-5">
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <h2 class="font-display text-xl sm:text-2xl text-[#59358F]">{{ 'CLIENT.WATER_REPORT_TITLE' | translate }}</h2>
        <div class="flex items-center gap-2">
          <select [ngModel]="selectedGardenId()" (ngModelChange)="loadReport($event)"
                  class="flex-1 sm:flex-none min-h-[44px] bg-white border border-[#59358F]/20 rounded-xl px-3.5 py-2 font-sans text-sm font-semibold text-[#59358F]">
            @for (g of gardens(); track g.id) {
              <option [ngValue]="g.id">{{ g.name }}</option>
            }
          </select>
          <button (click)="exportCsv()" class="mg-btn-secondary text-xs shrink-0">⬇ CSV</button>
        </div>
      </div>

      @if (report(); as r) {
        <div class="grid grid-cols-2 lg:grid-cols-4 gap-3 sm:gap-4">
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">Eau IA utilisée</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#59358F] mt-1">{{ r.smartWaterUsedLiters }} L</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">Arrosage classique</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-slate-500 mt-1">{{ r.traditionalEstimatedLiters }} L</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">Eau préservée</p>
            <p class="font-data text-xl sm:text-3xl font-bold text-[#4B8B59] mt-1">{{ r.litersSaved }} L (-{{ r.savingsPercent }}%)</p>
          </div>
          <div class="mg-card p-3.5 sm:p-5">
            <p class="font-data text-[11px] sm:text-xs text-slate-500">Économie (30j)</p>
            <p class="font-data text-2xl sm:text-3xl font-bold text-[#D9B24C] mt-1">{{ r.estimatedSavingsMad }} MAD</p>
          </div>
        </div>

        <app-chart-card
          title="Répartition journalière des arrosages (30 derniers jours)"
          chartType="bar"
          [labels]="chartLabels()"
          [datasets]="chartDatasets()">
        </app-chart-card>

        <!-- Mobile Log Cards (< lg) -->
        <div class="grid gap-2.5 lg:hidden">
          @for (log of r.logs; track log.id) {
            <div class="mg-card p-4 flex items-center justify-between gap-3">
              <div>
                <p class="font-sans font-semibold text-sm text-[#59358F]">{{ log.zoneName }}</p>
                <p class="font-data text-xs text-slate-500">{{ log.createdAt | date:'short' }} · {{ log.triggerType }}</p>
              </div>
              <div class="text-end font-data shrink-0">
                <p class="font-bold text-sm text-[#59358F]">{{ log.waterUsedLiters }} L</p>
                <p class="text-[11px] text-slate-400">{{ log.durationSeconds }}s</p>
              </div>
            </div>
          }
        </div>

        <!-- Desktop Table (lg+) -->
        <div class="hidden lg:block mg-card overflow-hidden">
          <div class="p-4 border-b border-slate-100">
            <h3 class="font-display text-lg text-[#59358F]">Historique détaillé des déclenchements</h3>
          </div>
          <div class="overflow-x-auto">
            <table class="w-full text-sm">
              <thead class="bg-[#F3EDFC] text-[#59358F] font-data text-xs uppercase">
                <tr>
                  <th class="px-5 py-3 text-start">Date</th>
                  <th class="px-5 py-3 text-start">Zone</th>
                  <th class="px-5 py-3 text-start">Déclencheur</th>
                  <th class="px-5 py-3 text-start">Durée</th>
                  <th class="px-5 py-3 text-start">Volume</th>
                </tr>
              </thead>
              <tbody class="divide-y divide-slate-100 font-data">
                @for (log of r.logs; track log.id) {
                  <tr>
                    <td class="px-5 py-3 text-xs text-slate-500">{{ log.createdAt | date:'medium' }}</td>
                    <td class="px-5 py-3 font-medium text-[#59358F]">{{ log.zoneName }}</td>
                    <td class="px-5 py-3">
                      <span class="px-2.5 py-0.5 rounded-full text-xs bg-[#F3EDFC] text-[#59358F]">
                        {{ log.triggerType }}
                      </span>
                    </td>
                    <td class="px-5 py-3">{{ log.durationSeconds }} s</td>
                    <td class="px-5 py-3 font-semibold">{{ log.waterUsedLiters }} L</td>
                  </tr>
                }
              </tbody>
            </table>
          </div>
        </div>
      }
    </div>
  `
})
export class WaterReportsComponent implements OnInit {
  private readonly api = inject(ApiService);

  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly report = signal<WaterReportResponse | null>(null);

  readonly chartLabels = computed(() => (this.report()?.dailyBreakdown ?? []).map((p) => `${p.day} · ${p.zoneName}`));
  readonly chartDatasets = computed(() => [
    {
      label: 'Litres utilisés',
      data: (this.report()?.dailyBreakdown ?? []).map((p) => p.liters),
      backgroundColor: '#59358F',
      borderRadius: 8
    }
  ]);

  ngOnInit(): void {
    this.api.getGardens().subscribe((gs) => {
      this.gardens.set(gs);
      if (gs.length > 0) this.loadReport(gs[0].id);
    });
  }

  loadReport(gardenId: number): void {
    this.selectedGardenId.set(gardenId);
    this.api.getWaterReport(gardenId).subscribe((res) => this.report.set(res));
  }

  exportCsv(): void {
    const r = this.report();
    if (!r) return;
    const rows = [
      ['Date', 'Zone', 'Type', 'Duree_s', 'Eau_L'],
      ...r.logs.map((l) => [l.createdAt, l.zoneName, l.triggerType, String(l.durationSeconds), String(l.waterUsedLiters)])
    ];
    const csv = rows.map((line) => line.join(',')).join('\n');
    const blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = `rapport-eau-morning-glory-${r.gardenId}.csv`;
    a.click();
    URL.revokeObjectURL(url);
  }
}
