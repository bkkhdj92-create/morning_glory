import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { LanguageSwitcherComponent } from '../../shared/components/language-switcher/language-switcher.component';

@Component({
  selector: 'app-admin-layout',
  standalone: true,
  imports: [CommonModule, RouterLink, RouterLinkActive, RouterOutlet, TranslatePipe, LanguageSwitcherComponent],
  template: `
    <div class="min-h-screen flex bg-[#F3EDFC] text-[#292044]">
      <!-- Desktop Sidebar -->
      <aside class="w-64 bg-[#292044] text-white hidden lg:flex flex-col justify-between p-5 shrink-0 sticky top-0 h-screen">
        <div>
          <a routerLink="/" class="flex items-center gap-2.5 pb-5 border-b border-white/10">
            <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-10 h-10 bg-white rounded-full p-0.5">
            <div>
              <p class="font-display text-base font-bold leading-none">Morning Glory</p>
              <p class="text-[11px] text-[#E9DDF7] mt-1">Administration</p>
            </div>
          </a>

          <nav class="mt-6 space-y-1.5 text-sm font-medium">
            <a routerLink="/admin/overview" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>📈</span><span>{{ 'NAV.ADMIN_OVERVIEW' | translate }}</span>
            </a>
            <a routerLink="/admin/users" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>👥</span><span>{{ 'NAV.ADMIN_USERS' | translate }}</span>
            </a>
            <a routerLink="/admin/services" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>⚙️</span><span>{{ 'NAV.ADMIN_SERVICES' | translate }}</span>
            </a>
            <a routerLink="/admin/requests" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>🛠️</span><span>{{ 'NAV.ADMIN_REQUESTS' | translate }}</span>
            </a>
            <a routerLink="/admin/catalog" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>🌺</span><span>{{ 'NAV.ADMIN_CATALOG' | translate }}</span>
            </a>
            <a routerLink="/admin/diseases" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>🔬</span><span>{{ 'NAV.ADMIN_DISEASES' | translate }}</span>
            </a>
            <a routerLink="/admin/iot-fleet" routerLinkActive="bg-[#59358F] text-white"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-2xl hover:bg-white/10 transition">
              <span>📡</span><span>{{ 'NAV.ADMIN_IOT' | translate }}</span>
            </a>
          </nav>
        </div>

        <div class="pt-4 border-t border-white/10 space-y-2">
          <a routerLink="/catalog" class="block text-center text-xs font-semibold bg-white/10 hover:bg-white/20 py-2.5 rounded-full">
            Catalogue public
          </a>
          <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2 text-sm text-white/80 hover:text-white rounded-2xl">
            🚪 {{ 'NAV.LOGOUT' | translate }}
          </button>
        </div>
      </aside>

      <div class="flex-1 flex flex-col min-w-0">
        <header class="sticky top-0 z-30 bg-white/90 backdrop-blur-lg border-b border-[#59358F]/10 px-4 sm:px-8 h-16 flex items-center justify-between gap-3">
          <div class="flex items-center gap-2">
            <a routerLink="/admin/overview" class="lg:hidden flex items-center gap-2">
              <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-8 h-8">
              <span class="font-display font-bold text-[#59358F]">Admin MG</span>
            </a>
            <span class="hidden lg:inline text-xs font-semibold text-[#6E6288]">Console d'administration · The Morning Glory</span>
          </div>

          <div class="flex items-center gap-2">
            <app-language-switcher></app-language-switcher>
            <button (click)="auth.logout()" class="lg:hidden w-9 h-9 rounded-full bg-red-50 text-red-600 flex items-center justify-center">🚪</button>
          </div>
        </header>

        <main class="flex-1 p-4 sm:p-6 lg:p-8 pb-24 lg:pb-10 max-w-7xl w-full mx-auto">
          <router-outlet></router-outlet>
        </main>
      </div>

      <nav class="lg:hidden fixed bottom-0 inset-x-0 z-40 bg-[#292044] text-white/75 px-1 pt-1.5 pb-safe grid grid-cols-5">
        <a routerLink="/admin/overview" routerLinkActive="text-[#E9DDF7] font-bold" class="flex flex-col items-center py-1 text-[10px]"><span class="text-lg">📈</span>KPIs</a>
        <a routerLink="/admin/users" routerLinkActive="text-[#E9DDF7] font-bold" class="flex flex-col items-center py-1 text-[10px]"><span class="text-lg">👥</span>Comptes</a>
        <a routerLink="/admin/services" routerLinkActive="text-[#E9DDF7] font-bold" class="flex flex-col items-center py-1 text-[10px]"><span class="text-lg">⚙️</span>Services</a>
        <a routerLink="/admin/requests" routerLinkActive="text-[#E9DDF7] font-bold" class="flex flex-col items-center py-1 text-[10px]"><span class="text-lg">🛠️</span>Demandes</a>
        <a routerLink="/admin/catalog" routerLinkActive="text-[#E9DDF7] font-bold" class="flex flex-col items-center py-1 text-[10px]"><span class="text-lg">🌺</span>Plantes</a>
      </nav>
    </div>
  `
})
export class AdminLayoutComponent {
  readonly auth = inject(AuthService);
}
