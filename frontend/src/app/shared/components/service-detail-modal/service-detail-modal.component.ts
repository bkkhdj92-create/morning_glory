import { Component, EventEmitter, Input, Output, inject } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ServiceDto } from '../../../core/models/api.models';
import { TranslationService } from '../../../core/services/translation.service';
import { getServiceExtra, resolveServiceIcon } from '../../services/service-catalog.helper';

@Component({
  selector: 'app-service-detail-modal',
  standalone: true,
  imports: [CommonModule],
  template: `
    @if (service) {
      <div class="fixed inset-0 z-50 bg-[#292044]/55 backdrop-blur-sm flex items-end sm:items-center justify-center p-0 sm:p-4"
           (click)="closed.emit()">
        <div class="bg-white w-full sm:max-w-2xl max-h-[92vh] overflow-y-auto rounded-t-[2rem] sm:rounded-[2rem] shadow-2xl fade-in-up"
             (click)="$event.stopPropagation()">
          <div class="relative h-52 sm:h-60 overflow-hidden bg-[#F3EDFC]">
            <img [src]="extra.image" [alt]="i18n.pick(service.nameFr, service.nameAr, service.nameEn)"
                 class="w-full h-full object-cover">
            <div class="absolute inset-0 bg-gradient-to-t from-[#292044]/75 via-[#292044]/20 to-transparent"></div>
            <button type="button" (click)="closed.emit()" aria-label="Fermer"
                    class="absolute top-4 end-4 w-10 h-10 rounded-full bg-white/95 text-[#292044] font-bold shadow">
              ✕
            </button>
            <div class="absolute bottom-4 start-5 end-5 flex items-end justify-between gap-3 text-white">
              <div>
                <span class="inline-flex items-center gap-1.5 text-[11px] font-bold uppercase tracking-wider bg-white/20 backdrop-blur px-3 py-1 rounded-full mb-2">
                  {{ icon }} {{ service.targetAudience === 'BOTH' ? 'B2C & B2B' : service.targetAudience }}
                </span>
                <h2 class="font-display text-2xl sm:text-3xl font-bold leading-tight">
                  {{ i18n.pick(service.nameFr, service.nameAr, service.nameEn) }}
                </h2>
              </div>
            </div>
          </div>

          <div class="p-6 space-y-5">
            <p class="text-[11px] text-[#6E6288] italic">{{ extra.imageLabel }}</p>
            <p class="text-sm text-[#292044] leading-relaxed">
              {{ i18n.pick(service.descriptionFr, service.descriptionAr, service.descriptionEn) }}
            </p>

            <div class="grid sm:grid-cols-2 gap-4">
              <div class="p-4 rounded-2xl bg-[#F3EDFC]/65 border border-[#59358F]/10 space-y-2">
                <h3 class="font-display text-base font-bold text-[#59358F]">Fonctionnement</h3>
                <ul class="space-y-1.5 text-xs text-[#292044]">
                  @for (step of extra.howItWorks; track step) {
                    <li class="flex gap-2"><span class="text-[#59358F] font-bold">•</span><span>{{ step }}</span></li>
                  }
                </ul>
              </div>

              <div class="p-4 rounded-2xl bg-[#EAF5EC]/70 border border-[#4B8B59]/20 space-y-2">
                <h3 class="font-display text-base font-bold text-[#2F6A3C]">Avantages pour le jardin</h3>
                <ul class="space-y-1.5 text-xs text-[#292044]">
                  @for (b of extra.benefits; track b) {
                    <li class="flex gap-2"><span class="text-[#4B8B59] font-bold">✓</span><span>{{ b }}</span></li>
                  }
                </ul>
              </div>
            </div>

            <div class="p-4 rounded-2xl bg-white border border-[#59358F]/15 space-y-2">
              <h3 class="font-display text-base font-bold text-[#292044]">Équipements & technologies associés</h3>
              <div class="flex flex-wrap gap-2">
                @for (eq of extra.equipment; track eq) {
                  <span class="px-3 py-1 rounded-full bg-[#F3EDFC] text-xs font-medium text-[#59358F]">{{ eq }}</span>
                }
              </div>
            </div>

            <div class="p-3.5 rounded-2xl bg-[#FBF2D6]/55 border border-[#D9B24C]/40 text-xs text-[#6A5010]">
              <strong>Tarification :</strong> sur devis personnalisé selon la surface, la région et les équipements retenus (aucun tarif fixe n'est enregistré en base pour ce service).
            </div>

            <div class="flex flex-wrap gap-3 pt-2 border-t border-[#59358F]/10">
              <button type="button" (click)="selected.emit(service)" class="mg-btn-primary flex-1 text-sm">
                {{ ctaLabel }}
              </button>
              <button type="button" (click)="closed.emit()" class="mg-btn-outline text-sm">
                Fermer
              </button>
            </div>
          </div>
        </div>
      </div>
    }
  `
})
export class ServiceDetailModalComponent {
  readonly i18n = inject(TranslationService);

  @Input() service: ServiceDto | null = null;
  @Input() ctaLabel = 'Sélectionner ce service →';
  @Output() closed = new EventEmitter<void>();
  @Output() selected = new EventEmitter<ServiceDto>();

  get icon(): string {
    return resolveServiceIcon(this.service?.icon);
  }

  get extra() {
    return getServiceExtra(this.service!);
  }
}
