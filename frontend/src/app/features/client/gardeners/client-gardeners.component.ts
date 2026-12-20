import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { GardenDto, GardenerRequestDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-gardeners',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'CLIENT.GARDENERS_TITLE' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">Découvrez nos 6 prestations et suivez l'avancement de vos demandes en temps réel.</p>
      </div>

      <!-- 6 Services Showcase -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-4">
        @for (s of services; track s.label) {
          <button type="button" (click)="chooseService(s)"
                  class="mg-card-hover p-5 text-start flex flex-col gap-2"
                  [class.ring-2]="selectedServiceLabel === s.label"
                  [class.ring-[#59358F]]="selectedServiceLabel === s.label">
            <span class="text-2xl">{{ s.icon }}</span>
            <h3 class="font-display text-base font-bold text-[#292044]">{{ s.label }}</h3>
            <p class="text-xs text-[#6E6288] flex-1">{{ s.desc }}</p>
            <span class="text-xs font-semibold text-[#59358F]">Sélectionner →</span>
          </button>
        }
      </div>

      <div class="grid lg:grid-cols-3 gap-6">
        <!-- Request Form -->
        <form (ngSubmit)="submit()" #rf="ngForm" class="mg-card p-6 space-y-4">
          <h3 class="font-display text-xl font-bold text-[#292044]">Envoyer une demande</h3>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Jardin concerné *</label>
            <select [(ngModel)]="gardenId" name="gardenId" required class="mg-input">
              @for (g of gardens(); track g.id) {
                <option [ngValue]="g.id">{{ g.name }} ({{ g.city }})</option>
              }
            </select>
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Catégorie backend *</label>
            <select [(ngModel)]="serviceType" name="serviceType" required class="mg-input">
              <option value="INSTALLATION_IOT">Installation capteurs / irrigation / solaire</option>
              <option value="ENTRETIEN">Modernisation & entretien</option>
              <option value="DIAGNOSTIC_TERRAIN">Diagnostic terrain & sol</option>
              <option value="PLANTATION">Création & plantation</option>
            </select>
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Date souhaitée *</label>
            <input [(ngModel)]="preferredDate" name="preferredDate" type="date" required class="mg-input">
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Précisions</label>
            <textarea [(ngModel)]="notes" name="notes" rows="3"
                      placeholder="Décrivez votre besoin..." class="mg-input"></textarea>
          </div>

          <button type="submit" [disabled]="!rf.valid || !gardenId" class="mg-btn-primary w-full text-sm">
            Envoyer la demande
          </button>

          @if (submittedMsg()) {
            <p class="text-xs text-[#2F6A3C] bg-[#EAF5EC] p-3 rounded-xl font-medium">✓ {{ submittedMsg() }}</p>
          }
        </form>

        <!-- Tracker -->
        <div class="lg:col-span-2 mg-card p-6 space-y-4">
          <h3 class="font-display text-xl font-bold text-[#292044]">Suivi de mes demandes ({{ requests().length }})</h3>
          @if (requests().length === 0) {
            <p class="text-sm text-[#6E6288]">Aucune demande enregistrée.</p>
          } @else {
            <div class="space-y-3">
              @for (req of requests(); track req.id) {
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/10 flex flex-wrap justify-between items-center gap-3">
                  <div>
                    <div class="flex items-center gap-2">
                      <span class="font-semibold text-[#292044]">{{ req.serviceType }}</span>
                      <span class="mg-pill bg-white text-[#59358F]">{{ req.status }}</span>
                    </div>
                    <p class="text-xs text-[#6E6288] mt-1">{{ req.gardenName }} · Date souhaitée : {{ req.preferredDate }}</p>
                    @if (req.notes) {
                      <p class="text-xs text-[#292044] mt-1">{{ req.notes }}</p>
                    }
                  </div>
                  <div class="text-end text-xs">
                    @if (req.assignedGardenerName) {
                      <p class="text-[#4B8B59] font-semibold">🧑‍🌾 {{ req.assignedGardenerName }}</p>
                    } @else {
                      <p class="text-[#6E6288]">En attente d'assignation</p>
                    }
                  </div>
                </div>
              }
            </div>
          }
        </div>
      </div>
    </div>
  `
})
export class ClientGardenersComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly route = inject(ActivatedRoute);

  readonly gardens = signal<GardenDto[]>([]);
  readonly requests = signal<GardenerRequestDto[]>([]);
  readonly submittedMsg = signal('');

  readonly services = [
    { icon: '🏡', label: 'Création de jardins connectés', apiType: 'PLANTATION', desc: 'Conception paysagère complète et plantation intelligente.' },
    { icon: '✨', label: 'Modernisation de jardins existants', apiType: 'ENTRETIEN', desc: 'Mise à niveau esthétique et écologique de votre espace vert.' },
    { icon: '💧', label: 'Irrigation intelligente', apiType: 'INSTALLATION_IOT', desc: 'Goutte-à-goutte piloté selon les besoins réels du sol.' },
    { icon: '📡', label: 'Installation de capteurs', apiType: 'INSTALLATION_IOT', desc: 'Pose de sondes d’humidité, température et débitmètres.' },
    { icon: '☀️', label: 'Éclairage solaire', apiType: 'INSTALLATION_IOT', desc: 'Balises solaires LED autonomes et élégantes.' },
    { icon: '🤝', label: 'Intégration technologique', apiType: 'DIAGNOSTIC_TERRAIN', desc: 'Audit et déploiement connecté pour villas & entreprises.' }
  ];

  selectedServiceLabel = '';
  gardenId?: number;
  serviceType = 'ENTRETIEN';
  preferredDate = new Date(Date.now() + 2 * 86400000).toISOString().slice(0, 10);
  notes = '';

  ngOnInit(): void {
    const plant = this.route.snapshot.queryParamMap.get('plant');
    if (plant) {
      this.serviceType = 'PLANTATION';
      this.notes = `Commande et plantation souhaitée : ${plant}`;
    }

    this.api.getGardens().subscribe((gs) => {
      this.gardens.set(gs);
      if (gs.length > 0) this.gardenId = gs[0].id;
    });
    this.loadRequests();
  }

  chooseService(s: { label: string; apiType: string }): void {
    this.selectedServiceLabel = s.label;
    this.serviceType = s.apiType;
    this.notes = `[Service : ${s.label}] `;
  }

  loadRequests(): void {
    this.api.getClientGardenerRequests().subscribe((list) => this.requests.set(list));
  }

  submit(): void {
    if (!this.gardenId) return;
    this.api.createGardenerRequest({
      gardenId: this.gardenId,
      serviceType: this.serviceType,
      preferredDate: this.preferredDate,
      notes: this.notes
    }).subscribe(() => {
      this.submittedMsg.set('Demande enregistrée ! Notre équipe vous répondra rapidement.');
      this.notes = '';
      this.loadRequests();
    });
  }
}
