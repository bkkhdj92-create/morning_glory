import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import {
  AiModelStatusDto,
  BotanicalDiseaseDto,
  CameraDiagnosisResponse,
  DiagnosisHistoryDto,
  GardenDto
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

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
          Téléversez une photo de plante et consultez l'état réel des modèles IA enregistrés en base ainsi que le guide officiel des 28 maladies.
        </p>
      </div>

      <!-- Main Upload & Preview Card (faithful to bottom-right mockup) -->
      <div class="grid lg:grid-cols-12 gap-6">
        <div class="lg:col-span-5 mg-card p-6 space-y-4">
          <div class="relative rounded-3xl overflow-hidden border-2 border-[#E9DDF7] aspect-[4/3] bg-[#F3EDFC]">
            <img [src]="previewUrl() || '/assets/images/plant-hydrangea.jpg'"
                 alt="Aperçu plante"
                 class="w-full h-full object-cover">
            <!-- Viewfinder corners matching mockup -->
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
              📷 Téléverser une photo de plante
              <input type="file" accept="image/*" capture="environment" (change)="onFileSelected($event)" class="hidden">
            </label>

            @if (selectedFile()) {
              <button (click)="submitAnalysis()" [disabled]="analyzing() || !selectedGardenId" class="mg-btn-green w-full text-sm">
                {{ analyzing() ? 'Vérification du modèle IA...' : 'Lancer la vérification d’analyse' }}
              </button>
            }
          </div>

          @if (result(); as res) {
            <div class="p-4 rounded-2xl bg-[#FBF2D6]/60 border border-[#D9B24C]/50 space-y-2">
              <div class="flex items-center justify-between gap-2">
                <span class="font-bold text-sm text-[#6A5010]">⚠️ {{ res.healthLabel }}</span>
                <span class="px-2.5 py-0.5 rounded-full bg-white text-[11px] font-bold text-[#6A5010]">{{ res.status }}</span>
              </div>
              <p class="text-xs font-semibold text-[#292044]">{{ res.detectedCondition }}</p>
              <p class="text-xs text-[#292044] leading-relaxed">{{ res.treatmentAdvice }}</p>
              <a routerLink="/app/gardeners" class="mg-btn-secondary text-xs w-full mt-2 py-2">
                Demander l'avis d'un jardinier terrain →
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

            <div class="p-4 rounded-2xl bg-[#F3EDFC] border border-[#59358F]/15 text-xs text-[#292044] leading-relaxed">
              <strong>Pourquoi aucun résultat n'est inventé ?</strong> Conformément à <code>docs/AI_SCANNER.md</code>, tant qu'aucun modèle de vision entraîné
              (ex. MobileNetV3/EfficientNet sur PlantVillage + PlantDoc) ni clé d'API d'identification n'est activé (<code>is_active = TRUE</code>),
              la plateforme enregistre honnêtement le statut <code>MODEL_UNAVAILABLE</code> dans <code>diagnosis_history</code> et vous oriente vers le guide vérifiable ci-dessous.
            </div>
          </div>

          <div class="mg-card p-6 space-y-3">
            <h3 class="font-display text-lg font-bold text-[#292044]">Historique de mes vérifications ({{ history().length }})</h3>
            @if (history().length === 0) {
              <p class="text-sm text-[#6E6288]">Aucune photo analysée pour le moment.</p>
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

      <!-- Searchable Reference Guide: 28 Real Diseases from PostgreSQL -->
      <div class="mg-card p-6 space-y-4">
        <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div>
            <h2 class="font-display text-2xl font-bold text-[#292044]">Guide des maladies & ravageurs ({{ diseases().length }})</h2>
            <p class="text-xs text-[#6E6288]">Données réelles issues de la base PostgreSQL (symptômes, causes, solutions et prévention).</p>
          </div>
          <input [(ngModel)]="diseaseQuery" (ngModelChange)="loadDiseases()" placeholder="🔍 Rechercher oïdium, puceron, rouille..."
                 class="mg-input sm:w-80 py-2 min-h-[42px]">
        </div>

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

  readonly gardens = signal<GardenDto[]>([]);
  readonly aiModels = signal<AiModelStatusDto[]>([]);
  readonly history = signal<DiagnosisHistoryDto[]>([]);
  readonly diseases = signal<BotanicalDiseaseDto[]>([]);
  readonly selectedDisease = signal<BotanicalDiseaseDto | null>(null);
  readonly selectedFile = signal<File | null>(null);
  readonly previewUrl = signal<string | null>(null);
  readonly result = signal<CameraDiagnosisResponse | null>(null);
  readonly analyzing = signal(false);

  selectedGardenId?: number;
  diseaseQuery = '';

  ngOnInit(): void {
    this.api.getGardens().subscribe((gs) => {
      this.gardens.set(gs);
      if (gs.length > 0) this.selectedGardenId = gs[0].id;
    });
    this.api.getAiModelsStatus().subscribe((m) => this.aiModels.set(m));
    this.loadHistory();
    this.loadDiseases();
  }

  loadHistory(): void {
    this.api.getDiagnosisHistory().subscribe((h) => this.history.set(h));
  }

  loadDiseases(): void {
    this.api.getBotanicalDiseases(this.diseaseQuery || undefined).subscribe((d) => this.diseases.set(d));
  }

  onFileSelected(event: Event): void {
    const file = (event.target as HTMLInputElement).files?.[0];
    if (!file) return;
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
    this.api.analyzePlantImage(this.selectedGardenId, file).subscribe({
      next: (res) => {
        this.result.set(res);
        this.analyzing.set(false);
        this.loadHistory();
      },
      error: () => this.analyzing.set(false)
    });
  }
}
