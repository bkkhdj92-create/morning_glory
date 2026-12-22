import { Component, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { AuthService } from '../../../core/services/auth.service';
import { TranslationService } from '../../../core/services/translation.service';
import { LanguagePref } from '../../../core/models/api.models';

@Component({
  selector: 'app-language-switcher',
  standalone: true,
  imports: [CommonModule],
  template: `
    <div class="inline-flex items-center rounded-full bg-[#F3EDFC] border border-[#59358F]/15 p-0.5 text-[11px] font-bold">
      @for (l of langs; track l) {
        <button type="button" (click)="select(l)"
                [class]="i18n.currentLang() === l
                  ? 'px-2.5 py-1 rounded-full bg-[#59358F] text-white shadow-sm transition'
                  : 'px-2.5 py-1 rounded-full text-[#59358F] hover:bg-[#E9DDF7] transition'">
          {{ l }}
        </button>
      }
    </div>
  `
})
export class LanguageSwitcherComponent {
  readonly i18n = inject(TranslationService);
  private readonly auth = inject(AuthService);
  readonly langs: LanguagePref[] = ['FR', 'AR', 'EN'];

  select(lang: LanguagePref): void {
    this.auth.updateLanguagePreference(lang);
  }
}
