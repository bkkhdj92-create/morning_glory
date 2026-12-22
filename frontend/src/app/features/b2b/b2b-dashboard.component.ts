import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../core/services/api.service';
import { GardenDto, ProProfileDto, ServiceRequestDto } from '../../core/models/api.models';
import { TranslatePipe } from '../../core/pipes/translate.pipe';

@Component({
  selector: 'app-b2b-dashboard',
  standalone: true,
  imports: [CommonModule, RouterLink, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Partenaire Professionnel · Morning Glory Tech</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">
            {{ profile()?.companyName || ('NAV.B2B_DASHBOARD' | translate) }}
          </h1>
          <p class="text-sm text-[#6E6288] mt-1">
            Pilotez vos demandes d'intégration technologique (irrigation, capteurs, solaire) pour les jardins de vos clients.
          </p>
        </div>
        <a routerLink="/b2b/requests" class="mg-btn-primary text-sm">+ Nouvelle demande projet</a>
      </div>

      <!-- KPI Strip -->
      <div class="grid grid-cols-2 lg:grid-cols-4 gap-4">
        <div class="mg-card p-5">
          <p class="text-xs text-[#6E6288] font-semibold">Demandes totales</p>
          <p class="font-display text-3xl font-bold text-[#59358F] mt-1">{{ requests().length }}</p>
        </div>
        <div class="mg-card p-5">
          <p class="text-xs text-[#6E6288] font-semibold">En attente / Étude</p>
          <p class="font-display text-3xl font-bold text-[#D9B24C] mt-1">{{ pendingCount() }}</p>
        </div>
        <div class="mg-card p-5">
          <p class="text-xs text-[#6E6288] font-semibold">En cours / Terminées</p>
          <p class="font-display text-3xl font-bold text-[#4B8B59] mt-1">{{ activeOrDoneCount() }}</p>
        </div>
        <div class="mg-card p-5">
          <p class="text-xs text-[#6E6288] font-semibold">Sites clients suivis</p>
          <p class="font-display text-3xl font-bold text-[#292044] mt-1">{{ gardens().length }}</p>
        </div>
      </div>

      <!-- Quick cards -->
      <div class="grid md:grid-cols-3 gap-5">
        <a routerLink="/b2b/profile" class="mg-card-hover p-6 space-y-2">
          <span class="text-3xl">🏢</span>
          <h2 class="font-display text-lg font-bold text-[#292044]">{{ 'NAV.B2B_PROFILE' | translate }}</h2>
          <p class="text-xs text-[#6E6288]">
            {{ profile()?.activityType || 'Complétez les informations de votre entreprise en PostgreSQL.' }}
          </p>
          <span class="text-xs font-semibold text-[#59358F] inline-block pt-1">Gérer le profil →</span>
        </a>
        <a routerLink="/b2b/services" class="mg-card-hover p-6 space-y-2">
          <span class="text-3xl">⚙️</span>
          <h2 class="font-display text-lg font-bold text-[#292044]">{{ 'NAV.B2B_SERVICES' | translate }}</h2>
          <p class="text-xs text-[#6E6288]">Irrigation intelligente, capteurs IoT, éclairage solaire et intégration sur mesure.</p>
          <span class="text-xs font-semibold text-[#59358F] inline-block pt-1">Explorer les offres →</span>
        </a>
        <a routerLink="/b2b/projects" class="mg-card-hover p-6 space-y-2">
          <span class="text-3xl">🏡</span>
          <h2 class="font-display text-lg font-bold text-[#292044]">{{ 'NAV.B2B_PROJECTS' | translate }}</h2>
          <p class="text-xs text-[#6E6288]">Créez des espaces verts clients, plans 3D et suivez des capteurs simulés.</p>
          <span class="text-xs font-semibold text-[#59358F] inline-block pt-1">Ouvrir les projets →</span>
        </a>
      </div>

      <!-- Recent Requests -->
      <div class="mg-card p-6 space-y-4">
        <div class="flex items-center justify-between">
          <h2 class="font-display text-xl font-bold text-[#292044]">Dernières demandes de projets</h2>
          <a routerLink="/b2b/requests" class="text-xs font-semibold text-[#59358F] hover:underline">Voir tout →</a>
        </div>
        @if (requests().length === 0) {
          <p class="text-sm text-[#6E6288]">Aucune demande soumise pour le moment. Cliquez sur « Nouvelle demande projet » pour commencer.</p>
        } @else {
          <div class="space-y-3">
            @for (r of requests().slice(0, 5); track r.id) {
              <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/10 flex flex-wrap justify-between items-center gap-3">
                <div>
                  <p class="font-semibold text-sm text-[#292044]">{{ r.title }}</p>
                  <p class="text-xs text-[#6E6288]">
                    {{ r.serviceNameFr || 'Intégration tech' }}
                    @if (r.regionNameFr) { · {{ r.regionNameFr }} }
                    @if (r.gardenDimensions) { · {{ r.gardenDimensions }} }
                  </p>
                </div>
                <span class="mg-pill bg-white text-[#59358F]">{{ r.status }}</span>
              </div>
            }
          </div>
        }
      </div>
    </div>
  `
})
export class B2bDashboardComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly profile = signal<ProProfileDto | null>(null);
  readonly requests = signal<ServiceRequestDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);

  readonly pendingCount = computed(() =>
    this.requests().filter((r) => r.status === 'PENDING' || r.status === 'REVIEWING').length
  );
  readonly activeOrDoneCount = computed(() =>
    this.requests().filter((r) => r.status === 'ASSIGNED' || r.status === 'IN_PROGRESS' || r.status === 'COMPLETED').length
  );

  ngOnInit(): void {
    this.api.getProProfile().subscribe({ next: (p) => this.profile.set(p), error: () => {} });
    this.api.getMyServiceRequests().subscribe({ next: (list) => this.requests.set(list), error: () => {} });
    this.api.getGardens().subscribe({ next: (gs) => this.gardens.set(gs), error: () => {} });
  }
}
