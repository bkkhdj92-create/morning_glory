import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ApiService } from '../../../core/services/api.service';
import { CameraDiagnosisResponse, DeviceDto, GardenDto, ZoneTelemetryDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-devices',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-5 sm:space-y-6">
      <div class="flex flex-wrap items-center justify-between gap-3">
        <h2 class="font-display text-xl sm:text-2xl text-[#3B3689]">{{ 'CLIENT.DEVICES_TITLE' | translate }}</h2>
        <button (click)="showAddForm.set(!showAddForm())" class="mg-btn-primary text-xs">
          + {{ 'CLIENT.ADD_DEVICE' | translate }}
        </button>
      </div>

      @if (showAddForm()) {
        <form (ngSubmit)="addDevice()" class="mg-card p-4 sm:p-5 grid sm:grid-cols-5 gap-3 items-end">
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Zone</label>
            <select [(ngModel)]="newZoneId" name="newZoneId" required class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
              @for (z of zones(); track z.id) {
                <option [ngValue]="z.id">{{ z.name }}</option>
              }
            </select>
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">UID Capteur</label>
            <input [(ngModel)]="newUid" name="newUid" required placeholder="MG-ESP32-010"
                   class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Type</label>
            <select [(ngModel)]="newType" name="newType" class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
              <option value="SOIL_MOISTURE">SOIL_MOISTURE</option>
              <option value="FLOW_METER">FLOW_METER</option>
              <option value="WEATHER_STATION">WEATHER_STATION</option>
              <option value="IP_CAMERA">IP_CAMERA</option>
            </select>
          </div>
          <div>
            <label class="block text-xs font-data text-slate-600 mb-1">Protocole</label>
            <select [(ngModel)]="newProtocol" name="newProtocol" class="w-full min-h-[44px] px-3 py-2 rounded-xl border border-slate-200 text-sm">
              <option value="HTTP_REST">HTTP_REST</option>
              <option value="MQTT_BRIDGE">MQTT_BRIDGE</option>
              <option value="RTSP_STREAM">RTSP_STREAM</option>
            </select>
          </div>
          <button type="submit" class="mg-btn-primary text-sm w-full">Enregistrer</button>
        </form>
      }

      <!-- Mobile Device Cards (< lg) -->
      <div class="grid gap-3 lg:hidden">
        @for (dev of devices(); track dev.id) {
          <div class="mg-card p-4 flex items-center justify-between gap-3">
            <div>
              <p class="font-data font-bold text-sm text-[#3B3689]">{{ dev.deviceUid }}</p>
              <p class="font-data text-xs text-slate-600">{{ dev.deviceType }} · {{ dev.protocol }}</p>
              <p class="font-data text-[11px] text-slate-400 mt-1">{{ dev.zoneName }}</p>
            </div>
            <div class="text-end shrink-0">
              <span class="px-2.5 py-1 rounded-full text-[11px] font-data font-semibold"
                    [class]="dev.status === 'ONLINE' ? 'bg-[#9AA781]/25 text-[#231f58]' : 'bg-red-100 text-red-700'">
                ● {{ dev.status }}
              </span>
              <p class="font-data text-[10px] text-slate-400 mt-1.5">{{ dev.lastSeenAt | date:'shortTime' }}</p>
            </div>
          </div>
        }
      </div>

      <!-- Desktop Devices Table (lg+) -->
      <div class="hidden lg:block mg-card overflow-hidden">
        <div class="overflow-x-auto">
          <table class="w-full text-sm text-start">
            <thead class="bg-[#F3F0F8] text-[#3B3689] font-data text-xs uppercase">
              <tr>
                <th class="px-5 py-3 text-start">UID</th>
                <th class="px-5 py-3 text-start">Type</th>
                <th class="px-5 py-3 text-start">Protocole</th>
                <th class="px-5 py-3 text-start">Zone</th>
                <th class="px-5 py-3 text-start">Statut</th>
                <th class="px-5 py-3 text-start">Dernier signal</th>
              </tr>
            </thead>
            <tbody class="divide-y divide-slate-100 font-data">
              @for (dev of devices(); track dev.id) {
                <tr class="hover:bg-[#F3F0F8]/40">
                  <td class="px-5 py-3.5 font-semibold text-[#3B3689]">{{ dev.deviceUid }}</td>
                  <td class="px-5 py-3.5">{{ dev.deviceType }}</td>
                  <td class="px-5 py-3.5">{{ dev.protocol }}</td>
                  <td class="px-5 py-3.5">{{ dev.zoneName }}</td>
                  <td class="px-5 py-3.5">
                    <span class="px-2.5 py-1 rounded-full text-xs font-semibold"
                          [class]="dev.status === 'ONLINE' ? 'bg-[#9AA781]/25 text-[#231f58]' : 'bg-red-100 text-red-700'">
                      ● {{ dev.status }}
                    </span>
                  </td>
                  <td class="px-5 py-3.5 text-xs text-slate-500">{{ dev.lastSeenAt | date:'short' }}</td>
                </tr>
              }
            </tbody>
          </table>
        </div>
      </div>

      <!-- Camera Feed & Mobile Rear-Camera AI Diagnosis -->
      <div class="grid lg:grid-cols-2 gap-5">
        <div class="mg-card p-4 sm:p-6 space-y-3">
          <div class="flex items-center justify-between">
            <h3 class="font-display text-lg sm:text-xl text-[#3B3689]">Caméra Jardin IP</h3>
            <span class="px-2.5 py-1 rounded-full bg-red-600 text-white font-data text-[11px] font-bold">● LIVE</span>
          </div>
          @for (cam of cameras(); track cam.id) {
            <div class="rounded-2xl overflow-hidden border border-[#3B3689]/15 relative">
              <img [src]="cam.streamUrl || 'https://images.unsplash.com/photo-1558904541-efa843a96f01?auto=format&fit=crop&w=1000&q=80'"
                   alt="Flux Caméra Jardin" class="w-full h-52 sm:h-64 object-cover">
              <div class="absolute bottom-3 start-3 bg-black/65 text-white text-xs font-data px-3 py-1 rounded-lg">
                {{ cam.deviceUid }} · {{ cam.zoneName }}
              </div>
            </div>
          }
          @if (cameras().length === 0) {
            <div class="rounded-2xl overflow-hidden border border-[#3B3689]/15">
              <img src="https://images.unsplash.com/photo-1558904541-efa843a96f01?auto=format&fit=crop&w=1000&q=80"
                   alt="Caméra par défaut" class="w-full h-52 sm:h-64 object-cover">
            </div>
          }
        </div>

        <div class="mg-card p-4 sm:p-6 space-y-4">
          <h3 class="font-display text-lg sm:text-xl text-[#3B3689]">{{ 'CLIENT.CAMERA_DIAGNOSIS' | translate }}</h3>
          <p class="text-sm text-slate-600">
            Prenez une photo directement avec votre téléphone ou analysez une image de feuille pour détecter oïdium, chlorose ou pucerons.
          </p>

          <label class="mg-btn-primary w-full cursor-pointer text-sm">
            📷 Prendre / Choisir une photo
            <input type="file" accept="image/*" capture="environment" (change)="onFileSelected($event)" class="hidden">
          </label>

          <div class="grid grid-cols-2 gap-2.5">
            <button (click)="analyzeFrame('camera-healthy-leaf')" class="mg-btn-sage text-xs">
              📸 Capture Saine
            </button>
            <button (click)="analyzeFrame('camera-oidium-malade')" class="mg-btn-amber text-xs">
              🔬 Tester Oïdium
            </button>
          </div>

          @if (diagnosis(); as diag) {
            <div class="p-4 rounded-2xl border space-y-2"
                 [class]="diag.status === 'HEALTHY' ? 'bg-[#9AA781]/15 border-[#9AA781]' : 'bg-[#E7C34A]/20 border-[#E7C34A]'">
              <div class="flex items-center justify-between gap-2">
                <span class="font-sans font-bold text-sm text-[#3B3689]">{{ diag.healthLabel }}</span>
                <span class="font-data text-xs font-semibold px-2.5 py-0.5 rounded-full bg-white text-[#3B3689] shrink-0">
                  {{ diag.confidencePct }}%
                </span>
              </div>
              <p class="font-data text-sm font-semibold text-slate-800">{{ diag.detectedCondition }}</p>
              <p class="text-sm text-slate-700">{{ diag.treatmentAdvice }}</p>
              @if (diag.alertCreated) {
                <p class="font-data text-xs text-red-700 font-semibold">⚠ Alerte PLANT_DISEASE ajoutée au tableau de bord.</p>
              }
            </div>
          }
        </div>
      </div>
    </div>
  `
})
export class ClientDevicesComponent implements OnInit {
  private readonly api = inject(ApiService);

  readonly devices = signal<DeviceDto[]>([]);
  readonly cameras = signal<DeviceDto[]>([]);
  readonly gardens = signal<GardenDto[]>([]);
  readonly zones = signal<ZoneTelemetryDto[]>([]);
  readonly showAddForm = signal(false);
  readonly diagnosis = signal<CameraDiagnosisResponse | null>(null);

  newZoneId?: number;
  newUid = '';
  newType = 'SOIL_MOISTURE';
  newProtocol = 'HTTP_REST';

  ngOnInit(): void {
    this.loadDevices();
    this.api.getGardens().subscribe((gs) => {
      this.gardens.set(gs);
      if (gs.length > 0) {
        this.api.getDashboard(gs[0].id).subscribe((d) => {
          this.zones.set(d.zones);
          if (d.zones.length > 0) this.newZoneId = d.zones[0].id;
        });
      }
    });
  }

  loadDevices(): void {
    this.api.getClientDevices().subscribe((list) => {
      this.devices.set(list);
      this.cameras.set(list.filter((d) => d.deviceType === 'IP_CAMERA'));
    });
  }

  addDevice(): void {
    if (!this.newZoneId) return;
    this.api.addClientDevice({
      zoneId: this.newZoneId,
      deviceUid: this.newUid,
      deviceType: this.newType,
      protocol: this.newProtocol
    }).subscribe(() => {
      this.showAddForm.set(false);
      this.newUid = '';
      this.loadDevices();
    });
  }

  onFileSelected(event: Event): void {
    const input = event.target as HTMLInputElement;
    const file = input.files?.[0];
    const gId = this.gardens()[0]?.id;
    if (!file || !gId) return;
    this.api.analyzePlantImage(gId, file).subscribe((res) => this.diagnosis.set(res));
  }

  analyzeFrame(frameSource: string): void {
    const gId = this.gardens()[0]?.id;
    if (!gId) return;
    this.api.analyzePlantImage(gId, undefined, frameSource).subscribe((res) => this.diagnosis.set(res));
  }
}
