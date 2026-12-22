import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { BotanicalDiseaseDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-diseases',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-wrap items-center justify-between gap-3">
        <div>
          <h1 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">{{ 'ADMIN.DISEASES_TITLE' | translate }}</h1>
          <p class="text-xs text-[#6E6288]">Base PostgreSQL · {{ diseases().length }} fiche(s) maladie / ravageur</p>
        </div>
        <button (click)="startCreate()" class="mg-btn-primary text-xs">+ Ajouter une maladie</button>
      </div>

      <input [(ngModel)]="search" (ngModelChange)="load()" placeholder="🔍 Rechercher une maladie..." class="mg-input sm:w-80">

      @if (showForm()) {
        <form (ngSubmit)="save()" #df="ngForm" class="mg-card p-6 grid sm:grid-cols-3 gap-4">
          <input [(ngModel)]="form.code" name="code" required [disabled]="!!editingId" placeholder="CODE_UNIQUE" class="mg-input">
          <input [(ngModel)]="form.nameFr" name="nameFr" required placeholder="Nom (FR)" class="mg-input">
          <input [(ngModel)]="form.nameAr" name="nameAr" required placeholder="Nom (AR)" class="mg-input">
          <select [(ngModel)]="form.diseaseType" name="diseaseType" class="mg-input">
            <option value="FUNGAL">FUNGAL</option>
            <option value="OOMYCETE">OOMYCETE</option>
            <option value="BACTERIAL">BACTERIAL</option>
            <option value="VIRAL">VIRAL</option>
            <option value="PEST_INSECT">PEST_INSECT</option>
            <option value="PEST_MITE">PEST_MITE</option>
            <option value="PHYSIOLOGICAL">PHYSIOLOGICAL</option>
          </select>
          <select [(ngModel)]="form.severityLevel" name="severityLevel" class="mg-input">
            <option value="LOW">LOW</option>
            <option value="MEDIUM">MEDIUM</option>
            <option value="HIGH">HIGH</option>
            <option value="CRITICAL">CRITICAL</option>
          </select>
          <input [(ngModel)]="form.scientificName" name="scientificName" placeholder="Nom scientifique" class="mg-input">
          <textarea [(ngModel)]="form.descriptionFr" name="descriptionFr" required rows="2" placeholder="Description FR" class="mg-input sm:col-span-2"></textarea>
          <input [(ngModel)]="form.warningSigns" name="warningSigns" required placeholder="Signes d'alerte" class="mg-input">
          <div class="sm:col-span-3 flex gap-3">
            <button type="submit" [disabled]="!df.valid" class="mg-btn-primary text-sm">Enregistrer</button>
            <button type="button" (click)="showForm.set(false)" class="mg-btn-outline text-sm">Annuler</button>
          </div>
        </form>
      }

      <div class="mg-card overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-sm">
            <thead class="bg-[#F3EDFC] text-[#59358F] text-xs uppercase">
              <tr>
                <th class="px-5 py-3 text-start">Maladie</th>
                <th class="px-5 py-3 text-start">Type</th>
                <th class="px-5 py-3 text-start">Gravité</th>
                <th class="px-5 py-3 text-start">Plantes liées</th>
                <th class="px-5 py-3 text-start">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-[#59358F]/10">
              @for (d of diseases(); track d.id) {
                <tr class="hover:bg-[#F3EDFC]/40">
                  <td class="px-5 py-3.5">
                    <p class="font-semibold text-[#292044]">{{ d.nameFr }}</p>
                    <p class="text-xs text-[#6E6288]">{{ d.nameAr }} · {{ d.code }}</p>
                  </td>
                  <td class="px-5 py-3.5 text-xs">{{ d.diseaseType }}</td>
                  <td class="px-5 py-3.5">
                    <span class="mg-pill text-[10px]"
                          [class]="d.severityLevel === 'CRITICAL' || d.severityLevel === 'HIGH' ? 'bg-red-100 text-red-700' : 'bg-[#FBF2D6] text-[#6A5010]'">
                      {{ d.severityLevel }}
                    </span>
                  </td>
                  <td class="px-5 py-3.5 text-xs">{{ d.affectedPlantsCount ?? 0 }}</td>
                  <td class="px-5 py-3.5 space-x-3 text-xs font-semibold">
                    <button (click)="edit(d)" class="text-[#59358F] hover:underline">Modifier</button>
                    <button (click)="remove(d.id)" class="text-red-600 hover:underline">Supprimer</button>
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
export class AdminDiseasesComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly diseases = signal<BotanicalDiseaseDto[]>([]);
  readonly showForm = signal(false);

  search = '';
  editingId?: number;
  form: Partial<BotanicalDiseaseDto> = this.empty();

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getAdminDiseases(this.search || undefined).subscribe((list) => this.diseases.set(list));
  }

  startCreate(): void {
    this.editingId = undefined;
    this.form = this.empty();
    this.showForm.set(true);
  }

  edit(d: BotanicalDiseaseDto): void {
    this.editingId = d.id;
    this.form = { ...d };
    this.showForm.set(true);
  }

  save(): void {
    const obs = this.editingId
      ? this.api.updateAdminDisease(this.editingId, this.form)
      : this.api.createAdminDisease(this.form);
    obs.subscribe(() => {
      this.showForm.set(false);
      this.load();
    });
  }

  remove(id: number): void {
    if (!confirm('Supprimer cette fiche maladie ?')) return;
    this.api.deleteAdminDisease(id).subscribe(() => this.load());
  }

  private empty(): Partial<BotanicalDiseaseDto> {
    return {
      code: '',
      nameFr: '',
      nameAr: '',
      scientificName: '',
      diseaseType: 'FUNGAL',
      severityLevel: 'MEDIUM',
      descriptionFr: '',
      warningSigns: ''
    };
  }
}
