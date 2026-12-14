import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { PlantDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-catalog',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5">
      <div class="flex flex-wrap justify-between items-center gap-3">
        <h2 class="font-display text-xl sm:text-2xl text-[#3B3689]">{{ 'ADMIN.CATALOG_TITLE' | translate }}</h2>
        <button (click)="startCreate()" class="mg-btn-primary text-xs">+ Ajouter une plante</button>
      </div>

      @if (showForm()) {
        <form (ngSubmit)="savePlant()" class="mg-card p-4 sm:p-6 grid sm:grid-cols-3 gap-3 sm:gap-4">
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Nom (FR)</label>
            <input [(ngModel)]="form.nameFr" name="nameFr" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Nom (AR)</label>
            <input [(ngModel)]="form.nameAr" name="nameAr" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Nom scientifique</label>
            <input [(ngModel)]="form.scientificName" name="scientificName" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Catégorie</label>
            <select [(ngModel)]="form.category" name="category" class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
              <option value="FLEUR">FLEUR</option>
              <option value="ARBUSTE">ARBUSTE</option>
              <option value="ARBRE">ARBRE</option>
              <option value="AROMATIQUE">AROMATIQUE</option>
              <option value="GAZON">GAZON</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Besoin en eau</label>
            <select [(ngModel)]="form.waterNeed" name="waterNeed" class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
              <option value="FAIBLE">FAIBLE</option>
              <option value="MOYEN">MOYEN</option>
              <option value="ELEVE">ELEVE</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Prix (MAD)</label>
            <input [(ngModel)]="form.priceMad" name="priceMad" type="number" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Exposition</label>
            <input [(ngModel)]="form.sunExposure" name="sunExposure" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Villes / Climat</label>
            <input [(ngModel)]="form.climateSuitability" name="climateSuitability" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Image URL</label>
            <input [(ngModel)]="form.imageUrl" name="imageUrl" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div class="sm:col-span-3 grid sm:grid-cols-2 gap-3">
            <div>
              <label class="block text-xs font-data text-slate-600 mb-1">Description</label>
              <textarea [(ngModel)]="form.description" name="description" rows="2" required class="w-full px-3 py-2 rounded-xl border text-sm"></textarea>
            </div>
            <div>
              <label class="block text-xs font-data text-slate-600 mb-1">Conseils d'entretien</label>
              <textarea [(ngModel)]="form.careTips" name="careTips" rows="2" required class="w-full px-3 py-2 rounded-xl border text-sm"></textarea>
            </div>
          </div>
          <div class="sm:col-span-3 flex gap-3">
            <button type="submit" class="mg-btn-primary text-sm flex-1 sm:flex-none">Enregistrer</button>
            <button type="button" (click)="showForm.set(false)" class="min-h-[44px] px-4 py-2 rounded-xl border text-sm">Annuler</button>
          </div>
        </form>
      }

      <!-- Mobile Plant Cards (< lg) -->
      <div class="grid gap-3 lg:hidden">
        @for (p of plants(); track p.id) {
          <div class="mg-card p-3.5 flex items-center justify-between gap-3">
            <div class="flex items-center gap-3 min-w-0">
              <img [src]="p.imageUrl" [alt]="p.nameFr" class="w-14 h-14 rounded-xl object-cover shrink-0">
              <div class="min-w-0">
                <p class="font-sans font-bold text-sm text-[#3B3689] truncate">{{ p.nameFr }}</p>
                <p class="font-data text-xs text-slate-500">{{ p.category }} · {{ p.waterNeed }} · {{ p.priceMad }} MAD</p>
              </div>
            </div>
            <div class="flex flex-col gap-1.5 shrink-0">
              <button (click)="editPlant(p)" class="text-xs font-data px-2.5 py-1.5 rounded-lg bg-[#F3F0F8] text-[#3B3689] font-semibold">Éditer</button>
              <button (click)="deletePlant(p.id)" class="text-xs font-data px-2.5 py-1.5 rounded-lg bg-red-50 text-red-600 font-semibold">Suppr.</button>
            </div>
          </div>
        }
      </div>

      <!-- Desktop Table (lg+) -->
      <div class="hidden lg:block mg-card overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-sm">
            <thead class="bg-[#F3F0F8] text-[#3B3689] font-data text-xs uppercase">
              <tr>
                <th class="px-5 py-3 text-start">Plante</th>
                <th class="px-5 py-3 text-start">Catégorie</th>
                <th class="px-5 py-3 text-start">Eau</th>
                <th class="px-5 py-3 text-start">Prix (MAD)</th>
                <th class="px-5 py-3 text-start">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 font-data">
              @for (p of plants(); track p.id) {
                <tr>
                  <td class="px-5 py-3 flex items-center gap-3">
                    <img [src]="p.imageUrl" [alt]="p.nameFr" class="w-10 h-10 rounded-lg object-cover">
                    <div>
                      <p class="font-semibold text-[#3B3689]">{{ p.nameFr }}</p>
                      <p class="text-xs text-slate-500">{{ p.nameAr }} · {{ p.scientificName }}</p>
                    </div>
                  </td>
                  <td class="px-5 py-3">{{ p.category }}</td>
                  <td class="px-5 py-3">{{ p.waterNeed }}</td>
                  <td class="px-5 py-3 font-semibold">{{ p.priceMad }} MAD</td>
                  <td class="px-5 py-3 space-x-2">
                    <button (click)="editPlant(p)" class="text-xs text-[#3B3689] font-semibold hover:underline">Modifier</button>
                    <button (click)="deletePlant(p.id)" class="text-xs text-red-600 font-semibold hover:underline">Supprimer</button>
                  </td>
                </tr>
              }
            </tbody>
          </table>
        </div>
      </div>
    </div>
  `
})
export class AdminCatalogComponent implements OnInit {
  private readonly api = inject(ApiService);

  readonly plants = signal<PlantDto[]>([]);
  readonly showForm = signal(false);
  editingId?: number;

  form: Omit<PlantDto, 'id'> = this.emptyForm();

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getPlants().subscribe((list) => this.plants.set(list));
  }

  startCreate(): void {
    this.editingId = undefined;
    this.form = this.emptyForm();
    this.showForm.set(true);
  }

  editPlant(p: PlantDto): void {
    this.editingId = p.id;
    const { id: _id, ...rest } = p;
    this.form = { ...rest };
    this.showForm.set(true);
  }

  savePlant(): void {
    const req$ = this.editingId
      ? this.api.updateAdminPlant(this.editingId, this.form)
      : this.api.createAdminPlant(this.form);
    req$.subscribe(() => {
      this.showForm.set(false);
      this.load();
    });
  }

  deletePlant(id: number): void {
    this.api.deleteAdminPlant(id).subscribe(() => this.load());
  }

  private emptyForm(): Omit<PlantDto, 'id'> {
    return {
      nameFr: '',
      nameAr: '',
      scientificName: '',
      category: 'FLEUR',
      waterNeed: 'FAIBLE',
      sunExposure: 'Plein soleil',
      climateSuitability: 'Tétouan, Tanger, Rabat',
      description: '',
      careTips: '',
      imageUrl: 'https://images.unsplash.com/photo-1597848212624-a19eb35e2651?auto=format&fit=crop&w=800&q=80',
      priceMad: 60
    };
  }
}
