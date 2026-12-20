import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { TranslationService } from '../../../core/services/translation.service';
import {
  BotanicalPlantDetailDto,
  BotanicalPlantSummaryDto,
  GardenDto
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-catalog',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Base PostgreSQL · {{ plants().length }} espèce(s)</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'LANDING.CATALOG_TITLE' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">{{ 'LANDING.CATALOG_SUB' | translate }}</p>
        </div>
      </div>

      <!-- Search & Filters -->
      <div class="mg-card p-4 sm:p-5 space-y-3">
        <div class="grid sm:grid-cols-4 gap-3">
          <input [(ngModel)]="searchQuery" (ngModelChange)="loadPlants()"
                 placeholder="🔍 Rechercher nom commun, scientifique..."
                 class="mg-input sm:col-span-2">

          <select [(ngModel)]="selectedCategory" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Toutes catégories</option>
            @for (cat of categories(); track cat.code) {
              <option [value]="cat.code">{{ i18n.currentLang() === 'AR' ? cat.nameAr : cat.nameFr }}</option>
            }
          </select>

          <select [(ngModel)]="selectedWater" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Tous besoins en eau</option>
            <option value="LOW">Eau : Faible (sobre)</option>
            <option value="MEDIUM">Eau : Moyen</option>
            <option value="HIGH">Eau : Élevé</option>
          </select>
        </div>

        <div class="flex flex-wrap gap-2">
          @for (sun of sunLevels; track sun.value) {
            <button (click)="selectedSun = selectedSun === sun.value ? '' : sun.value; loadPlants()"
                    [class]="selectedSun === sun.value
                      ? 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#59358F] text-white'
                      : 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#F3EDFC] text-[#59358F] hover:bg-[#E9DDF7]'">
              {{ sun.icon }} {{ sun.label }}
            </button>
          }
          @if (searchQuery || selectedCategory || selectedWater || selectedSun) {
            <button (click)="resetFilters()" class="px-3.5 py-1.5 rounded-full text-xs font-semibold text-red-600 bg-red-50">
              Réinitialiser
            </button>
          }
        </div>
      </div>

      @if (feedback()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium flex justify-between items-center">
          <span>🌺 {{ feedback() }}</span>
          <button (click)="feedback.set('')" class="font-bold text-xs px-2">✕</button>
        </div>
      }

      @if (loading()) {
        <div class="mg-card p-10 text-center text-[#6E6288]">Chargement du catalogue botanique...</div>
      }

      <!-- Cards Grid -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
        @for (p of plants(); track p.id) {
          <article class="mg-card-hover overflow-hidden flex flex-col cursor-pointer" (click)="openDetail(p.id)">
            <div class="h-44 relative overflow-hidden bg-gradient-to-br from-[#E9DDF7] via-[#F3EDFC] to-[#EAF5EC] flex items-center justify-center">
              @if (p.imageUrl) {
                <img [src]="p.imageUrl" [alt]="p.nameFr" class="w-full h-full object-cover">
              } @else {
                <div class="text-center p-4">
                  <span class="text-4xl block mb-1">🌿</span>
                  <span class="text-[11px] font-semibold text-[#59358F] bg-white/80 px-2.5 py-0.5 rounded-full">
                    {{ p.categoryFr }}
                  </span>
                </div>
              }
              <span class="absolute top-3 end-3 px-2.5 py-1 rounded-full text-[11px] font-semibold bg-white/95 text-[#4B8B59] shadow-sm">
                💧 {{ waterLabel(p.waterNeed) }}
              </span>
              @if (p.priceMad) {
                <span class="absolute bottom-3 start-3 px-2.5 py-1 rounded-full text-[11px] font-bold bg-[#59358F] text-white shadow-sm">
                  {{ p.priceMad }} MAD
                </span>
              }
            </div>

            <div class="p-5 flex-1 flex flex-col space-y-2">
              <div>
                <h3 class="font-display text-lg font-bold text-[#292044] leading-snug">
                  {{ i18n.currentLang() === 'AR' ? p.nameAr : p.nameFr }}
                </h3>
                <p class="text-xs italic text-[#6E6288]">{{ p.scientificName }}</p>
              </div>
              <p class="text-sm text-[#6E6288] line-clamp-2 flex-1">{{ p.descriptionFr }}</p>
              <div class="flex flex-wrap gap-1.5 pt-1 text-[11px] font-medium">
                @if (p.sunLevel) {
                  <span class="px-2.5 py-0.5 rounded-full bg-[#FBF2D6] text-[#6A5010]">☀️ {{ sunLabel(p.sunLevel) }}</span>
                }
                @if (p.diseaseCount > 0) {
                  <span class="px-2.5 py-0.5 rounded-full bg-[#F3EDFC] text-[#59358F]">🔬 {{ p.diseaseCount }} maladie(s)</span>
                }
              </div>
              <div class="pt-2 border-t border-[#59358F]/10 flex items-center justify-between text-xs font-semibold text-[#59358F]">
                <span>Voir la fiche complète →</span>
                @if (p.soilNames) {
                  <span class="text-[#6E6288] font-normal truncate max-w-[140px]">{{ p.soilNames }}</span>
                }
              </div>
            </div>
          </article>
        }
      </div>

      <!-- Detailed Plant Modal -->
      @if (selectedDetail(); as d) {
        <div class="fixed inset-0 z-50 bg-[#292044]/55 backdrop-blur-sm flex items-center justify-center p-3 sm:p-6" (click)="selectedDetail.set(null)">
          <div class="bg-white rounded-[2rem] max-w-3xl w-full max-h-[90vh] overflow-y-auto shadow-2xl border border-[#59358F]/10 fade-in-up" (click)="$event.stopPropagation()">
            <div class="relative h-56 sm:h-64 bg-gradient-to-br from-[#59358F] to-[#4B8B59] overflow-hidden">
              @if (d.imageUrl) {
                <img [src]="d.imageUrl" [alt]="d.nameFr" class="w-full h-full object-cover">
              } @else {
                <div class="w-full h-full flex items-center justify-center text-7xl bg-gradient-to-br from-[#E9DDF7] to-[#EAF5EC]">🌿</div>
              }
              <div class="absolute inset-0 bg-gradient-to-t from-[#292044]/75 via-transparent to-transparent"></div>
              <button (click)="selectedDetail.set(null)"
                      class="absolute top-4 end-4 w-10 h-10 rounded-full bg-white/90 text-[#292044] font-bold shadow-md hover:bg-white">✕</button>
              <div class="absolute bottom-5 start-6 end-6 text-white">
                <span class="mg-pill bg-white/20 backdrop-blur text-white mb-1">{{ d.categoryFr }} · {{ d.categoryAr }}</span>
                <h2 class="font-display text-2xl sm:text-3xl font-bold">
                  {{ i18n.currentLang() === 'AR' ? d.nameAr : d.nameFr }}
                </h2>
                <p class="text-sm italic text-[#E9DDF7]">{{ d.scientificName }}</p>
              </div>
            </div>

            <div class="p-6 space-y-6">
              <p class="text-sm text-[#292044] leading-relaxed">{{ d.descriptionFr }}</p>

              <!-- Quick Badges -->
              <div class="grid grid-cols-2 sm:grid-cols-4 gap-3 text-center">
                <div class="p-3 rounded-2xl bg-[#F3EDFC]">
                  <p class="text-[11px] text-[#6E6288]">Eau</p>
                  <p class="font-bold text-sm text-[#59358F]">{{ waterLabel(d.waterNeed) }}</p>
                </div>
                <div class="p-3 rounded-2xl bg-[#FBF2D6]/60">
                  <p class="text-[11px] text-[#6E6288]">Soleil</p>
                  <p class="font-bold text-sm text-[#6A5010]">{{ sunLabel(d.sunLevel || '') }}</p>
                </div>
                <div class="p-3 rounded-2xl bg-[#EAF5EC]">
                  <p class="text-[11px] text-[#6E6288]">Température</p>
                  <p class="font-bold text-sm text-[#2F6A3C]">{{ d.idealTempMinC ?? '—' }}–{{ d.idealTempMaxC ?? '—' }}°C</p>
                </div>
                <div class="p-3 rounded-2xl bg-[#F3EDFC]">
                  <p class="text-[11px] text-[#6E6288]">Sécheresse</p>
                  <p class="font-bold text-sm text-[#59358F]">{{ waterLabel(d.droughtTolerance) }}</p>
                </div>
              </div>

              <!-- Soil & Maintenance -->
              <div class="grid sm:grid-cols-2 gap-4">
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/50 space-y-1.5">
                  <h4 class="font-display font-bold text-[#292044]">🪴 Sol & Drainage</h4>
                  @for (s of d.soils; track s.code) {
                    <p class="text-xs text-[#292044]">
                      <strong>{{ s.nameFr }}</strong> (drainage : {{ s.drainage }}@if (s.phMin) {, pH {{ s.phMin }}–{{ s.phMax }}})
                    </p>
                  }
                  @if (d.soils.length === 0) {
                    <p class="text-xs text-[#6E6288]">Non renseigné en base.</p>
                  }
                </div>

                <div class="p-4 rounded-2xl bg-[#EAF5EC]/60 space-y-1.5">
                  <h4 class="font-display font-bold text-[#292044]">✂️ Entretien</h4>
                  <p class="text-xs text-[#292044]">{{ d.maintenanceInstructions || 'Entretien courant adapté à la saison.' }}</p>
                  @if (d.pruningInstructions) {
                    <p class="text-xs text-[#2F6A3C]"><strong>Taille :</strong> {{ d.pruningInstructions }}</p>
                  }
                </div>
              </div>

              <!-- Watering by Season -->
              @if (d.waterRequirements.length > 0) {
                <div>
                  <h4 class="font-display font-bold text-[#292044] mb-2">💧 Besoins en eau par saison</h4>
                  <div class="grid grid-cols-2 sm:grid-cols-4 gap-2.5">
                    @for (w of d.waterRequirements; track w.season) {
                      <div class="p-3 rounded-2xl border border-[#59358F]/10 bg-white text-xs">
                        <p class="font-bold text-[#59358F]">{{ seasonLabel(w.season) }}</p>
                        <p class="text-[#292044] mt-0.5">Tous les {{ w.intervalDays }} j.</p>
                      </div>
                    }
                  </div>
                </div>
              }

              <!-- Common Diseases -->
              @if (d.diseases.length > 0) {
                <div>
                  <h4 class="font-display font-bold text-[#292044] mb-2">🔬 Maladies & ravageurs courants ({{ d.diseases.length }})</h4>
                  <div class="space-y-2">
                    @for (dis of d.diseases; track dis.id) {
                      <div class="p-3 rounded-2xl bg-[#F3EDFC]/50 border border-[#59358F]/10 text-xs">
                        <div class="flex items-center justify-between gap-2">
                          <span class="font-bold text-[#292044]">{{ dis.nameFr }}</span>
                          <span class="px-2 py-0.5 rounded-full text-[10px] font-bold"
                                [class]="dis.severityLevel === 'CRITICAL' || dis.severityLevel === 'HIGH' ? 'bg-red-100 text-red-700' : 'bg-[#FBF2D6] text-[#6A5010]'">
                            {{ dis.severityLevel }}
                          </span>
                        </div>
                        <p class="text-[#6E6288] mt-1">{{ dis.warningSigns }}</p>
                      </div>
                    }
                  </div>
                </div>
              }

              @if (d.isToxic) {
                <div class="p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs">
                  ⚠️ <strong>Attention toxicité :</strong> {{ d.toxicityNote || 'Tenir hors de portée des enfants et animaux.' }}
                </div>
              }

              <div class="flex flex-wrap gap-3 pt-2 border-t border-[#59358F]/10">
                @if (d.catalogId) {
                  <button (click)="addCatalogPlantToGarden(d.catalogId, d.nameFr)" class="mg-btn-primary text-sm flex-1">
                    + Ajouter à Mon Jardin
                  </button>
                }
                <button (click)="requestPlantation(d.nameFr)" class="mg-btn-secondary text-sm flex-1">
                  Demander via un jardinier
                </button>
              </div>
            </div>
          </div>
        </div>
      }
    </div>
  `
})
export class ClientCatalogComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  readonly i18n = inject(TranslationService);

  readonly plants = signal<BotanicalPlantSummaryDto[]>([]);
  readonly categories = signal<{ code: string; nameFr: string; nameAr: string; nameEn: string }[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedDetail = signal<BotanicalPlantDetailDto | null>(null);
  readonly feedback = signal('');
  readonly loading = signal(true);

  searchQuery = '';
  selectedCategory = '';
  selectedWater = '';
  selectedSun = '';

  readonly sunLevels = [
    { value: 'FULL_SUN', icon: '☀️', label: 'Plein soleil' },
    { value: 'PARTIAL_SHADE', icon: '⛅', label: 'Mi-ombre' },
    { value: 'SHADE', icon: '🌥️', label: 'Ombre' }
  ];

  ngOnInit(): void {
    this.api.getBotanicalCategories().subscribe((c) => this.categories.set(c));
    this.api.getGardens().subscribe((g) => this.gardens.set(g));
    this.loadPlants();
  }

  loadPlants(): void {
    this.loading.set(true);
    this.api.getBotanicalPlants({
      category: this.selectedCategory || undefined,
      waterNeed: this.selectedWater || undefined,
      sunLevel: this.selectedSun || undefined,
      q: this.searchQuery || undefined
    }).subscribe({
      next: (list) => {
        this.plants.set(list);
        this.loading.set(false);
      },
      error: () => this.loading.set(false)
    });
  }

  resetFilters(): void {
    this.searchQuery = '';
    this.selectedCategory = '';
    this.selectedWater = '';
    this.selectedSun = '';
    this.loadPlants();
  }

  openDetail(id: number): void {
    this.api.getBotanicalPlantDetail(id).subscribe((detail) => this.selectedDetail.set(detail));
  }

  addCatalogPlantToGarden(catalogId: number, name: string): void {
    const g = this.gardens()[0];
    if (!g) {
      this.feedback.set('Créez d’abord un jardin dans « Mon Jardin ».');
      return;
    }
    this.api.addPlantToGarden({ gardenId: g.id, plantId: catalogId, quantity: 1 }).subscribe(() => {
      this.feedback.set(`${name} ajouté à ${g.name} !`);
      this.selectedDetail.set(null);
    });
  }

  requestPlantation(name: string): void {
    this.selectedDetail.set(null);
    this.router.navigate(['/app/gardeners'], { queryParams: { plant: name } });
  }

  waterLabel(v: string): string {
    if (v === 'LOW' || v === 'FAIBLE') return 'Faible';
    if (v === 'MEDIUM' || v === 'MOYEN') return 'Moyen';
    if (v === 'HIGH' || v === 'ELEVE') return 'Élevé';
    return v;
  }

  sunLabel(v: string): string {
    if (v === 'FULL_SUN') return 'Plein soleil';
    if (v === 'PARTIAL_SHADE') return 'Mi-ombre';
    if (v === 'SHADE') return 'Ombre';
    if (v === 'BRIGHT_INDIRECT') return 'Lumière indirecte';
    return v || 'Variable';
  }

  seasonLabel(v: string): string {
    if (v === 'SPRING') return 'Printemps';
    if (v === 'SUMMER') return 'Été';
    if (v === 'AUTUMN') return 'Automne';
    if (v === 'WINTER') return 'Hiver';
    return v;
  }
}
