import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { ApiService } from '../../../core/services/api.service';
import { AdminUserDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-users',
  standalone: true,
  imports: [CommonModule, TranslatePipe],
  template: `
    <div class="space-y-5">
      <h2 class="font-display text-xl sm:text-2xl text-[#3B3689]">{{ 'ADMIN.USERS_TITLE' | translate }}</h2>

      <!-- Mobile User Cards (< lg) -->
      <div class="grid gap-3 lg:hidden">
        @for (u of users(); track u.id) {
          <div class="mg-card p-4 space-y-2.5">
            <div class="flex justify-between items-start gap-2">
              <div>
                <p class="font-sans font-bold text-[#3B3689]">{{ u.fullName }}</p>
                <p class="font-data text-xs text-slate-500">{{ u.email }} · {{ u.city }}</p>
              </div>
              <span class="px-2.5 py-0.5 rounded-full text-[11px] font-data font-semibold"
                    [class]="u.role === 'ROLE_ADMIN' ? 'bg-[#E7C34A] text-[#231f58]' : 'bg-[#F3F0F8] text-[#3B3689]'">
                {{ u.role }}
              </span>
            </div>
            <div class="flex items-center justify-between pt-1">
              <span class="font-data text-xs" [class]="u.enabled ? 'text-[#9AA781] font-semibold' : 'text-red-600 font-semibold'">
                {{ u.enabled ? '● Actif' : '● Désactivé' }} · {{ u.gardenCount }} jardin(s)
              </span>
              <div class="flex gap-2">
                <button (click)="toggleEnabled(u)" class="text-xs font-data px-2.5 py-1.5 rounded-lg bg-[#F3F0F8] text-[#3B3689] font-semibold">
                  {{ u.enabled ? 'Désactiver' : 'Activer' }}
                </button>
                <button (click)="toggleRole(u)" class="text-xs font-data px-2.5 py-1.5 rounded-lg bg-[#7371AD]/15 text-[#3B3689] font-semibold">
                  Rôle
                </button>
              </div>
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
                <th class="px-5 py-3 text-start">Nom & Ville</th>
                <th class="px-5 py-3 text-start">Email</th>
                <th class="px-5 py-3 text-start">Jardins</th>
                <th class="px-5 py-3 text-start">Rôle</th>
                <th class="px-5 py-3 text-start">Statut</th>
                <th class="px-5 py-3 text-start">Actions</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 font-data">
              @for (u of users(); track u.id) {
                <tr>
                  <td class="px-5 py-3.5">
                    <p class="font-semibold text-[#3B3689]">{{ u.fullName }}</p>
                    <p class="text-xs text-slate-500">{{ u.city }}</p>
                  </td>
                  <td class="px-5 py-3.5">{{ u.email }}</td>
                  <td class="px-5 py-3.5">{{ u.gardenCount }}</td>
                  <td class="px-5 py-3.5">
                    <span class="px-2.5 py-0.5 rounded-full text-xs font-semibold"
                          [class]="u.role === 'ROLE_ADMIN' ? 'bg-[#E7C34A] text-[#231f58]' : 'bg-[#F3F0F8] text-[#3B3689]'">
                      {{ u.role }}
                    </span>
                  </td>
                  <td class="px-5 py-3.5">
                    <span [class]="u.enabled ? 'text-[#9AA781] font-semibold' : 'text-red-600 font-semibold'">
                      {{ u.enabled ? 'Actif' : 'Désactivé' }}
                    </span>
                  </td>
                  <td class="px-5 py-3.5 space-x-3">
                    <button (click)="toggleEnabled(u)" class="text-xs text-[#3B3689] font-semibold hover:underline">
                      {{ u.enabled ? 'Désactiver' : 'Activer' }}
                    </button>
                    <button (click)="toggleRole(u)" class="text-xs text-[#7371AD] font-semibold hover:underline">
                      Basculer rôle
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

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getAdminUsers().subscribe((list) => this.users.set(list));
  }

  toggleEnabled(u: AdminUserDto): void {
    this.api.updateAdminUser(u.id, { enabled: !u.enabled }).subscribe(() => this.load());
  }

  toggleRole(u: AdminUserDto): void {
    const nextRole = u.role === 'ROLE_ADMIN' ? 'ROLE_USER' : 'ROLE_ADMIN';
    this.api.updateAdminUser(u.id, { role: nextRole }).subscribe(() => this.load());
  }
}
