import { Component, inject } from '@angular/core';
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
    <div class="min-h-screen flex bg-[#F3F0F8]">
      <!-- Desktop Sidebar -->
      <aside class="w-64 bg-[#3B3689] text-white hidden lg:flex flex-col justify-between p-5 shrink-0">
        <div>
          <a routerLink="/" class="flex items-center gap-2.5 pb-6 border-b border-white/15">
            <span class="w-9 h-9 rounded-full bg-[#E7C34A] text-[#231f58] flex items-center justify-center font-bold">🌸</span>
            <div>
              <p class="font-display text-xl leading-none">{{ 'BRAND.NAME' | translate }}</p>
              <p class="font-data text-[11px] text-white/70 mt-1">{{ 'BRAND.CITY' | translate }}</p>
            </div>
          </a>

          <nav class="mt-6 space-y-1.5 font-sans text-sm">
            <a routerLink="/app/dashboard" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>📊</span><span>{{ 'NAV.DASHBOARD' | translate }}</span>
            </a>
            <a routerLink="/app/devices" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>📡</span><span>{{ 'NAV.DEVICES' | translate }}</span>
            </a>
            <a routerLink="/app/catalog" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>🌺</span><span>{{ 'NAV.CATALOG' | translate }}</span>
            </a>
            <a routerLink="/app/water-reports" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>💧</span><span>{{ 'NAV.WATER_REPORTS' | translate }}</span>
            </a>
            <a routerLink="/app/gardeners" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>🧑‍🌾</span><span>{{ 'NAV.GARDENERS' | translate }}</span>
            </a>
            <a routerLink="/app/assistant" routerLinkActive="bg-white/15 text-[#E7C34A]"
               class="flex items-center gap-3 px-3.5 py-2.5 rounded-xl hover:bg-white/10 transition">
              <span>🤖</span><span>{{ 'NAV.ASSISTANT' | translate }}</span>
            </a>
          </nav>
        </div>

        <div class="pt-4 border-t border-white/15 space-y-2">
          @if (auth.isAdmin()) {
            <a routerLink="/admin/overview" class="block text-center text-xs font-data bg-[#E7C34A] text-[#231f58] font-semibold py-2 rounded-xl">
              Passer en Vue Admin
            </a>
          }
          <button (click)="auth.logout()" class="w-full text-start px-3.5 py-2 text-sm text-white/80 hover:text-white hover:bg-white/10 rounded-xl transition">
            🚪 {{ 'NAV.LOGOUT' | translate }}
          </button>
        </div>
      </aside>

      <!-- Main Column -->
      <div class="flex-1 flex flex-col min-w-0">
        <!-- Mobile-First Compact App Header -->
        <header class="sticky top-0 z-30 bg-white/95 backdrop-blur-md border-b border-[#3B3689]/10 px-4 sm:px-8 h-14 sm:h-16 flex items-center justify-between gap-3">
          <div class="flex items-center gap-2">
            <a routerLink="/app/dashboard" class="lg:hidden flex items-center gap-2">
              <span class="w-8 h-8 rounded-full bg-[#3B3689] text-[#E7C34A] flex items-center justify-center text-sm">🌸</span>
              <span class="font-display text-lg text-[#3B3689]">Morning Glory</span>
            </a>
            <span class="hidden lg:inline font-data text-xs text-slate-500">
              {{ 'BRAND.TAGLINE' | translate }}
            </span>
          </div>

          <div class="flex items-center gap-2 shrink-0">
            <a routerLink="/app/assistant" routerLinkActive="bg-[#3B3689] text-white"
               class="lg:hidden font-data text-xs font-semibold px-2.5 py-1.5 rounded-full bg-[#F3F0F8] text-[#3B3689]">
              🤖 IA
            </a>
            <button (click)="i18n.toggleLanguage()"
                    class="font-data text-xs font-semibold px-3 py-1.5 rounded-full border border-[#3B3689]/20 text-[#3B3689] active:bg-[#3B3689]/10">
              {{ i18n.currentLang() === 'FR' ? 'FR | AR' : 'AR | FR' }}
            </button>
            <div class="text-end hidden sm:block">
              <p class="font-sans text-sm font-semibold text-[#3B3689]">{{ auth.currentUser()?.fullName }}</p>
              <p class="font-data text-[11px] text-slate-500">{{ auth.currentUser()?.email }}</p>
            </div>
            <button (click)="auth.logout()" aria-label="Déconnexion"
                    class="lg:hidden w-9 h-9 rounded-full bg-red-50 text-red-600 flex items-center justify-center text-sm font-semibold">
              🚪
            </button>
          </div>
        </header>

        <main class="flex-1 p-3.5 sm:p-6 lg:p-8 pb-24 lg:pb-8 max-w-7xl w-full mx-auto">
          <router-outlet></router-outlet>
        </main>
      </div>

      <!-- Mobile Thumb-Zone Bottom Navigation Bar -->
      <nav class="lg:hidden fixed bottom-0 inset-x-0 z-40 bg-white/95 backdrop-blur-md border-t border-[#3B3689]/15 px-1 pt-1.5 pb-safe grid grid-cols-5 shadow-[0_-6px_20px_rgba(59,54,137,0.08)]">
        <a routerLink="/app/dashboard" routerLinkActive="text-[#3B3689] font-bold"
           [routerLinkActiveOptions]="{ exact: true }"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data text-slate-500">
          <span class="text-lg leading-none">📊</span>
          <span class="truncate max-w-full">Jardin</span>
        </a>
        <a routerLink="/app/devices" routerLinkActive="text-[#3B3689] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data text-slate-500">
          <span class="text-lg leading-none">📡</span>
          <span class="truncate max-w-full">IoT/Cam</span>
        </a>
        <a routerLink="/app/catalog" routerLinkActive="text-[#3B3689] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data text-slate-500">
          <span class="text-lg leading-none">🌺</span>
          <span class="truncate max-w-full">Plantes</span>
        </a>
        <a routerLink="/app/water-reports" routerLinkActive="text-[#3B3689] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data text-slate-500">
          <span class="text-lg leading-none">💧</span>
          <span class="truncate max-w-full">Eau</span>
        </a>
        <a routerLink="/app/gardeners" routerLinkActive="text-[#3B3689] font-bold"
           class="flex flex-col items-center justify-center gap-0.5 py-1 text-[10px] font-data text-slate-500">
          <span class="text-lg leading-none">🧑‍🌾</span>
          <span class="truncate max-w-full">Jardinier</span>
        </a>
      </nav>

      <app-chatbot-widget></app-chatbot-widget>
    </div>
  `
})
export class ClientLayoutComponent {
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);
}
