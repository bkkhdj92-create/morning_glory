import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TranslationService } from '../../core/services/translation.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-layout',
  standalone: true,
  imports: [CommonModule, RouterLink, RouterLinkActive, RouterOutlet, TranslatePipe],
  template: `
    <div class="min-h-screen flex bg-[#F3F0F8]">
      <!-- Desktop Sidebar -->
      <aside class="w-64 bg-[#231f58] text-white hidden lg:flex flex-col justify-between p-5 shrink-0">
        <div>
          <a routerLink="/" class="flex items-center gap-2.5 pb-6 border-b border-white/15">
            <span class="w-9 h-9 rounded-full bg-[#E7C34A] text-[#231f58] flex items-center justify-center font-bold">🛡️</span>
            <div>
              <p class="font-display text-xl leading-none">Morning Glory</p>
              <p class="font-data text-[11px] text-[#E7C34A] mt-1">Admin Console</p>
            </div>
          </a>

          <nav class="mt-6 space-y-1.5 font-sans text-sm">
            <a routerLink="/admin/overview" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>📈</span><span>{{ 'NAV.ADMIN_OVERVIEW' | translate }}</span>
            </a>
            <a routerLink="/admin/requests" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>🧑‍🌾</span><span>{{ 'NAV.ADMIN_REQUESTS' | translate }}</span>
            </a>
            <a routerLink="/admin/catalog" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>🌺</span><span>{{ 'NAV.ADMIN_CATALOG' | translate }}</span>
            </a>
            <a routerLink="/admin/iot-fleet" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>📡</span><span>{{ 'NAV.ADMIN_IOT' | translate }}</span>
            </a>
            <a routerLink="/admin/users" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>👥</span><span>{{ 'NAV.ADMIN_USERS' | translate }}</span>
            </a>
          </nav>
        </div>

        <div class="pt-4 border-t border-white/15 space-y-2">
          <a routerLink="/app/dashboard" class="block text-center text-xs font-data bg-white/10 hover:bg-white/20 py-2 rounded-xl">
            Vue Client
          </a>
          <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2 text-sm text-white/80 hover:text-white rounded-xl">
            🚪 {{ 'NAV.LOGOUT' | translate }}
          </button>
        </div>
      </aside>

      <div class="flex-1 flex flex-col min-w-0">
        <!-- Mobile-First Admin Header -->
        <header class="sticky top-0 z-30 bg-white/95 backdrop-blur-md border-b border-[#3B3689]/10 px-4 sm:px-8 h-14 sm:h-16 flex items-center justify-between gap-3">
          <div class="flex items-center gap-2">
            <a routerLink="/admin/overview" class="lg:hidden flex items-center gap-2">
              <span class="w-8 h-8 rounded-full bg-[#231f58] text-[#E7C34A] flex items-center justify-center text-sm">🛡️</span>
              <span class="font-display text-lg text-[#3B3689]">Admin MG</span>
            </a>
            <span class="hidden lg:block font-data text-xs text-slate-500">
              Console d'administration · Morning Glory Maroc
            </span>
          </div>

          <div class="flex items-center gap-2 shrink-0">
            <a routerLink="/app/dashboard" class="lg:hidden font-data text-xs px-2.5 py-1.5 rounded-full bg-[#F3F0F8] text-[#3B3689] font-semibold">
              Client
            </a>
            <button (click)="i18n.toggleLanguage()"
                    class="font-data text-xs font-semibold px-3 py-1.5 rounded-full border border-[#3B3689]/20 text-[#3B3689]">
              {{ i18n.currentLang() === 'FR' ? 'FR | AR' : 'AR | FR' }}
            </button>
            <span class="hidden sm:inline font-sans text-sm font-semibold text-[#3B3689]">{{ auth.currentUser()?.fullName }}</span>
            <button (click)="auth.logout()" aria-label="Déconnexion"
                    class="lg:hidden w-9 h-9 rounded-full bg-red-50 text-red-600 flex items-center justify-center text-sm">
              🚪
            </button>
          </div>
        </header>

        <main class="flex-1 p-3.5 sm:p-6 lg:p-8 pb-24 lg:pb-8 max-w-7xl w-full mx-auto">
          <router-outlet></router-outlet>
        </main>
      </div>

      <!-- Mobile Thumb-Zone Bottom Navigation Bar -->
      <nav class="lg:hidden fixed bottom-0 inset-x-0 z-40 bg-[#231f58] text-white/75 border-t border-white/10 px-1 pt-1.5 pb-safe grid grid-cols-5 shadow-[0_-6px_20px_rgba(35,31,88,0.2)]">
        <a routerLink="/admin/overview" routerLinkActive="text-[#E7C34A] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data">
          <span class="text-lg leading-none">📈</span>
          <span class="truncate max-w-full">KPIs</span>
        </a>
        <a routerLink="/admin/requests" routerLinkActive="text-[#E7C34A] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data">
          <span class="text-lg leading-none">🧑‍🌾</span>
          <span class="truncate max-w-full">Demandes</span>
        </a>
        <a routerLink="/admin/catalog" routerLinkActive="text-[#E7C34A] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data">
          <span class="text-lg leading-none">🌺</span>
          <span class="truncate max-w-full">Plantes</span>
        </a>
        <a routerLink="/admin/iot-fleet" routerLinkActive="text-[#E7C34A] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data">
          <span class="text-lg leading-none">📡</span>
          <span class="truncate max-w-full">Parc IoT</span>
        </a>
        <a routerLink="/admin/users" routerLinkActive="text-[#E7C34A] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data">
          <span class="text-lg leading-none">👥</span>
          <span class="truncate max-w-full">Comptes</span>
        </a>
      </nav>
    </div>
  `
})
export class AdminLayoutComponent {
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);
}
