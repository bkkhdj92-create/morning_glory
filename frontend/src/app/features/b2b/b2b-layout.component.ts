import { Component, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { LanguageSwitcherComponent } from '../../shared/components/language-switcher/language-switcher.component';
import { ChatbotWidgetComponent } from '../../shared/components/chatbot-widget/chatbot-widget.component';

@Component({
  selector: 'app-b2b-layout',
  standalone: true,
  imports: [
    CommonModule,
    RouterLink,
    RouterLinkActive,
    RouterOutlet,
    TranslatePipe,
    LanguageSwitcherComponent,
    ChatbotWidgetComponent
  ],
  template: `
    <div class="min-h-screen flex bg-[#F3EDFC] text-[#292044]">
      <!-- Distinct Professional Sidebar -->
      <aside class="w-[272px] bg-[#3B2163] text-white hidden lg:flex flex-col justify-between p-5 shrink-0 sticky top-0 h-screen">
        <div class="overflow-y-auto no-scrollbar">
          <a routerLink="/" class="flex items-center gap-2.5 pb-5 border-b border-white/15">
            <img src="/assets/images/morning-glory-logo.svg" alt="Morning Glory" class="w-11 h-11 bg-white rounded-full p-0.5 shrink-0">
            <div>
              <p class="font-display text-base font-bold leading-none text-white">{{ 'BRAND.SHORT' | translate }}</p>
              <span class="inline-block text-[10px] font-bold tracking-wider uppercase bg-[#E9DDF7] text-[#3B2163] px-2 py-0.5 rounded-full mt-1">
                PRO · B2B
              </span>
            </div>
          </a>

          <nav class="mt-5 space-y-1 text-sm font-medium">
            @for (item of navItems; track item.path) {
              <a [routerLink]="item.path"
                 routerLinkActive="bg-white text-[#3B2163] shadow-sm font-bold"
                 class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl text-white/90 hover:bg-white/10 transition">
                <span class="text-base">{{ item.icon }}</span>
                <span class="truncate">{{ item.label | translate }}</span>
              </a>
            }
          </nav>
        </div>

        <div class="pt-4 border-t border-white/15">
          <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2.5 text-sm text-white/80 hover:text-white hover:bg-white/10 rounded-2xl transition flex items-center gap-2.5">
            <span>🚪</span><span>{{ 'NAV.LOGOUT' | translate }}</span>
          </button>
        </div>
      </aside>

      <!-- Mobile Drawer -->
      @if (mobileMenuOpen()) {
        <div class="lg:hidden fixed inset-0 z-50 flex">
          <div class="fixed inset-0 bg-[#292044]/50 backdrop-blur-sm" (click)="mobileMenuOpen.set(false)"></div>
          <aside class="relative w-72 max-w-[82vw] bg-[#3B2163] text-white h-full p-5 flex flex-col justify-between shadow-2xl">
            <div class="overflow-y-auto">
              <div class="flex items-center justify-between pb-4 border-b border-white/15">
                <div class="flex items-center gap-2">
                  <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-9 h-9 bg-white rounded-full p-0.5">
                  <span class="font-display font-bold">MG Pro B2B</span>
                </div>
                <button (click)="mobileMenuOpen.set(false)" class="w-8 h-8 rounded-full bg-white/15">✕</button>
              </div>
              <nav class="mt-4 space-y-1 text-sm font-medium">
                @for (item of navItems; track item.path) {
                  <a [routerLink]="item.path" (click)="mobileMenuOpen.set(false)"
                     routerLinkActive="bg-white text-[#3B2163] font-bold"
                     class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10">
                    <span>{{ item.icon }}</span>
                    <span>{{ item.label | translate }}</span>
                  </a>
                }
              </nav>
            </div>
            <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2 text-sm text-white/85 rounded-xl hover:bg-white/10">
              🚪 {{ 'NAV.LOGOUT' | translate }}
            </button>
          </aside>
        </div>
      }

      <!-- Main Area -->
      <div class="flex-1 flex flex-col min-w-0">
        <header class="sticky top-0 z-30 bg-white/90 backdrop-blur-lg border-b border-[#59358F]/15 px-4 sm:px-8 h-16 flex items-center justify-between gap-3">
          <div class="flex items-center gap-3">
            <button (click)="mobileMenuOpen.set(true)" aria-label="Menu"
                    class="lg:hidden w-10 h-10 rounded-full bg-[#F3EDFC] text-[#59358F] flex items-center justify-center text-lg">
              ☰
            </button>
            <span class="inline-flex items-center gap-2 text-xs font-bold text-[#59358F] bg-[#E9DDF7] px-3 py-1 rounded-full">
              🏢 Espace Professionnel B2B
            </span>
          </div>

          <div class="flex items-center gap-2.5 shrink-0">
            <app-language-switcher></app-language-switcher>
            <a routerLink="/b2b/account" class="hidden sm:flex items-center gap-2.5 ps-2 border-s border-[#59358F]/10">
              <div class="w-9 h-9 rounded-full bg-[#3B2163] text-white flex items-center justify-center font-bold text-sm">
                {{ (auth.currentUser()?.fullName || 'P').charAt(0).toUpperCase() }}
              </div>
              <div class="leading-tight">
                <p class="text-xs font-bold text-[#292044]">{{ auth.currentUser()?.fullName }}</p>
                <p class="text-[10px] text-[#59358F] font-semibold">ROLE_PRO</p>
              </div>
            </a>
          </div>
        </header>

        <main class="flex-1 p-4 sm:p-6 lg:p-8 pb-24 lg:pb-10 max-w-7xl w-full mx-auto">
          <router-outlet></router-outlet>
        </main>
      </div>

      <!-- Mobile Bottom Nav -->
      <nav class="lg:hidden fixed bottom-0 inset-x-0 z-40 bg-[#3B2163] text-white/80 px-2 pt-1.5 pb-safe grid grid-cols-5 shadow-lg">
        <a routerLink="/b2b/dashboard" routerLinkActive="text-white font-bold" class="flex flex-col items-center py-1 text-[10px]">
          <span class="text-lg">📊</span><span>Accueil</span>
        </a>
        <a routerLink="/b2b/profile" routerLinkActive="text-white font-bold" class="flex flex-col items-center py-1 text-[10px]">
          <span class="text-lg">🏢</span><span>Entreprise</span>
        </a>
        <a routerLink="/b2b/requests" routerLinkActive="text-white font-bold" class="flex flex-col items-center py-1 text-[10px]">
          <span class="text-lg">📋</span><span>Demandes</span>
        </a>
        <a routerLink="/b2b/projects" routerLinkActive="text-white font-bold" class="flex flex-col items-center py-1 text-[10px]">
          <span class="text-lg">🏡</span><span>Projets</span>
        </a>
        <a routerLink="/b2b/catalog" routerLinkActive="text-white font-bold" class="flex flex-col items-center py-1 text-[10px]">
          <span class="text-lg">🌺</span><span>Catalogue</span>
        </a>
      </nav>

      <app-chatbot-widget></app-chatbot-widget>
    </div>
  `
})
export class B2bLayoutComponent {
  readonly auth = inject(AuthService);
  readonly mobileMenuOpen = signal(false);

  readonly navItems = [
    { path: '/b2b/dashboard', icon: '📊', label: 'NAV.B2B_DASHBOARD' },
    { path: '/b2b/profile', icon: '🏢', label: 'NAV.B2B_PROFILE' },
    { path: '/b2b/services', icon: '⚙️', label: 'NAV.B2B_SERVICES' },
    { path: '/b2b/requests', icon: '📋', label: 'NAV.B2B_REQUESTS' },
    { path: '/b2b/projects', icon: '🌳', label: 'NAV.B2B_PROJECTS' },
    { path: '/b2b/design-3d', icon: '🏡', label: 'NAV.DESIGN_3D' },
    { path: '/b2b/devices', icon: '📡', label: 'NAV.SENSORS' },
    { path: '/b2b/catalog', icon: '🌺', label: 'NAV.CATALOG' },
    { path: '/b2b/regions', icon: '🗺️', label: 'NAV.REGIONS' },
    { path: '/b2b/assistant', icon: '💬', label: 'NAV.ASSISTANT' },
    { path: '/b2b/account', icon: '👤', label: 'NAV.PROFILE' }
  ];
}
