import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AlertDto, GardenDto, ServiceRequestDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-notifications',
  standalone: true,
  imports: [CommonModule, RouterLink, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.NOTIFICATIONS' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">Alertes capteurs de vos jardins (données simulées) et suivis de vos demandes de services.</p>
      </div>

      @if (loading()) {
        <div class="mg-card p-8 text-center text-[#6E6288]">{{ 'COMMON.LOADING' | translate }}</div>
      }

      <div class="grid lg:grid-cols-2 gap-6">
        <!-- Active IoT Alerts -->
        <div class="mg-card p-6 space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="font-display text-xl font-bold text-[#292044]">🔔 Alertes jardin ({{ alerts().length }})</h2>
            <a routerLink="/b2c/devices" class="text-xs font-semibold text-[#59358F] hover:underline">Voir capteurs →</a>
          </div>
          @if (alerts().length === 0) {
            <p class="text-sm text-[#2F6A3C] bg-[#EAF5EC] p-4 rounded-2xl">✓ {{ 'CLIENT.NO_ALERTS' | translate }}</p>
          } @else {
            <div class="space-y-3">
              @for (a of alerts(); track a.id) {
                <div class="p-4 rounded-2xl border flex items-start justify-between gap-3"
                     [class]="a.severity === 'CRITICAL' ? 'bg-red-50 border-red-200' : 'bg-[#FBF2D6]/60 border-[#D9B24C]/40'">
                  <div>
                    <span class="mg-pill text-[10px] mb-1"
                          [class]="a.severity === 'CRITICAL' ? 'bg-red-600 text-white' : 'bg-[#D9B24C] text-[#292044]'">
                      {{ a.alertType }} · {{ a.severity }}
                    </span>
                    <p class="text-sm font-medium text-[#292044]">{{ a.message }}</p>
                    <p class="text-[11px] text-[#6E6288] mt-1">{{ a.createdAt | date:'short' }}</p>
                  </div>
                  <button (click)="resolve(a.id)" class="mg-btn-sage text-xs shrink-0">{{ 'CLIENT.RESOLVE' | translate }}</button>
                </div>
              }
            </div>
          }
        </div>

        <!-- Recent Service Requests Updates -->
        <div class="mg-card p-6 space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="font-display text-xl font-bold text-[#292044]">🛠️ Mises à jour demandes ({{ requests().length }})</h2>
            <a routerLink="/b2c/services" class="text-xs font-semibold text-[#59358F] hover:underline">Gérer →</a>
          </div>
          @if (requests().length === 0) {
            <p class="text-sm text-[#6E6288]">Aucune demande de service envoyée pour le moment.</p>
          } @else {
            <div class="space-y-3">
              @for (r of requests(); track r.id) {
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/60 border border-[#59358F]/10 space-y-1">
                  <div class="flex items-center justify-between gap-2">
                    <p class="font-semibold text-sm text-[#292044]">{{ r.title }}</p>
                    <span class="mg-pill bg-white text-[#59358F] text-[10px]">{{ r.status }}</span>
                  </div>
                  <p class="text-xs text-[#6E6288]">
                    {{ r.serviceNameFr || r.projectType || 'Service' }} · {{ r.updatedAt | date:'short' }}
                  </p>
                  @if (r.assignedTeam) {
                    <p class="text-xs text-[#4B8B59] font-medium">Équipe assignée : {{ r.assignedTeam }}</p>
                  }
                </div>
              }
            </div>
          }
        </div>
      </div>
    </div>
  `
})
export class ClientNotificationsComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly loading = signal(true);
  readonly gardens = signal<GardenDto[]>([]);
  readonly alerts = signal<AlertDto[]>([]);
  readonly requests = signal<ServiceRequestDto[]>([]);

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.loading.set(true);
    this.api.getGardens().subscribe({
      next: (gs) => {
        this.gardens.set(gs);
        if (gs.length > 0) {
          this.api.getDashboard(gs[0].id).subscribe({
            next: (d) => this.alerts.set(d.activeAlerts),
            error: () => {}
          });
        }
        this.loading.set(false);
      },
      error: () => this.loading.set(false)
    });
    this.api.getMyServiceRequests().subscribe({
      next: (list) => this.requests.set(list),
      error: () => {}
    });
  }

  resolve(id: number): void {
    this.api.resolveAlert(id).subscribe(() => {
      this.alerts.update((list) => list.filter((a) => a.id !== id));
    });
  }
}
