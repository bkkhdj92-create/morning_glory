import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { AuthService } from '../../../core/services/auth.service';
import { TranslationService } from '../../../core/services/translation.service';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { LanguageSwitcherComponent } from '../language-switcher/language-switcher.component';

@Component({
  selector: 'app-user-profile',
  standalone: true,
  imports: [CommonModule, TranslatePipe, LanguageSwitcherComponent],
  template: `
    <div class="max-w-2xl space-y-6 fade-in-up">
      <div>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.PROFILE' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">Informations de votre compte et préférence de langue enregistrée en base.</p>
      </div>

      @if (auth.currentUser(); as u) {
        <div class="mg-card p-6 space-y-5">
          <div class="flex items-center gap-4">
            <div class="w-16 h-16 rounded-full bg-gradient-to-br from-[#59358F] to-[#7853AE] text-white flex items-center justify-center font-display text-2xl font-bold">
              {{ u.fullName.charAt(0).toUpperCase() }}
            </div>
            <div>
              <h2 class="font-display text-2xl font-bold text-[#292044]">{{ u.fullName }}</h2>
              <p class="text-sm text-[#6E6288]">{{ u.email }}</p>
              <span class="mg-pill mt-2"
                    [class]="u.role === 'ROLE_PRO' ? 'bg-[#E9DDF7] text-[#59358F]' : u.role === 'ROLE_ADMIN' ? 'bg-[#D9B24C] text-[#292044]' : 'bg-[#EAF5EC] text-[#4B8B59]'">
                {{ u.role === 'ROLE_PRO' ? 'Professionnel (B2B)' : u.role === 'ROLE_ADMIN' ? 'Administrateur' : 'Particulier (B2C)' }}
              </span>
            </div>
          </div>

          <div class="pt-4 border-t border-[#59358F]/10 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div>
              <p class="text-sm font-semibold text-[#292044]">Langue de l'interface</p>
              <p class="text-xs text-[#6E6288]">Langue active : {{ i18n.currentLang() }} (synchronisée avec le serveur)</p>
            </div>
            <app-language-switcher></app-language-switcher>
          </div>

          <div class="pt-4 border-t border-[#59358F]/10 flex justify-end">
            <button (click)="auth.logout()" class="mg-btn-outline text-sm text-red-600 border-red-200 hover:bg-red-50">
              🚪 {{ 'NAV.LOGOUT' | translate }}
            </button>
          </div>
        </div>
      }
    </div>
  `
})
export class UserProfileComponent {
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);
}
