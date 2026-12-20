import { Component, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TranslationService } from '../../core/services/translation.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { ChatbotWidgetComponent } from '../../shared/components/chatbot-widget/chatbot-widget.component';

@Component({
  selector: 'app-client-layout',
  standalone: true,
  imports: [CommonModule, RouterLink, RouterLinkActive, RouterOutlet, TranslatePipe, ChatbotWidgetComponent],
  template: `
    <div class="min-h-screen flex bg-[#F3EDFC] text-[#292044]">
      <!-- Desktop Sidebar -->
      <aside class="w-[264px] bg-white border-e border-[#59358F]/10 hidden lg:flex flex-col justify-between p-5 shrink-0 sticky top-0 h-screen">
        <div class="overflow-y-auto no-scrollbar">
          <a routerLink="/" class="flex items-center gap-2.5 pb-5 border-b border-[#59358F]/10">
            <img src="/assets/images/morning-glory-logo.svg" alt="Morning Glory" class="w-11 h-11 shrink-0">
            <div>
              <p class="font-display text-base font-bold text-[#59358F] leading-none">{{ 'BRAND.SHORT' | translate }}</p>
              <p class="text-[10px] font-semibold text-[#4B8B59] mt-1 tracking-wider uppercase">{{ 'BRAND.TAGLINE' | translate }}</p>
            </div>
          </a>

          <nav class="mt-5 space-y-1 text-sm font-medium">
            @for (item of navItems; track item.path) {
              <a [routerLink]="item.path"
                 routerLinkActive="bg-gradient-to-r from-[#59358F] to-[#6E45AA] text-white shadow-sm"
                 class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl text-[#292044] hover:bg-[#F3EDFC] transition">
                <span class="text-base">{{ item.icon }}</span>
                <span class="truncate">{{ item.label | translate }}</span>
              </a>
            }
          </nav>
        </div>

        <div class="pt-4 border-t border-[#59358F]/10 space-y-2">
          @if (auth.isAdmin()) {
            <a routerLink="/admin/overview" class="mg-btn-secondary w-full text-xs py-2">
              🛡️ Console Admin
            </a>
          }
          <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2.5 text-sm text-[#6E6288] hover:text-red-600 hover:bg-red-50 rounded-2xl transition flex items-center gap-2.5">
            <span>🚪</span><span>{{ 'NAV.LOGOUT' | translate }}</span>
          </button>
        </div>
      </aside>

      <!-- Mobile Drawer Menu -->
      @if (mobileMenuOpen()) {
        <div class="lg:hidden fixed inset-0 z-50 flex">
          <div class="fixed inset-0 bg-[#292044]/40 backdrop-blur-sm" (click)="mobileMenuOpen.set(false)"></div>
          <aside class="relative w-72 max-w-[82vw] bg-white h-full p-5 flex flex-col justify-between shadow-2xl">
            <div class="overflow-y-auto">
              <div class="flex items-center justify-between pb-4 border-b border-[#59358F]/10">
                <div class="flex items-center gap-2">
                  <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-9 h-9">
                  <span class="font-display font-bold text-[#59358F]">Morning Glory</span>
                </div>
                <button (click)="mobileMenuOpen.set(false)" class="w-8 h-8 rounded-full bg-[#F3EDFC] text-[#59358F]">✕</button>
              </div>
              <nav class="mt-4 space-y-1 text-sm font-medium">
                @for (item of navItems; track item.path) {
                  <a [routerLink]="item.path" (click)="mobileMenuOpen.set(false)"
                     routerLinkActive="bg-[#59358F] text-white"
                     class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-[#F3EDFC]">
                    <span>{{ item.icon }}</span>
                    <span>{{ item.label | translate }}</span>
                  </a>
                }
              </nav>
            </div>
            <div class="pt-4 border-t border-[#59358F]/10 space-y-2">
              @if (auth.isAdmin()) {
                <a routerLink="/admin/overview" (click)="mobileMenuOpen.set(false)" class="mg-btn-secondary w-full text-xs">Console Admin</a>
              }
              <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2 text-sm text-red-600 rounded-xl hover:bg-red-50">
                🚪 {{ 'NAV.LOGOUT' | translate }}
              </button>
            </div>
          </aside>
        </div>
      }

      <!-- Main Content -->
      <div class="flex-1 flex flex-col min-w-0">
        <header class="sticky top-0 z-30 bg-white/85 backdrop-blur-lg border-b border-[#59358F]/10 px-4 sm:px-8 h-16 flex items-center justify-between gap-3">
          <div class="flex items-center gap-3">
            <button (click)="mobileMenuOpen.set(true)" aria-label="Menu"
                    class="lg:hidden w-10 h-10 rounded-full bg-[#F3EDFC] text-[#59358F] flex items-center justify-center text-lg">
              ☰
            </button>
            <a routerLink="/app/dashboard" class="lg:hidden flex items-center gap-2">
              <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-9 h-9">
              <span class="font-display font-bold text-[#59358F]">Morning Glory</span>
            </a>
            <span class="hidden lg:inline-flex items-center gap-2 text-xs font-semibold text-[#4B8B59] bg-[#EAF5EC] px-3 py-1 rounded-full">
              ● {{ 'BRAND.TAGLINE' | translate }}
            </span>
          </div>

          <div class="flex items-center gap-2.5 shrink-0">
            <button (click)="i18n.toggleLanguage()"
                    class="text-xs font-semibold px-3 py-2 rounded-full bg-[#F3EDFC] border border-[#59358F]/15 text-[#59358F] hover:bg-[#E9DDF7] transition">
              {{ i18n.currentLang() === 'FR' ? 'FR | AR' : 'AR | FR' }}
            </button>
            <a routerLink="/app/dashboard" class="w-9 h-9 rounded-full bg-[#F3EDFC] text-[#59358F] flex items-center justify-center hover:bg-[#E9DDF7] transition" title="Notifications">
              🔔
            </a>
            <div class="hidden sm:flex items-center gap-2.5 ps-2 border-s border-[#59358F]/10">
              <div class="w-9 h-9 rounded-full bg-gradient-to-br from-[#59358F] to-[#7853AE] text-white flex items-center justify-center font-bold text-sm">
                {{ (auth.currentUser()?.fullName || 'U').charAt(0).toUpperCase() }}
              </div>
              <div class="leading-tight">
                <p class="text-xs font-bold text-[#292044]">{{ auth.currentUser()?.fullName }}</p>
                <p class="text-[10px] text-[#6E6288]">{{ auth.currentUser()?.role === 'ROLE_ADMIN' ? 'Administrateur' : 'Client / Pro' }}</p>
              </div>
            </div>
          </div>
        </header>

        <main class="flex-1 p-4 sm:p-6 lg:p-8 pb-24 lg:pb-10 max-w-7xl w-full mx-auto">
          <router-outlet></router-outlet>
        </main>
      </div>

      <!-- Mobile Bottom Nav matching mockup -->
      <nav class="lg:hidden fixed bottom-0 inset-x-0 z-40 bg-white/95 backdrop-blur-lg border-t border-[#59358F]/10 px-2 pt-1.5 pb-safe grid grid-cols-5 shadow-[0_-8px_24px_rgba(89,53,143,0.08)]">
        <a routerLink="/app/dashboard" routerLinkActive="text-[#59358F] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] text-[#6E6288]">
          <span class="text-lg">🏠</span>
          <span class="truncate">Accueil</span>
        </a>
        <a routerLink="/app/my-garden" routerLinkActive="text-[#59358F] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] text-[#6E6288]">
          <span class="text-lg">🌿</span>
          <span class="truncate">Jardin</span>
        </a>
        <a routerLink="/app/design-3d" routerLinkActive="text-[#59358F] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] text-[#6E6288]">
          <span class="text-lg">🏡</span>
          <span class="truncate">3D</span>
        </a>
        <a routerLink="/app/devices" routerLinkActive="text-[#59358F] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] text-[#6E6288]">
          <span class="text-lg">📡</span>
          <span class="truncate">Capteurs</span>
        </a>
        <a routerLink="/app/catalog" routerLinkActive="text-[#59358F] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] text-[#6E6288]">
          <span class="text-lg">🌺</span>
          <span class="truncate">Plantes</span>
        </a>
      </nav>

      <app-chatbot-widget></app-chatbot-widget>
    </div>
  `
})
export class ClientLayoutComponent {
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);
  readonly mobileMenuOpen = signal(false);

  readonly navItems = [
    { path: '/app/dashboard', icon: '🏠', label: 'NAV.DASHBOARD' },
    { path: '/app/my-garden', icon: '🌿', label: 'NAV.MY_GARDEN' },
    { path: '/app/design-3d', icon: '🏡', label: 'NAV.DESIGN_3D' },
    { path: '/app/devices', icon: '📡', label: 'NAV.SENSORS' },
    { path: '/app/catalog', icon: '🌺', label: 'NAV.CATALOG' },
    { path: '/app/analysis', icon: '🔬', label: 'NAV.ANALYSIS' },
    { path: '/app/assistant', icon: '💬', label: 'NAV.ASSISTANT' },
    { path: '/app/gardeners', icon: '🛠️', label: 'NAV.GARDENERS' },
    { path: '/app/b2b', icon: '🏢', label: 'NAV.B2B' },
    { path: '/app/water-reports', icon: '💧', label: 'NAV.WATER_REPORTS' }
  ];
}
