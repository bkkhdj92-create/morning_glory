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
    <div class="space-y-6">
      <h2 class="font-display text-2xl text-[#3B3689]">{{ 'CLIENT.GARDENERS_TITLE' | translate }}</h2>

      <div class="grid lg:grid-cols-3 gap-6">
        <!-- Booking Form -->
        <form (ngSubmit)="submit()" class="mg-card p-6 space-y-4">
          <h3 class="font-display text-lg text-[#3B3689]">Nouvelle demande d'intervention</h3>

          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Jardin concerné</label>
            <select [(ngModel)]="gardenId" name="gardenId" required class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm">
              @for (g of gardens(); track g.id) {
                <option [ngValue]="g.id">{{ g.name }} ({{ g.city }})</option>
              }
            </select>
          </div>

          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Type de service</label>
            <select [(ngModel)]="serviceType" name="serviceType" required class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm">
              <option value="INSTALLATION_IOT">Installation capteurs IoT & électrovannes</option>
              <option value="ENTRETIEN">Taille, désherbage & entretien</option>
              <option value="DIAGNOSTIC_TERRAIN">Diagnostic sanitaire & sol terrain</option>
              <option value="PLANTATION">Fourniture & plantation catalogue</option>
            </select>
          </div>

          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Date souhaitée</label>
            <input [(ngModel)]="preferredDate" name="preferredDate" type="date" required
                   class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm">
          </div>

          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Notes / Précisions</label>
            <textarea [(ngModel)]="notes" name="notes" rows="3"
                      placeholder="Ex: Vérification du goutte-à-goutte et taille des rosiers..."
                      class="w-full px-3.5 py-2.5 rounded-xl border border-slate-200 text-sm"></textarea>
          </div>

          <button type="submit" class="mg-btn-primary w-full">Envoyer la demande</button>

          @if (submittedMsg()) {
            <p class="text-xs font-data text-[#9AA781] font-semibold">✓ {{ submittedMsg() }}</p>
          }
        </form>

        <!-- Requests Tracker -->
        <div class="lg:col-span-2 mg-card p-6 space-y-4">
          <h3 class="font-display text-lg text-[#3B3689]">Suivi de mes interventions</h3>
          @if (requests().length === 0) {
            <p class="text-sm text-slate-500">Aucune demande pour le moment.</p>
          } @else {
            <div class="space-y-3">
              @for (req of requests(); track req.id) {
                <div class="p-4 rounded-2xl bg-[#F3F0F8]/70 border border-[#3B3689]/10 flex flex-wrap justify-between items-center gap-3">
                  <div>
                    <div class="flex items-center gap-2">
                      <span class="font-sans font-semibold text-[#3B3689]">{{ req.serviceType }}</span>
                      <span class="font-data text-xs px-2.5 py-0.5 rounded-full bg-white text-[#3B3689] font-semibold">
                        {{ req.status }}
                      </span>
                    </div>
                    <p class="font-data text-xs text-slate-600 mt-1">
                      {{ req.gardenName }} · Date souhaitée : {{ req.preferredDate }}
                    </p>
                    @if (req.notes) {
                      <p class="text-xs text-slate-600 mt-1">{{ req.notes }}</p>
                    }
                  </div>
                  <div class="text-end font-data text-xs">
                    @if (req.assignedGardenerName) {
                      <p class="text-[#9AA781] font-semibold">🧑‍🌾 {{ req.assignedGardenerName }}</p>
                    } @else {
                      <p class="text-slate-400">En attente d'assignation</p>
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
      this.submittedMsg.set('Demande enregistrée ! Notre équipe à Tétouan va assigner un jardinier.');
      this.notes = '';
      this.loadRequests();
    });
  }
}
