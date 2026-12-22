import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../core/services/api.service';
import { TranslationService } from '../../core/services/translation.service';
import { RegionSummaryDto } from '../../core/models/api.models';
import { TranslatePipe } from '../../core/pipes/translate.pipe';

@Component({
  selector: 'app-b2b-profile',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="max-w-3xl space-y-6 fade-in-up">
      <div>
        <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Stocké en PostgreSQL · professional_profiles</span>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.B2B_PROFILE' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">Renseignez l'identité de votre entreprise pour faciliter la coordination technique avec Morning Glory.</p>
      </div>

      @if (savedMsg()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium">
          ✓ {{ savedMsg() }}
        </div>
      }
      @if (errorMsg()) {
        <div class="p-3.5 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm">
          {{ errorMsg() }}
        </div>
      }

      <form (ngSubmit)="save()" #pf="ngForm" class="mg-card p-6 space-y-4">
        <div class="grid sm:grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Nom de l'entreprise *</label>
            <input [(ngModel)]="form.companyName" name="companyName" required class="mg-input">
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Type d'activité *</label>
            <select [(ngModel)]="form.activityType" name="activityType" required class="mg-input">
              <option value="Entreprise de paysagisme">Entreprise de paysagisme</option>
              <option value="Bureau d'études">Bureau d'études</option>
              <option value="Pépinière">Pépinière</option>
              <option value="Hôtellerie / Riad">Hôtellerie / Riad</option>
              <option value="Promotion immobilière">Promotion immobilière</option>
            </select>
          </div>
        </div>

        <div class="grid sm:grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Région principale</label>
            <select [(ngModel)]="form.regionId" name="regionId" class="mg-input">
              <option [ngValue]="null">Sélectionner...</option>
              @for (r of regions(); track r.id) {
                <option [ngValue]="r.id">{{ i18n.pick(r.nameFr, r.nameAr, r.nameEn) }}</option>
              }
            </select>
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Ville</label>
            <input [(ngModel)]="form.cityLabel" name="cityLabel" placeholder="Ex: Casablanca, Tanger..." class="mg-input">
          </div>
        </div>

        <div class="grid sm:grid-cols-2 gap-4">
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Téléphone professionnel</label>
            <input [(ngModel)]="form.phone" name="phone" type="tel" class="mg-input">
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Site web</label>
            <input [(ngModel)]="form.website" name="website" type="url" placeholder="https://..." class="mg-input">
          </div>
        </div>

        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Présentation & références projets</label>
          <textarea [(ngModel)]="form.description" name="description" rows="4"
                    placeholder="Décrivez votre savoir-faire, vos types de chantiers et besoins technologiques récurrents..."
                    class="mg-input"></textarea>
        </div>

        <div class="flex justify-end pt-2">
          <button type="submit" [disabled]="!pf.valid || saving()" class="mg-btn-primary text-sm px-8">
            {{ saving() ? ('COMMON.LOADING' | translate) : ('COMMON.SAVE' | translate) }}
          </button>
        </div>
      </form>
    </div>
  `
})
export class B2bProfileComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly i18n = inject(TranslationService);

  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly saving = signal(false);
  readonly savedMsg = signal('');
  readonly errorMsg = signal('');

  form = {
    companyName: '',
    activityType: 'Entreprise de paysagisme',
    regionId: null as number | null,
    cityLabel: '',
    phone: '',
    website: '',
    description: ''
  };

  ngOnInit(): void {
    this.api.getRegions().subscribe({ next: (list) => this.regions.set(list), error: () => {} });
    this.api.getProProfile().subscribe({
      next: (p) => {
        this.form = {
          companyName: p.companyName || '',
          activityType: p.activityType || 'Entreprise de paysagisme',
          regionId: p.regionId ?? null,
          cityLabel: p.cityLabel || '',
          phone: p.phone || '',
          website: p.website || '',
          description: p.description || ''
        };
      },
      error: () => {}
    });
  }

  save(): void {
    this.savedMsg.set('');
    this.errorMsg.set('');
    this.saving.set(true);
    this.api.updateProProfile({
      companyName: this.form.companyName.trim(),
      activityType: this.form.activityType,
      regionId: this.form.regionId,
      cityLabel: this.form.cityLabel.trim() || undefined,
      phone: this.form.phone.trim() || undefined,
      website: this.form.website.trim() || undefined,
      description: this.form.description.trim() || undefined
    }).subscribe({
      next: () => {
        this.saving.set(false);
        this.savedMsg.set('Profil entreprise mis à jour dans PostgreSQL.');
      },
      error: (err) => {
        this.saving.set(false);
        this.errorMsg.set(err?.error?.message || 'Erreur lors de la sauvegarde.');
      }
    });
  }
}
