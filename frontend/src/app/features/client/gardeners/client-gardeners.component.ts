import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { TranslationService } from '../../../core/services/translation.service';
import {
  GardenDto,
  RegionSummaryDto,
  ServiceDto,
  ServiceRequestDto
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';
import { ServiceDetailModalComponent } from '../../../shared/components/service-detail-modal/service-detail-modal.component';
import { EquipmentSectionComponent } from '../../../shared/components/equipment-section/equipment-section.component';
import { resolveServiceIcon } from '../../../shared/services/service-catalog.helper';

@Component({
  selector: 'app-client-gardeners',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe, ServiceDetailModalComponent, EquipmentSectionComponent],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <span class="mg-pill bg-[#EAF5EC] text-[#4B8B59] mb-2">Couverture nationale · 12 régions</span>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'CLIENT.GARDENERS_TITLE' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">Consultez le détail de chaque service Morning Glory et suivez vos demandes enregistrées en PostgreSQL.</p>
      </div>

      <!-- Real Services from DB with View Details + Select buttons -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-4">
        @for (s of services(); track s.id) {
          <article (click)="detailService.set(s)"
                   class="mg-card-hover p-5 text-start flex flex-col gap-2.5 cursor-pointer"
                   [class.ring-2]="serviceId === s.id"
                   [class.ring-[#59358F]]="serviceId === s.id">
            <span class="text-2xl">{{ serviceIcon(s.icon) }}</span>
            <h3 class="font-display text-base font-bold text-[#292044]">{{ i18n.pick(s.nameFr, s.nameAr, s.nameEn) }}</h3>
            <p class="text-xs text-[#6E6288] flex-1 line-clamp-3">{{ i18n.pick(s.descriptionFr, s.descriptionAr, s.descriptionEn) }}</p>
            <div class="flex items-center gap-2 pt-2 border-t border-[#59358F]/10">
              <button type="button" (click)="detailService.set(s); $event.stopPropagation()"
                      class="flex-1 text-[11px] font-semibold text-[#59358F] bg-[#F3EDFC] hover:bg-[#E9DDF7] py-1.5 px-2.5 rounded-full">
                Voir
              </button>
              <button type="button" (click)="chooseService(s); $event.stopPropagation()"
                      class="flex-1 text-[11px] font-semibold py-1.5 px-2.5 rounded-full"
                      [class]="serviceId === s.id ? 'bg-[#4B8B59] text-white' : 'bg-[#59358F] text-white hover:bg-[#4A2B79]'">
                {{ serviceId === s.id ? '✓ Sélectionné' : 'Sélectionner' }}
              </button>
            </div>
          </article>
        }
      </div>

      <div id="request-form" class="grid lg:grid-cols-12 gap-6">
        <!-- Request Form -->
        <form (ngSubmit)="submit()" #rf="ngForm" class="lg:col-span-5 mg-card p-6 space-y-3.5">
          <h3 class="font-display text-xl font-bold text-[#292044]">Nouvelle demande B2C</h3>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Titre de la demande *</label>
            <input [(ngModel)]="title" name="title" required placeholder="Ex: Installation goutte-à-goutte terrasse" class="mg-input">
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Service souhaité</label>
            <select [(ngModel)]="serviceId" name="serviceId" class="mg-input">
              <option [ngValue]="null">Choisir un service...</option>
              @for (s of services(); track s.id) {
                <option [ngValue]="s.id">{{ i18n.pick(s.nameFr, s.nameAr, s.nameEn) }}</option>
              }
            </select>
          </div>

          <div class="grid grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Région</label>
              <select [(ngModel)]="regionId" name="regionId" class="mg-input">
                <option [ngValue]="null">Toutes régions</option>
                @for (r of regions(); track r.id) {
                  <option [ngValue]="r.id">{{ i18n.pick(r.nameFr, r.nameAr, r.nameEn) }}</option>
                }
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Jardin lié</label>
              <select [(ngModel)]="gardenId" name="gardenId" class="mg-input">
                <option [ngValue]="null">Aucun jardin lié</option>
                @for (g of gardens(); track g.id) {
                  <option [ngValue]="g.id">{{ g.name }}</option>
                }
              </select>
            </div>
          </div>

          <div class="grid grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Dimensions estimées</label>
              <input [(ngModel)]="gardenDimensions" name="gardenDimensions" placeholder="Ex: 80 m²" class="mg-input">
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Date souhaitée</label>
              <input [(ngModel)]="preferredDate" name="preferredDate" type="date" class="mg-input">
            </div>
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Description & besoins</label>
            <textarea [(ngModel)]="description" name="description" rows="3"
                      placeholder="Décrivez votre jardin et vos attentes..." class="mg-input"></textarea>
          </div>

          <button type="submit" [disabled]="!rf.valid || submitting()" class="mg-btn-primary w-full text-sm">
            {{ submitting() ? 'Envoi...' : 'Envoyer la demande' }}
          </button>

          @if (submittedMsg()) {
            <p class="text-xs text-[#2F6A3C] bg-[#EAF5EC] p-3 rounded-xl font-medium">✓ {{ submittedMsg() }}</p>
          }
          @if (errorMsg()) {
            <p class="text-xs text-red-700 bg-red-50 p-3 rounded-xl">{{ errorMsg() }}</p>
          }
        </form>

        <!-- Tracker with history -->
        <div class="lg:col-span-7 mg-card p-6 space-y-4">
          <h3 class="font-display text-xl font-bold text-[#292044]">Mes demandes ({{ requests().length }})</h3>
          @if (requests().length === 0) {
            <p class="text-sm text-[#6E6288]">Aucune demande enregistrée pour le moment.</p>
          } @else {
            <div class="space-y-3">
              @for (req of requests(); track req.id) {
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/10 space-y-2">
                  <div class="flex flex-wrap justify-between items-start gap-2">
                    <div>
                      <div class="flex flex-wrap items-center gap-2">
                        <span class="font-semibold text-sm text-[#292044]">{{ req.title }}</span>
                        <span class="mg-pill bg-white text-[#59358F] text-[10px]">{{ req.status }}</span>
                      </div>
                      <p class="text-xs text-[#6E6288] mt-0.5">
                        {{ req.serviceNameFr || 'Service' }}
                        @if (req.regionNameFr) { · {{ req.regionNameFr }} }
                        @if (req.preferredDate) { · Date : {{ req.preferredDate }} }
                      </p>
                    </div>
                    @if (req.status !== 'CANCELLED' && req.status !== 'COMPLETED') {
                      <button type="button" (click)="cancel(req.id)" class="text-xs text-red-600 font-semibold hover:underline">
                        Annuler
                      </button>
                    }
                  </div>

                  @if (req.description) {
                    <p class="text-xs text-[#292044]">{{ req.description }}</p>
                  }
                  @if (req.assignedTeam) {
                    <p class="text-xs text-[#4B8B59] font-semibold">Équipe : {{ req.assignedTeam }}</p>
                  }
                  @if (req.history.length > 0) {
                    <div class="pt-2 border-t border-[#59358F]/10 space-y-1">
                      <p class="text-[10px] font-bold uppercase text-[#6E6288]">Historique</p>
                      @for (h of req.history; track h.id) {
                        <p class="text-[11px] text-[#5C5076]">
                          <span class="font-semibold">{{ h.newStatus }}</span>
                          @if (h.comment) { — {{ h.comment }} }
                          <span class="text-[#6E6288]"> ({{ h.changedAt | date:'short' }})</span>
                        </p>
                      }
                    </div>
                  }
                </div>
              }
            </div>
          }
        </div>
      </div>

      <div class="pt-4">
        <app-equipment-section
          audience="B2C"
          (serviceRequested)="onEquipmentServiceRequested($event)">
        </app-equipment-section>
      </div>

      <app-service-detail-modal
        [service]="detailService()"
        ctaLabel="Sélectionner ce service"
        (closed)="detailService.set(null)"
        (selected)="chooseService($event)">
      </app-service-detail-modal>
    </div>
  `
})
export class ClientGardenersComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly route = inject(ActivatedRoute);
  readonly i18n = inject(TranslationService);

  readonly services = signal<ServiceDto[]>([]);
  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly requests = signal<ServiceRequestDto[]>([]);
  readonly detailService = signal<ServiceDto | null>(null);
  readonly submittedMsg = signal('');
  readonly errorMsg = signal('');
  readonly submitting = signal(false);

  title = '';
  serviceId: number | null = null;
  regionId: number | null = null;
  gardenId: number | null = null;
  gardenDimensions = '';
  preferredDate = new Date(Date.now() + 3 * 86400000).toISOString().slice(0, 10);
  description = '';

  ngOnInit(): void {
    const plant = this.route.snapshot.queryParamMap.get('plant');
    if (plant) {
      this.title = `Plantation & conseil : ${plant}`;
      this.description = `Je souhaite intégrer ${plant} dans mon jardin.`;
    }
    const qSrv = Number(this.route.snapshot.queryParamMap.get('serviceId'));
    if (qSrv > 0) {
      this.serviceId = qSrv;
    }
    this.api.getServices('B2C').subscribe({ next: (list) => this.services.set(list), error: () => {} });
    this.api.getRegions().subscribe({ next: (list) => this.regions.set(list), error: () => {} });
    this.api.getGardens().subscribe({
      next: (gs) => {
        this.gardens.set(gs);
        if (gs.length > 0) this.gardenId = gs[0].id;
      },
      error: () => {}
    });
    this.loadRequests();
  }

  chooseService(s: ServiceDto): void {
    this.detailService.set(null);
    this.serviceId = s.id;
    if (!this.title.trim()) {
      this.title = this.i18n.pick(s.nameFr, s.nameAr, s.nameEn);
    }
    this.submittedMsg.set('');
    document.getElementById('request-form')?.scrollIntoView({ behavior: 'smooth', block: 'start' });
  }

  onEquipmentServiceRequested(serviceCode: string): void {
    const match = this.services().find((s) => s.code === serviceCode);
    if (match) {
      this.detailService.set(match);
    }
  }

  loadRequests(): void {
    this.api.getMyServiceRequests().subscribe({ next: (list) => this.requests.set(list), error: () => {} });
  }

  submit(): void {
    this.submittedMsg.set('');
    this.errorMsg.set('');
    this.submitting.set(true);
    this.api.createServiceRequest({
      serviceId: this.serviceId,
      gardenId: this.gardenId,
      regionId: this.regionId,
      title: this.title.trim(),
      description: this.description.trim() || undefined,
      gardenDimensions: this.gardenDimensions.trim() || undefined,
      preferredDate: this.preferredDate || null
    }).subscribe({
      next: () => {
        this.submitting.set(false);
        this.submittedMsg.set('Demande enregistrée dans PostgreSQL !');
        this.title = '';
        this.description = '';
        this.gardenDimensions = '';
        this.loadRequests();
      },
      error: (err) => {
        this.submitting.set(false);
        this.errorMsg.set(err?.error?.message || 'Erreur lors de l’envoi de la demande.');
      }
    });
  }

  cancel(id: number): void {
    this.api.cancelServiceRequest(id).subscribe({
      next: () => this.loadRequests(),
      error: (err) => this.errorMsg.set(err?.error?.message || 'Impossible d’annuler cette demande.')
    });
  }

  serviceIcon(icon?: string): string {
    return resolveServiceIcon(icon);
  }
}
