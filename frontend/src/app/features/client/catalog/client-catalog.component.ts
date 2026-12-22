import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, Router, RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AuthService } from '../../../core/services/auth.service';
import { TranslationService } from '../../../core/services/translation.service';
import {
  BotanicalPlantDetailDto,
  GardenDto,
  PlantExtrasDto,
  PlantV2SummaryDto,
  RegionSummaryDto,
  SoilDto
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-catalog',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">PostgreSQL · {{ plants().length }} espèce(s)</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'LANDING.CATALOG_TITLE' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">{{ 'LANDING.CATALOG_SUB' | translate }}</p>
        </div>
      </div>

      <!-- Permanent health disclaimer -->
      <div class="p-3.5 rounded-2xl bg-[#FBF2D6]/60 border border-[#D9B24C]/40 text-xs text-[#6A5010]">
        ⚠️ {{ 'COMMON.HEALTH_DISCLAIMER' | translate }}
      </div>

      <!-- Search & Filters V2 -->
      <div class="mg-card p-4 sm:p-5 space-y-3">
        <div class="grid sm:grid-cols-2 lg:grid-cols-5 gap-3">
          <input [(ngModel)]="searchQuery" (ngModelChange)="loadPlants()"
                 placeholder="🔍 Nom commun, scientifique..."
                 class="mg-input lg:col-span-2">

          <select [(ngModel)]="selectedCategory" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Toutes catégories</option>
            @for (cat of categories(); track cat.code) {
              <option [value]="cat.code">{{ i18n.pick(cat.nameFr, cat.nameAr, cat.nameEn) }}</option>
            }
          </select>

          <select [(ngModel)]="selectedRegion" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Toutes régions du Maroc</option>
            @for (r of regions(); track r.code) {
              <option [value]="r.code">{{ i18n.pick(r.nameFr, r.nameAr, r.nameEn) }}</option>
            }
          </select>

          <select [(ngModel)]="selectedSoil" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Tous types de sol</option>
            @for (s of soils(); track s.code) {
              <option [value]="s.code">{{ i18n.pick(s.nameFr, s.nameAr, s.nameEn) }}</option>
            }
          </select>
        </div>

        <div class="grid sm:grid-cols-3 gap-3">
          <select [(ngModel)]="selectedWater" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Tous besoins en eau</option>
            <option value="LOW">Eau : Faible (sobre)</option>
            <option value="MEDIUM">Eau : Moyen</option>
            <option value="HIGH">Eau : Élevé</option>
          </select>

          <select [(ngModel)]="selectedSun" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Tous ensoleillements</option>
            <option value="FULL_SUN">☀️ Plein soleil</option>
            <option value="PARTIAL_SHADE">⛅ Mi-ombre</option>
            <option value="SHADE">🌥️ Ombre</option>
            <option value="BRIGHT_INDIRECT">💡 Lumière indirecte</option>
          </select>

          <select [(ngModel)]="selectedBenefit" (ngModelChange)="loadPlants()" class="mg-input">
            <option value="">Tous bénéfices</option>
            <option value="ORNAMENTAL">Ornemental</option>
            <option value="SHADE">Ombrage</option>
            <option value="POLLINATOR">Pollinisateurs</option>
            <option value="WATER_SAVING">Économie d'eau</option>
            <option value="EDIBLE">Comestible</option>
            <option value="TRADITIONAL_USE">Usage traditionnel</option>
          </select>
        </div>

        <div class="flex flex-wrap gap-2 items-center pt-1">
          <button type="button" (click)="allergySafe = !allergySafe; loadPlants()"
                  [class]="allergySafe ? 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#4B8B59] text-white' : 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#EAF5EC] text-[#2F6A3C]'">
            ✓ Adapté allergies/asthme
          </button>
          <button type="button" (click)="kidsSafe = !kidsSafe; loadPlants()"
                  [class]="kidsSafe ? 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#4B8B59] text-white' : 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#EAF5EC] text-[#2F6A3C]'">
            ✓ Sans danger enfants
          </button>
          <button type="button" (click)="petsSafe = !petsSafe; loadPlants()"
                  [class]="petsSafe ? 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#4B8B59] text-white' : 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#EAF5EC] text-[#2F6A3C]'">
            ✓ Sans danger animaux
          </button>

          @if (hasActiveFilters()) {
            <button type="button" (click)="resetFilters()" class="ms-auto px-3.5 py-1.5 rounded-full text-xs font-semibold text-red-600 bg-red-50">
              {{ 'COMMON.RESET' | translate }}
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

      @if (listError()) {
        <div class="p-4 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm flex flex-wrap justify-between items-center gap-2">
          <span>⚠️ {{ listError() }}</span>
          <button type="button" (click)="loadPlants()" class="text-xs font-bold underline">Réessayer</button>
        </div>
      }

      @if (loading()) {
        <div class="mg-card p-10 text-center text-[#6E6288]">{{ 'COMMON.LOADING' | translate }}</div>
      }

      <!-- Cards Grid -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
        @for (p of plants(); track p.id) {
          <article class="mg-card-hover overflow-hidden flex flex-col cursor-pointer" (click)="openDetail(p)">
            <div class="h-44 relative overflow-hidden bg-gradient-to-br from-[#E9DDF7] via-[#F3EDFC] to-[#EAF5EC] flex items-center justify-center">
              @if (p.imageUrl && !brokenImages().has(p.id)) {
                <img [src]="p.imageUrl"
                     [alt]="i18n.pick(p.nameFr, p.nameAr, p.nameEn)"
                     loading="lazy"
                     (error)="markImageBroken(p.id)"
                     class="w-full h-full object-cover">
              } @else {
                <div class="w-full h-full p-4 flex flex-col items-center justify-center text-center bg-gradient-to-br"
                     [ngClass]="categoryFallbackClass(p.categoryCode)">
                  <span class="text-[10px] font-bold uppercase tracking-wider text-[#59358F]/80 mb-1">
                    {{ p.categoryName }}
                  </span>
                  <p class="font-display text-base font-bold text-[#292044] leading-tight">
                    {{ i18n.pick(p.nameFr, p.nameAr, p.nameEn) }}
                  </p>
                  <p class="text-[11px] italic text-[#6E6288] mt-0.5">{{ p.scientificName }}</p>
                  <span class="mt-2 px-2.5 py-0.5 rounded-full bg-white/85 text-[10px] font-medium text-[#6E6288]">
                    Photo botanique à compléter
                  </span>
                </div>
              }
              <span class="absolute top-3 end-3 px-2.5 py-1 rounded-full text-[11px] font-semibold bg-white/95 text-[#4B8B59] shadow-sm">
                💧 {{ waterLabel(p.waterNeed) }}
              </span>
              @if (p.precautionCount > 0 || p.isToxic) {
                <span class="absolute top-3 start-3 px-2.5 py-1 rounded-full text-[11px] font-bold shadow-sm"
                      [class]="p.maxPrecautionSeverity === 'HIGH' ? 'bg-red-600 text-white' : 'bg-[#D9B24C] text-[#292044]'">
                  ⚠️ Précaution {{ p.maxPrecautionSeverity || 'INFO' }}
                </span>
              }
              @if (p.isEndemicMorocco) {
                <span class="absolute bottom-3 start-3 px-2.5 py-1 rounded-full text-[10px] font-bold bg-[#292044]/85 text-white">
                  🇲🇦 Endémique / Maroc
                </span>
              }
              @if (p.priceMad) {
                <span class="absolute bottom-3 end-3 px-2.5 py-1 rounded-full text-[10px] font-bold bg-[#59358F] text-white shadow-sm">
                  {{ p.priceMad }} MAD
                </span>
              }
            </div>

            <div class="p-5 flex-1 flex flex-col space-y-2.5">
              <div>
                <h3 class="font-display text-lg font-bold text-[#292044] leading-snug">
                  {{ i18n.pick(p.nameFr, p.nameAr, p.nameEn) }}
                </h3>
                <p class="text-xs italic text-[#6E6288]">{{ p.scientificName }}</p>
              </div>
              <p class="text-sm text-[#6E6288] line-clamp-2 flex-1">{{ p.description }}</p>
              <div class="flex flex-wrap gap-1.5 pt-0.5 text-[10px] font-semibold">
                <span class="px-2 py-0.5 rounded-full bg-[#F3EDFC] text-[#59358F]">{{ p.categoryName }}</span>
                @if (p.sunLevel) {
                  <span class="px-2 py-0.5 rounded-full bg-[#FBF2D6] text-[#6A5010]">☀️ {{ sunLabel(p.sunLevel) }}</span>
                }
                @for (b of p.benefits.slice(0, 2); track b) {
                  <span class="px-2 py-0.5 rounded-full bg-[#EAF5EC] text-[#2F6A3C]">{{ benefitLabel(b) }}</span>
                }
              </div>

              <div class="pt-2.5 border-t border-[#59358F]/10 flex items-center gap-2">
                <button type="button" (click)="openDetail(p); $event.stopPropagation()"
                        class="flex-1 mg-btn-secondary text-xs py-2 min-h-[38px]">
                  Voir les détails
                </button>
                <button type="button" (click)="selectPlantQuick(p); $event.stopPropagation()"
                        class="mg-btn-outline text-xs py-2 px-3.5 min-h-[38px]">
                  Sélectionner
                </button>
              </div>
            </div>
          </article>
        }
      </div>

      @if (!loading() && !listError() && plants().length === 0) {
        <div class="mg-card p-10 text-center space-y-2">
          <p class="text-2xl">🌱</p>
          <p class="font-semibold text-[#292044]">Aucune plante ne correspond à ces filtres.</p>
          <button (click)="resetFilters()" class="mg-btn-secondary text-xs">{{ 'COMMON.RESET' | translate }}</button>
        </div>
      }

      <!-- Detailed Modal Sheet (handles loading, error & full real DB data) -->
      @if (modalOpen()) {
        <div class="fixed inset-0 z-50 flex items-end sm:items-center justify-center p-0 sm:p-4 bg-[#292044]/55 backdrop-blur-sm" (click)="closeDetail()">
          <div class="bg-white w-full sm:max-w-3xl max-h-[92vh] overflow-y-auto rounded-t-[2rem] sm:rounded-[2rem] shadow-2xl fade-in-up" (click)="$event.stopPropagation()">
            @if (loadingDetail()) {
              <div class="p-12 text-center space-y-3">
                <p class="text-3xl animate-pulse">🌿</p>
                <p class="text-sm text-[#6E6288]">Chargement de la fiche botanique complète...</p>
              </div>
            } @else if (detailError()) {
              <div class="p-10 text-center space-y-4">
                <p class="text-3xl">⚠️</p>
                <p class="text-sm text-red-700 font-medium">{{ detailError() }}</p>
                <div class="flex justify-center gap-2">
                  @if (lastDetailId) {
                    <button type="button" (click)="openDetailById(lastDetailId)" class="mg-btn-primary text-xs">Réessayer</button>
                  }
                  <button type="button" (click)="closeDetail()" class="mg-btn-outline text-xs">Fermer</button>
                </div>
              </div>
            } @else {
              @if (selectedDetail(); as d) {
              <div class="relative h-56 sm:h-64 bg-gradient-to-br from-[#E9DDF7] via-[#F3EDFC] to-[#EAF5EC] overflow-hidden">
                @if (d.imageUrl && !brokenDetailImage()) {
                  <img [src]="d.imageUrl"
                       [alt]="i18n.pick(d.nameFr, d.nameAr, d.nameEn)"
                       (error)="brokenDetailImage.set(true)"
                       class="w-full h-full object-cover">
                  <div class="absolute inset-0 bg-gradient-to-t from-[#292044]/65 via-transparent to-transparent"></div>
                } @else {
                  <div class="w-full h-full p-6 flex flex-col items-center justify-center text-center bg-gradient-to-br"
                       [ngClass]="categoryFallbackClass(d.categoryCode)">
                    <p class="text-xs font-bold uppercase tracking-widest text-[#59358F]">{{ d.categoryFr }}</p>
                    <p class="font-display text-2xl sm:text-3xl font-bold text-[#292044] mt-1">
                      {{ i18n.pick(d.nameFr, d.nameAr, d.nameEn) }}
                    </p>
                    <p class="text-sm italic text-[#6E6288] mt-1">{{ d.scientificName }}</p>
                    <span class="mt-3 px-3 py-1 rounded-full bg-white/90 text-xs text-[#6E6288]">
                      Photo botanique non encore disponible en base
                    </span>
                  </div>
                }
                <button type="button" (click)="closeDetail()" aria-label="Fermer"
                        class="absolute top-4 end-4 w-10 h-10 rounded-full bg-white/95 text-[#292044] font-bold shadow">✕</button>
                <div class="absolute bottom-4 start-4 end-4 flex flex-wrap items-end justify-between gap-2">
                  <div class="flex flex-wrap gap-2">
                    <span class="bg-white/95 px-3 py-1 rounded-full text-xs font-bold text-[#59358F]">
                      {{ i18n.pick(d.categoryFr, d.categoryAr, d.categoryFr) }}
                    </span>
                    @if (d.verificationStatus) {
                      <span class="bg-[#292044]/80 text-white px-3 py-1 rounded-full text-[11px] font-semibold">
                        {{ d.verificationStatus }}
                      </span>
                    }
                  </div>
                  @if (d.priceMad) {
                    <span class="bg-[#59358F] text-white px-3 py-1 rounded-full text-xs font-bold shadow">
                      {{ d.priceMad }} MAD
                    </span>
                  }
                </div>
              </div>

              <div class="p-6 space-y-5">
                <div>
                  <h2 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">{{ i18n.pick(d.nameFr, d.nameAr, d.nameEn) }}</h2>
                  <p class="text-sm italic text-[#6E6288]">
                    {{ d.scientificName }}
                    @if (d.nameAr && i18n.currentLang() !== 'AR') { · <span class="not-italic">{{ d.nameAr }}</span> }
                    @if (d.nameEn && i18n.currentLang() !== 'EN') { · <span class="not-italic">{{ d.nameEn }}</span> }
                  </p>
                </div>

                @if (d.descriptionFr) {
                  <p class="text-sm text-[#292044] leading-relaxed">{{ d.descriptionFr }}</p>
                }

                @if (d.originNote) {
                  <p class="text-xs text-[#6E6288] bg-[#F3EDFC]/50 px-3.5 py-2 rounded-xl">
                    <strong>Origine :</strong> {{ d.originNote }}
                  </p>
                }

                <!-- Health Precautions -->
                @if (selectedExtras(); as ex) {
                  @if (ex.precautions.length > 0) {
                    <div class="p-4 rounded-2xl bg-red-50 border border-red-200 space-y-2">
                      <h3 class="font-display text-base font-bold text-red-700">⚠️ Précautions santé & sécurité</h3>
                      @for (pr of ex.precautions; track pr.id) {
                        <div class="text-xs text-red-800 bg-white/80 p-2.5 rounded-xl border border-red-100">
                          <span class="font-bold">{{ pr.precautionType }} ({{ pr.severity }})</span> —
                          {{ i18n.pick(pr.noteFr, pr.noteAr, pr.noteEn) }}
                          <span class="text-[10px] text-red-500 ms-1">[{{ pr.verificationStatus }}]</span>
                        </div>
                      }
                      <p class="text-[11px] text-red-700 italic">{{ 'COMMON.HEALTH_DISCLAIMER' | translate }}</p>
                    </div>
                  }
                } @else if (d.isToxic && d.toxicityNote) {
                  <div class="p-4 rounded-2xl bg-red-50 border border-red-200 text-xs text-red-800">
                    <strong>⚠️ Toxicité signalée :</strong> {{ d.toxicityNote }}
                  </div>
                }

                <!-- Key characteristics grid -->
                <div class="grid grid-cols-2 sm:grid-cols-4 gap-3 text-xs">
                  <div class="p-3 rounded-2xl bg-[#F3EDFC]">
                    <p class="text-[#6E6288]">Besoins en eau</p>
                    <p class="font-bold text-[#59358F] mt-0.5">💧 {{ waterLabel(d.waterNeed) }}</p>
                    <p class="text-[10px] text-[#6E6288] mt-0.5">Sécheresse : {{ d.droughtTolerance || '—' }}</p>
                  </div>
                  <div class="p-3 rounded-2xl bg-[#FBF2D6]/70">
                    <p class="text-[#6E6288]">Exposition</p>
                    <p class="font-bold text-[#6A5010] mt-0.5">☀️ {{ sunLabel(d.sunLevel || '') }}</p>
                    @if (d.sunMinHours || d.sunMaxHours) {
                      <p class="text-[10px] text-[#6A5010] mt-0.5">{{ d.sunMinHours ?? '?' }}–{{ d.sunMaxHours ?? '?' }} h/j</p>
                    }
                  </div>
                  <div class="p-3 rounded-2xl bg-[#EAF5EC]">
                    <p class="text-[#6E6288]">Température idéale</p>
                    <p class="font-bold text-[#2F6A3C] mt-0.5">{{ d.idealTempMinC ?? '—' }}° à {{ d.idealTempMaxC ?? '—' }}°C</p>
                    @if (d.humidityPref) {
                      <p class="text-[10px] text-[#2F6A3C] mt-0.5">Air : {{ d.humidityPref }}</p>
                    }
                  </div>
                  <div class="p-3 rounded-2xl bg-[#F3EDFC]">
                    <p class="text-[#6E6288]">Usage & cycle</p>
                    <p class="font-bold text-[#292044] mt-0.5">
                      {{ d.isIndoor ? 'Intérieur' : '' }}{{ d.isIndoor && d.isOutdoor ? ' / ' : '' }}{{ d.isOutdoor ? 'Extérieur' : '' }}
                    </p>
                    @if (d.growthDuration) {
                      <p class="text-[10px] text-[#6E6288] mt-0.5">{{ d.growthDuration }}</p>
                    }
                  </div>
                </div>

                <!-- Flower colors & benefits -->
                @if (d.flowerColors.length || selectedExtras()?.benefits?.length) {
                  <div class="flex flex-wrap gap-2 text-xs">
                    @for (c of d.flowerColors; track c) {
                      <span class="px-3 py-1 rounded-full bg-[#F3EDFC] text-[#59358F] font-medium">🌸 Couleur : {{ c }}</span>
                    }
                    @for (b of selectedExtras()?.benefits ?? []; track b) {
                      <span class="px-3 py-1 rounded-full bg-[#EAF5EC] text-[#2F6A3C] font-medium">✓ {{ benefitLabel(b) }}</span>
                    }
                  </div>
                }

                <!-- Seasonal watering schedule -->
                @if (d.waterRequirements.length) {
                  <div class="space-y-2">
                    <h3 class="font-display text-lg font-bold text-[#292044]">Calendrier d'arrosage par saison</h3>
                    <div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-2.5 text-xs">
                      @for (wr of d.waterRequirements; track wr.season) {
                        <div class="p-3 rounded-2xl bg-[#EAF5EC]/55 border border-[#4B8B59]/15 space-y-0.5">
                          <p class="font-bold text-[#2F6A3C]">{{ seasonLabel(wr.season) }}</p>
                          <p class="text-[#292044]">Tous les {{ wr.intervalDays }} j</p>
                          @if (wr.volumeLMin || wr.volumeLMax) {
                            <p class="text-[#6E6288]">{{ wr.volumeLMin ?? '?' }}–{{ wr.volumeLMax ?? '?' }} L</p>
                          }
                          @if (wr.notes) {
                            <p class="text-[10px] text-[#6E6288]">{{ wr.notes }}</p>
                          }
                        </div>
                      }
                    </div>
                  </div>
                }

                <!-- Soils -->
                @if (d.soils.length) {
                  <div>
                    <h3 class="font-display text-lg font-bold text-[#292044] mb-2">Types de sol recommandés</h3>
                    <div class="flex flex-wrap gap-2">
                      @for (s of d.soils; track s.code) {
                        <span class="px-3 py-1.5 rounded-full bg-[#F3EDFC] text-xs font-medium text-[#292044]">
                          {{ i18n.pick(s.nameFr, s.nameAr, s.nameFr) }} · drainage {{ s.drainage }}
                          @if (s.phMin || s.phMax) { · pH {{ s.phMin ?? '?' }}–{{ s.phMax ?? '?' }} }
                        </span>
                      }
                    </div>
                  </div>
                }

                <!-- Care & Climate -->
                @if (d.maintenanceInstructions || d.fertilizerRecommendation || d.pruningInstructions || d.sunNotes || d.climateNotes) {
                  <div class="p-4 rounded-2xl bg-[#EAF5EC]/70 border border-[#4B8B59]/20 space-y-2 text-xs sm:text-sm">
                    <h3 class="font-display text-base font-bold text-[#2F6A3C]">Conseils d'entretien & climat</h3>
                    @if (d.maintenanceInstructions) { <p><strong>Entretien :</strong> {{ d.maintenanceInstructions }}</p> }
                    @if (d.pruningInstructions) { <p><strong>Taille :</strong> {{ d.pruningInstructions }}</p> }
                    @if (d.fertilizerRecommendation) { <p><strong>Fertilisation :</strong> {{ d.fertilizerRecommendation }}</p> }
                    @if (d.sunNotes) { <p><strong>Exposition :</strong> {{ d.sunNotes }}</p> }
                    @if (d.climateNotes) { <p><strong>Climat :</strong> {{ d.climateNotes }}</p> }
                    @if (d.frostMinC !== null && d.frostMinC !== undefined || d.heatMaxC !== null && d.heatMaxC !== undefined) {
                      <p class="text-xs text-[#2F6A3C]">
                        Tolérance thermique : gel {{ d.frostMinC ?? '—' }}°C / chaleur {{ d.heatMaxC ?? '—' }}°C
                        @if (d.rainfallMinMm || d.rainfallMaxMm) { · pluie {{ d.rainfallMinMm ?? '?' }}–{{ d.rainfallMaxMm ?? '?' }} mm }
                      </p>
                    }
                  </div>
                }

                <!-- Seasons -->
                @if (d.seasons.length) {
                  <div class="space-y-1.5">
                    <h3 class="font-display text-base font-bold text-[#292044]">Périodes clés</h3>
                    <div class="flex flex-wrap gap-2 text-xs">
                      @for (se of d.seasons; track se.seasonType) {
                        <span class="px-3 py-1 rounded-full bg-[#FBF2D6]/70 text-[#6A5010] font-medium">
                          {{ se.seasonType }} : mois {{ se.months.join(', ') }}
                        </span>
                      }
                    </div>
                  </div>
                }

                <!-- Diseases -->
                @if (d.diseases.length) {
                  <div class="space-y-2">
                    <h3 class="font-display text-lg font-bold text-[#292044]">Maladies courantes ({{ d.diseases.length }})</h3>
                    <div class="grid sm:grid-cols-2 gap-2.5">
                      @for (dis of d.diseases; track dis.id) {
                        <div class="p-3.5 rounded-2xl border border-[#59358F]/10 bg-[#F3EDFC]/50 text-xs space-y-1">
                          <div class="flex items-center justify-between gap-2">
                            <span class="font-bold text-[#59358F]">{{ dis.nameFr }}</span>
                            <span class="px-2 py-0.5 rounded-full bg-white text-[10px] font-bold">{{ dis.severityLevel }}</span>
                          </div>
                          @if (dis.warningSigns) { <p class="text-[#292044]">{{ dis.warningSigns }}</p> }
                          @else { <p class="text-[#6E6288]">{{ dis.descriptionFr }}</p> }
                        </div>
                      }
                    </div>
                  </div>
                }

                <!-- Moroccan regions -->
                @if (d.regions.length) {
                  <div class="space-y-1.5">
                    <h3 class="font-display text-base font-bold text-[#292044]">Présence au Maroc</h3>
                    <div class="flex flex-wrap gap-2 text-xs">
                      @for (reg of d.regions; track reg.nameFr) {
                        <span class="px-3 py-1 rounded-full bg-white border border-[#59358F]/15 text-[#292044]">
                          🇲🇦 {{ i18n.pick(reg.nameFr, reg.nameAr, reg.nameFr) }} ({{ reg.presence }})
                        </span>
                      }
                    </div>
                  </div>
                }

                <!-- Related Plants -->
                @if (selectedExtras(); as ex) {
                  @if (ex.relatedPlants.length > 0) {
                    <div class="space-y-2">
                      <h3 class="font-display text-lg font-bold text-[#292044]">Plantes similaires / liées</h3>
                      <div class="flex flex-wrap gap-2">
                        @for (rp of ex.relatedPlants; track rp.id) {
                          <button type="button" (click)="openDetailById(rp.id)"
                                  class="px-3 py-1.5 rounded-full bg-[#F3EDFC] hover:bg-[#E9DDF7] text-xs font-semibold text-[#59358F]">
                            {{ i18n.pick(rp.nameFr, rp.nameAr, rp.nameEn) }}
                          </button>
                        }
                      </div>
                    </div>
                  }
                }

                <!-- Action buttons -->
                <div class="flex flex-wrap gap-3 pt-3 border-t border-[#59358F]/10">
                  @if (auth.isAuthenticated() && (auth.isClient() || auth.isPro()) && d.catalogId) {
                    <button type="button" (click)="addCatalogPlantToGarden(d.catalogId, d.nameFr)" class="mg-btn-green flex-1 text-sm">
                      + Ajouter à mon jardin
                    </button>
                  }
                  @if (auth.isAuthenticated() && auth.isClient()) {
                    <button type="button" (click)="requestPlantation(d.nameFr)" class="mg-btn-primary flex-1 text-sm">
                      Demander un service
                    </button>
                  }
                  @if (auth.isAuthenticated() && auth.isPro()) {
                    <button type="button" (click)="requestProProject(d.nameFr)" class="mg-btn-primary flex-1 text-sm">
                      Intégrer à un projet B2B
                    </button>
                  }
                  @if (!auth.isAuthenticated()) {
                    <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-primary flex-1 text-sm">
                      Créer un compte pour gérer mon jardin →
                    </a>
                  }
                </div>
              </div>
              }
            }
          </div>
        </div>
      }
    </div>
  `
})
export class ClientCatalogComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  private readonly route = inject(ActivatedRoute);
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);

  readonly placeholderImg = '/assets/images/plant-placeholder.svg';

  readonly plants = signal<PlantV2SummaryDto[]>([]);
  readonly categories = signal<{ code: string; nameFr: string; nameAr: string; nameEn: string }[]>([]);
  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly soils = signal<SoilDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedDetail = signal<BotanicalPlantDetailDto | null>(null);
  readonly selectedExtras = signal<PlantExtrasDto | null>(null);
  readonly modalOpen = signal(false);
  readonly loadingDetail = signal(false);
  readonly detailError = signal('');
  readonly feedback = signal('');
  readonly listError = signal('');
  readonly loading = signal(true);
  readonly brokenImages = signal<Set<number>>(new Set());
  readonly brokenDetailImage = signal(false);

  lastDetailId: number | null = null;

  searchQuery = '';
  selectedCategory = '';
  selectedRegion = '';
  selectedSoil = '';
  selectedWater = '';
  selectedSun = '';
  selectedBenefit = '';
  allergySafe = false;
  kidsSafe = false;
  petsSafe = false;

  ngOnInit(): void {
    this.api.getBotanicalCategories().subscribe({ next: (c) => this.categories.set(c), error: () => {} });
    this.api.getRegions().subscribe({ next: (r) => this.regions.set(r), error: () => {} });
    this.api.getBotanicalSoils().subscribe({ next: (s) => this.soils.set(s), error: () => {} });
    if (this.auth.isAuthenticated() && (this.auth.isClient() || this.auth.isPro())) {
      this.api.getGardens().subscribe({ next: (g) => this.gardens.set(g), error: () => {} });
    }
    this.loadPlants();

    const qPlantId = Number(this.route.snapshot.queryParamMap.get('plantId'));
    if (qPlantId > 0) {
      this.openDetailById(qPlantId);
    }
  }

  markImageBroken(plantId: number): void {
    const next = new Set(this.brokenImages());
    next.add(plantId);
    this.brokenImages.set(next);
  }

  categoryFallbackClass(code?: string): string {
    const c = (code || '').toUpperCase();
    if (c.includes('FLOWER') || c.includes('CLIMB')) return 'from-[#F3EDFC] via-[#E9DDF7] to-[#FFFFFF]';
    if (c.includes('TREE') || c.includes('FRUIT') || c.includes('PALM')) return 'from-[#EAF5EC] via-[#D7ECD9] to-[#F3EDFC]';
    if (c.includes('AROM') || c.includes('VEG')) return 'from-[#EAF5EC] via-[#FBF2D6]/60 to-[#FFFFFF]';
    if (c.includes('SUCC') || c.includes('CACT')) return 'from-[#FBF2D6]/60 via-[#EAF5EC] to-[#F3EDFC]';
    if (c.includes('AQUA')) return 'from-[#E0F2FE] via-[#EAF5EC] to-[#F3EDFC]';
    return 'from-[#F3EDFC] via-[#FFFFFF] to-[#EAF5EC]';
  }

  hasActiveFilters(): boolean {
    return !!(
      this.searchQuery ||
      this.selectedCategory ||
      this.selectedRegion ||
      this.selectedSoil ||
      this.selectedWater ||
      this.selectedSun ||
      this.selectedBenefit ||
      this.allergySafe ||
      this.kidsSafe ||
      this.petsSafe
    );
  }

  loadPlants(): void {
    this.loading.set(true);
    this.listError.set('');
    this.api.getBotanicalPlantsV2({
      q: this.searchQuery || undefined,
      category: this.selectedCategory || undefined,
      region: this.selectedRegion || undefined,
      soil: this.selectedSoil || undefined,
      water: this.selectedWater || undefined,
      sun: this.selectedSun || undefined,
      benefit: this.selectedBenefit || undefined,
      allergySafe: this.allergySafe || undefined,
      kidsSafe: this.kidsSafe || undefined,
      petsSafe: this.petsSafe || undefined,
      lang: this.i18n.currentLang()
    }).subscribe({
      next: (list) => {
        this.plants.set(list);
        this.loading.set(false);
      },
      error: () => {
        this.loading.set(false);
        this.listError.set('Impossible de charger le catalogue botanique. Vérifiez votre connexion au serveur.');
      }
    });
  }

  resetFilters(): void {
    this.searchQuery = '';
    this.selectedCategory = '';
    this.selectedRegion = '';
    this.selectedSoil = '';
    this.selectedWater = '';
    this.selectedSun = '';
    this.selectedBenefit = '';
    this.allergySafe = false;
    this.kidsSafe = false;
    this.petsSafe = false;
    this.loadPlants();
  }

  openDetail(p: PlantV2SummaryDto): void {
    this.openDetailById(p.id);
  }

  openDetailById(id: number): void {
    this.lastDetailId = id;
    this.modalOpen.set(true);
    this.loadingDetail.set(true);
    this.brokenDetailImage.set(false);
    this.detailError.set('');
    this.selectedDetail.set(null);
    this.selectedExtras.set(null);

    this.api.getBotanicalPlantDetail(id).subscribe({
      next: (detail) => {
        this.selectedDetail.set(detail);
        this.loadingDetail.set(false);
      },
      error: () => {
        this.loadingDetail.set(false);
        this.detailError.set('Impossible de charger la fiche détaillée de cette plante. Réessayez.');
      }
    });

    this.api.getBotanicalPlantExtras(id).subscribe({
      next: (ex) => this.selectedExtras.set(ex),
      error: () => {}
    });
  }

  selectPlantQuick(p: PlantV2SummaryDto): void {
    const label = this.i18n.pick(p.nameFr, p.nameAr, p.nameEn);
    if (this.auth.isAuthenticated() && this.auth.isClient()) {
      this.requestPlantation(label);
    } else if (this.auth.isAuthenticated() && this.auth.isPro()) {
      this.requestProProject(label);
    } else {
      this.openDetail(p);
    }
  }

  closeDetail(): void {
    this.modalOpen.set(false);
    this.selectedDetail.set(null);
    this.selectedExtras.set(null);
    this.detailError.set('');
    this.loadingDetail.set(false);
  }

  addCatalogPlantToGarden(catalogId: number, name: string): void {
    const g = this.gardens()[0];
    if (!g) {
      this.feedback.set('Créez d’abord un jardin dans « Mon Jardin ».');
      this.closeDetail();
      return;
    }
    this.api.addPlantToGarden({ gardenId: g.id, plantId: catalogId, quantity: 1 }).subscribe({
      next: () => {
        this.feedback.set(`${name} ajouté à ${g.name} !`);
        this.closeDetail();
      },
      error: () => this.feedback.set('Impossible d’ajouter cette plante au jardin pour le moment.')
    });
  }

  requestPlantation(name: string): void {
    this.closeDetail();
    this.router.navigate(['/b2c/services'], { queryParams: { plant: name } });
  }

  requestProProject(name: string): void {
    this.closeDetail();
    this.router.navigate(['/b2b/requests'], { queryParams: { plant: name } });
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

  benefitLabel(v: string): string {
    const map: Record<string, string> = {
      ORNAMENTAL: 'Ornemental',
      SHADE: 'Ombrage',
      POLLINATOR: 'Pollinisateurs',
      WATER_SAVING: 'Économe en eau',
      EDIBLE: 'Comestible',
      TRADITIONAL_USE: 'Usage traditionnel'
    };
    return map[v] || v;
  }
}
