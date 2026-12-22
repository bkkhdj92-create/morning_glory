import { Component, EventEmitter, Input, Output, computed, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import {
  EQUIPMENT_CATALOG,
  EQUIPMENT_CATEGORIES,
  EquipmentCategory,
  EquipmentItem
} from '../../services/equipment-catalog.helper';

@Component({
  selector: 'app-equipment-section',
  standalone: true,
  imports: [CommonModule],
  template: `
    <section class="space-y-6">
      <div class="flex flex-col md:flex-row md:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Technologies & équipements</span>
          <h2 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">
            Solutions matérielles & connectées
          </h2>
          <p class="text-sm text-[#6E6288] mt-1 max-w-2xl">
            Découvrez les équipements associés aux services Morning Glory. Le statut distingue clairement ce qui est intégré/simulé dans la plateforme, ce qui est testé en logiciel et ce qui est proposé sur étude.
          </p>
        </div>

        <div class="flex flex-wrap gap-2">
          @for (cat of categories; track cat.code) {
            <button type="button" (click)="selectedCategory.set(cat.code)"
                    [class]="selectedCategory() === cat.code
                      ? 'px-3.5 py-2 rounded-full text-xs font-semibold bg-[#59358F] text-white shadow-sm transition'
                      : 'px-3.5 py-2 rounded-full text-xs font-semibold bg-white text-[#59358F] border border-[#59358F]/15 hover:bg-[#F3EDFC] transition'">
              {{ cat.icon }} {{ cat.labelFr }}
            </button>
          }
        </div>
      </div>

      <!-- Honest status legend -->
      <div class="flex flex-wrap gap-2.5 text-[11px] font-medium">
        <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-[#EAF5EC] text-[#2F6A3C]">
          ● Intégré (plateforme / simulation active)
        </span>
        <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-[#E9DDF7] text-[#59358F]">
          ● Testé en logiciel / architecture
        </span>
        <span class="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-[#FBF2D6] text-[#6A5010]">
          ● Proposé (option sur étude)
        </span>
      </div>

      <!-- Equipment Cards Grid -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-5">
        @for (eq of filteredItems(); track eq.id) {
          <article (click)="activeItem.set(eq)"
                   class="mg-card-hover overflow-hidden flex flex-col cursor-pointer">
            <div class="h-44 relative bg-[#F3EDFC] overflow-hidden">
              <img [src]="eq.image" [alt]="eq.nameFr" loading="lazy"
                   (error)="onImgError($event)"
                   class="w-full h-full object-cover">
              <span class="absolute top-2.5 start-2.5 px-2.5 py-0.5 rounded-full text-[10px] font-bold bg-white/95 text-[#59358F] shadow-sm">
                {{ eq.categoryLabelFr }}
              </span>
              <span class="absolute bottom-2.5 end-2.5 px-2.5 py-0.5 rounded-full text-[10px] font-bold shadow-sm"
                    [ngClass]="statusBadgeClass(eq.status)">
                {{ shortStatus(eq.status) }}
              </span>
            </div>

            <div class="p-4 flex-1 flex flex-col space-y-2">
              <h3 class="font-display text-base font-bold text-[#292044] leading-snug">
                {{ eq.nameFr }}
              </h3>
              <p class="text-xs text-[#6E6288] line-clamp-2 flex-1">{{ eq.shortDescFr }}</p>
              <div class="pt-2 border-t border-[#59358F]/10 flex items-center justify-between gap-2">
                <span class="text-[10px] text-[#4B8B59] font-semibold truncate">{{ eq.serviceNameFr }}</span>
                <button type="button" (click)="activeItem.set(eq); $event.stopPropagation()"
                        class="shrink-0 text-xs font-semibold text-[#59358F] hover:underline">
                  Voir les détails →
                </button>
              </div>
            </div>
          </article>
        }
      </div>

      <!-- Equipment Detail Modal -->
      @if (activeItem(); as eq) {
        <div class="fixed inset-0 z-50 bg-[#292044]/55 backdrop-blur-sm flex items-end sm:items-center justify-center p-0 sm:p-4"
             (click)="activeItem.set(null)">
          <div class="bg-white w-full sm:max-w-2xl max-h-[92vh] overflow-y-auto rounded-t-[2rem] sm:rounded-[2rem] shadow-2xl fade-in-up"
               (click)="$event.stopPropagation()">
            <div class="relative h-56 sm:h-64 bg-[#F3EDFC] overflow-hidden">
              <img [src]="eq.image" [alt]="eq.nameFr"
                   (error)="onImgError($event)"
                   class="w-full h-full object-cover">
              <div class="absolute inset-0 bg-gradient-to-t from-[#292044]/75 via-[#292044]/20 to-transparent"></div>
              <button type="button" (click)="activeItem.set(null)" aria-label="Fermer"
                      class="absolute top-4 end-4 w-10 h-10 rounded-full bg-white/95 text-[#292044] font-bold shadow">
                ✕
              </button>
              <div class="absolute bottom-4 start-5 end-5 text-white space-y-1.5">
                <div class="flex flex-wrap items-center gap-2">
                  <span class="px-2.5 py-0.5 rounded-full bg-white/20 backdrop-blur text-[11px] font-bold">
                    {{ eq.categoryLabelFr }}
                  </span>
                  <span class="px-2.5 py-0.5 rounded-full text-[11px] font-bold"
                        [ngClass]="statusBadgeClass(eq.status)">
                    {{ eq.statusLabelFr }}
                  </span>
                </div>
                <h2 class="font-display text-2xl sm:text-3xl font-bold leading-tight">{{ eq.nameFr }}</h2>
                <p class="text-xs text-[#E9DDF7]">{{ eq.nameEn }} · {{ eq.nameAr }}</p>
              </div>
            </div>

            <div class="p-6 space-y-4">
              <p class="text-[11px] italic text-[#6E6288]">{{ eq.imageCaptionFr }}</p>

              <div class="p-3.5 rounded-2xl border text-xs" [ngClass]="statusPanelClass(eq.status)">
                <strong>Statut réel : {{ eq.statusLabelFr }}</strong> — {{ eq.statusDetailFr }}
              </div>

              <div class="space-y-1">
                <h3 class="font-display text-base font-bold text-[#292044]">Fonction</h3>
                <p class="text-sm text-[#292044] leading-relaxed">{{ eq.functionFr }}</p>
              </div>

              <div class="grid sm:grid-cols-2 gap-4">
                <div class="p-4 rounded-2xl bg-[#F3EDFC]/65 border border-[#59358F]/10 space-y-1.5">
                  <h3 class="font-display text-base font-bold text-[#59358F]">Comment ça fonctionne</h3>
                  <p class="text-xs text-[#292044] leading-relaxed">{{ eq.howItWorksFr }}</p>
                </div>

                <div class="p-4 rounded-2xl bg-[#EAF5EC]/70 border border-[#4B8B59]/20 space-y-1.5">
                  <h3 class="font-display text-base font-bold text-[#2F6A3C]">Utilité au jardin</h3>
                  <p class="text-xs text-[#292044] leading-relaxed">{{ eq.gardenUsefulnessFr }}</p>
                </div>
              </div>

              <div class="p-4 rounded-2xl bg-white border border-[#59358F]/15 space-y-2">
                <h3 class="font-display text-base font-bold text-[#292044]">Avantages</h3>
                <ul class="space-y-1.5 text-xs text-[#292044]">
                  @for (adv of eq.advantagesFr; track adv) {
                    <li class="flex gap-2"><span class="text-[#4B8B59] font-bold">✓</span><span>{{ adv }}</span></li>
                  }
                </ul>
              </div>

              <div class="p-4 rounded-2xl bg-[#F3EDFC]/45 border border-[#59358F]/10 space-y-1 text-xs">
                <p class="font-bold text-[#59358F]">Communication avec l’application Morning Glory</p>
                <p class="text-[#292044]">{{ eq.communicationFr }}</p>
              </div>

              <div class="flex flex-wrap items-center gap-3 pt-2 border-t border-[#59358F]/10">
                <button type="button" (click)="onRequestService(eq)" class="mg-btn-primary flex-1 text-sm">
                  Service associé : {{ eq.serviceNameFr }} →
                </button>
                <button type="button" (click)="activeItem.set(null)" class="mg-btn-outline text-sm">
                  Fermer
                </button>
              </div>
            </div>
          </div>
        </div>
      }
    </section>
  `
})
export class EquipmentSectionComponent {
  @Input() audience: 'PUBLIC' | 'B2C' | 'B2B' = 'PUBLIC';
  @Output() serviceRequested = new EventEmitter<string>();

  readonly categories = EQUIPMENT_CATEGORIES;
  readonly selectedCategory = signal<'' | EquipmentCategory>('');
  readonly activeItem = signal<EquipmentItem | null>(null);

  readonly filteredItems = computed(() => {
    const cat = this.selectedCategory();
    return cat ? EQUIPMENT_CATALOG.filter((e) => e.category === cat) : EQUIPMENT_CATALOG;
  });

  onImgError(event: Event): void {
    const img = event.target as HTMLImageElement;
    if (img && !img.src.endsWith('plant-placeholder.svg')) {
      img.src = '/assets/images/plant-placeholder.svg';
    }
  }

  shortStatus(s: EquipmentItem['status']): string {
    if (s === 'UTILISE') return 'Intégré';
    if (s === 'TESTE') return 'Testé';
    return 'Proposé';
  }

  statusBadgeClass(s: EquipmentItem['status']): string {
    if (s === 'UTILISE') return 'bg-[#EAF5EC] text-[#2F6A3C]';
    if (s === 'TESTE') return 'bg-[#E9DDF7] text-[#59358F]';
    return 'bg-[#FBF2D6] text-[#6A5010]';
  }

  statusPanelClass(s: EquipmentItem['status']): string {
    if (s === 'UTILISE') return 'bg-[#EAF5EC]/70 border-[#4B8B59]/25 text-[#2F6A3C]';
    if (s === 'TESTE') return 'bg-[#F3EDFC] border-[#59358F]/20 text-[#59358F]';
    return 'bg-[#FBF2D6]/60 border-[#D9B24C]/40 text-[#6A5010]';
  }

  onRequestService(eq: EquipmentItem): void {
    this.activeItem.set(null);
    this.serviceRequested.emit(eq.serviceCode);
  }
}
