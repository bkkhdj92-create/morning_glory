import { Component, ElementRef, OnInit, ViewChild, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { GardenDesignDto, GardenDesignElement, GardenDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-design-3d',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Prototype interactif 2.5D · Sauvegarde PostgreSQL</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.DESIGN_3D' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">
            Définissez vos dimensions, placez et déplacez vos végétaux et équipements connectés, puis sauvegardez votre plan.
          </p>
        </div>

        <div class="flex flex-wrap gap-2">
          <button (click)="isometric.set(!isometric())" class="mg-btn-secondary text-xs">
            {{ isometric() ? '📐 Passer en Vue Plan 2D' : '🧊 Vue Perspective 3D' }}
          </button>
          <button (click)="saveDesign()" [disabled]="!selectedGardenId()" class="mg-btn-primary text-xs">
            💾 {{ editingDesignId() ? 'Mettre à jour le plan' : 'Sauvegarder la conception' }}
          </button>
        </div>
      </div>

      @if (toast()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium flex justify-between items-center">
          <span>✓ {{ toast() }}</span>
          <button (click)="toast.set('')" class="text-xs font-bold px-2">✕</button>
        </div>
      }

      <!-- Top Configuration Bar -->
      <div class="mg-card p-4 sm:p-5 grid sm:grid-cols-2 lg:grid-cols-5 gap-3 items-end">
        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Jardin</label>
          <select [ngModel]="selectedGardenId()" (ngModelChange)="onGardenChange($event)" class="mg-input py-2 min-h-[42px]">
            @for (g of gardens(); track g.id) {
              <option [ngValue]="g.id">{{ g.name }}</option>
            }
          </select>
        </div>
        <div class="lg:col-span-2">
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Nom de la conception</label>
          <input [(ngModel)]="designName" placeholder="Ex: Terrasse & Pergola Printemps" class="mg-input py-2 min-h-[42px]">
        </div>
        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Largeur (m)</label>
          <input [(ngModel)]="widthM" type="number" min="3" max="40" class="mg-input py-2 min-h-[42px]">
        </div>
        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Longueur (m)</label>
          <input [(ngModel)]="lengthM" type="number" min="3" max="40" class="mg-input py-2 min-h-[42px]">
        </div>
      </div>

      <!-- Main Editor Grid -->
      <div class="grid lg:grid-cols-12 gap-6">
        <!-- Palette -->
        <div class="lg:col-span-3 space-y-4">
          <div class="mg-card p-5 space-y-4">
            <h3 class="font-display text-lg font-bold text-[#292044]">Personnalisez votre jardin</h3>

            <div>
              <p class="text-[11px] uppercase tracking-wider font-bold text-[#6E6288] mb-2">Végétaux & Décor</p>
              <div class="grid grid-cols-2 gap-2">
                @for (item of naturePalette; track item.label) {
                  <button (click)="addElement(item)"
                          class="p-2.5 rounded-2xl bg-[#F3EDFC]/70 hover:bg-[#E9DDF7] border border-[#59358F]/10 text-center transition flex flex-col items-center gap-1">
                    <span class="text-2xl">{{ item.icon }}</span>
                    <span class="text-[11px] font-semibold text-[#292044]">{{ item.label }}</span>
                  </button>
                }
              </div>
            </div>

            <div>
              <p class="text-[11px] uppercase tracking-wider font-bold text-[#4B8B59] mb-2">Technologie connectée</p>
              <div class="grid grid-cols-1 gap-2">
                @for (item of techPalette; track item.label) {
                  <button (click)="addElement(item)"
                          class="px-3 py-2.5 rounded-2xl bg-[#EAF5EC]/75 hover:bg-[#D7ECD9] border border-[#4B8B59]/20 flex items-center gap-2.5 transition">
                    <span class="text-xl">{{ item.icon }}</span>
                    <span class="text-xs font-semibold text-[#2F6A3C]">{{ item.label }}</span>
                  </button>
                }
              </div>
            </div>
          </div>

          <!-- Selected Element Inspector -->
          @if (selectedElement(); as sel) {
            <div class="mg-card p-5 space-y-3 border-2 border-[#59358F]/25">
              <div class="flex items-center justify-between">
                <h4 class="font-semibold text-sm text-[#59358F]">{{ sel.icon }} {{ sel.label }}</h4>
                <button (click)="removeSelected()" class="text-xs font-semibold text-red-600 hover:underline">Supprimer</button>
              </div>
              <div>
                <label class="block text-[11px] text-[#6E6288] mb-1">Taille ({{ sel.size }} px)</label>
                <input type="range" min="36" max="120" [(ngModel)]="sel.size" class="w-full accent-[#59358F]">
              </div>
              <p class="text-[11px] text-[#6E6288]">Position : {{ sel.x }}% × {{ sel.y }}%</p>
            </div>
          }

          <!-- Illustration Reference -->
          <div class="mg-card overflow-hidden">
            <img src="/assets/images/garden-3d-preview.jpg" alt="Exemple rendu isométrique" class="w-full h-32 object-cover">
            <p class="p-3 text-[11px] text-[#6E6288]">
              <strong>Illustration d'inspiration :</strong> la scène ci-contre à droite est un éditeur interactif 2.5D réellement modifiable et sauvegardé en base.
            </p>
          </div>
        </div>

        <!-- Interactive Stage -->
        <div class="lg:col-span-9 space-y-4">
          <div class="mg-card p-4 sm:p-6 bg-gradient-to-b from-white to-[#F3EDFC]/70">
            <div class="flex flex-wrap items-center justify-between gap-2 mb-3 text-xs text-[#6E6288]">
              <span>📐 Dimensions : <strong class="text-[#59358F]">{{ widthM }}m × {{ lengthM }}m</strong> ({{ widthM * lengthM }} m²) · {{ elements().length }} élément(s)</span>
              <span>Glissez-déposez les éléments pour réorganiser le jardin</span>
            </div>

            <div class="overflow-hidden rounded-3xl py-6 px-2 flex items-center justify-center bg-[#F3EDFC]/80 border border-[#59358F]/10 min-h-[430px]"
                 (pointermove)="onPointerMove($event)"
                 (pointerup)="onPointerUp()"
                 (pointerleave)="onPointerUp()">
              <div #stage
                   (click)="selectedId.set(null)"
                   class="relative w-full max-w-[680px] aspect-[4/3] rounded-3xl border-[6px] border-[#8B6F5E] shadow-[0_28px_50px_-18px_rgba(41,32,68,0.35)] transition-transform duration-500 select-none touch-none"
                   [style.background]="'linear-gradient(135deg, #D7ECD9 0%, #BFE0C4 50%, #A9D4B0 100%)'"
                   [style.transform]="isometric() ? 'perspective(1100px) rotateX(46deg) rotateZ(-22deg) scale(0.88)' : 'none'">
                <!-- Subtle grid -->
                <div class="absolute inset-0 rounded-2xl pointer-events-none opacity-25"
                     style="background-image: linear-gradient(to right, #3F7A4D 1px, transparent 1px), linear-gradient(to bottom, #3F7A4D 1px, transparent 1px); background-size: 10% 10%;">
                </div>

                @if (elements().length === 0) {
                  <div class="absolute inset-0 flex items-center justify-center text-center p-6 pointer-events-none">
                    <div class="bg-white/80 backdrop-blur px-5 py-3 rounded-2xl text-sm text-[#59358F] font-semibold">
                      Cliquez sur les éléments à gauche pour composer votre jardin
                    </div>
                  </div>
                }

                @for (el of elements(); track el.id) {
                  <div (pointerdown)="startDrag($event, el)"
                       (click)="selectedId.set(el.id); $event.stopPropagation()"
                       class="absolute -translate-x-1/2 -translate-y-1/2 cursor-grab active:cursor-grabbing flex flex-col items-center justify-center rounded-2xl shadow-md border-2 transition-shadow"
                       [class]="selectedId() === el.id ? 'border-[#59358F] ring-4 ring-[#59358F]/25 z-30' : 'border-white/90 z-10 hover:z-20'"
                       [style.left.%]="el.x"
                       [style.top.%]="el.y"
                       [style.width.px]="el.size"
                       [style.height.px]="el.size"
                       [style.background]="el.color"
                       [style.transform]="isometric() ? 'translate(-50%, -50%) translateZ(18px) rotateZ(22deg) rotateX(-30deg)' : 'translate(-50%, -50%)'">
                    <span [style.font-size.px]="Math.max(16, el.size * 0.45)" class="leading-none">{{ el.icon }}</span>
                    <span class="text-[9px] font-bold text-[#292044] leading-tight mt-0.5 truncate max-w-[92%]">{{ el.label }}</span>
                  </div>
                }
              </div>
            </div>

            <div class="flex flex-wrap justify-between items-center gap-3 mt-4">
              <div class="flex flex-wrap gap-2 text-xs">
                <button (click)="loadStarterLayout()" class="mg-btn-outline text-xs py-2 min-h-[38px]">✨ Charger exemple</button>
                <button (click)="clearStage()" class="mg-btn-outline text-xs py-2 min-h-[38px] text-red-600 border-red-200">Vider la scène</button>
              </div>
              <button (click)="saveDesign()" [disabled]="!selectedGardenId()" class="mg-btn-primary text-xs py-2.5">
                ✓ Appliquer & Sauvegarder
              </button>
            </div>
          </div>

          <!-- Saved Designs List -->
          <div class="mg-card p-5 space-y-3">
            <h3 class="font-display text-lg font-bold text-[#292044]">Conceptions sauvegardées ({{ savedDesigns().length }})</h3>
            @if (savedDesigns().length === 0) {
              <p class="text-sm text-[#6E6288]">Aucune conception enregistrée pour ce jardin. Cliquez sur « Sauvegarder la conception ».</p>
            } @else {
              <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-3">
                @for (d of savedDesigns(); track d.id) {
                  <div class="p-4 rounded-2xl bg-[#F3EDFC]/65 border border-[#59358F]/10 space-y-2">
                    <div class="flex justify-between items-start gap-2">
                      <div>
                        <p class="font-semibold text-sm text-[#292044]">{{ d.name }}</p>
                        <p class="text-xs text-[#6E6288]">{{ d.layout.widthM }}m × {{ d.layout.lengthM }}m · {{ d.layout.elements.length || 0 }} élément(s)</p>
                      </div>
                    </div>
                    <div class="flex gap-2 pt-1">
                      <button (click)="loadDesign(d)" class="text-xs font-semibold text-[#59358F] hover:underline">Ouvrir</button>
                      <button (click)="deleteDesign(d.id)" class="text-xs font-semibold text-red-600 hover:underline">Supprimer</button>
                    </div>
                  </div>
                }
              </div>
            }
          </div>
        </div>
      </div>
    </div>
  `
})
export class Design3dComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly Math = Math;

  @ViewChild('stage') stageRef?: ElementRef<HTMLDivElement>;

  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly savedDesigns = signal<GardenDesignDto[]>([]);
  readonly editingDesignId = signal<number | null>(null);
  readonly elements = signal<GardenDesignElement[]>([]);
  readonly selectedId = signal<string | null>(null);
  readonly isometric = signal(true);
  readonly toast = signal('');

  designName = 'Mon jardin Morning Glory';
  widthM = 12;
  lengthM = 9;

  private draggingId: string | null = null;

  readonly naturePalette = [
    { type: 'flower' as const, label: 'Fleurs', icon: '🌸', color: 'rgba(233,221,247,0.92)', size: 54 },
    { type: 'tree' as const, label: 'Arbre', icon: '🌳', color: 'rgba(198,232,203,0.95)', size: 70 },
    { type: 'lawn' as const, label: 'Pelouse', icon: '🌿', color: 'rgba(215,236,217,0.92)', size: 76 },
    { type: 'decor' as const, label: 'Pergola', icon: '🪑', color: 'rgba(245,233,218,0.95)', size: 80 }
  ];

  readonly techPalette = [
    { type: 'sensor' as const, label: 'Capteur Humidité', icon: '📡', color: 'rgba(255,255,255,0.95)', size: 54 },
    { type: 'light' as const, label: 'Éclairage Solaire', icon: '💡', color: 'rgba(251,242,214,0.95)', size: 48 },
    { type: 'irrigation' as const, label: 'Goutte-à-goutte', icon: '💧', color: 'rgba(220,238,255,0.95)', size: 52 }
  ];

  ngOnInit(): void {
    this.loadStarterLayout();
    this.api.getGardens().subscribe((list) => {
      this.gardens.set(list);
      if (list.length > 0) {
        this.selectedGardenId.set(list[0].id);
        this.loadDesigns(list[0].id);
      }
    });
  }

  onGardenChange(gId: number): void {
    this.selectedGardenId.set(gId);
    this.editingDesignId.set(null);
    this.loadDesigns(gId);
  }

  loadDesigns(gardenId: number): void {
    this.api.getGardenDesigns(gardenId).subscribe((list) => this.savedDesigns.set(list));
  }

  selectedElement(): GardenDesignElement | null {
    const id = this.selectedId();
    return this.elements().find((e) => e.id === id) ?? null;
  }

  addElement(preset: { type: GardenDesignElement['type']; label: string; icon: string; color: string; size: number }): void {
    const el: GardenDesignElement = {
      id: `${preset.type}-${Date.now()}-${Math.floor(Math.random() * 100)}`,
      type: preset.type,
      label: preset.label,
      icon: preset.icon,
      color: preset.color,
      x: 25 + Math.floor(Math.random() * 50),
      y: 25 + Math.floor(Math.random() * 50),
      size: preset.size
    };
    this.elements.update((list) => [...list, el]);
    this.selectedId.set(el.id);
  }

  removeSelected(): void {
    const id = this.selectedId();
    if (!id) return;
    this.elements.update((list) => list.filter((e) => e.id !== id));
    this.selectedId.set(null);
  }

  clearStage(): void {
    this.elements.set([]);
    this.selectedId.set(null);
  }

  loadStarterLayout(): void {
    this.elements.set([
      { id: 'd1', type: 'decor', label: 'Pergola', icon: '🪑', color: 'rgba(245,233,218,0.95)', x: 50, y: 26, size: 82 },
      { id: 't1', type: 'tree', label: 'Olivier', icon: '🌳', color: 'rgba(198,232,203,0.95)', x: 18, y: 30, size: 70 },
      { id: 'f1', type: 'flower', label: 'Lavande', icon: '🌸', color: 'rgba(233,221,247,0.92)', x: 22, y: 74, size: 58 },
      { id: 'f2', type: 'flower', label: 'Liseron', icon: '🌺', color: 'rgba(233,221,247,0.92)', x: 78, y: 72, size: 58 },
      { id: 's1', type: 'sensor', label: 'Capteur', icon: '📡', color: 'rgba(255,255,255,0.95)', x: 52, y: 66, size: 52 },
      { id: 'i1', type: 'irrigation', label: 'Irrigation', icon: '💧', color: 'rgba(220,238,255,0.95)', x: 68, y: 54, size: 50 },
      { id: 'l1', type: 'light', label: 'Solaire', icon: '💡', color: 'rgba(251,242,214,0.95)', x: 80, y: 28, size: 46 }
    ]);
  }

  startDrag(event: PointerEvent, el: GardenDesignElement): void {
    event.stopPropagation();
    this.selectedId.set(el.id);
    this.draggingId = el.id;
  }

  onPointerMove(event: PointerEvent): void {
    if (!this.draggingId || !this.stageRef) return;
    const rect = this.stageRef.nativeElement.getBoundingClientRect();
    const x = Math.round(Math.max(8, Math.min(92, ((event.clientX - rect.left) / rect.width) * 100)));
    const y = Math.round(Math.max(8, Math.min(92, ((event.clientY - rect.top) / rect.height) * 100)));
    this.elements.update((list) =>
      list.map((el) => (el.id === this.draggingId ? { ...el, x, y } : el))
    );
  }

  onPointerUp(): void {
    this.draggingId = null;
  }

  saveDesign(): void {
    const gId = this.selectedGardenId();
    if (!gId) return;
    const payload = {
      gardenId: gId,
      name: this.designName.trim() || 'Conception Morning Glory',
      notes: `${this.widthM}m x ${this.lengthM}m - ${this.elements().length} éléments`,
      layout: {
        widthM: this.widthM,
        lengthM: this.lengthM,
        elements: this.elements()
      }
    };

    const editId = this.editingDesignId();
    const obs = editId
      ? this.api.updateGardenDesign(editId, payload)
      : this.api.createGardenDesign(payload);

    obs.subscribe(() => {
      this.toast.set('Conception sauvegardée dans PostgreSQL !');
      this.loadDesigns(gId);
    });
  }

  loadDesign(d: GardenDesignDto): void {
    this.editingDesignId.set(d.id);
    this.designName = d.name;
    this.widthM = d.layout?.widthM ?? 12;
    this.lengthM = d.layout?.lengthM ?? 9;
    this.elements.set(Array.isArray(d.layout?.elements) ? d.layout.elements.map((e) => ({ ...e })) : []);
    this.toast.set(`Conception « ${d.name} » chargée.`);
  }

  deleteDesign(id: number): void {
    const gId = this.selectedGardenId();
    if (!confirm('Supprimer cette conception sauvegardée ?')) return;
    this.api.deleteGardenDesign(id).subscribe(() => {
      if (this.editingDesignId() === id) this.editingDesignId.set(null);
      if (gId) this.loadDesigns(gId);
    });
  }
}
