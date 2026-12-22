import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router, RouterLink } from '@angular/router';
import { ApiService } from '../../core/services/api.service';
import { AuthService } from '../../core/services/auth.service';
import { TranslationService } from '../../core/services/translation.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { LanguageSwitcherComponent } from '../../shared/components/language-switcher/language-switcher.component';
import { ServiceDetailModalComponent } from '../../shared/components/service-detail-modal/service-detail-modal.component';
import { EquipmentSectionComponent } from '../../shared/components/equipment-section/equipment-section.component';
import { resolveServiceIcon } from '../../shared/services/service-catalog.helper';
import { PlantV2SummaryDto, ServiceDto } from '../../core/models/api.models';

@Component({
  selector: 'app-landing',
  standalone: true,
  imports: [
    CommonModule,
    RouterLink,
    TranslatePipe,
    LanguageSwitcherComponent,
    ServiceDetailModalComponent,
    EquipmentSectionComponent
  ],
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
            <a href="#technologies" class="hover:text-[#59358F] transition">Technologies</a>
            <a routerLink="/catalog" class="hover:text-[#59358F] transition">{{ 'NAV.CATALOG' | translate }}</a>
            <a routerLink="/regions" class="hover:text-[#59358F] transition">Régions</a>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup', type: 'PRO' }" class="hover:text-[#59358F] transition">{{ 'NAV.B2B' | translate }}</a>
          </nav>

          <div class="flex items-center gap-2">
            <app-language-switcher></app-language-switcher>
            @if (auth.isAuthenticated()) {
              <a [routerLink]="auth.roleHomePath(auth.currentUser()?.role)"
                 class="hidden md:inline-flex mg-btn-primary text-sm px-5 py-2 min-h-[40px]">
                {{ 'NAV.DASHBOARD' | translate }} →
              </a>
            } @else {
              <a routerLink="/auth" [queryParams]="{ mode: 'login' }"
                 class="hidden md:inline-flex mg-btn-outline text-sm px-4 py-2 min-h-[40px]">
                {{ 'NAV.LOGIN' | translate }}
              </a>
              <a routerLink="/auth" [queryParams]="{ mode: 'signup' }"
                 class="hidden md:inline-flex mg-btn-primary text-sm px-5 py-2 min-h-[40px]">
                {{ 'NAV.SIGNUP' | translate }}
              </a>
            }
          </div>
        </div>
      </header>

      <!-- Hero Section -->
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
              <a routerLink="/auth" [queryParams]="{ mode: 'signup', type: 'USER' }" class="mg-btn-primary text-base px-7 py-3.5">
                {{ 'LANDING.HERO_CTA_START' | translate }}
                <span class="text-lg">→</span>
              </a>
              <a routerLink="/catalog" class="mg-btn-outline text-base px-7 py-3.5">
                {{ 'LANDING.HERO_CTA_CATALOG' | translate }}
              </a>
            </div>

            <div class="flex flex-wrap items-center justify-center lg:justify-start gap-4 pt-3 text-xs font-medium text-[#5C5076]">
              <span class="inline-flex items-center gap-1.5"><span class="text-[#4B8B59]">✓</span> 12 régions du Maroc</span>
              <span class="inline-flex items-center gap-1.5"><span class="text-[#4B8B59]">✓</span> Espaces B2C & B2B séparés</span>
              <span class="inline-flex items-center gap-1.5"><span class="text-[#4B8B59]">✓</span> 194 plantes documentées</span>
            </div>
          </div>

          <div class="lg:col-span-6 relative fade-in-up">
            <div class="relative rounded-[2rem] overflow-hidden shadow-[0_24px_60px_-20px_rgba(89,53,143,0.32)] border-4 border-white aspect-[16/10]">
              <img src="/assets/images/hero-garden.jpg"
                   alt="Jardin connecté The Morning Glory"
                   class="w-full h-full object-cover">
              <div class="absolute inset-x-0 bottom-0 h-28 bg-gradient-to-t from-[#292044]/65 to-transparent"></div>
              <div class="absolute bottom-4 start-4 end-4 flex items-end justify-between gap-3">
                <div class="text-white">
                  <p class="text-[11px] uppercase tracking-wider text-white/80 font-semibold">The Morning Glory</p>
                  <p class="font-display text-lg sm:text-xl font-semibold">Nature Meets Technology · Maroc</p>
                </div>
                <span class="px-3 py-1 rounded-full bg-[#4B8B59] text-white text-xs font-semibold shadow-sm shrink-0">
                  ● Optimal
                </span>
              </div>
            </div>

            <div class="hidden sm:flex absolute -top-5 -end-4 bg-white/95 backdrop-blur-md rounded-2xl p-3 shadow-lg border border-[#59358F]/10 items-center gap-2.5">
              <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-10 h-10">
              <div class="pe-2">
                <p class="text-xs font-bold text-[#59358F]">B2C & B2B</p>
                <p class="text-[11px] text-[#4B8B59] font-medium">Particuliers & Pros</p>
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

      <!-- Real Services from PostgreSQL (clickable detail modal!) -->
      <section id="services" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14 sm:py-20 w-full">
        <div class="text-center max-w-2xl mx-auto mb-10">
          <span class="mg-pill bg-[#EAF5EC] text-[#4B8B59] mb-3">Services Morning Glory</span>
          <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.SERVICES_TITLE' | translate }}</h2>
          <p class="text-[#6E6288] mt-3">{{ 'LANDING.SERVICES_SUB' | translate }}</p>
        </div>

        <div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-5">
          @for (srv of services(); track srv.id) {
            <article (click)="activeService.set(srv)"
                     class="mg-card-hover p-5 flex flex-col gap-2.5 cursor-pointer">
              <div class="flex items-center justify-between gap-2">
                <span class="w-11 h-11 rounded-2xl bg-[#E9DDF7] text-[#59358F] flex items-center justify-center text-xl">
                  {{ serviceIcon(srv.icon) }}
                </span>
                <span class="text-[10px] font-bold px-2.5 py-0.5 rounded-full"
                      [class]="srv.targetAudience === 'B2B' ? 'bg-[#292044] text-white' : srv.targetAudience === 'B2C' ? 'bg-[#EAF5EC] text-[#4B8B59]' : 'bg-[#F3EDFC] text-[#59358F]'">
                  {{ srv.targetAudience === 'BOTH' ? 'B2C / B2B' : srv.targetAudience }}
                </span>
              </div>
              <h3 class="font-display text-base font-bold text-[#292044]">{{ i18n.pick(srv.nameFr, srv.nameAr, srv.nameEn) }}</h3>
              <p class="text-xs text-[#6E6288] leading-relaxed flex-1">{{ i18n.pick(srv.descriptionFr, srv.descriptionAr, srv.descriptionEn) }}</p>
              <button type="button" (click)="activeService.set(srv); $event.stopPropagation()"
                      class="text-xs font-semibold text-[#59358F] hover:underline inline-flex items-center gap-1 pt-1 w-fit">
                Voir les détails →
              </button>
            </article>
          }
        </div>
      </section>

      <!-- Technologies & Equipment Section -->
      <section id="technologies" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 pb-16 sm:pb-20 w-full">
        <app-equipment-section
          audience="PUBLIC"
          (serviceRequested)="onEquipmentServiceRequested($event)">
        </app-equipment-section>
      </section>

      <!-- Plant Catalog Preview (PostgreSQL V2, real images first + clean fallback) -->
      <section id="catalog" class="bg-white/75 border-y border-[#59358F]/10 py-14 sm:py-20">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div class="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-8">
            <div>
              <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Catalogue Botanique · Maroc</span>
              <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.CATALOG_TITLE' | translate }}</h2>
              <p class="text-[#6E6288] mt-1">{{ 'LANDING.CATALOG_SUB' | translate }}</p>
            </div>
            <a routerLink="/catalog" class="mg-btn-primary text-sm shrink-0">
              {{ 'LANDING.VIEW_ALL_PLANTS' | translate }} →
            </a>
          </div>

          <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
            @for (plant of plants(); track plant.id) {
              <a [routerLink]="['/catalog']" [queryParams]="{ plantId: plant.id }"
                 class="mg-card-hover overflow-hidden flex flex-col">
                <div class="h-44 overflow-hidden relative bg-gradient-to-br from-[#E9DDF7] via-[#F3EDFC] to-[#EAF5EC]">
                  <img [src]="plant.imageUrl || placeholderImg"
                       [alt]="i18n.pick(plant.nameFr, plant.nameAr, plant.nameEn)"
                       loading="lazy"
                       (error)="onImgError($event)"
                       class="w-full h-full object-cover">
                  <span class="absolute top-3 end-3 px-2.5 py-1 rounded-full text-[11px] font-semibold bg-white/95 text-[#4B8B59] shadow-sm">
                    💧 {{ plant.waterNeed }}
                  </span>
                </div>
                <div class="p-5 flex-1 flex flex-col">
                  <h3 class="font-display text-lg font-bold text-[#292044]">
                    {{ i18n.pick(plant.nameFr, plant.nameAr, plant.nameEn) }}
                  </h3>
                  <p class="text-xs italic text-[#6E6288]">{{ plant.scientificName }}</p>
                  <p class="text-sm text-[#6E6288] mt-2 line-clamp-2 flex-1">{{ plant.description }}</p>
                  <div class="flex items-center justify-between mt-3 pt-2 border-t border-[#59358F]/10">
                    <span class="text-[11px] px-2.5 py-0.5 rounded-full bg-[#F3EDFC] text-[#59358F] font-medium">{{ plant.categoryName }}</span>
                    <span class="text-xs font-semibold text-[#59358F]">Voir les détails →</span>
                  </div>
                </div>
              </a>
            }
          </div>
        </div>
      </section>

      <!-- Separate B2C & B2B Spaces -->
      <section id="spaces" class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14 sm:py-20 w-full">
        <div class="text-center max-w-2xl mx-auto mb-10">
          <h2 class="font-display text-3xl sm:text-4xl font-bold text-[#292044]">{{ 'LANDING.PRICING_TITLE' | translate }}</h2>
        </div>
        <div class="grid md:grid-cols-2 gap-6">
          <div class="mg-card p-7 flex flex-col border-2 border-[#4B8B59]/25">
            <span class="mg-pill bg-[#EAF5EC] text-[#4B8B59] w-fit mb-3">🌿 {{ 'AUTH.TYPE_USER' | translate }}</span>
            <h3 class="font-display text-2xl font-bold text-[#292044]">Particuliers & propriétaires de jardins</h3>
            <p class="text-sm text-[#6E6288] mt-2 flex-1">
              Créez votre compte, explorez le catalogue filtré par région/sol/eau/santé, concevez votre jardin en 3D, suivez vos capteurs simulés, consultez le chatbot et demandez des services partout au Maroc.
            </p>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup', type: 'USER' }" class="mg-btn-green mt-6 text-sm w-full sm:w-fit">
              Créer un compte Particulier →
            </a>
          </div>
          <div class="mg-card p-7 flex flex-col border-2 border-[#59358F]/30 bg-gradient-to-br from-white to-[#F3EDFC]">
            <span class="mg-pill bg-[#E9DDF7] text-[#59358F] w-fit mb-3">🏢 {{ 'AUTH.TYPE_PRO' | translate }}</span>
            <h3 class="font-display text-2xl font-bold text-[#292044]">Paysagistes, bureaux d'études & pépinières</h3>
            <p class="text-sm text-[#6E6288] mt-2 flex-1">
              Espace B2B dédié : profil entreprise en base PostgreSQL, services technologiques (irrigation, capteurs, solaire), demandes de projets clients avec suivi des statuts et historique complet.
            </p>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup', type: 'PRO' }" class="mg-btn-primary mt-6 text-sm w-full sm:w-fit">
              Créer un compte Professionnel →
            </a>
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
            <a routerLink="/catalog" class="hover:text-white">{{ 'NAV.CATALOG' | translate }}</a>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup', type: 'PRO' }" class="hover:text-white">{{ 'NAV.B2B' | translate }}</a>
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

      <app-service-detail-modal
        [service]="activeService()"
        ctaLabel="Demander ce service →"
        (closed)="activeService.set(null)"
        (selected)="onServiceSelected($event)">
      </app-service-detail-modal>
    </div>
  `
})
export class LandingComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);

  readonly placeholderImg = '/assets/images/plant-placeholder.svg';
  readonly plants = signal<PlantV2SummaryDto[]>([]);
  readonly services = signal<ServiceDto[]>([]);
  readonly activeService = signal<ServiceDto | null>(null);

  ngOnInit(): void {
    this.api.getServices().subscribe({
      next: (data) => this.services.set(data),
      error: () => {}
    });
    this.api.getBotanicalPlantsV2({ lang: this.i18n.currentLang() }).subscribe({
      next: (data) => this.plants.set(data.slice(0, 6)),
      error: () => {}
    });
  }

  onImgError(event: Event): void {
    const img = event.target as HTMLImageElement;
    if (img && !img.src.endsWith('plant-placeholder.svg')) {
      img.src = this.placeholderImg;
    }
  }

  onServiceSelected(srv: ServiceDto): void {
    this.activeService.set(null);
    if (this.auth.isAuthenticated()) {
      if (this.auth.isPro()) {
        this.router.navigate(['/b2b/requests'], { queryParams: { serviceId: srv.id } });
      } else if (this.auth.isClient()) {
        this.router.navigate(['/b2c/services'], { queryParams: { serviceId: srv.id } });
      } else {
        this.router.navigate(['/admin/services']);
      }
      return;
    }
    this.router.navigate(['/auth'], {
      queryParams: { mode: 'signup', type: srv.targetAudience === 'B2B' ? 'PRO' : 'USER' }
    });
  }

  onEquipmentServiceRequested(serviceCode: string): void {
    const match = this.services().find((s) => s.code === serviceCode);
    if (match) {
      this.activeService.set(match);
    } else {
      document.getElementById('services')?.scrollIntoView({ behavior: 'smooth' });
    }
  }

  serviceIcon(icon?: string): string {
    return resolveServiceIcon(icon);
  }
}
