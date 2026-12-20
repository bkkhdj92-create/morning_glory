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
    <div class="min-h-screen flex flex-col bg-[#F3EDFC] text-[#292044] pb-20 md:pb-0">
      <!-- Header -->
      <header class="sticky top-0 z-40 backdrop-blur-lg bg-white/85 border-b border-[#59358F]/10">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 sm:h-[72px] flex items-center justify-between gap-3">
          <a routerLink="/" class="flex items-center gap-2.5 shrink-0">
            <img src="/assets/images/morning-glory-logo.svg" alt="The Morning Glory" class="w-10 h-10 sm:w-11 sm:h-11 object-contain">
            <div>
              <span class="font-display text-sm sm:text-lg font-bold tracking-wide text-[#59358F] block leading-none">
                {{ 'BRAND.NAME' | translate }}
              </span>
              <span class="text-[10px] font-medium tracking-wider uppercase text-[#4B8B59] block mt-0.5">
                {{ 'BRAND.TAGLINE' | translate }}
              </span>
            </div>
          </a>

          <nav class="hidden lg:flex items-center gap-6 text-sm font-medium text-[#292044]">
            <a href="#concept" class="hover:text-[#59358F] transition">{{ 'NAV.CONCEPT' | translate }}</a>
            <a href="#services" class="hover:text-[#59358F] transition">{{ 'NAV.SERVICES' | translate }}</a>
            <a href="#catalog" class="hover:text-[#59358F] transition">{{ 'NAV.CATALOG' | translate }}</a>
            <a href="#pricing" class="hover:text-[#59358F] transition">{{ 'NAV.PRICING' | translate }}</a>
            <a routerLink="/app/b2b" class="hover:text-[#59358F] transition">{{ 'NAV.B2B' | translate }}</a>
          </nav>

          <div class="flex items-center gap-2">
            <button (click)="i18n.toggleLanguage()"
                    class="text-xs font-semibold px-3 py-2 rounded-full bg-[#F3EDFC] border border-[#59358F]/20 text-[#59358F] hover:bg-[#E9DDF7] transition">
              {{ i18n.currentLang() === 'FR' ? 'FR | AR' : 'AR | FR' }}
            </button>
            <a routerLink="/auth" [queryParams]="{ mode: 'login' }"
               class="hidden md:inline-flex mg-btn-outline text-sm px-4 py-2 min-h-[40px]">
              {{ 'NAV.LOGIN' | translate }}
            </a>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup' }"
               class="hidden md:inline-flex mg-btn-primary text-sm px-5 py-2 min-h-[40px]">
              {{ 'NAV.SIGNUP' | translate }}
            </a>
          </div>
        </div>
      </header>

      <!-- Hero Section (faithful to mockup: airy lavender, MG emblem, purple floral accents, photorealistic garden) -->
      <section class="relative overflow-hidden">
        <div class="absolute inset-0 pointer-events-none">
          <img src="/assets/images/landing-flora.jpg" alt=""
               class="w-full h-full object-cover opacity-25 mix-blend-multiply">
          <div class="absolute inset-0 bg-gradient-to-b from-[#F3EDFC]/70 via-[#F3EDFC]/85 to-[#F3EDFC]"></div>
        </div>

        <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pt-10 pb-14 lg:py-20 grid lg:grid-cols-12 gap-8 lg:gap-12 items-center">
          <div class="lg:col-span-6 space-y-5 fade-in-up text-center lg:text-start">
            <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/90 border border-[#59358F]/15 shadow-sm">
              <span class="w-2 h-2 rounded-full bg-[#4B8B59]"></span>
              <span class="text-xs font-semibold text-[#59358F]">{{ 'LANDING.HERO_BADGE' | translate }}</span>
            </div>

            <h1 class="font-display text-3xl sm:text-5xl lg:text-[54px] font-bold leading-[1.12] text-[#292044]">
              {{ 'LANDING.HERO_TITLE' | translate }}
            </h1>

            <p class="text-base sm:text-lg text-[#5C5076] leading-relaxed max-w-xl mx-auto lg:mx-0">
              {{ 'LANDING.HERO_SUBTITLE' | translate }}
            </p>

            <div class="flex flex-col sm:flex-row gap-3 pt-2 justify-center lg:justify-start">
              <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-primary text-base px-7 py-3.5">
                {{ 'LANDING.HERO_CTA_START' | translate }}
                <span class="text-lg">→</span>
              </a>
              <a href="#concept" class="mg-btn-outline text-base px-7 py-3.5">
                {{ 'LANDING.HERO_CTA_DISCOVER' | translate }}
              </a>
            </div>

            <div class="flex flex-wrap items-center justify-center lg:justify-start gap-4 pt-3 text-xs font-medium text-[#5C5076]">
              <span class="inline-flex items-center gap-1.5"><span class="text-[#4B8B59]">✓</span> Design 3D interactif</span>
              <span class="inline-flex items-center gap-1.5"><span class="text-[#4B8B59]">✓</span> Capteurs & Irrigation</span>
              <span class="inline-flex items-center gap-1.5"><span class="text-[#4B8B59]">✓</span> 73 espèces botaniques</span>
            </div>
          </div>

          <div class="lg:col-span-6 relative fade-in-up">
            <div class="relative rounded-[2rem] overflow-hidden shadow-[0_24px_60px_-20px_rgba(89,53,143,0.32)] border-4 border-white aspect-[16/10]">
              <img src="/assets/images/hero-garden.jpg"
                   alt="Jardin méditerranéen connecté The Morning Glory"
                   class="w-full h-full object-cover">
              <div class="absolute inset-x-0 bottom-0 h-28 bg-gradient-to-t from-[#292044]/65 to-transparent"></div>
              <div class="absolute bottom-4 start-4 end-4 flex items-end justify-between gap-3">
                <div class="text-white">
                  <p class="text-[11px] uppercase tracking-wider text-white/80 font-semibold">Jardin Morning Glory</p>
                  <p class="font-display text-lg sm:text-xl font-semibold">Villa Liseron · Tétouan</p>
                </div>
                <span class="px-3 py-1 rounded-full bg-[#4B8B59] text-white text-xs font-semibold shadow-sm shrink-0">
                  ● Optimal
                </span>
              </div>
            </div>

            <!-- Floating emblem card -->
            <div class="hidden sm:flex absolute -top-5 -end-4 bg-white/95 backdrop-blur-md rounded-2xl p-3 shadow-lg border border-[#59358F]/10 items-center gap-2.5">
              <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-10 h-10">
              <div class="pe-2">
                <p class="text-xs font-bold text-[#59358F]">Nature Meets Tech</p>
                <p class="text-[11px] text-[#4B8B59] font-medium">Eau préservée · -34%*</p>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- Nature Meets Technology Concept -->
      <section id="concept" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14 sm:py-20 w-full">
        <div class="text-center max-w-2xl mx-auto mb-10 sm:mb-14">
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-3">🌿 {{ 'LANDING.NATURE_TECH_TITLE' | translate }}</span>
          <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.PILLARS_TITLE' | translate }}</h2>
          <p class="text-[#6E6288] mt-3">{{ 'LANDING.NATURE_TECH_SUB' | translate }}</p>
        </div>

        <div class="grid md:grid-cols-3 gap-6">
          <article class="mg-card-hover overflow-hidden flex flex-col">
            <div class="h-44 overflow-hidden bg-[#F3EDFC]">
              <img src="/assets/images/garden-3d-preview.jpg" alt="Design 3D interactif" class="w-full h-full object-cover">
            </div>
            <div class="p-6 flex-1 flex flex-col">
              <div class="w-10 h-10 rounded-2xl bg-[#E9DDF7] text-[#59358F] flex items-center justify-center text-xl mb-3">🏡</div>
              <h3 class="font-display text-xl font-bold text-[#292044] mb-2">{{ 'LANDING.PILLAR_1_TITLE' | translate }}</h3>
              <p class="text-sm text-[#6E6288] leading-relaxed flex-1">{{ 'LANDING.PILLAR_1_DESC' | translate }}</p>
            </div>
          </article>

          <article class="mg-card-hover overflow-hidden flex flex-col">
            <div class="h-44 overflow-hidden bg-[#EAF5EC]">
              <img src="/assets/images/hero-garden.jpg" alt="Capteurs et irrigation" class="w-full h-full object-cover">
            </div>
            <div class="p-6 flex-1 flex flex-col">
              <div class="w-10 h-10 rounded-2xl bg-[#EAF5EC] text-[#4B8B59] flex items-center justify-center text-xl mb-3">💧</div>
              <h3 class="font-display text-xl font-bold text-[#292044] mb-2">{{ 'LANDING.PILLAR_2_TITLE' | translate }}</h3>
              <p class="text-sm text-[#6E6288] leading-relaxed flex-1">{{ 'LANDING.PILLAR_2_DESC' | translate }}</p>
            </div>
          </article>

          <article class="mg-card-hover overflow-hidden flex flex-col">
            <div class="h-44 overflow-hidden bg-[#F3EDFC]">
              <img src="/assets/images/plant-hydrangea.jpg" alt="Expertise botanique" class="w-full h-full object-cover">
            </div>
            <div class="p-6 flex-1 flex flex-col">
              <div class="w-10 h-10 rounded-2xl bg-[#E9DDF7] text-[#59358F] flex items-center justify-center text-xl mb-3">🔬</div>
              <h3 class="font-display text-xl font-bold text-[#292044] mb-2">{{ 'LANDING.PILLAR_3_TITLE' | translate }}</h3>
              <p class="text-sm text-[#6E6288] leading-relaxed flex-1">{{ 'LANDING.PILLAR_3_DESC' | translate }}</p>
            </div>
          </article>
        </div>
      </section>

      <!-- Real DB Stats Band -->
      <section class="bg-gradient-to-r from-[#59358F] via-[#653FA0] to-[#4A2B79] text-white py-12">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 grid grid-cols-1 sm:grid-cols-3 gap-8 text-center">
          <div>
            <p class="font-display text-4xl sm:text-5xl font-bold text-white">{{ 'LANDING.STATS_1_VALUE' | translate }}</p>
            <p class="mt-2 text-sm text-[#E9DDF7]">{{ 'LANDING.STATS_1_LABEL' | translate }}</p>
          </div>
          <div>
            <p class="font-display text-4xl sm:text-5xl font-bold text-[#B8E2C1]">{{ 'LANDING.STATS_2_VALUE' | translate }}</p>
            <p class="mt-2 text-sm text-[#E9DDF7]">{{ 'LANDING.STATS_2_LABEL' | translate }}</p>
          </div>
          <div>
            <p class="font-display text-4xl sm:text-5xl font-bold text-white">{{ 'LANDING.STATS_3_VALUE' | translate }}</p>
            <p class="mt-2 text-sm text-[#E9DDF7]">{{ 'LANDING.STATS_3_LABEL' | translate }}</p>
          </div>
        </div>
      </section>

      <!-- 6 Services Section -->
      <section id="services" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14 sm:py-20 w-full">
        <div class="text-center max-w-2xl mx-auto mb-10">
          <span class="mg-pill bg-[#EAF5EC] text-[#4B8B59] mb-3">Services Morning Glory</span>
          <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.SERVICES_TITLE' | translate }}</h2>
          <p class="text-[#6E6288] mt-3">{{ 'LANDING.SERVICES_SUB' | translate }}</p>
        </div>

        <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
          @for (srv of services; track srv.title) {
            <div class="mg-card-hover p-6 flex flex-col gap-3">
              <div class="w-12 h-12 rounded-2xl flex items-center justify-center text-2xl" [ngClass]="srv.bg">
                {{ srv.icon }}
              </div>
              <h3 class="font-display text-lg font-bold text-[#292044]">{{ srv.title }}</h3>
              <p class="text-sm text-[#6E6288] leading-relaxed flex-1">{{ srv.desc }}</p>
              <a routerLink="/app/gardeners" class="text-sm font-semibold text-[#59358F] hover:underline inline-flex items-center gap-1 pt-1">
                Demander ce service →
              </a>
            </div>
          }
        </div>
      </section>

      <!-- Plant Catalog Preview -->
      <section id="catalog" class="bg-white/75 border-y border-[#59358F]/10 py-14 sm:py-20">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div class="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-8">
            <div>
              <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Catalogue Botanique</span>
              <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.CATALOG_TITLE' | translate }}</h2>
              <p class="text-[#6E6288] mt-1">{{ 'LANDING.CATALOG_SUB' | translate }}</p>
            </div>
            <div class="flex gap-2 overflow-x-auto no-scrollbar pb-1">
              @for (cat of categories; track cat) {
                <button (click)="selectCategory(cat)"
                        [class]="selectedCategory() === cat
                          ? 'shrink-0 px-4 py-2 rounded-full text-xs font-semibold bg-[#59358F] text-white shadow-sm'
                          : 'shrink-0 px-4 py-2 rounded-full text-xs font-semibold bg-white text-[#59358F] border border-[#59358F]/15 hover:bg-[#F3EDFC]'">
                  {{ cat || 'Toutes' }}
                </button>
              }
            </div>
          </div>

          <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            @for (plant of displayedPlants(); track plant.id) {
              <article class="mg-card-hover overflow-hidden flex flex-col">
                <div class="h-48 overflow-hidden relative bg-[#F3EDFC]">
                  <img [src]="plant.imageUrl" [alt]="plant.nameFr" class="w-full h-full object-cover">
                  <span class="absolute top-3 end-3 px-2.5 py-1 rounded-full text-[11px] font-semibold bg-white/95 text-[#4B8B59] shadow-sm">
                    💧 {{ plant.waterNeed }}
                  </span>
                </div>
                <div class="p-5 flex-1 flex flex-col">
                  <div class="flex items-start justify-between gap-2">
                    <div>
                      <h3 class="font-display text-lg font-bold text-[#292044]">
                        {{ i18n.currentLang() === 'AR' ? plant.nameAr : plant.nameFr }}
                      </h3>
                      <p class="text-xs italic text-[#6E6288]">{{ plant.scientificName }}</p>
                    </div>
                    <span class="text-xs font-bold text-[#59358F] bg-[#F3EDFC] px-2.5 py-1 rounded-full shrink-0">
                      {{ plant.priceMad }} MAD
                    </span>
                  </div>
                  <p class="text-sm text-[#6E6288] mt-2.5 line-clamp-2 flex-1">{{ plant.descriptionFr || plant.description }}</p>
                  <p class="text-xs text-[#4B8B59] font-semibold mt-3">📍 {{ plant.climateSuitability }}</p>
                </div>
              </article>
            }
          </div>

          <div class="text-center mt-10 flex flex-wrap justify-center gap-3">
            <button (click)="showAll.set(!showAll())" class="mg-btn-secondary text-sm">
              {{ showAll() ? 'Réduire' : ('LANDING.VIEW_ALL_PLANTS' | translate) }} ({{ plants().length }})
            </button>
            <a routerLink="/app/catalog" class="mg-btn-primary text-sm">
              Ouvrir l'encyclopédie (73 espèces) →
            </a>
          </div>
        </div>
      </section>

      <!-- Pricing & B2B -->
      <section id="pricing" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14 sm:py-20 w-full">
        <div class="text-center max-w-2xl mx-auto mb-10">
          <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.PRICING_TITLE' | translate }}</h2>
        </div>
        <div class="grid md:grid-cols-3 gap-6">
          <div class="mg-card p-7 flex flex-col">
            <p class="text-xs uppercase tracking-wider text-[#59358F] font-bold">Essentiel</p>
            <p class="font-display text-3xl font-bold text-[#292044] mt-2">190 MAD <span class="text-sm font-sans font-normal text-[#6E6288]">/mois</span></p>
            <p class="text-sm text-[#6E6288] mt-3 flex-1">Jusqu'à 2 zones, suivi capteurs, alertes sol sec, catalogue et assistant Morning Glory.</p>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-outline mt-6 text-sm w-full">Choisir Essentiel</a>
          </div>
          <div class="mg-card p-7 border-2 border-[#59358F] relative flex flex-col shadow-[0_20px_45px_-16px_rgba(89,53,143,0.28)]">
            <span class="absolute -top-3 end-6 bg-[#59358F] text-white text-[11px] font-bold px-3.5 py-1 rounded-full">Populaire</span>
            <p class="text-xs uppercase tracking-wider text-[#4B8B59] font-bold">Villa Connectée</p>
            <p class="font-display text-3xl font-bold text-[#292044] mt-2">390 MAD <span class="text-sm font-sans font-normal text-[#6E6288]">/mois</span></p>
            <p class="text-sm text-[#6E6288] mt-3 flex-1">Zones illimitées, Design 3D sauvegardé, irrigation intelligente, suivi avancé et 1 visite trimestrielle.</p>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-primary mt-6 text-sm w-full">Commencer</a>
          </div>
          <div class="mg-card p-7 flex flex-col bg-gradient-to-br from-white to-[#F3EDFC]">
            <p class="text-xs uppercase tracking-wider text-[#59358F] font-bold">Professionnel B2B</p>
            <p class="font-display text-3xl font-bold text-[#292044] mt-2">Sur devis</p>
            <p class="text-sm text-[#6E6288] mt-3 flex-1">Riads, hôtels, architectes paysagistes & résidences : intégration technologique et maintenance dédiée.</p>
            <a routerLink="/app/b2b" class="mg-btn-secondary mt-6 text-sm w-full">Espace Pro B2B →</a>
          </div>
        </div>
      </section>

      <!-- Footer -->
      <footer class="bg-[#292044] text-white py-10 mt-auto">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col md:flex-row justify-between items-center gap-5 text-center md:text-start">
          <div class="flex items-center gap-3">
            <img src="/assets/images/morning-glory-logo.svg" alt="Morning Glory" class="w-11 h-11 bg-white rounded-full p-1">
            <div>
              <p class="font-display text-lg font-bold tracking-wide text-white">{{ 'BRAND.NAME' | translate }}</p>
              <p class="text-xs text-[#E9DDF7]">{{ 'LANDING.FOOTER_DESC' | translate }}</p>
            </div>
          </div>
          <div class="flex flex-wrap justify-center gap-5 text-xs text-[#E9DDF7]">
            <a routerLink="/auth" class="hover:text-white">{{ 'NAV.LOGIN' | translate }}</a>
            <a routerLink="/app/catalog" class="hover:text-white">{{ 'NAV.CATALOG' | translate }}</a>
            <a routerLink="/app/b2b" class="hover:text-white">{{ 'NAV.B2B' | translate }}</a>
            <span>contact&#64;morningglory.ma</span>
          </div>
        </div>
      </footer>

      <!-- Mobile Sticky CTA Bar -->
      <div class="md:hidden fixed bottom-0 inset-x-0 z-40 bg-white/95 backdrop-blur-md border-t border-[#59358F]/15 px-3 pt-2 pb-safe grid grid-cols-2 gap-2.5 shadow-lg">
        <a routerLink="/auth" [queryParams]="{ mode: 'login' }" class="mg-btn-outline text-sm">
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

  readonly plants = signal<any[]>([]);
  readonly selectedCategory = signal<string>('');
  readonly showAll = signal(false);
  readonly categories = ['', 'FLEUR', 'ARBUSTE', 'ARBRE', 'AROMATIQUE', 'GAZON'];

  readonly services = [
    { icon: '🏡', bg: 'bg-[#E9DDF7]', title: 'Création de jardins connectés', desc: 'Conception sur mesure, sélection végétale adaptée au climat marocain et intégration IoT dès la plantation.' },
    { icon: '✨', bg: 'bg-[#EAF5EC]', title: 'Modernisation de jardins existants', desc: 'Transformez un espace vert classique en jardin intelligent, esthétique et économe en eau.' },
    { icon: '💧', bg: 'bg-[#E9DDF7]', title: 'Irrigation intelligente', desc: 'Systèmes goutte-à-goutte pilotés par l’humidité réelle du sol avec programmation et contrôle manuel.' },
    { icon: '📡', bg: 'bg-[#EAF5EC]', title: 'Installation de capteurs', desc: 'Sondes d’humidité, température, débitmètres et stations météo ESP32 installés par nos techniciens.' },
    { icon: '☀️', bg: 'bg-[#FBF2D6]', title: 'Éclairage solaire', desc: 'Balises solaires LED chaleureuses et basse consommation pour sublimer vos allées et terrasses.' },
    { icon: '🤝', bg: 'bg-[#E9DDF7]', title: 'Intégration technologique B2B', desc: 'Accompagnement des hôtels, riads, promoteurs et paysagistes pour des projets connectés clés en main.' }
  ];

  ngOnInit(): void {
    this.fetchPlants();
  }

  selectCategory(cat: string): void {
    this.selectedCategory.set(cat);
    this.fetchPlants();
  }

  displayedPlants(): any[] {
    const list = this.plants();
    return this.showAll() ? list : list.slice(0, 6);
  }

  private fetchPlants(): void {
    this.api.getPlants({ category: this.selectedCategory() || undefined }).subscribe({
      next: (data) => this.plants.set(data as PlantDto[]),
      error: () => {}
    });
  }
}
