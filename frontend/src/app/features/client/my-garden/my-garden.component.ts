import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AuthService } from '../../../core/services/auth.service';
import { DashboardResponse, GardenDto, PlantDto, ZoneTelemetryDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-my-garden',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.MY_GARDEN' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">Créez, modifiez et organisez vos jardins, zones et plantations (sauvegardé en PostgreSQL).</p>
        </div>
        <button (click)="startCreateGarden()" class="mg-btn-primary text-sm">+ Nouveau jardin</button>
      </div>

      @if (toast()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium flex justify-between items-center">
          <span>✓ {{ toast() }}</span>
          <button (click)="toast.set('')" class="text-xs font-bold px-2">✕</button>
        </div>
      }
      @if (errorMsg()) {
        <div class="p-3.5 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm flex justify-between items-center">
          <span>{{ errorMsg() }}</span>
          <button (click)="errorMsg.set('')" class="text-xs font-bold px-2">✕</button>
        </div>
      }

      <!-- Garden Create / Edit Form -->
      @if (showGardenForm()) {
        <form (ngSubmit)="saveGarden()" #gf="ngForm" class="mg-card p-6 grid sm:grid-cols-4 gap-4 items-end">
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Nom du jardin *</label>
            <input [(ngModel)]="gardenForm.name" name="gName" required placeholder="Ex: Villa Jasmin" class="mg-input">
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Ville *</label>
            <input [(ngModel)]="gardenForm.city" name="gCity" required placeholder="Tétouan" class="mg-input">
          </div>
          <div>
            <label class="block text-xs font-semibold text-[#6E6288] mb-1">Surface (m²) *</label>
            <input [(ngModel)]="gardenForm.surfaceM2" name="gSurface" type="number" min="1" required class="mg-input">
          </div>
          <div class="flex gap-2">
            <button type="submit" [disabled]="!gf.valid" class="mg-btn-primary text-sm flex-1">
              {{ editingGardenId() ? 'Mettre à jour' : 'Créer' }}
            </button>
            <button type="button" (click)="showGardenForm.set(false)" class="mg-btn-outline text-sm px-4">✕</button>
          </div>
        </form>
      }

      <!-- Gardens Cards Strip -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-4">
        @for (g of gardens(); track g.id) {
          <div (click)="selectGarden(g.id)"
               class="mg-card p-5 cursor-pointer transition-all"
               [class]="selectedGardenId() === g.id ? 'ring-2 ring-[#59358F] bg-white' : 'hover:border-[#59358F]/30'">
            <div class="flex items-start justify-between gap-2">
              <div>
                <h3 class="font-display text-lg font-bold text-[#292044]">{{ g.name }}</h3>
                <p class="text-xs text-[#6E6288]">📍 {{ g.city }} · {{ g.surfaceM2 }} m²</p>
              </div>
              <span class="mg-pill bg-[#EAF5EC] text-[#4B8B59]">{{ g.zoneCount }} zone(s)</span>
            </div>
            <div class="flex items-center gap-2 mt-4 pt-3 border-t border-[#59358F]/10">
              <button (click)="editGarden(g); $event.stopPropagation()" class="text-xs font-semibold text-[#59358F] hover:underline">
                Modifier
              </button>
              <span class="text-[#59358F]/20">|</span>
              <button (click)="removeGarden(g.id); $event.stopPropagation()" class="text-xs font-semibold text-red-600 hover:underline">
                Supprimer
              </button>
              <a [routerLink]="auth.isPro() ? '/b2b/design-3d' : '/b2c/design-3d'" (click)="$event.stopPropagation()" class="ms-auto text-xs font-semibold text-[#4B8B59] hover:underline">
                Design 3D →
              </a>
            </div>
          </div>
        }
      </div>

      <!-- Selected Garden Details: Zones & Plants -->
      @if (dashboard(); as d) {
        <div class="grid lg:grid-cols-2 gap-6">
          <!-- Zones Section -->
          <div class="mg-card p-6 space-y-4">
            <div class="flex items-center justify-between gap-2">
              <h2 class="font-display text-xl font-bold text-[#292044]">Zones de {{ d.garden.name }}</h2>
              <button (click)="showZoneForm.set(!showZoneForm())" class="mg-btn-secondary text-xs py-2 min-h-[38px]">
                + Ajouter une zone
              </button>
            </div>

            @if (showZoneForm()) {
              <form (ngSubmit)="createZone()" #zf="ngForm" class="p-4 rounded-2xl bg-[#F3EDFC] grid sm:grid-cols-2 gap-3">
                <input [(ngModel)]="zoneForm.name" name="zName" required placeholder="Nom de la zone" class="mg-input bg-white">
                <input [(ngModel)]="zoneForm.soilType" name="zSoil" required placeholder="Type de sol" class="mg-input bg-white">
                <div class="flex items-center gap-2">
                  <label class="text-xs font-semibold text-[#6E6288] shrink-0">Seuil %</label>
                  <input [(ngModel)]="zoneForm.moistureThreshold" name="zThresh" type="number" min="5" max="90" class="mg-input bg-white">
                </div>
                <button type="submit" [disabled]="!zf.valid" class="mg-btn-primary text-xs">Enregistrer la zone</button>
              </form>
            }

            <div class="space-y-3">
              @for (z of d.zones; track z.id) {
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/55 border border-[#59358F]/10 space-y-2.5">
                  <div class="flex items-start justify-between gap-2">
                    <div>
                      <p class="font-semibold text-[#292044]">{{ z.name }}</p>
                      <p class="text-xs text-[#6E6288]">Sol : {{ z.soilType }} · Humidité : <strong class="text-[#59358F]">{{ z.latestSoilMoisturePct }}%</strong></p>
                    </div>
                    <button (click)="removeZone(z.id)" class="text-xs text-red-600 hover:underline shrink-0">Suppr.</button>
                  </div>
                  <div class="flex flex-wrap items-center justify-between gap-2 pt-1">
                    <label class="inline-flex items-center gap-2 text-xs font-medium text-[#292044] cursor-pointer">
                      <input type="checkbox" [checked]="z.autoIrrigationEnabled" (change)="toggleAuto(z)" class="w-4 h-4 accent-[#59358F]">
                      Arrosage automatique (seuil {{ z.moistureThreshold }}%)
                    </label>
                    <div class="flex items-center gap-1.5">
                      <input type="number" [ngModel]="zoneThresholdDraft[z.id] || z.moistureThreshold"
                             (ngModelChange)="zoneThresholdDraft[z.id] = $event" min="5" max="90"
                             class="w-16 px-2 py-1 text-xs rounded-lg border border-[#59358F]/20 bg-white">
                      <button (click)="saveThreshold(z)" class="text-xs font-semibold text-[#59358F] bg-white px-2.5 py-1 rounded-lg border border-[#59358F]/20">
                        OK
                      </button>
                    </div>
                  </div>
                </div>
              }
            </div>
          </div>

          <!-- Plants in Garden -->
          <div class="mg-card p-6 space-y-4">
            <div class="flex items-center justify-between gap-2">
              <h2 class="font-display text-xl font-bold text-[#292044]">Plantes installées ({{ d.gardenPlants.length }})</h2>
              <button (click)="showAddPlant.set(!showAddPlant())" class="mg-btn-secondary text-xs py-2 min-h-[38px]">
                + Ajouter plante
              </button>
            </div>

            @if (showAddPlant()) {
              <form (ngSubmit)="addPlant()" class="p-4 rounded-2xl bg-[#F3EDFC] space-y-3">
                <select [(ngModel)]="addPlantId" name="apId" required class="mg-input bg-white">
                  @for (p of catalogPlants(); track p.id) {
                    <option [ngValue]="p.id">{{ p.nameFr }} ({{ p.scientificName }})</option>
                  }
                </select>
                <div class="grid grid-cols-2 gap-3">
                  <select [(ngModel)]="addPlantZoneId" name="apZone" class="mg-input bg-white">
                    @for (z of d.zones; track z.id) {
                      <option [ngValue]="z.id">{{ z.name }}</option>
                    }
                  </select>
                  <input [(ngModel)]="addPlantQty" name="apQty" type="number" min="1" max="100" class="mg-input bg-white" placeholder="Qté">
                </div>
                <button type="submit" class="mg-btn-primary text-xs w-full">Ajouter au jardin</button>
              </form>
            }

            @if (d.gardenPlants.length === 0) {
              <p class="text-sm text-[#6E6288] py-4 text-center">Aucune plante enregistrée dans ce jardin.</p>
            } @else {
              <div class="space-y-2.5">
                @for (gp of d.gardenPlants; track gp.id) {
                  <div class="flex items-center justify-between gap-3 p-3 rounded-2xl bg-[#F3EDFC]/45 border border-[#59358F]/10">
                    <div class="flex items-center gap-3 min-w-0">
                      <img [src]="gp.imageUrl" [alt]="gp.nameFr" class="w-12 h-12 rounded-xl object-cover shrink-0">
                      <div class="min-w-0">
                        <p class="font-semibold text-sm text-[#292044] truncate">{{ gp.nameFr }}</p>
                        <p class="text-xs text-[#6E6288] truncate">{{ gp.scientificName }} · {{ gp.zoneName || 'Zone générale' }}</p>
                      </div>
                    </div>
                    <div class="flex items-center gap-2 shrink-0">
                      <span class="mg-pill bg-white text-[#59358F]">×{{ gp.quantity }}</span>
                      <button (click)="removeGardenPlant(gp.id)" class="text-xs text-red-600 hover:underline px-1.5">Retirer</button>
                    </div>
                  </div>
                }
              </div>
            }
          </div>
        </div>
      }
    </div>
  `
})
export class MyGardenComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly auth = inject(AuthService);

  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly dashboard = signal<DashboardResponse | null>(null);
  readonly catalogPlants = signal<PlantDto[]>([]);
  readonly toast = signal('');
  readonly errorMsg = signal('');

  readonly showGardenForm = signal(false);
  readonly editingGardenId = signal<number | null>(null);
  gardenForm = { name: '', city: 'Tétouan', surfaceM2: 120 };

  readonly showZoneForm = signal(false);
  zoneForm = { name: '', soilType: 'Limoneux', moistureThreshold: 30 };
  zoneThresholdDraft: Record<number, number> = {};

  readonly showAddPlant = signal(false);
  addPlantId?: number;
  addPlantZoneId?: number;
  addPlantQty = 1;

  ngOnInit(): void {
    this.loadGardens();
    this.api.getPlants().subscribe((list) => {
      this.catalogPlants.set(list);
      if (list.length > 0) this.addPlantId = list[0].id;
    });
  }

  loadGardens(preferredId?: number): void {
    this.api.getGardens().subscribe({
      next: (list) => {
        this.gardens.set(list);
        const target = preferredId ?? this.selectedGardenId() ?? list[0]?.id;
        if (target && list.some((g) => g.id === target)) {
          this.selectGarden(target);
        } else if (list.length > 0) {
          this.selectGarden(list[0].id);
        } else {
          this.selectedGardenId.set(null);
          this.dashboard.set(null);
        }
      },
      error: () => this.errorMsg.set('Impossible de charger vos jardins.')
    });
  }

  selectGarden(id: number): void {
    this.selectedGardenId.set(id);
    this.api.getDashboard(id).subscribe({
      next: (d) => {
        this.dashboard.set(d);
        if (d.zones.length > 0 && !this.addPlantZoneId) {
          this.addPlantZoneId = d.zones[0].id;
        }
      }
    });
  }

  startCreateGarden(): void {
    this.editingGardenId.set(null);
    this.gardenForm = { name: '', city: 'Tétouan', surfaceM2: 120 };
    this.showGardenForm.set(true);
  }

  editGarden(g: GardenDto): void {
    this.editingGardenId.set(g.id);
    this.gardenForm = { name: g.name, city: g.city, surfaceM2: Number(g.surfaceM2) };
    this.showGardenForm.set(true);
  }

  saveGarden(): void {
    this.errorMsg.set('');
    const editId = this.editingGardenId();
    const obs = editId
      ? this.api.updateGarden(editId, this.gardenForm)
      : this.api.createGarden(this.gardenForm);

    obs.subscribe({
      next: (res) => {
        this.showGardenForm.set(false);
        this.toast.set(editId ? 'Jardin mis à jour.' : 'Nouveau jardin créé !');
        this.loadGardens(res.id);
      },
      error: (err) => this.errorMsg.set(err?.error?.message || 'Erreur lors de la sauvegarde.')
    });
  }

  removeGarden(id: number): void {
    if (!confirm('Supprimer ce jardin et toutes ses zones ?')) return;
    this.api.deleteGarden(id).subscribe({
      next: () => {
        this.toast.set('Jardin supprimé.');
        this.loadGardens();
      },
      error: (err) => this.errorMsg.set(err?.error?.message || 'Erreur suppression.')
    });
  }

  createZone(): void {
    const gId = this.selectedGardenId();
    if (!gId) return;
    this.api.createZone(gId, { ...this.zoneForm, autoIrrigationEnabled: true }).subscribe({
      next: () => {
        this.showZoneForm.set(false);
        this.zoneForm = { name: '', soilType: 'Limoneux', moistureThreshold: 30 };
        this.toast.set('Zone ajoutée au jardin.');
        this.loadGardens(gId);
      },
      error: (err) => this.errorMsg.set(err?.error?.message || 'Erreur création zone.')
    });
  }

  toggleAuto(z: ZoneTelemetryDto): void {
    const gId = this.selectedGardenId();
    this.api.updateZoneSettings(z.id, { autoIrrigationEnabled: !z.autoIrrigationEnabled }).subscribe(() => {
      if (gId) this.selectGarden(gId);
    });
  }

  saveThreshold(z: ZoneTelemetryDto): void {
    const gId = this.selectedGardenId();
    const next = this.zoneThresholdDraft[z.id] ?? z.moistureThreshold;
    this.api.updateZoneSettings(z.id, { moistureThreshold: Number(next) }).subscribe(() => {
      this.toast.set(`Seuil mis à jour (${next}%).`);
      if (gId) this.selectGarden(gId);
    });
  }

  removeZone(zoneId: number): void {
    const gId = this.selectedGardenId();
    if (!confirm('Supprimer cette zone ?')) return;
    this.api.deleteZone(zoneId).subscribe(() => {
      this.toast.set('Zone supprimée.');
      if (gId) this.loadGardens(gId);
    });
  }

  addPlant(): void {
    const gId = this.selectedGardenId();
    if (!gId || !this.addPlantId) return;
    this.api.addPlantToGarden({
      gardenId: gId,
      zoneId: this.addPlantZoneId,
      plantId: this.addPlantId,
      quantity: this.addPlantQty
    }).subscribe(() => {
      this.showAddPlant.set(false);
      this.toast.set('Plante ajoutée à votre jardin.');
      this.selectGarden(gId);
    });
  }

  removeGardenPlant(id: number): void {
    const gId = this.selectedGardenId();
    this.api.deleteGardenPlant(id).subscribe(() => {
      this.toast.set('Plante retirée du jardin.');
      if (gId) this.selectGarden(gId);
    });
  }
}
