import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { AdminUserDto, Role } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-users',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <h2 class="font-display text-2xl sm:text-3xl font-bold text-[#292044]">{{ 'ADMIN.USERS_TITLE' | translate }}</h2>
        <div class="flex flex-wrap gap-2">
          @for (f of roleFilters; track f.value) {
            <button (click)="roleFilter.set(f.value)"
                    [class]="roleFilter() === f.value
                      ? 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-[#59358F] text-white'
                      : 'px-3.5 py-1.5 rounded-full text-xs font-semibold bg-white text-[#59358F] border border-[#59358F]/15'">
              {{ f.label }}
            </button>
          }
        </div>
      </div>

      <!-- Mobile User Cards (< lg) -->
      <div class="grid gap-3 lg:hidden">
        @for (u of filteredUsers(); track u.id) {
          <div class="mg-card p-4 space-y-2.5">
            <div class="flex justify-between items-start gap-2">
              <div>
                <p class="font-sans font-bold text-[#59358F]">{{ u.fullName }}</p>
                <p class="font-data text-xs text-slate-500">{{ u.email }} · {{ u.city }}</p>
              </div>
              <span class="px-2.5 py-0.5 rounded-full text-[11px] font-data font-semibold" [ngClass]="roleBadgeClass(u.role)">
                {{ u.role }}
              </span>
            </div>
            <div class="flex items-center justify-between gap-2 pt-1">
              <select [ngModel]="u.role" (ngModelChange)="changeRole(u, $event)" class="min-h-[36px] px-2.5 rounded-xl border border-[#59358F]/20 text-xs">
                <option value="ROLE_USER">ROLE_USER (B2C)</option>
                <option value="ROLE_PRO">ROLE_PRO (B2B)</option>
                <option value="ROLE_ADMIN">ROLE_ADMIN</option>
              </select>
              <button (click)="toggleEnabled(u)" class="text-xs font-data px-3 py-1.5 rounded-lg bg-[#F3EDFC] text-[#59358F] font-semibold">
                {{ u.enabled ? 'Désactiver' : 'Activer' }}
              </button>
            </div>
          </div>
        }
      </div>

      <!-- Desktop Table (lg+) -->
      <div class="hidden lg:block mg-card overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-sm">
            <thead class="bg-[#F3EDFC] text-[#59358F] font-data text-xs uppercase">
              <tr>
                <th class="px-5 py-3 text-start">Nom & Ville</th>
                <th class="px-5 py-3 text-start">Email</th>
                <th class="px-5 py-3 text-start">Jardins</th>
                <th class="px-5 py-3 text-start">Rôle</th>
                <th class="px-5 py-3 text-start">Statut</th>
                <th class="px-5 py-3 text-start">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 font-data">
              @for (u of filteredUsers(); track u.id) {
                <tr>
                  <td class="px-5 py-3.5">
                    <p class="font-semibold text-[#59358F]">{{ u.fullName }}</p>
                    <p class="text-xs text-slate-500">{{ u.city }}</p>
                  </td>
                  <td class="px-5 py-3.5">{{ u.email }}</td>
                  <td class="px-5 py-3.5">{{ u.gardenCount }}</td>
                  <td class="px-5 py-3.5">
                    <select [ngModel]="u.role" (ngModelChange)="changeRole(u, $event)"
                            class="px-2.5 py-1.5 rounded-lg border border-[#59358F]/20 text-xs font-semibold">
                      <option value="ROLE_USER">ROLE_USER (B2C)</option>
                      <option value="ROLE_PRO">ROLE_PRO (B2B)</option>
                      <option value="ROLE_ADMIN">ROLE_ADMIN</option>
                    </select>
                  </td>
                  <td class="px-5 py-3.5">
                    <span [class]="u.enabled ? 'text-[#4B8B59] font-semibold' : 'text-red-600 font-semibold'">
                      {{ u.enabled ? 'Actif' : 'Désactivé' }}
                    </span>
                  </td>
                  <td class="px-5 py-3.5">
                    <button (click)="toggleEnabled(u)" class="text-xs text-[#59358F] font-semibold hover:underline">
                      {{ u.enabled ? 'Désactiver' : 'Activer' }}
                    </button>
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
export class AdminUsersComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly users = signal<AdminUserDto[]>([]);
  readonly roleFilter = signal<string>('');

  readonly roleFilters = [
    { value: '', label: 'Tous' },
    { value: 'ROLE_USER', label: 'B2C (USER)' },
    { value: 'ROLE_PRO', label: 'B2B (PRO)' },
    { value: 'ROLE_ADMIN', label: 'Admins' }
  ];

  readonly filteredUsers = computed(() => {
    const f = this.roleFilter();
    return f ? this.users().filter((u) => u.role === f) : this.users();
  });

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getAdminUsers().subscribe((list) => this.users.set(list));
  }

  toggleEnabled(u: AdminUserDto): void {
    this.api.updateAdminUser(u.id, { enabled: !u.enabled }).subscribe(() => this.load());
  }

  changeRole(u: AdminUserDto, role: Role): void {
    this.api.updateAdminUser(u.id, { role }).subscribe(() => this.load());
  }

  roleBadgeClass(role: Role): string {
    if (role === 'ROLE_ADMIN') return 'bg-[#D9B24C] text-[#292044]';
    if (role === 'ROLE_PRO') return 'bg-[#3B2163] text-white';
    return 'bg-[#F3EDFC] text-[#59358F]';
  }
}
