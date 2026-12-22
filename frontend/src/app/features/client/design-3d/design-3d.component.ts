import {
  AfterViewInit,
  Component,
  ElementRef,
  NgZone,
  OnDestroy,
  OnInit,
  ViewChild,
  inject,
  signal
} from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import * as THREE from 'three';
import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';
import { ApiService } from '../../../core/services/api.service';
import { TranslationService } from '../../../core/services/translation.service';
import {
  GardenDesignDto,
  GardenDesignElement,
  GardenDto,
  PlantV2SummaryDto
} from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-design-3d',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="space-y-6 fade-in-up">
      <div class="flex flex-col sm:flex-row sm:items-end justify-between gap-4">
        <div>
          <span class="mg-pill bg-[#E9DDF7] text-[#59358F] mb-2">Scène WebGL interactive · Three.js</span>
          <h1 class="font-display text-3xl font-bold text-[#292044]">{{ 'NAV.DESIGN_3D' | translate }}</h1>
          <p class="text-sm text-[#6E6288] mt-1">
            Composez votre jardin en vraie 3D : rotation, zoom, déplacement sur le sol, plantes du catalogue et équipements connectés sauvegardés en PostgreSQL.
          </p>
        </div>

        <div class="flex flex-wrap gap-2">
          <button type="button" (click)="resetCamera()" [disabled]="!webglSupported()" class="mg-btn-secondary text-xs">
            🔄 Réinitialiser vue
          </button>
          <button type="button" (click)="saveDesign()" [disabled]="!selectedGardenId() || saving()" class="mg-btn-primary text-xs">
            💾 {{ saving() ? 'Sauvegarde...' : (editingDesignId() ? 'Mettre à jour le plan' : 'Sauvegarder la conception') }}
          </button>
        </div>
      </div>

      @if (toast()) {
        <div class="p-3.5 rounded-2xl bg-[#EAF5EC] border border-[#4B8B59]/25 text-[#2F6A3C] text-sm font-medium flex justify-between items-center">
          <span>✓ {{ toast() }}</span>
          <button (click)="toast.set('')" class="text-xs font-bold px-2">✕</button>
        </div>
      }
      @if (errorMsg()) {
        <div class="p-3.5 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-sm flex justify-between items-center">
          <span>⚠️ {{ errorMsg() }}</span>
          <button (click)="errorMsg.set('')" class="text-xs font-bold px-2">✕</button>
        </div>
      }

      <!-- Top Configuration Bar -->
      <div class="mg-card p-4 sm:p-5 grid sm:grid-cols-2 lg:grid-cols-5 gap-3 items-end">
        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Jardin</label>
          <select [ngModel]="selectedGardenId()" (ngModelChange)="onGardenChange($event)" class="mg-input py-2 min-h-[42px]">
            @for (g of gardens(); track g.id) {
              <option [ngValue]="g.id">{{ g.name }}</option>
            }
            @if (gardens().length === 0) {
              <option [ngValue]="null">Aucun jardin</option>
            }
          </select>
        </div>
        <div class="lg:col-span-2">
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Nom de la conception</label>
          <input [(ngModel)]="designName" placeholder="Ex: Terrasse & Pergola Printemps" class="mg-input py-2 min-h-[42px]">
        </div>
        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Largeur (m)</label>
          <input [(ngModel)]="widthM" (ngModelChange)="onDimensionsChange()" type="number" min="4" max="36" class="mg-input py-2 min-h-[42px]">
        </div>
        <div>
          <label class="block text-xs font-semibold text-[#6E6288] mb-1">Longueur (m)</label>
          <input [(ngModel)]="lengthM" (ngModelChange)="onDimensionsChange()" type="number" min="4" max="36" class="mg-input py-2 min-h-[42px]">
        </div>
      </div>

      <!-- Main Editor Grid -->
      <div class="grid lg:grid-cols-12 gap-6">
        <!-- Palette & Inspector -->
        <div class="lg:col-span-3 space-y-4">
          <div class="mg-card p-5 space-y-4">
            <h3 class="font-display text-lg font-bold text-[#292044]">Éléments 3D</h3>

            <div>
              <p class="text-[11px] uppercase tracking-wider font-bold text-[#6E6288] mb-2">Végétaux & Décor</p>
              <div class="grid grid-cols-2 gap-2">
                @for (item of naturePalette; track item.label) {
                  <button type="button" (click)="addElement(item)"
                          class="p-2.5 rounded-2xl bg-[#F3EDFC]/70 hover:bg-[#E9DDF7] border border-[#59358F]/10 text-center transition flex flex-col items-center gap-1">
                    <span class="text-2xl">{{ item.icon }}</span>
                    <span class="text-[11px] font-semibold text-[#292044]">{{ item.label }}</span>
                  </button>
                }
              </div>
            </div>

            <!-- Real Catalog Plants Picker -->
            <div>
              <p class="text-[11px] uppercase tracking-wider font-bold text-[#59358F] mb-2">
                Catalogue réel ({{ catalogPlants().length }})
              </p>
              <div class="space-y-2">
                <select [(ngModel)]="selectedCatalogPlantId" class="mg-input py-2 min-h-[38px] text-xs">
                  @for (p of catalogPlants().slice(0, 60); track p.id) {
                    <option [ngValue]="p.id">{{ i18n.pick(p.nameFr, p.nameAr, p.nameEn) }}</option>
                  }
                </select>
                <button type="button" (click)="addCatalogPlant()" [disabled]="!selectedCatalogPlantId"
                        class="mg-btn-secondary w-full text-xs py-2 min-h-[38px]">
                  + Placer cette plante en 3D
                </button>
              </div>
            </div>

            <div>
              <p class="text-[11px] uppercase tracking-wider font-bold text-[#4B8B59] mb-2">Technologie connectée</p>
              <div class="grid grid-cols-1 gap-2">
                @for (item of techPalette; track item.label) {
                  <button type="button" (click)="addElement(item)"
                          class="px-3 py-2.5 rounded-2xl bg-[#EAF5EC]/75 hover:bg-[#D7ECD9] border border-[#4B8B59]/20 flex items-center gap-2.5 transition">
                    <span class="text-xl">{{ item.icon }}</span>
                    <span class="text-xs font-semibold text-[#2F6A3C]">{{ item.label }}</span>
                  </button>
                }
              </div>
            </div>
          </div>

          <!-- Selected Element Inspector -->
          @if (selectedElement(); as sel) {
            <div class="mg-card p-5 space-y-3 border-2 border-[#59358F]/30">
              <div class="flex items-center justify-between gap-2">
                <h4 class="font-semibold text-sm text-[#59358F] truncate">{{ sel.icon }} {{ sel.label }}</h4>
                <button type="button" (click)="removeSelected()" class="text-xs font-semibold text-red-600 hover:underline shrink-0">
                  Supprimer
                </button>
              </div>
              <div>
                <label class="block text-[11px] text-[#6E6288] mb-1">Échelle ({{ scaleLabel(sel.size) }})</label>
                <input type="range" min="36" max="115" [ngModel]="sel.size" (ngModelChange)="updateSelectedSize($event)" class="w-full accent-[#59358F]">
              </div>
              <div>
                <label class="block text-[11px] text-[#6E6288] mb-1">Rotation ({{ sel.rotationY || 0 }}°)</label>
                <input type="range" min="0" max="360" [ngModel]="sel.rotationY || 0" (ngModelChange)="updateSelectedRotation($event)" class="w-full accent-[#59358F]">
              </div>
              <p class="text-[11px] text-[#6E6288]">Position : {{ sel.x }}% × {{ sel.y }}% · glissez l'objet directement dans la scène.</p>
            </div>
          }

          <div class="mg-card p-4 text-[11px] text-[#6E6288] space-y-1">
            <p class="font-semibold text-[#292044]">Commandes 3D</p>
            <p>• Glisser le fond : pivoter la caméra</p>
            <p>• Molette / pincement : zoomer</p>
            <p>• Clic + glisser sur un objet : déplacer</p>
          </div>
        </div>

        <!-- Real Three.js WebGL Stage -->
        <div class="lg:col-span-9 space-y-4">
          <div class="mg-card p-3 sm:p-5 bg-gradient-to-b from-white to-[#F3EDFC]/70">
            <div class="flex flex-wrap items-center justify-between gap-2 mb-3 text-xs text-[#6E6288]">
              <span>
                📐 <strong class="text-[#59358F]">{{ widthM }}m × {{ lengthM }}m</strong> ({{ widthM * lengthM }} m²)
                · {{ elements().length }} élément(s)
              </span>
              <span class="px-2.5 py-0.5 rounded-full bg-[#EAF5EC] text-[#2F6A3C] font-semibold">
                Modèles 3D procéduraux low-poly
              </span>
            </div>

            @if (!webglSupported()) {
              <div class="rounded-3xl bg-[#FBF2D6]/70 border border-[#D9B24C]/40 p-10 text-center space-y-2 min-h-[420px] flex flex-col items-center justify-center">
                <p class="text-3xl">⚠️</p>
                <p class="font-display text-xl font-bold text-[#292044]">WebGL indisponible</p>
                <p class="text-sm text-[#6E6288] max-w-md">
                  Votre navigateur ou votre carte graphique ne permet pas d'afficher la scène 3D WebGL. Essayez Chrome/Edge récent avec accélération matérielle activée.
                </p>
              </div>
            } @else {
              <div class="relative rounded-3xl overflow-hidden border border-[#59358F]/15 shadow-inner bg-[#EFE9FA] h-[440px] sm:h-[520px] touch-none">
                <div #canvasHost class="w-full h-full"></div>
                @if (elements().length === 0) {
                  <div class="pointer-events-none absolute inset-x-0 bottom-5 flex justify-center">
                    <span class="bg-white/90 backdrop-blur px-4 py-2 rounded-full text-xs font-semibold text-[#59358F] shadow">
                      Ajoutez des plantes, arbres ou capteurs depuis le panneau de gauche
                    </span>
                  </div>
                }
                <div class="pointer-events-none absolute top-3 start-3 bg-white/85 backdrop-blur px-3 py-1 rounded-full text-[11px] font-semibold text-[#59358F] shadow-sm">
                  WebGL 3D · {{ selectedElement()?.label || 'Vue libre' }}
                </div>
              </div>
            }

            <div class="flex flex-wrap justify-between items-center gap-3 mt-4">
              <div class="flex flex-wrap gap-2 text-xs">
                <button type="button" (click)="loadStarterLayout()" class="mg-btn-outline text-xs py-2 min-h-[38px]">
                  ✨ Charger exemple
                </button>
                <button type="button" (click)="clearStage()" class="mg-btn-outline text-xs py-2 min-h-[38px] text-red-600 border-red-200">
                  Vider la scène
                </button>
              </div>
              <button type="button" (click)="saveDesign()" [disabled]="!selectedGardenId() || saving()" class="mg-btn-primary text-xs py-2.5">
                ✓ Appliquer & Sauvegarder
              </button>
            </div>
          </div>

          <!-- Saved Designs List -->
          <div class="mg-card p-5 space-y-3">
            <h3 class="font-display text-lg font-bold text-[#292044]">Conceptions sauvegardées ({{ savedDesigns().length }})</h3>
            @if (loadingDesigns()) {
              <p class="text-sm text-[#6E6288]">Chargement des conceptions...</p>
            } @else if (savedDesigns().length === 0) {
              <p class="text-sm text-[#6E6288]">
                Aucune conception enregistrée pour ce jardin. Cliquez sur « Sauvegarder la conception ».
              </p>
            } @else {
              <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-3">
                @for (d of savedDesigns(); track d.id) {
                  <div class="p-4 rounded-2xl bg-[#F3EDFC]/65 border border-[#59358F]/10 space-y-2"
                       [class.ring-2]="editingDesignId() === d.id"
                       [class.ring-[#59358F]]="editingDesignId() === d.id">
                    <div>
                      <p class="font-semibold text-sm text-[#292044]">{{ d.name }}</p>
                      <p class="text-xs text-[#6E6288]">
                        {{ d.layout.widthM || 12 }}m × {{ d.layout.lengthM || 9 }}m · {{ d.layout.elements.length || 0 }} élément(s)
                      </p>
                    </div>
                    <div class="flex gap-3 pt-1">
                      <button type="button" (click)="loadDesign(d)" class="text-xs font-semibold text-[#59358F] hover:underline">Ouvrir</button>
                      <button type="button" (click)="deleteDesign(d.id)" class="text-xs font-semibold text-red-600 hover:underline">Supprimer</button>
                    </div>
                  </div>
                }
              </div>
            }
          </div>
        </div>
      </div>
    </div>
  `
})
export class Design3dComponent implements OnInit, AfterViewInit, OnDestroy {
  private readonly api = inject(ApiService);
  private readonly zone = inject(NgZone);
  readonly i18n = inject(TranslationService);

  @ViewChild('canvasHost') canvasHost?: ElementRef<HTMLDivElement>;

  readonly gardens = signal<GardenDto[]>([]);
  readonly selectedGardenId = signal<number | null>(null);
  readonly savedDesigns = signal<GardenDesignDto[]>([]);
  readonly catalogPlants = signal<PlantV2SummaryDto[]>([]);
  readonly editingDesignId = signal<number | null>(null);
  readonly elements = signal<GardenDesignElement[]>([]);
  readonly selectedId = signal<string | null>(null);
  readonly webglSupported = signal(true);
  readonly loadingDesigns = signal(false);
  readonly saving = signal(false);
  readonly toast = signal('');
  readonly errorMsg = signal('');

  designName = 'Mon jardin Morning Glory';
  widthM = 12;
  lengthM = 9;
  selectedCatalogPlantId: number | null = null;

  readonly naturePalette = [
    { type: 'flower' as const, label: 'Fleurs', icon: '🌸', color: '#B57BE0', size: 56 },
    { type: 'tree' as const, label: 'Arbre', icon: '🌳', color: '#4B8B59', size: 70 },
    { type: 'lawn' as const, label: 'Pelouse', icon: '🌿', color: '#78B66E', size: 76 },
    { type: 'decor' as const, label: 'Pergola', icon: '🪑', color: '#8F6A4A', size: 80 }
  ];

  readonly techPalette = [
    { type: 'sensor' as const, label: 'Capteur Humidité', icon: '📡', color: '#59358F', size: 54 },
    { type: 'light' as const, label: 'Éclairage Solaire', icon: '💡', color: '#F2C94C', size: 48 },
    { type: 'irrigation' as const, label: 'Goutte-à-goutte', icon: '💧', color: '#3E9CD6', size: 52 }
  ];

  // Three.js scene state
  private scene?: THREE.Scene;
  private camera?: THREE.PerspectiveCamera;
  private renderer?: THREE.WebGLRenderer;
  private controls?: OrbitControls;
  private groundGroup?: THREE.Group;
  private elementsGroup?: THREE.Group;
  private selectionRing?: THREE.Mesh;
  private groundPlaneMesh?: THREE.Mesh;
  private elementMeshes = new Map<string, THREE.Object3D>();
  private raycaster = new THREE.Raycaster();
  private pointer = new THREE.Vector2();
  private dragPlane = new THREE.Plane(new THREE.Vector3(0, 1, 0), 0);
  private draggingMesh: THREE.Object3D | null = null;
  private draggingId: string | null = null;
  private rafId = 0;
  private resizeObserver?: ResizeObserver;
  private boundPointerDown?: (e: PointerEvent) => void;
  private boundPointerMove?: (e: PointerEvent) => void;
  private boundPointerUp?: () => void;

  ngOnInit(): void {
    this.loadStarterLayout();
    this.api.getGardens().subscribe({
      next: (list) => {
        this.gardens.set(list);
        if (list.length > 0) {
          this.selectedGardenId.set(list[0].id);
          this.loadDesigns(list[0].id);
        }
      },
      error: () => this.errorMsg.set('Impossible de charger vos jardins.')
    });
    this.api.getBotanicalPlantsV2({ lang: this.i18n.currentLang() }).subscribe({
      next: (plants) => {
        this.catalogPlants.set(plants);
        if (plants.length > 0) this.selectedCatalogPlantId = plants[0].id;
      },
      error: () => {}
    });
  }

  ngAfterViewInit(): void {
    if (!this.isWebGLAvailable()) {
      this.webglSupported.set(false);
      return;
    }
    this.initThreeScene();
    this.rebuildGround();
    this.syncMeshes();
    this.startLoop();
  }

  ngOnDestroy(): void {
    cancelAnimationFrame(this.rafId);
    this.resizeObserver?.disconnect();
    const dom = this.renderer?.domElement;
    if (dom) {
      if (this.boundPointerDown) dom.removeEventListener('pointerdown', this.boundPointerDown);
      if (this.boundPointerMove) dom.removeEventListener('pointermove', this.boundPointerMove);
      if (this.boundPointerUp) {
        dom.removeEventListener('pointerup', this.boundPointerUp);
        dom.removeEventListener('pointerleave', this.boundPointerUp);
      }
    }
    this.controls?.dispose();
    if (this.scene) {
      this.disposeGroup(this.scene);
    }
    this.renderer?.dispose();
  }

  private isWebGLAvailable(): boolean {
    try {
      const canvas = document.createElement('canvas');
      return !!(window.WebGLRenderingContext && (canvas.getContext('webgl2') || canvas.getContext('webgl')));
    } catch {
      return false;
    }
  }

  private initThreeScene(): void {
    const host = this.canvasHost?.nativeElement;
    if (!host) return;

    const width = host.clientWidth || 640;
    const height = host.clientHeight || 480;

    this.scene = new THREE.Scene();
    this.scene.background = new THREE.Color('#EFE9FA');
    this.scene.fog = new THREE.Fog('#EFE9FA', 28, 65);

    this.camera = new THREE.PerspectiveCamera(42, width / height, 0.1, 120);
    this.camera.position.set(13, 11, 14);

    this.renderer = new THREE.WebGLRenderer({ antialias: true, powerPreference: 'default' });
    this.renderer.setSize(width, height);
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, 2));
    this.renderer.shadowMap.enabled = true;
    this.renderer.shadowMap.type = THREE.PCFSoftShadowMap;
    host.appendChild(this.renderer.domElement);

    // Warm daylight + soft lavender fill
    const hemi = new THREE.HemisphereLight('#FFFFFF', '#9B87BD', 0.95);
    this.scene.add(hemi);

    const sun = new THREE.DirectionalLight('#FFF7E6', 1.25);
    sun.position.set(12, 18, 10);
    sun.castShadow = true;
    sun.shadow.mapSize.set(1024, 1024);
    sun.shadow.camera.near = 2;
    sun.shadow.camera.far = 50;
    const d = 18;
    sun.shadow.camera.left = -d;
    sun.shadow.camera.right = d;
    sun.shadow.camera.top = d;
    sun.shadow.camera.bottom = -d;
    this.scene.add(sun);

    this.groundGroup = new THREE.Group();
    this.elementsGroup = new THREE.Group();
    this.scene.add(this.groundGroup);
    this.scene.add(this.elementsGroup);

    // Selection indicator ring
    const ringGeo = new THREE.RingGeometry(0.65, 0.85, 32);
    const ringMat = new THREE.MeshBasicMaterial({ color: '#59358F', side: THREE.DoubleSide });
    this.selectionRing = new THREE.Mesh(ringGeo, ringMat);
    this.selectionRing.rotation.x = -Math.PI / 2;
    this.selectionRing.position.y = 0.04;
    this.selectionRing.visible = false;
    this.scene.add(this.selectionRing);

    this.controls = new OrbitControls(this.camera, this.renderer.domElement);
    this.controls.enableDamping = true;
    this.controls.dampingFactor = 0.08;
    this.controls.maxPolarAngle = Math.PI / 2 - 0.06;
    this.controls.minDistance = 5;
    this.controls.maxDistance = 38;
    this.controls.target.set(0, 0, 0);

    // Raycaster pointer handlers
    this.boundPointerDown = (e: PointerEvent) => this.handlePointerDown(e);
    this.boundPointerMove = (e: PointerEvent) => this.handlePointerMove(e);
    this.boundPointerUp = () => this.handlePointerUp();

    const dom = this.renderer.domElement;
    dom.addEventListener('pointerdown', this.boundPointerDown);
    dom.addEventListener('pointermove', this.boundPointerMove);
    dom.addEventListener('pointerup', this.boundPointerUp);
    dom.addEventListener('pointerleave', this.boundPointerUp);

    this.resizeObserver = new ResizeObserver(() => this.handleResize());
    this.resizeObserver.observe(host);
  }

  private handleResize(): void {
    const host = this.canvasHost?.nativeElement;
    if (!host || !this.camera || !this.renderer) return;
    const w = host.clientWidth;
    const h = host.clientHeight;
    if (w === 0 || h === 0) return;
    this.camera.aspect = w / h;
    this.camera.updateProjectionMatrix();
    this.renderer.setSize(w, h);
  }

  private startLoop(): void {
    this.zone.runOutsideAngular(() => {
      const tick = () => {
        this.rafId = requestAnimationFrame(tick);
        this.controls?.update();
        if (this.scene && this.camera && this.renderer) {
          this.renderer.render(this.scene, this.camera);
        }
      };
      tick();
    });
  }

  private rebuildGround(): void {
    if (!this.groundGroup) return;
    this.disposeGroup(this.groundGroup);
    this.groundGroup.clear();

    const w = Math.max(4, Math.min(36, Number(this.widthM) || 12));
    const l = Math.max(4, Math.min(36, Number(this.lengthM) || 9));

    // Soil plinth
    const base = new THREE.Mesh(
      new THREE.BoxGeometry(w + 0.4, 0.45, l + 0.4),
      new THREE.MeshStandardMaterial({ color: '#8A6A4E', roughness: 0.9 })
    );
    base.position.y = -0.25;
    base.receiveShadow = true;
    this.groundGroup.add(base);

    // Grass surface
    const grass = new THREE.Mesh(
      new THREE.BoxGeometry(w, 0.08, l),
      new THREE.MeshStandardMaterial({ color: '#9BCB96', roughness: 0.95 })
    );
    grass.position.y = -0.02;
    grass.receiveShadow = true;
    this.groundPlaneMesh = grass;
    this.groundGroup.add(grass);

    // Subtle stepping stones pathway
    const stoneMat = new THREE.MeshStandardMaterial({ color: '#E8E2DC', roughness: 0.85 });
    const stonesCount = Math.max(3, Math.floor(l / 1.8));
    for (let i = 0; i < stonesCount; i++) {
      const z = -l * 0.35 + (i * (l * 0.7)) / Math.max(1, stonesCount - 1);
      const stone = new THREE.Mesh(new THREE.BoxGeometry(1.1, 0.05, 0.65), stoneMat);
      stone.position.set(0, 0.03, z);
      stone.receiveShadow = true;
      this.groundGroup.add(stone);
    }

    // Wooden fence posts around border
    const fenceMat = new THREE.MeshStandardMaterial({ color: '#7D5E46', roughness: 0.85 });
    const railH = 0.55;
    const makeRail = (rw: number, rd: number, rx: number, rz: number) => {
      const rail = new THREE.Mesh(new THREE.BoxGeometry(rw, railH, rd), fenceMat);
      rail.position.set(rx, railH / 2, rz);
      rail.castShadow = true;
      rail.receiveShadow = true;
      this.groundGroup?.add(rail);
    };
    makeRail(w + 0.16, 0.14, 0, -l / 2);
    makeRail(0.14, l + 0.16, -w / 2, 0);
    makeRail(0.14, l + 0.16, w / 2, 0);

    // Light grid helper
    const grid = new THREE.GridHelper(Math.max(w, l), Math.max(w, l), '#5F8F64', '#B5D6B2');
    grid.position.y = 0.025;
    grid.scale.set(w / Math.max(w, l), 1, l / Math.max(w, l));
    this.groundGroup.add(grid);
  }

  private createElementMesh(el: GardenDesignElement): THREE.Object3D {
    const group = new THREE.Group();
    group.userData['elementId'] = el.id;

    switch (el.type) {
      case 'tree': {
        const trunk = new THREE.Mesh(
          new THREE.CylinderGeometry(0.14, 0.22, 1.35, 8),
          new THREE.MeshStandardMaterial({ color: '#7A5438', roughness: 0.9 })
        );
        trunk.position.y = 0.68;
        trunk.castShadow = true;
        group.add(trunk);

        const crownMat = new THREE.MeshStandardMaterial({ color: el.color || '#4B8B59', roughness: 0.8 });
        const crown1 = new THREE.Mesh(new THREE.DodecahedronGeometry(0.9, 1), crownMat);
        crown1.position.set(0, 1.65, 0);
        crown1.castShadow = true;
        group.add(crown1);

        const crown2 = new THREE.Mesh(new THREE.DodecahedronGeometry(0.58, 1), crownMat);
        crown2.position.set(0.45, 1.9, 0.25);
        crown2.castShadow = true;
        group.add(crown2);
        break;
      }
      case 'flower': {
        const bush = new THREE.Mesh(
          new THREE.CylinderGeometry(0.55, 0.62, 0.22, 10),
          new THREE.MeshStandardMaterial({ color: '#589E5D', roughness: 0.9 })
        );
        bush.position.y = 0.11;
        bush.receiveShadow = true;
        group.add(bush);

        const petalMat = new THREE.MeshStandardMaterial({ color: el.color || '#B57BE0', roughness: 0.6 });
        const positions = [
          [0, 0.34, 0],
          [0.26, 0.3, 0.2],
          [-0.28, 0.31, 0.14],
          [0.14, 0.29, -0.26],
          [-0.2, 0.3, -0.2]
        ];
        for (const [px, py, pz] of positions) {
          const bloom = new THREE.Mesh(new THREE.SphereGeometry(0.16, 10, 10), petalMat);
          bloom.position.set(px, py, pz);
          bloom.castShadow = true;
          group.add(bloom);
        }
        break;
      }
      case 'lawn': {
        const patch = new THREE.Mesh(
          new THREE.CylinderGeometry(0.95, 0.98, 0.08, 18),
          new THREE.MeshStandardMaterial({ color: '#6FB869', roughness: 0.95 })
        );
        patch.position.y = 0.04;
        patch.receiveShadow = true;
        group.add(patch);
        break;
      }
      case 'decor': {
        const wood = new THREE.MeshStandardMaterial({ color: '#7D5C43', roughness: 0.8 });
        const roofMat = new THREE.MeshStandardMaterial({ color: '#A38266', roughness: 0.75 });
        const deck = new THREE.Mesh(new THREE.BoxGeometry(2.4, 0.14, 2.0), new THREE.MeshStandardMaterial({ color: '#C8AE92' }));
        deck.position.y = 0.07;
        deck.receiveShadow = true;
        group.add(deck);

        const corners = [
          [-1.05, -0.85],
          [1.05, -0.85],
          [-1.05, 0.85],
          [1.05, 0.85]
        ];
        for (const [cx, cz] of corners) {
          const post = new THREE.Mesh(new THREE.BoxGeometry(0.12, 1.55, 0.12), wood);
          post.position.set(cx, 0.85, cz);
          post.castShadow = true;
          group.add(post);
        }
        const roof = new THREE.Mesh(new THREE.BoxGeometry(2.6, 0.12, 2.2), roofMat);
        roof.position.y = 1.65;
        roof.castShadow = true;
        group.add(roof);
        break;
      }
      case 'sensor': {
        const stake = new THREE.Mesh(
          new THREE.CylinderGeometry(0.05, 0.05, 0.75, 8),
          new THREE.MeshStandardMaterial({ color: '#FFFFFF', metalness: 0.2 })
        );
        stake.position.y = 0.38;
        stake.castShadow = true;
        group.add(stake);

        const box = new THREE.Mesh(
          new THREE.BoxGeometry(0.32, 0.26, 0.2),
          new THREE.MeshStandardMaterial({ color: '#59358F', roughness: 0.35 })
        );
        box.position.y = 0.78;
        box.castShadow = true;
        group.add(box);

        const led = new THREE.Mesh(
          new THREE.SphereGeometry(0.06, 8, 8),
          new THREE.MeshBasicMaterial({ color: '#4ADE80' })
        );
        led.position.set(0, 0.78, 0.12);
        group.add(led);
        break;
      }
      case 'light': {
        const pole = new THREE.Mesh(
          new THREE.CylinderGeometry(0.04, 0.06, 1.15, 8),
          new THREE.MeshStandardMaterial({ color: '#39324A', metalness: 0.4 })
        );
        pole.position.y = 0.58;
        pole.castShadow = true;
        group.add(pole);

        const lamp = new THREE.Mesh(
          new THREE.SphereGeometry(0.18, 12, 12),
          new THREE.MeshStandardMaterial({ color: '#FFE58F', emissive: '#F2C94C', emissiveIntensity: 0.9 })
        );
        lamp.position.y = 1.18;
        group.add(lamp);
        break;
      }
      case 'irrigation': {
        const zoneRing = new THREE.Mesh(
          new THREE.RingGeometry(0.18, 0.9, 24),
          new THREE.MeshBasicMaterial({ color: '#3E9CD6', transparent: true, opacity: 0.35, side: THREE.DoubleSide })
        );
        zoneRing.rotation.x = -Math.PI / 2;
        zoneRing.position.y = 0.03;
        group.add(zoneRing);

        const nozzle = new THREE.Mesh(
          new THREE.CylinderGeometry(0.07, 0.1, 0.38, 8),
          new THREE.MeshStandardMaterial({ color: '#2B7BB9', roughness: 0.3 })
        );
        nozzle.position.y = 0.19;
        nozzle.castShadow = true;
        group.add(nozzle);

        const drop = new THREE.Mesh(
          new THREE.ConeGeometry(0.14, 0.24, 10),
          new THREE.MeshStandardMaterial({ color: '#63B8EE', transparent: true, opacity: 0.85 })
        );
        drop.position.y = 0.5;
        group.add(drop);
        break;
      }
    }

    this.applyTransform(group, el);
    return group;
  }

  private percentToWorld(xPct: number, yPct: number): { wx: number; wz: number } {
    const w = Math.max(4, Math.min(36, Number(this.widthM) || 12));
    const l = Math.max(4, Math.min(36, Number(this.lengthM) || 9));
    return {
      wx: ((xPct - 50) / 100) * (w - 1.2),
      wz: ((yPct - 50) / 100) * (l - 1.2)
    };
  }

  private worldToPercent(wx: number, wz: number): { x: number; y: number } {
    const w = Math.max(4, Math.min(36, Number(this.widthM) || 12));
    const l = Math.max(4, Math.min(36, Number(this.lengthM) || 9));
    const x = Math.round(Math.max(5, Math.min(95, (wx / Math.max(1, w - 1.2)) * 100 + 50)));
    const y = Math.round(Math.max(5, Math.min(95, (wz / Math.max(1, l - 1.2)) * 100 + 50)));
    return { x, y };
  }

  private applyTransform(obj: THREE.Object3D, el: GardenDesignElement): void {
    const { wx, wz } = this.percentToWorld(el.x, el.y);
    obj.position.set(wx, 0, wz);
    const scale = Math.max(0.55, Math.min(1.85, (el.size || 60) / 60));
    obj.scale.setScalar(scale);
    obj.rotation.y = ((el.rotationY || 0) * Math.PI) / 180;
  }

  private syncMeshes(): void {
    if (!this.elementsGroup) return;
    const list = this.elements();
    const keepIds = new Set(list.map((e) => e.id));

    for (const [id, mesh] of this.elementMeshes.entries()) {
      if (!keepIds.has(id)) {
        this.elementsGroup.remove(mesh);
        this.disposeObject(mesh);
        this.elementMeshes.delete(id);
      }
    }

    for (const el of list) {
      let mesh = this.elementMeshes.get(el.id);
      if (!mesh) {
        mesh = this.createElementMesh(el);
        this.elementsGroup.add(mesh);
        this.elementMeshes.set(el.id, mesh);
      } else {
        this.applyTransform(mesh, el);
      }
    }
    this.updateSelectionRing();
  }

  private updateSelectionRing(): void {
    if (!this.selectionRing) return;
    const id = this.selectedId();
    const mesh = id ? this.elementMeshes.get(id) : null;
    if (mesh) {
      this.selectionRing.position.x = mesh.position.x;
      this.selectionRing.position.z = mesh.position.z;
      this.selectionRing.scale.setScalar(Math.max(0.9, mesh.scale.x * 1.15));
      this.selectionRing.visible = true;
    } else {
      this.selectionRing.visible = false;
    }
  }

  private updatePointer(e: PointerEvent): void {
    const dom = this.renderer?.domElement;
    if (!dom) return;
    const rect = dom.getBoundingClientRect();
    this.pointer.x = ((e.clientX - rect.left) / rect.width) * 2 - 1;
    this.pointer.y = -((e.clientY - rect.top) / rect.height) * 2 + 1;
  }

  private findElementIdFromHit(obj: THREE.Object3D | null): string | null {
    let cur = obj;
    while (cur) {
      if (cur.userData && cur.userData['elementId']) {
        return cur.userData['elementId'] as string;
      }
      cur = cur.parent;
    }
    return null;
  }

  private handlePointerDown(e: PointerEvent): void {
    if (!this.camera || !this.elementsGroup) return;
    this.updatePointer(e);
    this.raycaster.setFromCamera(this.pointer, this.camera);
    const hits = this.raycaster.intersectObjects(this.elementsGroup.children, true);
    if (hits.length > 0) {
      const id = this.findElementIdFromHit(hits[0].object);
      if (id) {
        this.draggingId = id;
        this.draggingMesh = this.elementMeshes.get(id) ?? null;
        if (this.controls) this.controls.enabled = false;
        this.zone.run(() => {
          this.selectedId.set(id);
          this.updateSelectionRing();
        });
        return;
      }
    }
    this.zone.run(() => {
      this.selectedId.set(null);
      this.updateSelectionRing();
    });
  }

  private handlePointerMove(e: PointerEvent): void {
    if (!this.draggingMesh || !this.draggingId || !this.camera) return;
    this.updatePointer(e);
    this.raycaster.setFromCamera(this.pointer, this.camera);
    const target = new THREE.Vector3();
    if (this.raycaster.ray.intersectPlane(this.dragPlane, target)) {
      const w = Math.max(4, Math.min(36, Number(this.widthM) || 12));
      const l = Math.max(4, Math.min(36, Number(this.lengthM) || 9));
      const clampedX = Math.max(-w / 2 + 0.7, Math.min(w / 2 - 0.7, target.x));
      const clampedZ = Math.max(-l / 2 + 0.7, Math.min(l / 2 - 0.7, target.z));
      this.draggingMesh.position.x = clampedX;
      this.draggingMesh.position.z = clampedZ;
      if (this.selectionRing) {
        this.selectionRing.position.x = clampedX;
        this.selectionRing.position.z = clampedZ;
      }
    }
  }

  private handlePointerUp(): void {
    if (!this.draggingMesh || !this.draggingId) return;
    const id = this.draggingId;
    const { x, y } = this.worldToPercent(this.draggingMesh.position.x, this.draggingMesh.position.z);
    this.draggingMesh = null;
    this.draggingId = null;
    if (this.controls) this.controls.enabled = true;
    this.zone.run(() => {
      this.elements.update((list) => list.map((el) => (el.id === id ? { ...el, x, y } : el)));
    });
  }

  private disposeGroup(obj: THREE.Object3D): void {
    obj.traverse((child) => {
      if ((child as THREE.Mesh).geometry) {
        (child as THREE.Mesh).geometry.dispose();
      }
      const mat = (child as THREE.Mesh).material;
      if (Array.isArray(mat)) mat.forEach((m) => m.dispose());
      else if (mat) mat.dispose();
    });
  }

  private disposeObject(obj: THREE.Object3D): void {
    this.disposeGroup(obj);
  }

  // === Public UI Handlers ===

  resetCamera(): void {
    if (!this.camera || !this.controls) return;
    this.camera.position.set(13, 11, 14);
    this.controls.target.set(0, 0, 0);
    this.controls.update();
  }

  onDimensionsChange(): void {
    this.rebuildGround();
    this.syncMeshes();
  }

  onGardenChange(gId: number | null): void {
    this.selectedGardenId.set(gId);
    this.editingDesignId.set(null);
    if (gId) this.loadDesigns(gId);
    else this.savedDesigns.set([]);
  }

  loadDesigns(gardenId: number): void {
    this.loadingDesigns.set(true);
    this.api.getGardenDesigns(gardenId).subscribe({
      next: (list) => {
        this.savedDesigns.set(list);
        this.loadingDesigns.set(false);
      },
      error: () => {
        this.loadingDesigns.set(false);
        this.errorMsg.set('Impossible de charger les conceptions sauvegardées.');
      }
    });
  }

  selectedElement(): GardenDesignElement | null {
    const id = this.selectedId();
    return this.elements().find((e) => e.id === id) ?? null;
  }

  scaleLabel(size: number): string {
    return `${Math.round((size / 60) * 100)}%`;
  }

  updateSelectedSize(size: number): void {
    const id = this.selectedId();
    if (!id) return;
    this.elements.update((list) => list.map((el) => (el.id === id ? { ...el, size: Number(size) } : el)));
    this.syncMeshes();
  }

  updateSelectedRotation(rotationY: number): void {
    const id = this.selectedId();
    if (!id) return;
    this.elements.update((list) => list.map((el) => (el.id === id ? { ...el, rotationY: Number(rotationY) } : el)));
    this.syncMeshes();
  }

  addElement(preset: { type: GardenDesignElement['type']; label: string; icon: string; color: string; size: number; plantId?: number }): void {
    const el: GardenDesignElement = {
      id: `${preset.type}-${Date.now()}-${Math.floor(Math.random() * 1000)}`,
      type: preset.type,
      label: preset.label,
      icon: preset.icon,
      color: preset.color,
      x: 24 + Math.floor(Math.random() * 52),
      y: 24 + Math.floor(Math.random() * 52),
      size: preset.size,
      plantId: preset.plantId,
      rotationY: 0
    };
    this.elements.update((list) => [...list, el]);
    this.selectedId.set(el.id);
    this.syncMeshes();
  }

  addCatalogPlant(): void {
    const plant = this.catalogPlants().find((p) => p.id === this.selectedCatalogPlantId);
    if (!plant) return;
    const cat = (plant.categoryCode || '').toUpperCase();
    const isTree = cat.includes('TREE') || cat.includes('PALM') || cat.includes('FRUIT');
    this.addElement({
      type: isTree ? 'tree' : 'flower',
      label: this.i18n.pick(plant.nameFr, plant.nameAr, plant.nameEn),
      icon: isTree ? '🌳' : '🌺',
      color: isTree ? '#4B8B59' : '#B57BE0',
      size: isTree ? 72 : 58,
      plantId: plant.id
    });
  }

  removeSelected(): void {
    const id = this.selectedId();
    if (!id) return;
    this.elements.update((list) => list.filter((e) => e.id !== id));
    this.selectedId.set(null);
    this.syncMeshes();
  }

  clearStage(): void {
    this.elements.set([]);
    this.selectedId.set(null);
    this.syncMeshes();
  }

  loadStarterLayout(): void {
    this.elements.set([
      { id: 'd1', type: 'decor', label: 'Pergola', icon: '🪑', color: '#8F6A4A', x: 50, y: 24, size: 76, rotationY: 0 },
      { id: 't1', type: 'tree', label: 'Olivier', icon: '🌳', color: '#4B8B59', x: 18, y: 28, size: 70, rotationY: 20 },
      { id: 't2', type: 'tree', label: 'Agrume', icon: '🌳', color: '#5A9E52', x: 84, y: 28, size: 62, rotationY: 0 },
      { id: 'f1', type: 'flower', label: 'Lavande', icon: '🌸', color: '#9D6FD4', x: 24, y: 74, size: 60, rotationY: 0 },
      { id: 'f2', type: 'flower', label: 'Liseron', icon: '🌺', color: '#7853AE', x: 76, y: 72, size: 58, rotationY: 0 },
      { id: 's1', type: 'sensor', label: 'Capteur sol', icon: '📡', color: '#59358F', x: 54, y: 66, size: 58, rotationY: 0 },
      { id: 'i1', type: 'irrigation', label: 'Goutte-à-goutte', icon: '💧', color: '#3E9CD6', x: 70, y: 52, size: 56, rotationY: 0 },
      { id: 'l1', type: 'light', label: 'Balise solaire', icon: '💡', color: '#F2C94C', x: 35, y: 50, size: 56, rotationY: 0 }
    ]);
    this.syncMeshes();
  }

  saveDesign(): void {
    const gId = this.selectedGardenId();
    if (!gId) return;
    this.saving.set(true);
    this.errorMsg.set('');
    this.toast.set('');
    const payload = {
      gardenId: gId,
      name: this.designName.trim() || 'Conception Morning Glory',
      notes: `${this.widthM}m x ${this.lengthM}m - ${this.elements().length} éléments (Three.js)`,
      layout: {
        widthM: this.widthM,
        lengthM: this.lengthM,
        elements: this.elements()
      }
    };

    const editId = this.editingDesignId();
    const obs = editId
      ? this.api.updateGardenDesign(editId, payload)
      : this.api.createGardenDesign(payload);

    obs.subscribe({
      next: () => {
        this.saving.set(false);
        this.toast.set(editId ? 'Conception mise à jour dans PostgreSQL !' : 'Conception sauvegardée dans PostgreSQL !');
        this.loadDesigns(gId);
      },
      error: (err) => {
        this.saving.set(false);
        this.errorMsg.set(err?.error?.message || 'Erreur lors de la sauvegarde de la conception.');
      }
    });
  }

  loadDesign(d: GardenDesignDto): void {
    this.editingDesignId.set(d.id);
    this.designName = d.name;
    this.widthM = d.layout?.widthM ?? 12;
    this.lengthM = d.layout?.lengthM ?? 9;
    this.elements.set(Array.isArray(d.layout?.elements) ? d.layout.elements.map((e) => ({ ...e })) : []);
    this.selectedId.set(null);
    this.rebuildGround();
    this.syncMeshes();
    this.toast.set(`Conception « ${d.name} » chargée en 3D.`);
  }

  deleteDesign(id: number): void {
    const gId = this.selectedGardenId();
    if (!confirm('Supprimer cette conception sauvegardée ?')) return;
    this.api.deleteGardenDesign(id).subscribe({
      next: () => {
        if (this.editingDesignId() === id) this.editingDesignId.set(null);
        if (gId) this.loadDesigns(gId);
      },
      error: () => this.errorMsg.set('Impossible de supprimer cette conception.')
    });
  }
}
