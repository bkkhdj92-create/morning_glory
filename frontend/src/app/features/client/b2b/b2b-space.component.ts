import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { GardenDto, GardenerRequestDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-b2b-space',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Entreprises · Hôtels · Riads · Paysagistes</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.B2B' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">
            Créez votre profil professionnel, présentez vos projets et soumettez vos demandes d'intégration technologique.
          </p>
        </div>
      </div>

      <div class="p-4 rounded-2xl bg-[#F3EDFC] border border-[#59358F]/15 text-xs text-[#292044]">
        ℹ️ <strong>Note technique :</strong> Le profil entreprise ci-dessous est mémorisé localement (navigateur) pour ne pas modifier les 12 migrations Flyway existantes ; les demandes d'intégration technologique sont réellement enregistrées en PostgreSQL via <code>/api/client/gardener-requests</code> et visibles dans la Console Admin.
      </div>

      @if (toast()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium">
          ✓ {{ toast() }}
        </div>
      }

      <div class="grid lg:grid-cols-12 gap-6">
        <!-- Company Profile -->
        <form (ngSubmit)="saveProfile()" class="lg:col-span-5 mg-card p-6 space-y-4">
          <h2 class="font-display text-xl font-bold text-[#292044]">Profil Professionnel</h2>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Nom de l'entreprise</label>
            <input [(ngModel)]="profile.company" name="company" placeholder="Ex: Atelier Paysage Rif" class="mg-input">
          </div>
          <div class="grid grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Secteur</label>
              <select [(ngModel)]="profile.sector" name="sector" class="mg-input">
                <option value="Hôtellerie / Riad">Hôtellerie / Riad</option>
                <option value="Paysagisme">Paysagisme</option>
                <option value="Promotion immobilière">Promotion immobilière</option>
                <option value="Collectivité / Campus">Collectivité / Campus</option>
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Ville</label>
              <input [(ngModel)]="profile.city" name="city" placeholder="Tétouan" class="mg-input">
            </div>
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Présentation & projets réalisés</label>
            <textarea [(ngModel)]="profile.description" name="description" rows="4"
                      placeholder="Décrivez vos réalisations et vos besoins en intégration technologique..."
                      class="mg-input"></textarea>
          </div>
          <button type="submit" class="mg-btn-secondary w-full text-sm">Enregistrer le profil B2B</button>
        </form>

        <!-- Submit Tech Integration Request -->
        <form (ngSubmit)="submitProjectRequest()" class="lg:col-span-7 mg-card p-6 space-y-4">
          <h2 class="font-display text-xl font-bold text-[#292044]">Soumettre une demande d'intégration technologique</h2>

          <div class="grid sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Site / Jardin associé *</label>
              <select [(ngModel)]="gardenId" name="gardenId" required class="mg-input">
                @for (g of gardens(); track g.id) {
                  <option [ngValue]="g.id">{{ g.name }} ({{ g.city }})</option>
                }
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Date de lancement souhaitée *</label>
              <input [(ngModel)]="preferredDate" name="preferredDate" type="date" required class="mg-input">
            </div>
          </div>

          <div class="grid sm:grid-cols-2 gap-4">
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Type de projet</label>
              <select [(ngModel)]="serviceType" name="serviceType" class="mg-input">
                <option value="INSTALLATION_IOT">Intégration capteurs IoT & télémétrie</option>
                <option value="DIAGNOSTIC_TERRAIN">Audit hydrique & modernisation</option>
                <option value="PLANTATION">Création & végétalisation B2B</option>
                <option value="ENTRETIEN">Contrat de maintenance</option>
              </select>
            </div>
            <div>
              <label class="block text-xs font-semibold text-[#6E6288] mb-1">Nom du projet</label>
              <input [(ngModel)]="projectTitle" name="projectTitle" placeholder="Ex: Riad Dar Nour — 800 m²" class="mg-input">
            </div>
          </div>

          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Détails techniques (irrigation, éclairage solaire, capteurs)</label>
            <textarea [(ngModel)]="projectNotes" name="projectNotes" rows="3"
                      placeholder="Nombre de zones, besoins en éclairage solaire, capteurs d'humidité, budget estimé..."
                      class="mg-input"></textarea>
          </div>

          <button type="submit" [disabled]="!gardenId" class="mg-btn-primary w-full text-sm">
            Envoyer la demande B2B
          </button>
        </form>
      </div>

      <!-- History & Status Tracker -->
      <div class="mg-card p-6 space-y-4">
        <h2 class="font-display text-xl font-bold text-[#292044]">Historique & suivi de mes demandes ({{ requests().length }})</h2>
        @if (requests().length === 0) {
          <p class="text-sm text-[#6E6288]">Aucune demande soumise pour le moment.</p>
        } @else {
          <div class="space-y-3">
            @for (req of requests(); track req.id) {
              <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/10 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                <div>
                  <div class="flex flex-wrap items-center gap-2">
                    <span class="font-semibold text-sm text-[#292044]">{{ req.serviceType }}</span>
                    <span class="mg-pill bg-white text-[#59358F]">{{ req.status }}</span>
                  </div>
                  <p class="text-xs text-[#6E6288] mt-1">{{ req.gardenName }} · Date souhaitée : {{ req.preferredDate }}</p>
                  @if (req.notes) {
                    <p class="text-xs text-[#292044] mt-1">{{ req.notes }}</p>
                  }
                </div>
                <div class="text-xs font-semibold text-[#4B8B59] shrink-0">
                  {{ req.assignedGardenerName ? 'Référent : ' + req.assignedGardenerName : 'En cours d’étude' }}
                </div>
              </div>
            }
          </div>
        }
      </div>
    </div>
  `
})
export class B2bSpaceComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly PROFILE_KEY = 'mg_b2b_profile';

  readonly gardens = signal<GardenDto[]>([]);
  readonly requests = signal<GardenerRequestDto[]>([]);
  readonly toast = signal('');

  profile = {
    company: '',
    sector: 'Hôtellerie / Riad',
    city: 'Tétouan',
    description: ''
  };

  gardenId?: number;
  serviceType = 'INSTALLATION_IOT';
  preferredDate = new Date(Date.now() + 7 * 86400000).toISOString().slice(0, 10);
  projectTitle = '';
  projectNotes = '';

  ngOnInit(): void {
    try {
      const saved = localStorage.getItem(this.PROFILE_KEY);
      if (saved) this.profile = { ...this.profile, ...JSON.parse(saved) };
    } catch {}
    this.api.getGardens().subscribe((gs) => {
      this.gardens.set(gs);
      if (gs.length > 0) this.gardenId = gs[0].id;
    });
    this.loadRequests();
  }

  saveProfile(): void {
    localStorage.setItem(this.PROFILE_KEY, JSON.stringify(this.profile));
    this.toast.set('Profil professionnel enregistré.');
  }

  loadRequests(): void {
    this.api.getClientGardenerRequests().subscribe((list) => this.requests.set(list));
  }

  submitProjectRequest(): void {
    if (!this.gardenId) return;
    const prefix = `[B2B${this.profile.company ? ' · ' + this.profile.company : ''}${this.projectTitle ? ' · ' + this.projectTitle : ''}] `;
    this.api.createGardenerRequest({
      gardenId: this.gardenId,
      serviceType: this.serviceType,
      preferredDate: this.preferredDate,
      notes: prefix + (this.projectNotes || 'Demande d’intégration technologique Morning Glory.')
    }).subscribe(() => {
      this.toast.set('Demande B2B enregistrée dans PostgreSQL !');
      this.projectTitle = '';
      this.projectNotes = '';
      this.loadRequests();
    });
  }
}
