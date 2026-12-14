import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { GardenerRequestDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-requests',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5">
      <h2 class="font-display text-xl sm:text-2xl text-[#3B3689]">{{ 'ADMIN.REQUESTS_TITLE' | translate }}</h2>

      <!-- Mobile Intervention Cards (< lg) -->
      <div class="grid gap-3 lg:hidden">
        @for (req of requests(); track req.id) {
          <div class="mg-card p-4 space-y-3">
            <div class="flex justify-between items-start gap-2">
              <div>
                <p class="font-sans font-bold text-[#3B3689]">{{ req.clientName }}</p>
                <p class="font-data text-xs text-slate-500">{{ req.gardenName }} ({{ req.gardenCity }})</p>
              </div>
              <span class="font-data text-[11px] px-2.5 py-1 rounded-full bg-[#F3F0F8] text-[#3B3689] font-semibold">
                {{ req.serviceType }}
              </span>
            </div>
            <p class="font-data text-xs text-slate-600">Date souhaitée : {{ req.preferredDate }}</p>
            @if (req.notes) {
              <p class="text-xs text-slate-600 bg-[#F3F0F8]/70 p-2.5 rounded-xl">{{ req.notes }}</p>
            }
            <div class="grid grid-cols-2 gap-2">
              <input [(ngModel)]="gardenerDraft[req.id]" placeholder="Jardinier..."
                     class="min-h-[42px] px-3 py-1.5 rounded-xl border border-slate-200 text-xs">
              <select [(ngModel)]="statusDraft[req.id]" class="min-h-[42px] px-3 py-1.5 rounded-xl border border-slate-200 text-xs">
                <option value="PENDING">PENDING</option>
                <option value="ASSIGNED">ASSIGNED</option>
                <option value="IN_PROGRESS">IN_PROGRESS</option>
                <option value="COMPLETED">COMPLETED</option>
                <option value="CANCELLED">CANCELLED</option>
              </select>
            </div>
            <button (click)="save(req.id)" class="mg-btn-primary w-full text-xs">Mettre à jour</button>
          </div>
        }
      </div>

      <!-- Desktop Table (lg+) -->
      <div class="hidden lg:block mg-card overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-sm">
            <thead class="bg-[#F3F0F8] text-[#3B3689] font-data text-xs uppercase">
              <tr>
                <th class="px-5 py-3 text-start">Client & Jardin</th>
                <th class="px-5 py-3 text-start">Service</th>
                <th class="px-5 py-3 text-start">Date souhaitée</th>
                <th class="px-5 py-3 text-start">Jardinier assigné</th>
                <th class="px-5 py-3 text-start">Statut</th>
                <th class="px-5 py-3 text-start">Action</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 font-data">
              @for (req of requests(); track req.id) {
                <tr>
                  <td class="px-5 py-3.5">
                    <p class="font-semibold text-[#3B3689]">{{ req.clientName }}</p>
                    <p class="text-xs text-slate-500">{{ req.gardenName }} ({{ req.gardenCity }})</p>
                  </td>
                  <td class="px-5 py-3.5">
                    <p>{{ req.serviceType }}</p>
                    <p class="text-xs text-slate-500">{{ req.notes }}</p>
                  </td>
                  <td class="px-5 py-3.5">{{ req.preferredDate }}</td>
                  <td class="px-5 py-3.5">
                    <input [(ngModel)]="gardenerDraft[req.id]" placeholder="Nom technicien..."
                           class="px-2.5 py-1.5 rounded-lg border border-slate-200 text-xs w-36">
                  </td>
                  <td class="px-5 py-3.5">
                    <select [(ngModel)]="statusDraft[req.id]" class="px-2.5 py-1.5 rounded-lg border border-slate-200 text-xs">
                      <option value="PENDING">PENDING</option>
                      <option value="ASSIGNED">ASSIGNED</option>
                      <option value="IN_PROGRESS">IN_PROGRESS</option>
                      <option value="COMPLETED">COMPLETED</option>
                      <option value="CANCELLED">CANCELLED</option>
                    </select>
                  </td>
                  <td class="px-5 py-3.5">
                    <button (click)="save(req.id)" class="mg-btn-primary text-xs py-1.5 px-3">Mettre à jour</button>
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
export class AdminRequestsComponent implements OnInit {
  private readonly api = inject(ApiService);

  readonly requests = signal<GardenerRequestDto[]>([]);
  gardenerDraft: Record<number, string> = {};
  statusDraft: Record<number, string> = {};

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getAdminGardenerRequests().subscribe((list) => {
      this.requests.set(list);
      for (const r of list) {
        this.gardenerDraft[r.id] = r.assignedGardenerName || '';
        this.statusDraft[r.id] = r.status;
      }
    });
  }

  save(id: number): void {
    this.api.updateAdminGardenerRequest(id, {
      status: this.statusDraft[id],
      assignedGardenerName: this.gardenerDraft[id]
    }).subscribe(() => this.load());
  }
}
