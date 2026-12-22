import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { SaveServiceRequest, ServiceDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-services',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">{{ 'ADMIN.SERVICES_TITLE' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">Créez et gérez les services B2C / B2B (PostgreSQL · FR / AR / EN).</p>
        </div>
        <button (click)="startCreate()" class="mg-btn-primary text-sm">+ Nouveau service</button>
      </div>

      @if (toast()) {
        <div class="p-3 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium">✓ {{ toast() }}</div>
      }
      @if (errorMsg()) {
        <div class="p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm">{{ errorMsg() }}</div>
      }

      @if (showForm()) {
        <form (ngSubmit)="save()" #sf="ngForm" class="mg-card p-6 space-y-4">
          <h2 class="font-display text-xl font-bold text-[#292044]">{{ editingId() ? 'Modifier le service' : 'Créer un service' }}</h2>
          <div class="grid sm:grid-cols-4 gap-3">
            <input [(ngModel)]="form.code" name="code" required placeholder="CODE_UNIQUE" class="mg-input">
            <select [(ngModel)]="form.targetAudience" name="targetAudience" required class="mg-input">
              <option value="B2C">B2C (Particuliers)</option>
              <option value="B2B">B2B (Professionnels)</option>
              <option value="BOTH">B2C & B2B</option>
            </select>
            <input [(ngModel)]="form.icon" name="icon" placeholder="icône (ex: droplets, sun)" class="mg-input">
            <input [(ngModel)]="form.sortOrder" name="sortOrder" type="number" placeholder="Ordre" class="mg-input">
          </div>

          <div class="grid sm:grid-cols-3 gap-3">
            <input [(ngModel)]="form.nameFr" name="nameFr" required placeholder="Nom (FR)" class="mg-input">
            <input [(ngModel)]="form.nameAr" name="nameAr" required placeholder="الاسم (AR)" dir="rtl" class="mg-input">
            <input [(ngModel)]="form.nameEn" name="nameEn" required placeholder="Name (EN)" class="mg-input">
          </div>

          <div class="grid sm:grid-cols-3 gap-3">
            <textarea [(ngModel)]="form.descriptionFr" name="descriptionFr" required rows="2" placeholder="Description (FR)" class="mg-input"></textarea>
            <textarea [(ngModel)]="form.descriptionAr" name="descriptionAr" required rows="2" placeholder="الوصف (AR)" dir="rtl" class="mg-input"></textarea>
            <textarea [(ngModel)]="form.descriptionEn" name="descriptionEn" required rows="2" placeholder="Description (EN)" class="mg-input"></textarea>
          </div>

          <label class="inline-flex items-center gap-2 text-sm font-medium text-[#292044]">
            <input [(ngModel)]="form.active" name="active" type="checkbox" class="rounded">
            Service actif (visible aux clients)
          </label>

          <div class="flex gap-2 justify-end">
            <button type="button" (click)="showForm.set(false)" class="mg-btn-outline text-sm">{{ 'COMMON.CANCEL' | translate }}</button>
            <button type="submit" [disabled]="!sf.valid" class="mg-btn-primary text-sm">{{ 'COMMON.SAVE' | translate }}</button>
          </div>
        </form>
      }

      <div class="grid md:grid-cols-2 gap-4">
        @for (s of services(); track s.id) {
          <div class="mg-card p-5 space-y-2">
            <div class="flex items-start justify-between gap-2">
              <div>
                <div class="flex items-center gap-2">
                  <span class="font-display font-bold text-[#292044]">{{ s.nameFr }}</span>
                  <span class="mg-pill text-[10px]"
                        [class]="s.targetAudience === 'B2B' ? 'bg-[#3B2163] text-white' : s.targetAudience === 'B2C' ? 'bg-[#EAF5EC] text-[#4B8B59]' : 'bg-[#E9DDF7] text-[#59358F]'">
                    {{ s.targetAudience }}
                  </span>
                </div>
                <p class="text-[11px] font-mono text-[#6E6288]">{{ s.code }} · ordre {{ s.sortOrder }}</p>
              </div>
              <span class="mg-pill text-[10px]" [class]="s.active ? 'bg-[#EAF5EC] text-[#2F6A3C]' : 'bg-red-50 text-red-600'">
                {{ s.active ? 'Actif' : 'Inactif' }}
              </span>
            </div>
            <p class="text-xs text-[#6E6288]">{{ s.descriptionFr }}</p>
            <p class="text-xs text-[#59358F]" dir="rtl">{{ s.nameAr }}</p>
            <div class="pt-2 flex justify-end">
              <button (click)="edit(s)" class="text-xs font-semibold text-[#59358F] hover:underline">{{ 'COMMON.EDIT' | translate }}</button>
            </div>
          </div>
        }
      </div>
    </div>
  `
})
export class AdminServicesComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly services = signal<ServiceDto[]>([]);
  readonly showForm = signal(false);
  readonly editingId = signal<number | null>(null);
  readonly toast = signal('');
  readonly errorMsg = signal('');

  form: SaveServiceRequest = this.emptyForm();

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getAdminServices().subscribe({
      next: (list) => this.services.set(list),
      error: () => this.errorMsg.set('Impossible de charger les services.')
    });
  }

  startCreate(): void {
    this.editingId.set(null);
    this.form = this.emptyForm();
    this.showForm.set(true);
  }

  edit(s: ServiceDto): void {
    this.editingId.set(s.id);
    this.form = {
      code: s.code,
      nameFr: s.nameFr,
      nameAr: s.nameAr,
      nameEn: s.nameEn,
      descriptionFr: s.descriptionFr,
      descriptionAr: s.descriptionAr,
      descriptionEn: s.descriptionEn,
      targetAudience: s.targetAudience,
      icon: s.icon || 'cpu',
      active: s.active,
      sortOrder: s.sortOrder
    };
    this.showForm.set(true);
  }

  save(): void {
    this.toast.set('');
    this.errorMsg.set('');
    const id = this.editingId();
    const obs = id ? this.api.updateAdminService(id, this.form) : this.api.createAdminService(this.form);
    obs.subscribe({
      next: () => {
        this.toast.set(id ? 'Service mis à jour.' : 'Service créé.');
        this.showForm.set(false);
        this.load();
      },
      error: (err) => this.errorMsg.set(err?.error?.message || 'Erreur lors de la sauvegarde.')
    });
  }

  private emptyForm(): SaveServiceRequest {
    return {
      code: '',
      nameFr: '',
      nameAr: '',
      nameEn: '',
      descriptionFr: '',
      descriptionAr: '',
      descriptionEn: '',
      targetAudience: 'BOTH',
      icon: 'cpu',
      active: true,
      sortOrder: 10
    };
  }
}
