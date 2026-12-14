import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { TranslationService } from '../../../core/services/translation.service';
import { GardenDto, PlantDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-catalog',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5">
      <div class="space-y-3">
        <div>
          <h2 class="font-display text-xl sm:text-2xl text-[#3B3689]">{{ 'LANDING.CATALOG_TITLE' | translate }}</h2>
          <p class="text-xs sm:text-sm text-slate-600">{{ 'LANDING.CATALOG_SUB' | translate }}</p>
        </div>

        <input [(ngModel)]="searchQuery" (ngModelChange)="loadPlants()" placeholder="🔍 Rechercher une plante, ville..."
               class="w-full min-h-[44px] px-4 py-2 rounded-xl border border-slate-200 bg-white text-sm font-data">

        <div class="flex gap-2 overflow-x-auto no-scrollbar pb-1">
          @for (cat of ['', 'FLEUR', 'ARBUSTE', 'ARBRE', 'AROMATIQUE', 'GAZON']; track cat) {
            <button (click)="selectedCategory = cat; loadPlants()"
                    [class]="selectedCategory === cat
                      ? 'shrink-0 min-h-[38px] px-3.5 py-1.5 rounded-full text-xs font-data font-semibold bg-[#3B3689] text-white'
                      : 'shrink-0 min-h-[38px] px-3.5 py-1.5 rounded-full text-xs font-data bg-white text-[#3B3689] border border-[#3B3689]/20'">
              {{ cat || 'Toutes' }}
            </button>
          }
          @for (wn of ['FAIBLE', 'MOYEN', 'ELEVE']; track wn) {
            <button (click)="selectedWater = selectedWater === wn ? '' : wn; loadPlants()"
                    [class]="selectedWater === wn
                      ? 'shrink-0 min-h-[38px] px-3.5 py-1.5 rounded-full text-xs font-data font-semibold bg-[#9AA781] text-white'
                      : 'shrink-0 min-h-[38px] px-3.5 py-1.5 rounded-full text-xs font-data bg-white text-[#9AA781] border border-[#9AA781]/40'">
              💧 {{ wn }}
            </button>
          }
        </div>
      </div>

      @if (feedback()) {
        <div class="p-3.5 rounded-xl bg-[#9AA781]/20 border border-[#9AA781] text-[#231f58] text-xs sm:text-sm font-data">
          🌺 {{ feedback() }}
        </div>
      }

      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-4 sm:gap-6">
        @for (plant of plants(); track plant.id) {
          <article class="mg-card overflow-hidden flex flex-col">
            <div class="h-44 sm:h-48 relative overflow-hidden">
              <img [src]="plant.imageUrl" [alt]="plant.nameFr" class="w-full h-full object-cover">
              <span class="absolute top-3 end-3 px-2.5 py-1 rounded-full text-xs font-data font-semibold bg-white/95 text-[#3B3689]">
                Eau : {{ plant.waterNeed }}
              </span>
            </div>
            <div class="p-4 sm:p-5 flex-1 flex flex-col space-y-2.5">
              <div class="flex justify-between items-start gap-2">
                <div>
                  <h3 class="font-display text-lg sm:text-xl text-[#3B3689]">
                    {{ i18n.currentLang() === 'AR' ? plant.nameAr : plant.nameFr }}
                  </h3>
                  <p class="text-xs italic text-[#7371AD]">{{ plant.scientificName }} · {{ plant.sunExposure }}</p>
                </div>
                <span class="font-data text-xs sm:text-sm font-bold bg-[#F3F0F8] text-[#3B3689] px-2.5 py-1 rounded-lg shrink-0">
                  {{ plant.priceMad }} MAD
                </span>
              </div>

              <p class="text-sm text-slate-600 flex-1">{{ plant.description }}</p>
              <p class="text-xs bg-[#F3F0F8] p-2.5 rounded-xl text-slate-700">
                <strong>Conseil :</strong> {{ plant.careTips }}
              </p>

              <div class="grid grid-cols-2 gap-2 pt-1">
                <button (click)="addToGarden(plant)" class="mg-btn-primary text-xs">
                  + Mon jardin
                </button>
                <button (click)="orderViaGardener(plant)" class="mg-btn-amber text-xs">
                  Via jardinier
                </button>
              </div>
            </div>
          </article>
        }
      </div>
    </div>
  `
})
export class ClientCatalogComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  readonly i18n = inject(TranslationService);

  readonly plants = signal<PlantDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly feedback = signal('');

  searchQuery = '';
  selectedCategory = '';
  selectedWater = '';

  ngOnInit(): void {
    this.loadPlants();
    this.api.getGardens().subscribe((gs) => this.gardens.set(gs));
  }

  loadPlants(): void {
    this.api.getPlants({
      category: this.selectedCategory || undefined,
      waterNeed: this.selectedWater || undefined,
      q: this.searchQuery || undefined
    }).subscribe((data) => this.plants.set(data));
  }

  addToGarden(plant: PlantDto): void {
    const garden = this.gardens()[0];
    if (!garden) return;
    this.api.addPlantToGarden({ gardenId: garden.id, plantId: plant.id, quantity: 1 }).subscribe(() => {
      this.feedback.set(`${plant.nameFr} ajouté à ${garden.name}.`);
    });
  }

  orderViaGardener(plant: PlantDto): void {
    this.router.navigate(['/app/gardeners'], { queryParams: { plant: plant.nameFr } });
  }
}
