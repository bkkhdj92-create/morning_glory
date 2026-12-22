import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, RouterOutlet } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { LanguageSwitcherComponent } from '../../shared/components/language-switcher/language-switcher.component';

@Component({
  selector: 'app-public-layout',
  standalone: true,
  imports: [CommonModule, RouterLink, RouterOutlet, TranslatePipe, LanguageSwitcherComponent],
  template: `
    <div class="min-h-screen flex flex-col bg-[#F3EDFC] text-[#292044]">
      <header class="sticky top-0 z-40 backdrop-blur-lg bg-white/85 border-b border-[#59358F]/10">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 h-16 flex items-center justify-between gap-3">
          <a routerLink="/" class="flex items-center gap-2.5 shrink-0">
            <img src="/assets/images/morning-glory-logo.svg" alt="Morning Glory" class="w-10 h-10 object-contain">
            <div>
              <span class="font-display text-base font-bold text-[#59358F] block leading-none">{{ 'BRAND.SHORT' | translate }}</span>
              <span class="text-[10px] font-semibold tracking-wider uppercase text-[#4B8B59] block mt-0.5">{{ 'BRAND.TAGLINE' | translate }}</span>
            </div>
          </a>

          <nav class="hidden md:flex items-center gap-6 text-sm font-medium text-[#292044]">
            <a routerLink="/" class="hover:text-[#59358F] transition">{{ 'NAV.HOME' | translate }}</a>
            <a routerLink="/catalog" class="hover:text-[#59358F] transition">{{ 'NAV.CATALOG' | translate }}</a>
            <a routerLink="/regions" class="hover:text-[#59358F] transition">Régions</a>
            <a routerLink="/auth" [queryParams]="{ mode: 'signup', type: 'PRO' }" class="hover:text-[#59358F] transition">{{ 'NAV.B2B' | translate }}</a>
          </nav>

          <div class="flex items-center gap-2">
            <app-language-switcher></app-language-switcher>
            @if (auth.isAuthenticated()) {
              <a [routerLink]="auth.roleHomePath(auth.currentUser()?.role)" class="mg-btn-primary text-xs px-4 py-2 min-h-[38px]">
                {{ 'NAV.DASHBOARD' | translate }} →
              </a>
            } @else {
              <a routerLink="/auth" [queryParams]="{ mode: 'login' }" class="hidden sm:inline-flex mg-btn-outline text-xs px-4 py-2 min-h-[38px]">
                {{ 'NAV.LOGIN' | translate }}
              </a>
              <a routerLink="/auth" [queryParams]="{ mode: 'signup' }" class="mg-btn-primary text-xs px-4 py-2 min-h-[38px]">
                {{ 'NAV.SIGNUP' | translate }}
              </a>
            }
          </div>
        </div>
      </header>

      <main class="flex-1 max-w-7xl w-full mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8">
        <router-outlet></router-outlet>
      </main>

      <footer class="bg-[#292044] text-white py-6 mt-auto">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 flex flex-col sm:flex-row justify-between items-center gap-3 text-xs text-[#E9DDF7]">
          <p>{{ 'LANDING.FOOTER_DESC' | translate }}</p>
          <a routerLink="/" class="hover:text-white">{{ 'NAV.BACK_TO_SITE' | translate }}</a>
        </div>
      </footer>
    </div>
  `
})
export class PublicLayoutComponent {
  readonly auth = inject(AuthService);
}
