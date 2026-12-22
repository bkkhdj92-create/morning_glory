import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AuthService } from '../../../core/services/auth.service';
import { TranslationService } from '../../../core/services/translation.service';
import {
  AiModelStatusDto,
  BotanicalDiseaseDto,
  BotanicalPlantDetailDto,
  CameraDiagnosisResponse,
  DiagnosisHistoryDto,
  GardenDto,
  PlantExtrasDto,
  PlantV2SummaryDto
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

interface SymptomOption {
  id: string;
  label: string;
  keywords: string[];
}

@Component({
  selector: 'app-plant-analysis',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div>
        <span class="mg-pill bg-[#FBF2D6] text-[#6A5010] mb-2">Transparence IA · Aucun diagnostic inventé</span>
        <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'CLIENT.CAMERA_DIAGNOSIS' | translate }}</h1>
        <p class="text-sm text-[#6E6288] mt-1">
          Sélectionnez une plante du catalogue, utilisez l'aide informative par symptômes ou téléversez une photo de référence pour vérifier l'état réel des modèles IA.
        </p>
      </div>

      @if (globalError()) {
        <div class="p-4 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm flex flex-wrap items-center justify-between gap-2">
          <span>⚠️ {{ globalError() }}</span>
          <button type="button" (click)="reloadAll()" class="text-xs font-bold underline">Réessayer</button>
        </div>
      }

      <!-- Permanent Disclaimer -->
      <div class="p-3.5 rounded-2xl bg-[#F3EDFC] border border-[#59358F]/15 text-xs text-[#292044]">
        ℹ️ <strong>Orientation informative :</strong> cette page ne remplace ni un diagnostic d'expert agronome ni l'avis d'un médecin/allergologue. Tant qu'aucun modèle de vision n'est actif en base, aucun résultat IA n'est inventé.
      </div>

      <!-- Mode 1: Guided Symptom Questionnaire -->
      <div class="mg-card p-6 space-y-4">
        <div class="flex flex-wrap items-center justify-between gap-2">
          <div>
            <h2 class="font-display text-2xl font-bold text-[#292044]">🧭 Aide à l'identification par symptômes</h2>
            <p class="text-xs text-[#6E6288]">Cochez les signes observés pour classer les maladies/carences possibles à partir de PostgreSQL.</p>
          </div>
          @if (selectedSymptoms().size > 0) {
            <button type="button" (click)="clearSymptoms()" class="text-xs font-semibold text-red-600 hover:underline">
              Effacer la sélection
            </button>
          }
        </div>

        <div class="flex flex-wrap gap-2">
          @for (sym of symptomOptions; track sym.id) {
            <button type="button" (click)="toggleSymptom(sym.id)"
                    [class]="selectedSymptoms().has(sym.id)
                      ? 'px-3.5 py-2 rounded-full text-xs font-semibold bg-[#59358F] text-white shadow-sm transition'
                      : 'px-3.5 py-2 rounded-full text-xs font-semibold bg-[#F3EDFC] text-[#292044] hover:bg-[#E9DDF7] transition'">
              {{ selectedSymptoms().has(sym.id) ? '✓ ' : '+ ' }}{{ sym.label }}
            </button>
          }
        </div>

        @if (selectedSymptoms().size > 0) {
          <div class="pt-2 space-y-3">
            <p class="text-xs font-bold text-[#59358F]">
              Pistes possibles ({{ matchedDiseases().length }} résultat(s)) — orientation informative, pas un diagnostic expert :
            </p>
            @if (matchedDiseases().length === 0) {
              <p class="text-xs text-[#6E6288] p-3 rounded-xl bg-[#F3EDFC]/50">
                Aucune correspondance exacte trouvée dans la base pour cette combinaison de symptômes. Essayez de modifier votre sélection ou demandez une visite terrain.
              </p>
            } @else {
              <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-3">
                @for (m of matchedDiseases().slice(0, 6); track m.disease.id) {
                  <button type="button" (click)="selectedDisease.set(m.disease)"
                          class="text-start p-4 rounded-2xl bg-[#F3EDFC]/60 hover:bg-[#E9DDF7] border border-[#59358F]/15 space-y-1.5 transition">
                    <div class="flex items-start justify-between gap-2">
                      <span class="font-bold text-sm text-[#292044]">{{ m.disease.nameFr }}</span>
                      <span class="px-2 py-0.5 rounded-full bg-white text-[10px] font-bold text-[#59358F] shrink-0">
                        {{ m.hits }} indice(s)
                      </span>
                    </div>
                    <p class="text-[11px] text-[#6E6288] line-clamp-2">{{ m.disease.warningSigns || m.disease.descriptionFr }}</p>
                    <p class="text-[10px] font-semibold text-[#4B8B59]">Gravité : {{ m.disease.severityLevel }} · Voir fiche →</p>
                  </button>
                }
              </div>
            }
          </div>
        }
      </div>

      <!-- Mode 2: Catalog Plant Sheet Picker -->
      <div class="mg-card p-6 space-y-4">
        <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-3">
          <div>
            <h2 class="font-display text-xl font-bold text-[#292044]">🌿 Consulter une plante du catalogue</h2>
            <p class="text-xs text-[#6E6288]">Choisissez une espèce pour consulter ses besoins, ses maladies courantes et ses précautions santé.</p>
          </div>
          <div class="flex gap-2 w-full sm:w-auto">
            <select [(ngModel)]="selectedPlantId" (ngModelChange)="onSelectPlant($event)" class="mg-input py-2 min-h-[40px] text-xs flex-1 sm:w-64">
              <option [ngValue]="null">Sélectionner une plante...</option>
              @for (p of catalogPlants(); track p.id) {
                <option [ngValue]="p.id">{{ i18n.pick(p.nameFr, p.nameAr, p.nameEn) }}</option>
              }
            </select>
          </div>
        </div>

        @if (loadingPlant()) {
          <p class="text-xs text-[#6E6288]">Chargement de la fiche plante...</p>
        }

        @if (selectedPlantDetail(); as pd) {
          <div class="p-4 rounded-2xl bg-[#EAF5EC]/55 border border-[#4B8B59]/20 space-y-3">
            <div class="flex flex-wrap items-start justify-between gap-2">
              <div>
                <h3 class="font-display text-lg font-bold text-[#292044]">{{ i18n.pick(pd.nameFr, pd.nameAr, pd.nameEn) }}</h3>
                <p class="text-xs italic text-[#6E6288]">{{ pd.scientificName }} · Eau : {{ pd.waterNeed }} · Soleil : {{ pd.sunLevel || 'Variable' }}</p>
              </div>
              <span class="mg-pill bg-white text-[#4B8B59] text-[10px]">{{ pd.diseases.length }} maladie(s) documentée(s)</span>
            </div>
            @if (pd.maintenanceInstructions) {
              <p class="text-xs text-[#292044]"><strong>Entretien :</strong> {{ pd.maintenanceInstructions }}</p>
            }
            @if (selectedPlantExtras()?.precautions?.length) {
              <div class="p-3 rounded-xl bg-red-50 border border-red-200 text-xs text-red-800 space-y-1">
                <p class="font-bold">⚠️ Précautions santé :</p>
                @for (pr of selectedPlantExtras()!.precautions; track pr.id) {
                  <p>• <strong>{{ pr.precautionType }} ({{ pr.severity }})</strong> : {{ i18n.pick(pr.noteFr, pr.noteAr, pr.noteEn) }}</p>
                }
              </div>
            }
            @if (pd.diseases.length) {
              <div class="flex flex-wrap gap-2">
                @for (dis of pd.diseases; track dis.id) {
                  <button type="button" (click)="selectedDisease.set(dis)"
                          class="px-3 py-1 rounded-full bg-white text-xs font-semibold text-[#59358F] border border-[#59358F]/15 hover:bg-[#F3EDFC]">
                    🔬 {{ dis.nameFr }}
                  </button>
                }
              </div>
            }
          </div>
        }
      </div>

      <!-- Mode 3: Upload Photo & Real AI Model Status -->
      <div class="grid lg:grid-cols-12 gap-6">
        <div class="lg:col-span-5 mg-card p-6 space-y-4">
          <div class="relative rounded-3xl overflow-hidden border-2 border-[#E9DDF7] aspect-[4/3] bg-[#F3EDFC]">
            <img [src]="previewUrl() || '/assets/images/plant-hydrangea.jpg'"
                 alt="Aperçu plante"
                 class="w-full h-full object-cover">
            <div class="absolute inset-6 pointer-events-none">
              <div class="absolute top-0 start-0 w-7 h-7 border-t-[3px] border-s-[3px] border-white rounded-tl-xl"></div>
              <div class="absolute top-0 end-0 w-7 h-7 border-t-[3px] border-e-[3px] border-white rounded-tr-xl"></div>
              <div class="absolute bottom-0 start-0 w-7 h-7 border-b-[3px] border-s-[3px] border-white rounded-bl-xl"></div>
              <div class="absolute bottom-0 end-0 w-7 h-7 border-b-[3px] border-e-[3px] border-white rounded-br-xl"></div>
            </div>
            @if (!previewUrl()) {
              <span class="absolute bottom-3 start-3 px-3 py-1 rounded-full bg-black/55 text-white text-[11px] font-medium">
                Aperçu d'illustration · Choisissez votre photo
              </span>
            }
          </div>

          <div class="space-y-3">
            @if (gardens().length > 0) {
              <div>
                <label class="block text-xs font-semibold text-[#6E6288] mb-1">Jardin associé</label>
                <select [(ngModel)]="selectedGardenId" class="mg-input py-2 min-h-[42px]">
                  @for (g of gardens(); track g.id) {
                    <option [ngValue]="g.id">{{ g.name }}</option>
                  }
                </select>
              </div>
            }

            <label class="mg-btn-primary w-full cursor-pointer text-sm">
              📷 Téléverser une photo de référence
              <input type="file" accept="image/*" capture="environment" (change)="onFileSelected($event)" class="hidden">
            </label>

            @if (selectedFile()) {
              <button type="button" (click)="submitAnalysis()" [disabled]="analyzing() || !selectedGardenId" class="mg-btn-green w-full text-sm">
                {{ analyzing() ? 'Vérification du modèle IA...' : 'Vérifier avec le serveur' }}
              </button>
              @if (!selectedGardenId) {
                <p class="text-[11px] text-[#6E6288]">Créez d'abord un jardin dans « Mon Jardin » pour enregistrer la vérification en historique.</p>
              }
            }
          </div>

          @if (uploadError()) {
            <div class="p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs">
              ⚠️ {{ uploadError() }}
            </div>
          }

          @if (result(); as res) {
            <div class="p-4 rounded-2xl bg-[#FBF2D6]/60 border border-[#D9B24C]/50 space-y-2">
              <div class="flex items-center justify-between gap-2">
                <span class="font-bold text-sm text-[#6A5010]">⚠️ {{ res.healthLabel }}</span>
                <span class="px-2.5 py-0.5 rounded-full bg-white text-[11px] font-bold text-[#6A5010]">{{ res.status }}</span>
              </div>
              <p class="text-xs font-semibold text-[#292044]">{{ res.detectedCondition }}</p>
              <p class="text-xs text-[#292044] leading-relaxed">{{ res.treatmentAdvice }}</p>
              <a [routerLink]="auth.isPro() ? '/b2b/requests' : '/b2c/services'" class="mg-btn-secondary text-xs w-full mt-2 py-2">
                Demander l'avis d'un expert terrain →
              </a>
            </div>
          }
        </div>

        <!-- Real AI Model Status + History -->
        <div class="lg:col-span-7 space-y-5">
          <div class="mg-card p-6 space-y-4">
            <div class="flex items-center justify-between gap-2">
              <h2 class="font-display text-xl font-bold text-[#292044]">État réel des modèles IA (PostgreSQL)</h2>
              <span class="mg-pill bg-[#F3EDFC] text-[#59358F]">table ai_models</span>
            </div>

            @if (loadingModels()) {
              <p class="text-sm text-[#6E6288]">Vérification des modèles enregistrés...</p>
            } @else if (aiModels().length === 0) {
              <p class="text-sm text-[#6E6288]">Aucun modèle IA enregistré actuellement.</p>
            } @else {
              <div class="space-y-3">
                @for (m of aiModels(); track m.id) {
                  <div class="p-4 rounded-2xl border border-[#59358F]/10 bg-[#F3EDFC]/45 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
                    <div>
                      <p class="font-semibold text-sm text-[#292044]">{{ m.name }}</p>
                      <p class="text-xs text-[#6E6288]">{{ m.code }} · {{ m.provider }} · {{ m.task }}</p>
                      @if (m.notes) {
                        <p class="text-[11px] text-[#6E6288] mt-1">{{ m.notes }}</p>
                      }
                    </div>
                    <span class="mg-pill shrink-0" [class]="m.isActive ? 'bg-[#EAF5EC] text-[#4B8B59]' : 'bg-red-50 text-red-700'">
                      {{ m.isActive ? '● ACTIF' : '● INACTIF' }}
                    </span>
                  </div>
                }
              </div>
            }

            <div class="p-4 rounded-2xl bg-[#F3EDFC] border border-[#59358F]/15 text-xs text-[#292044] leading-relaxed">
              <strong>Transparence :</strong> conformément à <code>docs/AI_SCANNER.md</code>, tant qu'aucun modèle entraîné (<code>is_active = TRUE</code>) n'est connecté, l'application renvoie honnêtement <code>MODEL_UNAVAILABLE</code>.
            </div>
          </div>

          <div class="mg-card p-6 space-y-3">
            <h3 class="font-display text-lg font-bold text-[#292044]">Historique de mes vérifications ({{ history().length }})</h3>
            @if (loadingHistory()) {
              <p class="text-sm text-[#6E6288]">Chargement de l'historique...</p>
            } @else if (history().length === 0) {
              <p class="text-sm text-[#6E6288]">Aucune photo vérifiée pour le moment.</p>
            } @else {
              <div class="space-y-2.5 max-h-60 overflow-y-auto">
                @for (h of history(); track h.id) {
                  <div class="p-3 rounded-2xl bg-[#F3EDFC]/50 border border-[#59358F]/10 flex items-center justify-between gap-3 text-xs">
                    <div class="min-w-0">
                      <p class="font-semibold text-[#292044] truncate">{{ h.diagnosisResult }}</p>
                      <p class="text-[#6E6288]">{{ h.imageUrl }} · {{ h.diagnosisDate | date:'short' }}</p>
                    </div>
                    <span class="mg-pill bg-[#FBF2D6] text-[#6A5010] shrink-0">{{ h.status }}</span>
                  </div>
                }
              </div>
            }
          </div>
        </div>
      </div>

      <!-- Searchable Reference Guide: Real Diseases from PostgreSQL -->
      <div class="mg-card p-6 space-y-4">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <h2 class="font-display text-2xl font-bold text-[#292044]">Guide des maladies & ravageurs ({{ diseases().length }})</h2>
            <p class="text-xs text-[#6E6288]">Données réelles issues de PostgreSQL (symptômes, causes, solutions et prévention).</p>
          </div>
          <input [(ngModel)]="diseaseQuery" (ngModelChange)="loadDiseases()" placeholder="🔍 Rechercher oïdium, puceron, rouille..."
                 class="mg-input sm:w-80 py-2 min-h-[42px]">
        </div>

        @if (loadingDiseases()) {
          <p class="text-sm text-[#6E6288]">Chargement du guide des maladies...</p>
        } @else if (diseases().length === 0) {
          <p class="text-sm text-[#6E6288]">Aucune maladie trouvée.</p>
        } @else {
          <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-4">
            @for (dis of diseases(); track dis.id) {
              <article class="p-5 rounded-2xl bg-[#F3EDFC]/45 border border-[#59358F]/10 flex flex-col gap-2 cursor-pointer hover:bg-[#F3EDFC] transition"
                       (click)="selectedDisease.set(dis)">
                <div class="flex items-start justify-between gap-2">
                  <div>
                    <h3 class="font-display text-base font-bold text-[#292044]">{{ dis.nameFr }}</h3>
                    <p class="text-[11px] italic text-[#6E6288]">{{ dis.nameAr }} · {{ dis.diseaseType }}</p>
                  </div>
                  <span class="px-2 py-0.5 rounded-full text-[10px] font-bold shrink-0"
                        [class]="dis.severityLevel === 'CRITICAL' || dis.severityLevel === 'HIGH' ? 'bg-red-100 text-red-700' : 'bg-[#FBF2D6] text-[#6A5010]'">
                    {{ dis.severityLevel }}
                  </span>
                </div>
                <p class="text-xs text-[#6E6288] line-clamp-2 flex-1">{{ dis.descriptionFr }}</p>
                <p class="text-[11px] font-semibold text-[#59358F]">Voir symptômes & conseils →</p>
              </article>
            }
          </div>
        }
      </div>

      <!-- Disease Detail Modal -->
      @if (selectedDisease(); as dis) {
        <div class="fixed inset-0 z-50 bg-[#292044]/55 backdrop-blur-sm flex items-center justify-center p-4" (click)="selectedDisease.set(null)">
          <div class="bg-white rounded-[2rem] max-w-2xl w-full max-h-[88vh] overflow-y-auto p-6 sm:p-8 space-y-5 shadow-2xl fade-in-up" (click)="$event.stopPropagation()">
            <div class="flex items-start justify-between gap-3">
              <div>
                <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">{{ dis.diseaseType }} · {{ dis.severityLevel }}</span>
                <h2 class="font-display text-2xl font-bold text-[#292044]">{{ dis.nameFr }}</h2>
                <p class="text-sm text-[#6E6288] italic">{{ dis.nameAr }} @if (dis.scientificName) { · {{ dis.scientificName }} }</p>
              </div>
              <button (click)="selectedDisease.set(null)" class="w-9 h-9 rounded-full bg-[#F3EDFC] text-[#59358F] font-bold">✕</button>
            </div>

            <p class="text-sm text-[#292044]">{{ dis.descriptionFr }}</p>

            @if (dis.symptoms?.length) {
              <div class="p-4 rounded-2xl bg-[#F3EDFC]/55">
                <h4 class="font-bold text-sm text-[#59358F] mb-2">Symptômes à observer</h4>
                <ul class="list-disc ps-5 text-xs text-[#292044] space-y-1">
                  @for (s of dis.symptoms; track s) { <li>{{ s }}</li> }
                </ul>
              </div>
            }

            @if (dis.solutions?.length) {
              <div class="p-4 rounded-2xl bg-[#EAF5EC]/65">
                <h4 class="font-bold text-sm text-[#2F6A3C] mb-2">Solutions recommandées</h4>
                <div class="space-y-2">
                  @for (sol of dis.solutions; track sol.description) {
                    <p class="text-xs text-[#292044]">
                      <strong class="text-[#2F6A3C]">[{{ sol.solutionType }}]</strong> {{ sol.description }}
                    </p>
                  }
                </div>
              </div>
            }

            @if (dis.preventions?.length) {
              <div class="p-4 rounded-2xl bg-[#FBF2D6]/50">
                <h4 class="font-bold text-sm text-[#6A5010] mb-2">Prévention</h4>
                <ul class="list-disc ps-5 text-xs text-[#292044] space-y-1">
                  @for (p of dis.preventions; track p) { <li>{{ p }}</li> }
                </ul>
              </div>
            }
          </div>
        </div>
      }
    </div>
  `
})
export class PlantAnalysisComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);

  readonly gardens = signal<GardenDto[]>([]);
  readonly aiModels = signal<AiModelStatusDto[]>([]);
  readonly history = signal<DiagnosisHistoryDto[]>([]);
  readonly allDiseases = signal<BotanicalDiseaseDto[]>([]);
  readonly diseases = signal<BotanicalDiseaseDto[]>([]);
  readonly catalogPlants = signal<PlantV2SummaryDto[]>([]);
  readonly selectedPlantDetail = signal<BotanicalPlantDetailDto | null>(null);
  readonly selectedPlantExtras = signal<PlantExtrasDto | null>(null);
  readonly selectedDisease = signal<BotanicalDiseaseDto | null>(null);
  readonly selectedFile = signal<File | null>(null);
  readonly previewUrl = signal<string | null>(null);
  readonly result = signal<CameraDiagnosisResponse | null>(null);

  readonly selectedSymptoms = signal<Set<string>>(new Set());
  readonly loadingModels = signal(true);
  readonly loadingHistory = signal(true);
  readonly loadingDiseases = signal(true);
  readonly loadingPlant = signal(false);
  readonly analyzing = signal(false);
  readonly globalError = signal('');
  readonly uploadError = signal('');

  selectedGardenId?: number;
  selectedPlantId: number | null = null;
  diseaseQuery = '';

  readonly symptomOptions: SymptomOption[] = [
    { id: 'yellow', label: 'Feuilles jaunes', keywords: ['jaun', 'chloros', 'pâl', 'decolor'] },
    { id: 'spots', label: 'Taches brunes / noires / orange', keywords: ['tache', 'rouille', 'noir', 'brun', 'nécros'] },
    { id: 'powder', label: 'Dépôt blanc / poudreux', keywords: ['blanc', 'poudr', 'duvet', 'oïdium', 'oidium', 'mildiou'] },
    { id: 'wilt', label: 'Flétrissement / dessèchement', keywords: ['flétr', 'dessèch', 'sec', 'ramoll', 'fan'] },
    { id: 'insects', label: 'Petits insectes visibles', keywords: ['puceron', 'insect', 'cochenille', 'mouche', 'thrips', 'larve', 'aleurode'] },
    { id: 'web', label: 'Fines toiles / acariens', keywords: ['toile', 'acarien', 'araignée'] },
    { id: 'rot', label: 'Pourriture / moisissure', keywords: ['pourri', 'moisiss', 'botrytis', 'champignon', 'collet'] },
    { id: 'curl', label: 'Feuilles enroulées / déformées', keywords: ['enroul', 'déform', 'cloque', 'recroquevill'] },
    { id: 'slow', label: 'Croissance lente / chute', keywords: ['croissance', 'chute', 'affaibl', 'carence', 'nano'] }
  ];

  readonly matchedDiseases = computed(() => {
    const active = Array.from(this.selectedSymptoms());
    if (active.length === 0) return [];
    const options = this.symptomOptions.filter((o) => active.includes(o.id));
    return this.allDiseases()
      .map((disease) => {
        const haystack = [
          disease.nameFr,
          disease.descriptionFr,
          disease.warningSigns,
          ...(disease.symptoms ?? [])
        ]
          .filter(Boolean)
          .join(' ')
          .toLowerCase();
        const hits = options.filter((o) => o.keywords.some((kw) => haystack.includes(kw))).length;
        return { disease, hits };
      })
      .filter((item) => item.hits > 0)
      .sort((a, b) => b.hits - a.hits);
  });

  ngOnInit(): void {
    this.reloadAll();
  }

  reloadAll(): void {
    this.globalError.set('');
    this.api.getGardens().subscribe({
      next: (gs) => {
        this.gardens.set(gs);
        if (gs.length > 0 && !this.selectedGardenId) this.selectedGardenId = gs[0].id;
      },
      error: () => this.globalError.set('Impossible de charger vos jardins.')
    });
    this.api.getBotanicalPlantsV2({ lang: this.i18n.currentLang() }).subscribe({
      next: (list) => this.catalogPlants.set(list),
      error: () => {}
    });
    this.loadModels();
    this.loadHistory();
    this.loadDiseases(true);
  }

  loadModels(): void {
    this.loadingModels.set(true);
    this.api.getAiModelsStatus().subscribe({
      next: (m) => {
        this.aiModels.set(m);
        this.loadingModels.set(false);
      },
      error: () => {
        this.loadingModels.set(false);
        this.globalError.set('Impossible de vérifier le statut des modèles IA.');
      }
    });
  }

  loadHistory(): void {
    this.loadingHistory.set(true);
    this.api.getDiagnosisHistory().subscribe({
      next: (h) => {
        this.history.set(h);
        this.loadingHistory.set(false);
      },
      error: () => {
        this.loadingHistory.set(false);
        this.globalError.set('Impossible de charger l’historique des vérifications.');
      }
    });
  }

  loadDiseases(storeAll = false): void {
    this.loadingDiseases.set(true);
    this.api.getBotanicalDiseases(this.diseaseQuery || undefined).subscribe({
      next: (d) => {
        this.diseases.set(d);
        if (storeAll || !this.diseaseQuery) this.allDiseases.set(d);
        this.loadingDiseases.set(false);
      },
      error: () => {
        this.loadingDiseases.set(false);
        this.globalError.set('Impossible de charger le guide des maladies.');
      }
    });
  }

  toggleSymptom(id: string): void {
    const next = new Set(this.selectedSymptoms());
    if (next.has(id)) next.delete(id);
    else next.add(id);
    this.selectedSymptoms.set(next);
  }

  clearSymptoms(): void {
    this.selectedSymptoms.set(new Set());
  }

  onSelectPlant(plantId: number | null): void {
    this.selectedPlantDetail.set(null);
    this.selectedPlantExtras.set(null);
    if (!plantId) return;
    this.loadingPlant.set(true);
    this.api.getBotanicalPlantDetail(plantId).subscribe({
      next: (d) => {
        this.selectedPlantDetail.set(d);
        this.loadingPlant.set(false);
      },
      error: () => {
        this.loadingPlant.set(false);
        this.globalError.set('Impossible de charger la fiche de cette plante.');
      }
    });
    this.api.getBotanicalPlantExtras(plantId).subscribe({
      next: (ex) => this.selectedPlantExtras.set(ex),
      error: () => {}
    });
  }

  onFileSelected(event: Event): void {
    const file = (event.target as HTMLInputElement).files?.[0];
    if (!file) return;
    this.uploadError.set('');
    this.selectedFile.set(file);
    this.result.set(null);
    const reader = new FileReader();
    reader.onload = () => this.previewUrl.set(reader.result as string);
    reader.readAsDataURL(file);
  }

  submitAnalysis(): void {
    const file = this.selectedFile();
    if (!file || !this.selectedGardenId) return;
    this.analyzing.set(true);
    this.uploadError.set('');
    this.api.analyzePlantImage(this.selectedGardenId, file).subscribe({
      next: (res) => {
        this.result.set(res);
        this.analyzing.set(false);
        this.loadHistory();
      },
      error: (err) => {
        this.analyzing.set(false);
        this.uploadError.set(
          err?.error?.message || 'Le serveur d’analyse est indisponible. Vérifiez que le backend Spring Boot est démarré.'
        );
      }
    });
  }
}
