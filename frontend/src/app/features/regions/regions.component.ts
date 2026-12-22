import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../core/services/api.service';
import { AuthService } from '../../core/services/auth.service';
import { TranslationService } from '../../core/services/translation.service';
import { RegionDetailDto, RegionSummaryDto } from '../../core/models/api.models';

@Component({
  selector: 'app-regions',
  standalone: true,
  imports: [CommonModule, RouterLink],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Maroc · 12 régions administratives</span>
        <h1 class="font-display text-3xl font-bold text-[#292044]">Régions du Maroc : sols, eau & plantes adaptées</h1>
        <p class="text-sm text-[#6E6288] mt-1">
          Données qualitatives issues de PostgreSQL avec indication des sources institutionnelles et statut de vérification.
        </p>
      </div>

      <div class="p-3.5 rounded-2xl bg-[#FBF2D6]/60 border border-[#D9B24C]/40 text-xs text-[#6A5010]">
        ⚠️ <strong>Transparence des données :</strong> les niveaux de stress hydrique, sols et salinité marqués <code>TO_VERIFY</code> sont des repères qualitatifs à faire valider avec les agences locales (ABH, INRA, DGM). Aucune donnée chiffrée inventée n'est affichée.
      </div>

      @if (errorMsg()) {
        <div class="p-4 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm flex justify-between items-center gap-2">
          <span>⚠️ {{ errorMsg() }}</span>
          <button type="button" (click)="loadRegions()" class="text-xs font-bold underline">Réessayer</button>
        </div>
      }

      @if (loading()) {
        <div class="mg-card p-10 text-center text-[#6E6288]">Chargement des 12 régions...</div>
      }

      <div class="grid lg:grid-cols-12 gap-6">
        <!-- Regions List -->
        <div class="lg:col-span-4 space-y-2.5 max-h-[75vh] overflow-y-auto pe-1">
          @for (r of regions(); track r.code) {
            <button type="button" (click)="selectRegion(r.code)"
                    class="w-full text-start p-4 rounded-2xl border transition flex items-start justify-between gap-2"
                    [class]="selectedCode() === r.code
                      ? 'bg-[#59358F] text-white border-[#59358F] shadow-md'
                      : 'bg-white text-[#292044] border-[#59358F]/10 hover:bg-[#F3EDFC]'">
              <div class="min-w-0">
                <p class="font-display text-sm font-bold truncate">{{ i18n.pick(r.nameFr, r.nameAr, r.nameEn) }}</p>
                <p class="text-[11px] opacity-80 truncate">{{ r.capitalCity }} · {{ r.cityCount }} ville(s) · {{ r.soilCount }} sol(s)</p>
              </div>
              <span class="px-2 py-0.5 rounded-full text-[10px] font-bold shrink-0"
                    [ngClass]="selectedCode() === r.code ? 'bg-white/20 text-white' : stressBadge(r.waterStressLevel)">
                {{ stressLabel(r.waterStressLevel) }}
              </span>
            </button>
          }
        </div>

        <!-- Region Detail Panel -->
        <div class="lg:col-span-8 space-y-5">
          @if (loadingDetail()) {
            <div class="mg-card p-10 text-center text-[#6E6288]">Chargement du profil régional...</div>
          } @else {
            @if (detail(); as d) {
            <div class="mg-card p-6 space-y-4">
              <div class="flex flex-wrap items-start justify-between gap-3">
                <div>
                  <div class="flex flex-wrap items-center gap-2 mb-1">
                    <span class="mg-pill bg-[#E9DDF7] text-[#59358F] text-[10px]">{{ d.region.code }}</span>
                    <span class="mg-pill text-[10px]" [ngClass]="stressBadge(d.region.waterStressLevel)">
                      Stress hydrique : {{ stressLabel(d.region.waterStressLevel) }}
                    </span>
                    <span class="mg-pill bg-[#FBF2D6] text-[#6A5010] text-[10px]">{{ d.region.verificationStatus }}</span>
                  </div>
                  <h2 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">
                    {{ i18n.pick(d.region.nameFr, d.region.nameAr, d.region.nameEn) }}
                  </h2>
                  <p class="text-xs text-[#6E6288]">Chef-lieu : {{ d.region.capitalCity }}</p>
                </div>
                <a [routerLink]="catalogPath()" class="mg-btn-secondary text-xs">
                  Voir les plantes →
                </a>
              </div>

              <!-- Water Profile -->
              @if (d.waterProfile; as wp) {
                <div class="p-4 rounded-2xl bg-[#E0F2FE]/55 border border-[#0284C7]/20 space-y-2 text-xs">
                  <div class="flex flex-wrap items-center justify-between gap-2">
                    <h3 class="font-display text-base font-bold text-[#0369A1]">💧 Eau & bassin hydraulique</h3>
                    @if (wp.sourceCode) {
                      <span class="px-2 py-0.5 rounded-full bg-white text-[10px] font-semibold text-[#0369A1]">Source : {{ wp.sourceCode }}</span>
                    }
                  </div>
                  <p><strong>Bassin :</strong> {{ wp.basinName }}</p>
                  <p><strong>Ressource principale :</strong> {{ wp.mainSourceFr }}</p>
                  <p><strong>Qualité pour l'irrigation :</strong> {{ wp.irrigationQualityFr }} (salinité/dureté : {{ wp.salinityHardnessLevel }})</p>
                  <p><strong>Restrictions possibles :</strong> {{ wp.restrictionsFr }}</p>
                  <p><strong>Méthodes économes :</strong> {{ wp.savingMethodsFr }}</p>
                  @if (wp.treatedWaterReuseFr) {
                    <p><strong>Réutilisation eaux traitées :</strong> {{ wp.treatedWaterReuseFr }}</p>
                  }
                </div>
              }

              <!-- Soils -->
              <div class="space-y-2">
                <h3 class="font-display text-lg font-bold text-[#292044]">🌱 Types de sol dominants ({{ d.soilProfiles.length }})</h3>
                <div class="grid sm:grid-cols-2 gap-3">
                  @for (s of d.soilProfiles; track s.id) {
                    <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/10 text-xs space-y-1">
                      <div class="flex items-center justify-between gap-2">
                        <p class="font-bold text-[#59358F]">{{ i18n.pick(s.soilNameFr, s.soilNameAr, s.soilNameEn) }}</p>
                        <span class="px-2 py-0.5 rounded-full bg-white text-[10px] font-semibold">{{ s.dominance }}</span>
                      </div>
                      @if (s.textureFr) { <p><strong>Texture :</strong> {{ s.textureFr }}</p> }
                      @if (s.phNote) { <p><strong>pH indicatif :</strong> {{ s.phNote }}</p> }
                      @if (s.drainageLevel) { <p><strong>Drainage :</strong> {{ s.drainageLevel }} · <strong>Salinité :</strong> {{ s.salinityRisk }}</p> }
                      @if (s.amendmentsFr) { <p class="text-[#2F6A3C]"><strong>Amendements :</strong> {{ s.amendmentsFr }}</p> }
                      <p class="text-[10px] text-[#6E6288]">{{ s.sourceCode || 'Source à préciser' }} · {{ s.verificationStatus }}</p>
                    </div>
                  }
                </div>
              </div>

              <!-- Cities -->
              <div class="space-y-2">
                <h3 class="font-display text-lg font-bold text-[#292044]">📍 Villes principales ({{ d.cities.length }})</h3>
                <div class="flex flex-wrap gap-2 text-xs">
                  @for (c of d.cities; track c.id) {
                    <span class="px-3 py-1.5 rounded-full bg-white border border-[#59358F]/15 text-[#292044]">
                      {{ c.isRegionalCapital ? '★ ' : '' }}{{ i18n.pick(c.nameFr, c.nameAr, c.nameEn) }}
                      @if (c.climateZoneNameFr) { <span class="text-[#6E6288]"> · {{ c.climateZoneNameFr }}</span> }
                    </span>
                  }
                </div>
              </div>

              <!-- Computed plant recommendations -->
              <div class="grid sm:grid-cols-2 gap-4 pt-1">
                <div class="p-4 rounded-2xl bg-[#EAF5EC]/70 border border-[#4B8B59]/20 space-y-2">
                  <h3 class="font-display text-base font-bold text-[#2F6A3C]">✓ Plantes adaptées ({{ d.recommendedPlants.length }})</h3>
                  <div class="flex flex-wrap gap-1.5">
                    @for (p of d.recommendedPlants; track p.id) {
                      <a [routerLink]="[catalogPath()]" [queryParams]="{ plantId: p.id }"
                         class="px-2.5 py-1 rounded-full bg-white text-[11px] font-semibold text-[#2F6A3C] border border-[#4B8B59]/20 hover:bg-[#D7ECD9]">
                        {{ i18n.pick(p.nameFr, p.nameAr, p.nameEn) }}
                      </a>
                    }
                  </div>
                </div>

                <div class="p-4 rounded-2xl bg-red-50/75 border border-red-200 space-y-2">
                  <h3 class="font-display text-base font-bold text-red-700">⚠️ À éviter / modérer ({{ d.avoidPlants.length }})</h3>
                  @if (d.avoidPlants.length === 0) {
                    <p class="text-xs text-[#6E6288]">Aucune exclusion automatique pour ce niveau de stress hydrique.</p>
                  } @else {
                    <div class="flex flex-wrap gap-1.5">
                      @for (p of d.avoidPlants; track p.id) {
                        <a [routerLink]="[catalogPath()]" [queryParams]="{ plantId: p.id }"
                           class="px-2.5 py-1 rounded-full bg-white text-[11px] font-semibold text-red-700 border border-red-200 hover:bg-red-100">
                          {{ i18n.pick(p.nameFr, p.nameAr, p.nameEn) }}
                        </a>
                      }
                    </div>
                  }
                </div>
              </div>
            </div>
            }
          }
        </div>
      </div>
    </div>
  `
})
export class RegionsComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);

  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly selectedCode = signal('');
  readonly detail = signal<RegionDetailDto | null>(null);
  readonly loading = signal(true);
  readonly loadingDetail = signal(false);
  readonly errorMsg = signal('');

  ngOnInit(): void {
    this.loadRegions();
  }

  catalogPath(): string {
    if (this.auth.isPro()) return '/b2b/catalog';
    if (this.auth.isClient()) return '/b2c/catalog';
    return '/catalog';
  }

  loadRegions(): void {
    this.loading.set(true);
    this.errorMsg.set('');
    this.api.getRegions().subscribe({
      next: (list) => {
        this.regions.set(list);
        this.loading.set(false);
        if (list.length > 0 && !this.selectedCode()) {
          this.selectRegion(list[0].code);
        }
      },
      error: () => {
        this.loading.set(false);
        this.errorMsg.set('Impossible de charger les régions du Maroc.');
      }
    });
  }

  selectRegion(code: string): void {
    this.selectedCode.set(code);
    this.loadingDetail.set(true);
    this.detail.set(null);
    this.api.getRegionDetail(code).subscribe({
      next: (d) => {
        this.detail.set(d);
        this.loadingDetail.set(false);
      },
      error: () => {
        this.loadingDetail.set(false);
        this.errorMsg.set(`Impossible de charger le détail de la région ${code}.`);
      }
    });
  }

  stressLabel(level?: string): string {
    if (level === 'VERY_HIGH') return 'Très élevé';
    if (level === 'HIGH') return 'Élevé';
    if (level === 'MEDIUM') return 'Moyen';
    if (level === 'LOW') return 'Faible';
    return level || '—';
  }

  stressBadge(level?: string): string {
    if (level === 'VERY_HIGH') return 'bg-red-100 text-red-700';
    if (level === 'HIGH') return 'bg-orange-100 text-orange-700';
    if (level === 'MEDIUM') return 'bg-[#FBF2D6] text-[#6A5010]';
    return 'bg-[#EAF5EC] text-[#2F6A3C]';
  }
}
