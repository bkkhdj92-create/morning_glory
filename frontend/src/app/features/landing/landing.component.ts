import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../core/services/api.service';
import { TranslationService } from '../../core/services/translation.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { PlantDto } from '../../core/models/api.models';

@Component({
  selector: 'app-landing',
  standalone: true,
  imports: [CommonModule, RouterLink, TranslatePipe],
  template: `
    <div class="min-h-screen flex flex-col bg-[#F3F0F8] pb-20 md:pb-0">
      <!-- Compact Mobile-First App Top Bar -->
      <header class="sticky top-0 z-40 backdrop-blur-md bg-[#F3F0F8]/95 border-b border-[#3B3689]/10">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-14 sm:h-16 flex items-center justify-between gap-3">
          <a routerLink="/" class="flex items-center gap-2">
            <span class="w-9 h-9 rounded-full bg-[#3B3689] text-[#E7C34A] flex items-center justify-center text-lg shadow-sm">
              🌸
            </span>
            <div>
              <span class="font-display text-lg sm:text-2xl text-[#3B3689] block leading-none">{{ 'BRAND.NAME' | translate }}</span>
              <span class="font-data text-[10px] text-[#7371AD]">{{ 'BRAND.CITY' | translate }}</span>
            </div>
          </a>

          <nav class="hidden md:flex items-center gap-7 font-sans text-sm font-medium text-[#3B3689]">
            <a href="#concept" class="hover:text-[#7371AD] transition">{{ 'NAV.CONCEPT' | translate }}</a>
            <a href="#tech" class="hover:text-[#7371AD] transition">{{ 'NAV.TECH' | translate }}</a>
            <a href="#catalog" class="hover:text-[#7371AD] transition">{{ 'NAV.CATALOG' | translate }}</a>
            <a href="#pricing" class="hover:text-[#7371AD] transition">{{ 'NAV.PRICING' | translate }}</a>
          </nav>

          <div class="flex items-center gap-2">
            <button (click)="i18n.toggleLanguage()"
                    class="font-data text-xs font-semibold px-3 py-2 rounded-full border border-[#3B3689]/25 text-[#3B3689] active:bg-[#3B3689]/10">
              {{ i18n.currentLang() === 'FR' ? 'FR | AR' : 'AR | FR' }}
            </button>
            <a routerLink="/auth" [queryParams]="{ mode: 'login' }"
               class="hidden md:inline-flex font-sans text-sm font-semibold text-[#3B3689] px-4 py-2 rounded-xl hover:bg-[#3B3689]/10">
              {{ 'NAV.LOGIN' | translate }}
            </a>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="hidden md:inline-flex mg-btn-primary text-sm">
              {{ 'NAV.SIGNUP' | translate }}
            </a>
          </div>
        </div>
      </header>

      <!-- Mobile-First Hero Section -->
      <section class="relative overflow-hidden bg-gradient-to-br from-[#3B3689] via-[#4a44a1] to-[#2c286b] text-white">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-8 pb-12 lg:py-24 grid lg:grid-cols-2 gap-8 lg:gap-12 items-center">
          <div class="space-y-4 sm:space-y-6 z-10">
            <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/10 border border-[#E7C34A]/40 text-[#E7C34A] font-data text-[11px] font-medium">
              ✨ {{ 'LANDING.HERO_BADGE' | translate }}
            </span>
            <h1 class="font-display text-3xl sm:text-5xl lg:text-[52px] leading-tight text-white">
              {{ 'LANDING.HERO_TITLE' | translate }}
            </h1>
            <p class="text-base sm:text-lg text-[#F3F0F8]/90 leading-relaxed max-w-xl">
              {{ 'LANDING.HERO_SUBTITLE' | translate }}
            </p>
            <div class="flex flex-col sm:flex-row gap-3 pt-1">
              <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-amber w-full sm:w-auto text-sm sm:text-base">
                {{ 'LANDING.HERO_CTA_START' | translate }}
              </a>
              <a href="#catalog"
                 class="min-h-[44px] w-full sm:w-auto px-5 py-2.5 rounded-xl border border-white/30 hover:bg-white/10 font-sans font-medium text-white text-sm sm:text-base inline-flex items-center justify-center">
                {{ 'LANDING.HERO_CTA_CATALOG' | translate }}
              </a>
            </div>
          </div>

          <div class="relative">
            <div class="rounded-3xl overflow-hidden shadow-2xl border-2 sm:border-4 border-white/15 aspect-[16/10] sm:aspect-[4/3]">
              <img src="https://images.unsplash.com/photo-1558904541-efa843a96f01?auto=format&fit=crop&w=1000&q=80"
                   alt="Jardin méditerranéen connecté Morning Glory à Tétouan"
                   class="w-full h-full object-cover">
            </div>
            <div class="mt-3 sm:mt-0 sm:absolute sm:-bottom-5 sm:start-5 bg-white text-[#3B3689] rounded-2xl p-3 sm:p-4 shadow-xl border border-[#3B3689]/10 flex items-center gap-3">
              <div class="w-10 h-10 rounded-xl bg-[#9AA781]/20 text-[#3B3689] flex items-center justify-center font-data font-bold text-sm">
                -34%
              </div>
              <div>
                <p class="font-data text-[11px] text-slate-500">Villa Liseron · Tétouan</p>
                <p class="font-sans font-semibold text-xs sm:text-sm">Humidité optimale · 44.2%</p>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- Swipeable 3 Pillars on Mobile -->
      <section id="concept" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-20 w-full">
        <div class="mb-6 sm:mb-12 sm:text-center max-w-2xl sm:mx-auto">
          <h2 class="font-display text-2xl sm:text-4xl text-[#3B3689]">{{ 'LANDING.PILLARS_TITLE' | translate }}</h2>
        </div>

        <div id="tech" class="flex md:grid md:grid-cols-3 gap-4 sm:gap-7 overflow-x-auto snap-x snap-mandatory no-scrollbar pb-2">
          <div class="mg-card p-6 min-w-[82vw] sm:min-w-[300px] md:min-w-0 snap-center shrink-0">
            <div class="w-11 h-11 rounded-2xl bg-[#3B3689]/10 text-[#3B3689] flex items-center justify-center text-2xl mb-3">📡</div>
            <h3 class="font-display text-xl text-[#3B3689] mb-2">{{ 'LANDING.PILLAR_1_TITLE' | translate }}</h3>
            <p class="text-slate-600 text-sm leading-relaxed">{{ 'LANDING.PILLAR_1_DESC' | translate }}</p>
          </div>

          <div class="mg-card p-6 min-w-[82vw] sm:min-w-[300px] md:min-w-0 snap-center shrink-0">
            <div class="w-11 h-11 rounded-2xl bg-[#9AA781]/20 text-[#3B3689] flex items-center justify-center text-2xl mb-3">💧</div>
            <h3 class="font-display text-xl text-[#3B3689] mb-2">{{ 'LANDING.PILLAR_2_TITLE' | translate }}</h3>
            <p class="text-slate-600 text-sm leading-relaxed">{{ 'LANDING.PILLAR_2_DESC' | translate }}</p>
          </div>

          <div class="mg-card p-6 min-w-[82vw] sm:min-w-[300px] md:min-w-0 snap-center shrink-0">
            <div class="w-11 h-11 rounded-2xl bg-[#E7C34A]/25 text-[#3B3689] flex items-center justify-center text-2xl mb-3">🧑‍🌾</div>
            <h3 class="font-display text-xl text-[#3B3689] mb-2">{{ 'LANDING.PILLAR_3_TITLE' | translate }}</h3>
            <p class="text-slate-600 text-sm leading-relaxed">{{ 'LANDING.PILLAR_3_DESC' | translate }}</p>
          </div>
        </div>
      </section>

      <!-- Impact Stats -->
      <section class="bg-[#3B3689] text-white py-10 sm:py-14">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 sm:grid-cols-3 gap-6 text-center">
          <div class="bg-white/5 rounded-2xl p-4 sm:bg-transparent sm:p-0">
            <p class="font-data text-3xl sm:text-4xl font-bold text-[#E7C34A]">{{ 'LANDING.STATS_1_VALUE' | translate }}</p>
            <p class="mt-1 text-xs sm:text-sm text-[#F3F0F8]">{{ 'LANDING.STATS_1_LABEL' | translate }}</p>
          </div>
          <div class="bg-white/5 rounded-2xl p-4 sm:bg-transparent sm:p-0">
            <p class="font-data text-3xl sm:text-4xl font-bold text-[#9AA781]">{{ 'LANDING.STATS_2_VALUE' | translate }}</p>
            <p class="mt-1 text-xs sm:text-sm text-[#F3F0F8]">{{ 'LANDING.STATS_2_LABEL' | translate }}</p>
          </div>
          <div class="bg-white/5 rounded-2xl p-4 sm:bg-transparent sm:p-0">
            <p class="font-data text-3xl sm:text-4xl font-bold text-[#E7C34A]">{{ 'LANDING.STATS_3_VALUE' | translate }}</p>
            <p class="mt-1 text-xs sm:text-sm text-[#F3F0F8]">{{ 'LANDING.STATS_3_LABEL' | translate }}</p>
          </div>
        </div>
      </section>

      <!-- Mobile-First Swipeable & Grid Catalog -->
      <section id="catalog" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-20 w-full">
        <div class="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-6 sm:mb-10">
          <div>
            <h2 class="font-display text-2xl sm:text-4xl text-[#3B3689]">{{ 'LANDING.CATALOG_TITLE' | translate }}</h2>
            <p class="text-sm sm:text-base text-slate-600 mt-1">{{ 'LANDING.CATALOG_SUB' | translate }}</p>
          </div>

          <div class="flex gap-2 overflow-x-auto no-scrollbar pb-1">
            @for (cat of categories; track cat) {
              <button (click)="selectCategory(cat)"
                      [class]="selectedCategory() === cat
                        ? 'shrink-0 min-h-[38px] px-4 py-1.5 rounded-full text-xs font-data font-semibold bg-[#3B3689] text-white'
                        : 'shrink-0 min-h-[38px] px-4 py-1.5 rounded-full text-xs font-data font-medium bg-white text-[#3B3689] border border-[#3B3689]/20'">
                {{ cat || 'Toutes' }}
              </button>
            }
          </div>
        </div>

        <div class="flex md:grid md:grid-cols-2 lg:grid-cols-3 gap-4 sm:gap-6 overflow-x-auto snap-x snap-mandatory no-scrollbar pb-2">
          @for (plant of displayedPlants(); track plant.id) {
            <article class="mg-card overflow-hidden flex flex-col min-w-[78vw] sm:min-w-[300px] md:min-w-0 snap-center shrink-0">
              <div class="h-44 sm:h-48 overflow-hidden relative">
                <img [src]="plant.imageUrl" [alt]="plant.nameFr" class="w-full h-full object-cover">
                <span class="absolute top-3 end-3 px-2.5 py-1 rounded-full text-[11px] font-data font-semibold bg-white/95 text-[#3B3689]">
                  {{ plant.waterNeed }} eau
                </span>
              </div>
              <div class="p-4 sm:p-5 flex-1 flex flex-col">
                <div class="flex items-start justify-between gap-2">
                  <div>
                    <h3 class="font-display text-lg sm:text-xl text-[#3B3689]">
                      {{ i18n.currentLang() === 'AR' ? plant.nameAr : plant.nameFr }}
                    </h3>
                    <p class="text-xs italic text-[#7371AD]">{{ plant.scientificName }}</p>
                  </div>
                  <span class="font-data text-xs sm:text-sm font-bold text-[#3B3689] bg-[#F3F0F8] px-2.5 py-1 rounded-lg shrink-0">
                    {{ plant.priceMad }} MAD
                  </span>
                </div>
                <p class="text-sm text-slate-600 mt-2.5 line-clamp-2 flex-1">{{ plant.description }}</p>
                <p class="text-xs font-data text-[#9AA781] font-semibold mt-3">📍 {{ plant.climateSuitability }}</p>
              </div>
            </article>
          }
        </div>

        <div class="text-center mt-8">
          <button (click)="showAll.set(!showAll())" class="mg-btn-secondary w-full sm:w-auto text-sm">
            {{ showAll() ? 'Réduire l’aperçu' : ('LANDING.VIEW_ALL_PLANTS' | translate) }} ({{ plants().length }})
          </button>
        </div>
      </section>

      <!-- Pricing -->
      <section id="pricing" class="bg-white border-t border-[#3B3689]/10">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12 sm:py-16">
          <h2 class="font-display text-2xl sm:text-3xl text-center text-[#3B3689] mb-8">{{ 'LANDING.PRICING_TITLE' | translate }}</h2>
          <div class="grid md:grid-cols-3 gap-5">
            <div class="mg-card p-6 bg-[#F3F0F8]/50">
              <p class="font-data text-xs uppercase tracking-wider text-[#7371AD] font-semibold">Essentiel</p>
              <p class="font-data text-3xl font-bold text-[#3B3689] mt-2">190 MAD <span class="text-sm font-normal">/mois</span></p>
              <p class="text-sm text-slate-600 mt-3">Jusqu'à 2 zones, suivi capteurs ESP32, alertes sol sec & assistant IA.</p>
            </div>
            <div class="mg-card p-6 border-2 border-[#3B3689] relative">
              <span class="absolute -top-3 end-5 bg-[#E7C34A] text-[#3B3689] font-data text-[11px] font-bold px-3 py-0.5 rounded-full">Populaire</span>
              <p class="font-data text-xs uppercase tracking-wider text-[#7371AD] font-semibold">Villa Connectée</p>
              <p class="font-data text-3xl font-bold text-[#3B3689] mt-2">390 MAD <span class="text-sm font-normal">/mois</span></p>
              <p class="text-sm text-slate-600 mt-3">Zones illimitées, caméra IP + diagnostic maladies IA, détection fuite & 1 visite/trimestre.</p>
            </div>
            <div class="mg-card p-6 bg-[#F3F0F8]/50">
              <p class="font-data text-xs uppercase tracking-wider text-[#7371AD] font-semibold">Domaine & Riad</p>
              <p class="font-data text-3xl font-bold text-[#3B3689] mt-2">Sur devis</p>
              <p class="text-sm text-slate-600 mt-3">Installation IoT clé en main à Tétouan, Tanger, Rabat & Marrakech avec équipe dédiée.</p>
            </div>
          </div>
        </div>
      </section>

      <!-- Footer -->
      <footer class="bg-[#231f58] text-white/90 py-8 mt-auto">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col md:flex-row justify-between items-center gap-3 text-center md:text-start">
          <div>
            <p class="font-display text-xl text-[#E7C34A]">Morning Glory</p>
            <p class="text-xs text-white/75 mt-1">{{ 'LANDING.FOOTER_DESC' | translate }}</p>
          </div>
          <p class="font-data text-xs text-white/60">© 2026 Morning Glory Tétouan · contact&#64;morningglory.ma</p>
        </div>
      </footer>

      <!-- Sticky Mobile Thumb Action Bar -->
      <div class="md:hidden fixed bottom-0 inset-x-0 z-40 bg-white/95 backdrop-blur-md border-t border-[#3B3689]/15 px-3 pt-2 pb-safe grid grid-cols-2 gap-2.5 shadow-[0_-6px_20px_rgba(59,54,137,0.1)]">
        <a routerLink="/auth" [queryParams]="{ mode: 'login' }"
           class="min-h-[44px] rounded-xl border border-[#3B3689] text-[#3B3689] font-sans text-sm font-semibold flex items-center justify-center">
          {{ 'NAV.LOGIN' | translate }}
        </a>
        <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-primary text-sm">
          {{ 'NAV.SIGNUP' | translate }}
        </a>
      </div>
    </div>
  `
})
export class LandingComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly i18n = inject(TranslationService);

  readonly plants = signal<PlantDto[]>([]);
  readonly selectedCategory = signal<string>('');
  readonly showAll = signal(false);
  readonly categories = ['', 'FLEUR', 'ARBUSTE', 'ARBRE', 'AROMATIQUE', 'GAZON'];

  ngOnInit(): void {
    this.fetchPlants();
  }

  selectCategory(cat: string): void {
    this.selectedCategory.set(cat);
    this.fetchPlants();
  }

  displayedPlants(): PlantDto[] {
    const list = this.plants();
    return this.showAll() ? list : list.slice(0, 6);
  }

  private fetchPlants(): void {
    this.api.getPlants({ category: this.selectedCategory() || undefined }).subscribe({
      next: (data) => this.plants.set(data),
      error: () => {}
    });
  }
}
