import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { DeviceDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-admin-iot-fleet',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5">
      <div class="flex flex-wrap justify-between items-center gap-3">
        <h2 class="font-display text-xl sm:text-2xl text-[#59358F]">{{ 'ADMIN.IOT_FLEET_TITLE' | translate }}</h2>
        <button (click)="showAdd.set(!showAdd())" class="mg-btn-primary text-xs">+ Provisionner ESP32</button>
      </div>

      @if (showAdd()) {
        <form (ngSubmit)="createDevice()" class="mg-card p-4 sm:p-5 grid sm:grid-cols-5 gap-3 items-end">
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Zone ID</label>
            <input [(ngModel)]="zoneId" name="zoneId" type="number" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Device UID</label>
            <input [(ngModel)]="deviceUid" name="deviceUid" required placeholder="MG-ESP32-TET-09" class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Type</label>
            <select [(ngModel)]="deviceType" name="deviceType" class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
              <option value="SOIL_MOISTURE">SOIL_MOISTURE</option>
              <option value="FLOW_METER">FLOW_METER</option>
              <option value="WEATHER_STATION">WEATHER_STATION</option>
              <option value="IP_CAMERA">IP_CAMERA</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Protocole</label>
            <select [(ngModel)]="protocol" name="protocol" class="w-full min-h-[44px] px-3 py-2 rounded-xl border text-sm">
              <option value="HTTP_REST">HTTP_REST</option>
              <option value="MQTT_BRIDGE">MQTT_BRIDGE</option>
              <option value="RTSP_STREAM">RTSP_STREAM</option>
            </select>
          </div>
          <button type="submit" class="mg-btn-primary text-sm w-full">Générer clé</button>
        </form>
      }

      <!-- Mobile Device Cards (< lg) -->
      <div class="grid gap-3 lg:hidden">
        @for (d of devices(); track d.id) {
          <div class="mg-card p-4 space-y-2.5">
            <div class="flex justify-between items-start gap-2">
              <div>
                <p class="font-data font-bold text-sm text-[#59358F]">{{ d.deviceUid }}</p>
                <p class="font-data text-xs text-slate-500">{{ d.gardenName }} · {{ d.zoneName }}</p>
              </div>
              <span class="px-2.5 py-0.5 rounded-full text-xs font-data font-semibold"
                    [class]="d.status === 'ONLINE' ? 'bg-[#4B8B59]/25 text-[#292044]' : 'bg-amber-100 text-amber-800'">
                {{ d.status }}
              </span>
            </div>
            <p class="font-data text-xs text-slate-600">{{ d.deviceType }} ({{ d.protocol }})</p>
            <div class="flex items-center justify-between gap-2 pt-1">
              <code class="bg-[#F3EDFC] px-2.5 py-1 rounded-lg text-[11px] font-data">{{ d.deviceApiKey }}</code>
              <button (click)="toggleMaintenance(d)" class="text-xs font-data text-[#59358F] font-semibold px-3 py-1.5 rounded-lg bg-[#F3EDFC]">
                {{ d.status === 'ONLINE' ? 'Maintenance' : 'ONLINE' }}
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
                <th class="px-5 py-3 text-start">UID</th>
                <th class="px-5 py-3 text-start">Client / Jardin</th>
                <th class="px-5 py-3 text-start">Type / Protocole</th>
                <th class="px-5 py-3 text-start">Clé API IoT</th>
                <th class="px-5 py-3 text-start">Statut</th>
                <th class="px-5 py-3 text-start">Action</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 font-data">
              @for (d of devices(); track d.id) {
                <tr>
                  <td class="px-5 py-3 font-semibold text-[#59358F]">{{ d.deviceUid }}</td>
                  <td class="px-5 py-3">
                    <p>{{ d.gardenName }} · {{ d.zoneName }}</p>
                    <p class="text-xs text-slate-500">{{ d.ownerEmail }}</p>
                  </td>
                  <td class="px-5 py-3">{{ d.deviceType }} ({{ d.protocol }})</td>
                  <td class="px-5 py-3 text-xs"><code class="bg-[#F3EDFC] px-2 py-1 rounded">{{ d.deviceApiKey }}</code></td>
                  <td class="px-5 py-3">
                    <span class="px-2.5 py-0.5 rounded-full text-xs font-semibold"
                          [class]="d.status === 'ONLINE' ? 'bg-[#4B8B59]/25 text-[#292044]' : 'bg-amber-100 text-amber-800'">
                      {{ d.status }}
                    </span>
                  </td>
                  <td class="px-5 py-3">
                    <button (click)="toggleMaintenance(d)" class="text-xs text-[#59358F] font-semibold hover:underline">
                      {{ d.status === 'ONLINE' ? 'Mettre en maintenance' : 'Remettre ONLINE' }}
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
export class AdminIotFleetComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly devices = signal<DeviceDto[]>([]);
  readonly showAdd = signal(false);

  zoneId = 1;
  deviceUid = '';
  deviceType = 'SOIL_MOISTURE';
  protocol = 'HTTP_REST';

  ngOnInit(): void {
    this.load();
  }

  load(): void {
    this.api.getAdminDevices().subscribe((list) => this.devices.set(list));
  }

  createDevice(): void {
    this.api.createAdminDevice({
      zoneId: this.zoneId,
      deviceUid: this.deviceUid,
      deviceType: this.deviceType,
      protocol: this.protocol
    }).subscribe(() => {
      this.showAdd.set(false);
      this.deviceUid = '';
      this.load();
    });
  }

  toggleMaintenance(d: DeviceDto): void {
    const next = d.status === 'ONLINE' ? 'MAINTENANCE' : 'ONLINE';
    this.api.updateAdminDevice(d.id, { status: next }).subscribe(() => this.load());
  }
}
