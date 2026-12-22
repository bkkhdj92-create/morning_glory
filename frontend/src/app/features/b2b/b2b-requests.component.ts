import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute } from '@angular/router';
import { ApiService } from '../../core/services/api.service';
import { TranslationService } from '../../core/services/translation.service';
import {
  GardenDto,
  RegionSummaryDto,
  ServiceDto,
  ServiceRequestDto
} from '../../core/models/api.models';
import { TranslatePipe } from '../../core/pipes/translate.pipe';

@Component({
  selector: 'app-b2b-requests',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Demandeur : B2B · Persistance PostgreSQL</span>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.B2B_REQUESTS' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">Décrivez le jardin de votre client et vos besoins technologiques. Suivez chaque statut et son historique.</p>
      </div>

      <div class="grid lg:grid-cols-12 gap-6">
        <!-- New Client Project Request Form -->
        <form (ngSubmit)="submit()" #rf="ngForm" class="lg:col-span-5 mg-card p-6 space-y-3.5">
          <h2 class="font-display text-xl font-bold text-[#292044]">Nouvelle demande projet client</h2>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Titre du projet client *</label>
            <input [(ngModel)]="title" name="title" required placeholder="Ex: Villa Riad Palmeraie — Irrigation IoT" class="mg-input">
          </div>

          <div class="grid sm:grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Service technologique</label>
              <select [(ngModel)]="serviceId" name="serviceId" class="mg-input">
                <option [ngValue]="null">Sélectionner...</option>
                @for (s of services(); track s.id) {
                  <option [ngValue]="s.id">{{ i18n.pick(s.nameFr, s.nameAr, s.nameEn) }}</option>
                }
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Type de projet</label>
              <select [(ngModel)]="projectType" name="projectType" class="mg-input">
                <option value="VILLA_RESIDENCE">Villa / Résidence</option>
                <option value="HOTEL_RIAD">Hôtel / Riad</option>
                <option value="ESPACE_PUBLIC">Espace public / Parc</option>
                <option value="TERRASSE_TOIT">Terrasse / Patio</option>
              </select>
            </div>
          </div>

          <div class="grid sm:grid-cols-2 gap-3">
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
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Dimensions estimées</label>
              <input [(ngModel)]="gardenDimensions" name="gardenDimensions" placeholder="Ex: 15m × 20m (300 m²)" class="mg-input">
            </div>
          </div>

          <div class="grid sm:grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Site lié (optionnel)</label>
              <select [(ngModel)]="gardenId" name="gardenId" class="mg-input">
                <option [ngValue]="null">Nouveau site client</option>
                @for (g of gardens(); track g.id) {
                  <option [ngValue]="g.id">{{ g.name }} ({{ g.city }})</option>
                }
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Date souhaitée</label>
              <input [(ngModel)]="preferredDate" name="preferredDate" type="date" class="mg-input">
            </div>
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Besoins technologiques</label>
            <input [(ngModel)]="needs" name="needs" placeholder="Ex: 6 zones goutte-à-goutte, 4 sondes humidité, 12 balises solaires" class="mg-input">
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Description du jardin du client</label>
            <textarea [(ngModel)]="description" name="description" rows="3" placeholder="Contraintes terrain, source d'eau, délais..." class="mg-input"></textarea>
          </div>

          <button type="submit" [disabled]="!rf.valid || submitting()" class="mg-btn-primary w-full text-sm">
            {{ submitting() ? 'Envoi...' : 'Envoyer la demande B2B' }}
          </button>

          @if (toast()) {
            <p class="text-xs text-[#2F6A3C] bg-[#EAF5EC] p-3 rounded-xl font-medium">✓ {{ toast() }}</p>
          }
          @if (errorMsg()) {
            <p class="text-xs text-red-700 bg-red-50 p-3 rounded-xl">{{ errorMsg() }}</p>
          }
        </form>

        <!-- Requests List & Status History -->
        <div class="lg:col-span-7 mg-card p-6 space-y-4">
          <h2 class="font-display text-xl font-bold text-[#292044]">Suivi & historique ({{ requests().length }})</h2>
          @if (requests().length === 0) {
            <p class="text-sm text-[#6E6288]">Aucune demande soumise pour le moment.</p>
          } @else {
            <div class="space-y-4">
              @for (req of requests(); track req.id) {
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/15 space-y-2">
                  <div class="flex flex-wrap items-start justify-between gap-2">
                    <div>
                      <div class="flex flex-wrap items-center gap-2">
                        <span class="font-bold text-sm text-[#292044]">{{ req.title }}</span>
                        <span class="mg-pill bg-[#3B2163] text-white text-[10px]">{{ req.customerType }}</span>
                        <span class="mg-pill bg-white text-[#59358F] text-[10px]">{{ req.status }}</span>
                      </div>
                      <p class="text-xs text-[#6E6288] mt-1">
                        {{ req.serviceNameFr || req.projectType || 'Projet client' }}
                        @if (req.regionNameFr) { · {{ req.regionNameFr }} }
                        @if (req.gardenDimensions) { · {{ req.gardenDimensions }} }
                        @if (req.preferredDate) { · Date : {{ req.preferredDate }} }
                      </p>
                    </div>
                    @if (req.status !== 'CANCELLED' && req.status !== 'COMPLETED') {
                      <button type="button" (click)="cancel(req.id)" class="text-xs text-red-600 font-semibold hover:underline">
                        Annuler
                      </button>
                    }
                  </div>
                  @if (req.needs) {
                    <p class="text-xs text-[#292044]"><strong>Besoins :</strong> {{ req.needs }}</p>
                  }
                  @if (req.description) {
                    <p class="text-xs text-[#5C5076]">{{ req.description }}</p>
                  }
                  @if (req.assignedTeam) {
                    <p class="text-xs text-[#4B8B59] font-semibold">Équipe assignée : {{ req.assignedTeam }}</p>
                  }
                  @if (req.history.length > 0) {
                    <div class="pt-2 border-t border-[#59358F]/10 space-y-1">
                      <p class="text-[10px] font-bold uppercase text-[#6E6288]">Historique des statuts</p>
                      @for (h of req.history; track h.id) {
                        <p class="text-[11px] text-[#5C5076]">
                          <span class="font-bold text-[#59358F]">{{ h.oldStatus ? h.oldStatus + ' → ' : '' }}{{ h.newStatus }}</span>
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
    </div>
  `
})
export class B2bRequestsComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly route = inject(ActivatedRoute);
  readonly i18n = inject(TranslationService);

  readonly services = signal<ServiceDto[]>([]);
  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly requests = signal<ServiceRequestDto[]>([]);
  readonly toast = signal('');
  readonly errorMsg = signal('');
  readonly submitting = signal(false);

  title = '';
  serviceId: number | null = null;
  projectType = 'VILLA_RESIDENCE';
  regionId: number | null = null;
  gardenId: number | null = null;
  gardenDimensions = '';
  needs = '';
  description = '';
  preferredDate = new Date(Date.now() + 7 * 86400000).toISOString().slice(0, 10);

  ngOnInit(): void {
    const qSrv = this.route.snapshot.queryParamMap.get('serviceId');
    if (qSrv) {
      this.serviceId = Number(qSrv);
    }
    const qPlant = this.route.snapshot.queryParamMap.get('plant');
    if (qPlant) {
      this.title = `Projet client intégrant : ${qPlant}`;
      this.description = `Intégration paysagère et technologique autour de l’espèce ${qPlant}.`;
    }
    this.api.getServices('B2B').subscribe({ next: (list) => this.services.set(list), error: () => {} });
    this.api.getRegions().subscribe({ next: (list) => this.regions.set(list), error: () => {} });
    this.api.getGardens().subscribe({ next: (gs) => this.gardens.set(gs), error: () => {} });
    this.loadRequests();
  }

  loadRequests(): void {
    this.api.getMyServiceRequests().subscribe({ next: (list) => this.requests.set(list), error: () => {} });
  }

  submit(): void {
    this.toast.set('');
    this.errorMsg.set('');
    this.submitting.set(true);
    this.api.createServiceRequest({
      serviceId: this.serviceId,
      gardenId: this.gardenId,
      projectType: this.projectType,
      regionId: this.regionId,
      title: this.title.trim(),
      description: this.description.trim() || undefined,
      gardenDimensions: this.gardenDimensions.trim() || undefined,
      needs: this.needs.trim() || undefined,
      preferredDate: this.preferredDate || null
    }).subscribe({
      next: () => {
        this.submitting.set(false);
        this.toast.set('Demande B2B enregistrée dans PostgreSQL.');
        this.title = '';
        this.gardenDimensions = '';
        this.needs = '';
        this.description = '';
        this.loadRequests();
      },
      error: (err) => {
        this.submitting.set(false);
        this.errorMsg.set(err?.error?.message || 'Erreur lors de la création de la demande.');
      }
    });
  }

  cancel(id: number): void {
    this.api.cancelServiceRequest(id).subscribe({
      next: () => this.loadRequests(),
      error: (err) => this.errorMsg.set(err?.error?.message || 'Impossible d’annuler.')
    });
  }
}
