import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';
import { ApiService } from '../../core/services/api.service';
import { TranslationService } from '../../core/services/translation.service';
import { ServiceDto } from '../../core/models/api.models';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { ServiceDetailModalComponent } from '../../shared/components/service-detail-modal/service-detail-modal.component';
import { EquipmentSectionComponent } from '../../shared/components/equipment-section/equipment-section.component';
import { resolveServiceIcon } from '../../shared/services/service-catalog.helper';

@Component({
  selector: 'app-b2b-services',
  standalone: true,
  imports: [CommonModule, TranslatePipe, ServiceDetailModalComponent, EquipmentSectionComponent],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Catalogue de services B2B · PostgreSQL</span>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.B2B_SERVICES' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">
          Intégrez la couche technologique Morning Glory (irrigation intelligente, capteurs d'humidité, monitoring, éclairage solaire) dans les projets de vos clients.
        </p>
      </div>

      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-5">
        @for (s of services(); track s.id) {
          <article (click)="detailService.set(s)" class="mg-card-hover p-6 flex flex-col gap-3 cursor-pointer">
            <div class="flex items-center justify-between">
              <span class="w-12 h-12 rounded-2xl bg-[#E9DDF7] text-[#59358F] flex items-center justify-center text-2xl">
                {{ serviceIcon(s.icon) }}
              </span>
              <span class="mg-pill bg-[#F3EDFC] text-[#59358F] text-[10px]">
                {{ s.targetAudience === 'BOTH' ? 'B2C & B2B' : s.targetAudience }}
              </span>
            </div>
            <h2 class="font-display text-lg font-bold text-[#292044]">{{ i18n.pick(s.nameFr, s.nameAr, s.nameEn) }}</h2>
            <p class="text-sm text-[#6E6288] flex-1 leading-relaxed">{{ i18n.pick(s.descriptionFr, s.descriptionAr, s.descriptionEn) }}</p>
            <div class="flex gap-2 mt-2">
              <button type="button" (click)="detailService.set(s); $event.stopPropagation()"
                      class="mg-btn-secondary text-xs flex-1 py-2 min-h-[38px]">
                Voir les détails
              </button>
              <button type="button" (click)="selectService(s); $event.stopPropagation()"
                      class="mg-btn-primary text-xs flex-1 py-2 min-h-[38px]">
                Sélectionner →
              </button>
            </div>
          </article>
        }
      </div>

      <div class="pt-4">
        <app-equipment-section
          audience="B2B"
          (serviceRequested)="onEquipmentServiceRequested($event)">
        </app-equipment-section>
      </div>

      <app-service-detail-modal
        [service]="detailService()"
        ctaLabel="Soumettre un projet client →"
        (closed)="detailService.set(null)"
        (selected)="selectService($event)">
      </app-service-detail-modal>
    </div>
  `
})
export class B2bServicesComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  readonly i18n = inject(TranslationService);
  readonly services = signal<ServiceDto[]>([]);
  readonly detailService = signal<ServiceDto | null>(null);

  ngOnInit(): void {
    this.api.getServices('B2B').subscribe({ next: (list) => this.services.set(list), error: () => {} });
  }

  selectService(s: ServiceDto): void {
    this.detailService.set(null);
    this.router.navigate(['/b2b/requests'], { queryParams: { serviceId: s.id } });
  }

  onEquipmentServiceRequested(serviceCode: string): void {
    const match = this.services().find((s) => s.code === serviceCode);
    if (match) {
      this.detailService.set(match);
    }
  }

  serviceIcon(icon?: string): string {
    return resolveServiceIcon(icon);
  }
}
