import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import {
  RegionSummaryDto,
  ServiceRequestDto,
  ServiceRequestStatus
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-requests',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <h1 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">{{ 'ADMIN.REQUESTS_TITLE' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">Table unifiée <code>service_requests</code> avec historique des statuts.</p>
        </div>
        <span class="mg-pill bg-[#E9DDF7] text-[#59358F]">{{ requests().length }} demande(s)</span>
      </div>

      <!-- Filters -->
      <div class="mg-card p-4 grid sm:grid-cols-4 gap-3">
        <select [(ngModel)]="filterCustomerType" (ngModelChange)="load()" class="mg-input">
          <option value="">Tous clients (B2C + B2B)</option>
          <option value="B2C">Particuliers (B2C)</option>
          <option value="B2B">Professionnels (B2B)</option>
        </select>

        <select [(ngModel)]="filterStatus" (ngModelChange)="load()" class="mg-input">
          <option value="">Tous statuts</option>
          @for (st of statuses; track st) {
            <option [value]="st">{{ st }}</option>
          }
        </select>

        <select [(ngModel)]="filterRegion" (ngModelChange)="load()" class="mg-input">
          <option value="">Toutes régions</option>
          @for (r of regions(); track r.code) {
            <option [value]="r.code">{{ r.nameFr }}</option>
          }
        </select>

        <button (click)="resetFilters()" class="mg-btn-outline text-xs">{{ 'COMMON.RESET' | translate }}</button>
      </div>

      @if (toast()) {
        <div class="p-3 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium">✓ {{ toast() }}</div>
      }

      @if (requests().length === 0) {
        <div class="mg-card p-10 text-center text-[#6E6288]">Aucune demande ne correspond aux filtres.</div>
      }

      <div class="space-y-4">
        @for (req of requests(); track req.id) {
          <div class="mg-card p-5 space-y-3">
            <div class="flex flex-wrap items-start justify-between gap-3">
              <div>
                <div class="flex flex-wrap items-center gap-2">
                  <span class="mg-pill text-[10px]"
                        [class]="req.customerType === 'B2B' ? 'bg-[#3B2163] text-white' : 'bg-[#EAF5EC] text-[#4B8B59]'">
                    {{ req.customerType }}
                  </span>
                  <h3 class="font-display text-lg font-bold text-[#292044]">{{ req.title }}</h3>
                  <span class="mg-pill bg-[#F3EDFC] text-[#59358F] text-[10px]">{{ req.status }}</span>
                </div>
                <p class="text-xs text-[#6E6288] mt-1">
                  <strong>{{ req.userFullName }}</strong> ({{ req.userEmail }})
                  @if (req.serviceNameFr) { · {{ req.serviceNameFr }} }
                  @if (req.regionNameFr) { · {{ req.regionNameFr }} }
                  @if (req.gardenDimensions) { · {{ req.gardenDimensions }} }
                  @if (req.preferredDate) { · Date souhaitée : {{ req.preferredDate }} }
                </p>
              </div>
              <span class="text-[11px] text-[#6E6288]">#{{ req.id }} · {{ req.createdAt | date:'short' }}</span>
            </div>

            @if (req.needs || req.description) {
              <div class="p-3 rounded-2xl bg-[#F3EDFC]/55 text-xs text-[#292044] space-y-1">
                @if (req.needs) { <p><strong>Besoins :</strong> {{ req.needs }}</p> }
                @if (req.description) { <p>{{ req.description }}</p> }
              </div>
            }

            <div class="grid sm:grid-cols-4 gap-3 items-end pt-1">
              <div>
                <label class="block text-[11px] font-semibold text-[#6E6288] mb-1">Statut</label>
                <select [(ngModel)]="statusDraft[req.id]" class="mg-input py-2 min-h-[40px] text-xs">
                  @for (st of statuses; track st) {
                    <option [value]="st">{{ st }}</option>
                  }
                </select>
              </div>
              <div>
                <label class="block text-[11px] font-semibold text-[#6E6288] mb-1">Équipe assignée</label>
                <input [(ngModel)]="teamDraft[req.id]" placeholder="Ex: Équipe IoT Nord" class="mg-input py-2 min-h-[40px] text-xs">
              </div>
              <div>
                <label class="block text-[11px] font-semibold text-[#6E6288] mb-1">Notes admin</label>
                <input [(ngModel)]="notesDraft[req.id]" placeholder="Notes internes..." class="mg-input py-2 min-h-[40px] text-xs">
              </div>
              <button (click)="save(req.id)" class="mg-btn-primary text-xs min-h-[40px] py-2">Mettre à jour</button>
            </div>

            @if (req.history.length > 0) {
              <div class="pt-2 border-t border-[#59358F]/10 flex flex-wrap gap-2">
                @for (h of req.history; track h.id) {
                  <span class="text-[10px] px-2.5 py-1 rounded-full bg-[#F3EDFC] text-[#5C5076]">
                    <strong>{{ h.oldStatus ? h.oldStatus + ' → ' : '' }}{{ h.newStatus }}</strong>
                    @if (h.comment) { · {{ h.comment }} }
                  </span>
                }
              </div>
            }
          </div>
        }
      </div>
    </div>
  `
})
export class AdminRequestsComponent implements OnInit {
  private readonly api = inject(ApiService);

  readonly requests = signal<ServiceRequestDto[]>([]);
  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly toast = signal('');
  readonly statuses: ServiceRequestStatus[] = [
    'PENDING',
    'REVIEWING',
    'ASSIGNED',
    'IN_PROGRESS',
    'COMPLETED',
    'CANCELLED'
  ];

  filterCustomerType = '';
  filterStatus = '';
  filterRegion = '';

  statusDraft: Record<number, ServiceRequestStatus> = {};
  teamDraft: Record<number, string> = {};
  notesDraft: Record<number, string> = {};

  ngOnInit(): void {
    this.api.getRegions().subscribe({ next: (list) => this.regions.set(list), error: () => {} });
    this.load();
  }

  load(): void {
    this.api.getAdminServiceRequests({
      customerType: this.filterCustomerType || undefined,
      status: this.filterStatus || undefined,
      region: this.filterRegion || undefined
    }).subscribe((list) => {
      this.requests.set(list);
      for (const r of list) {
        this.statusDraft[r.id] = r.status;
        this.teamDraft[r.id] = r.assignedTeam || '';
        this.notesDraft[r.id] = r.adminNotes || '';
      }
    });
  }

  resetFilters(): void {
    this.filterCustomerType = '';
    this.filterStatus = '';
    this.filterRegion = '';
    this.load();
  }

  save(id: number): void {
    this.toast.set('');
    this.api.updateAdminServiceRequest(id, {
      status: this.statusDraft[id],
      assignedTeam: this.teamDraft[id] || undefined,
      adminNotes: this.notesDraft[id] || undefined,
      comment: `Mise à jour admin (${this.statusDraft[id]})`
    }).subscribe(() => {
      this.toast.set(`Demande #${id} mise à jour.`);
      this.load();
    });
  }
}
