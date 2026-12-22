import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { ApiService } from '../../core/services/api.service';
import { TranslationService } from '../../core/services/translation.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';
import { LanguageSwitcherComponent } from '../../shared/components/language-switcher/language-switcher.component';
import { RegionSummaryDto } from '../../core/models/api.models';

@Component({
  selector: 'app-auth',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe, LanguageSwitcherComponent],
  template: `
    <div class="min-h-screen relative flex items-center justify-center p-4 sm:p-8 bg-[#F3EDFC] overflow-hidden">
      <!-- Soft botanical backdrop matching mockup -->
      <img src="/assets/images/landing-flora.jpg" alt=""
           class="pointer-events-none absolute inset-0 w-full h-full object-cover opacity-30">
      <div class="pointer-events-none absolute inset-0 bg-gradient-to-b from-[#F3EDFC]/75 via-white/55 to-[#E9DDF7]/85"></div>

      <!-- Top controls -->
      <div class="absolute top-4 inset-x-4 sm:top-6 sm:inset-x-8 flex items-center justify-between z-20 max-w-5xl mx-auto">
        <a routerLink="/" class="inline-flex items-center gap-2 text-sm font-semibold text-[#59358F] bg-white/85 backdrop-blur px-4 py-2 rounded-full border border-[#59358F]/15 shadow-sm hover:bg-white transition">
          ← {{ 'NAV.BACK_TO_SITE' | translate }}
        </a>
        <div class="bg-white/90 backdrop-blur rounded-full p-0.5 shadow-sm">
          <app-language-switcher></app-language-switcher>
        </div>
      </div>

      <!-- Centered Auth Card faithful to mockup -->
      <div class="relative z-10 w-full max-w-[490px] bg-white/95 backdrop-blur-xl rounded-[2rem] shadow-[0_24px_60px_-20px_rgba(89,53,143,0.28)] border border-white p-6 sm:p-9 mt-14 mb-6 fade-in-up">
        <!-- Crest logo -->
        <div class="text-center mb-5">
          <img src="/assets/images/morning-glory-logo.svg" alt="Morning Glory" class="w-20 h-20 mx-auto mb-1">
          <p class="text-[11px] font-bold tracking-[0.2em] uppercase text-[#59358F]">{{ 'BRAND.SUBTITLE' | translate }}</p>
          <h1 class="font-display text-2xl sm:text-3xl font-bold text-[#292044] mt-2">
            {{ mode() === 'login' ? ('AUTH.WELCOME_BACK' | translate) : ('AUTH.CREATE_ACCOUNT' | translate) }}
          </h1>
          <p class="text-sm text-[#6E6288] mt-1">
            {{ mode() === 'login' ? ('AUTH.WELCOME_SUB' | translate) : ('AUTH.CREATE_SUB' | translate) }}
          </p>
        </div>

        <!-- Tabs -->
        <div class="bg-[#F3EDFC] p-1 rounded-full grid grid-cols-2 mb-5">
          <button type="button" (click)="switchMode('login')"
                  class="min-h-[40px] rounded-full text-sm font-semibold transition"
                  [class]="mode() === 'login' ? 'bg-white text-[#59358F] shadow-sm' : 'text-[#6E6288] hover:text-[#59358F]'">
            {{ 'AUTH.LOGIN_TAB' | translate }}
          </button>
          <button type="button" (click)="switchMode('signup')"
                  class="min-h-[40px] rounded-full text-sm font-semibold transition"
                  [class]="mode() === 'signup' ? 'bg-white text-[#59358F] shadow-sm' : 'text-[#6E6288] hover:text-[#59358F]'">
            {{ 'AUTH.SIGNUP_TAB' | translate }}
          </button>
        </div>

        @if (errorMessage()) {
          <div class="mb-4 p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs sm:text-sm">
            {{ errorMessage() }}
          </div>
        }

        @if (googleNote()) {
          <div class="mb-4 p-3 rounded-2xl bg-[#F3EDFC] border border-[#59358F]/20 text-[#59358F] text-xs">
            ℹ️ {{ 'AUTH.GOOGLE_NOTE' | translate }}
          </div>
        }

        @if (mode() === 'login') {
          <form (ngSubmit)="submitLogin()" #loginForm="ngForm" class="space-y-3.5">
            <div class="relative">
              <span class="absolute start-4 top-1/2 -translate-y-1/2 text-[#7853AE] text-sm">✉️</span>
              <input [(ngModel)]="loginEmail" name="loginEmail" type="email" required email autocomplete="email"
                     [placeholder]="'AUTH.EMAIL' | translate"
                     class="mg-input ps-11">
            </div>

            <div class="relative">
              <span class="absolute start-4 top-1/2 -translate-y-1/2 text-[#7853AE] text-sm">🔒</span>
              <input [(ngModel)]="loginPassword" name="loginPassword" [type]="showPassword() ? 'text' : 'password'"
                     required minlength="4" autocomplete="current-password"
                     [placeholder]="'AUTH.PASSWORD' | translate"
                     class="mg-input ps-11 pe-11">
              <button type="button" (click)="showPassword.set(!showPassword())"
                      class="absolute end-3 top-1/2 -translate-y-1/2 text-xs text-[#6E6288] hover:text-[#59358F] p-1">
                {{ showPassword() ? '🙈' : '👁️' }}
              </button>
            </div>

            <button type="submit" [disabled]="loading() || !loginForm.valid" class="mg-btn-primary w-full py-3.5 mt-1">
              {{ loading() ? ('COMMON.LOADING' | translate) : ('AUTH.SUBMIT_LOGIN' | translate) }}
            </button>

            <div class="relative my-3 text-center">
              <span class="absolute inset-x-0 top-1/2 h-px bg-[#59358F]/10"></span>
              <span class="relative bg-white px-3 text-xs text-[#6E6288]">Ou</span>
            </div>

            <button type="button" (click)="googleNote.set(true)"
                    class="w-full min-h-[44px] rounded-full border border-[#59358F]/15 bg-white hover:bg-[#F3EDFC] text-sm font-medium text-[#6E6288] inline-flex items-center justify-center gap-2 transition">
              <span class="font-bold text-[#59358F]">G</span>
              <span>Google — {{ 'AUTH.GOOGLE_SOON' | translate }}</span>
            </button>

            @if (demoMode()) {
              <div class="pt-4 mt-2 border-t border-[#59358F]/10">
                <p class="text-[11px] font-semibold uppercase tracking-wider text-[#6E6288] text-center mb-2.5">
                  {{ 'AUTH.DEMO_TITLE' | translate }}
                </p>
                <div class="grid grid-cols-3 gap-2">
                  <button type="button" (click)="runDemoLogin('USER')" [disabled]="loading()"
                          class="mg-btn-sage text-[11px] py-2 px-2">
                    🌿 {{ 'AUTH.DEMO_CLIENT' | translate }}
                  </button>
                  <button type="button" (click)="runDemoLogin('PRO')" [disabled]="loading()"
                          class="mg-btn-outline text-[11px] py-2 px-2">
                    🏢 {{ 'AUTH.DEMO_PRO' | translate }}
                  </button>
                  <button type="button" (click)="runDemoLogin('ADMIN')" [disabled]="loading()"
                          class="mg-btn-secondary text-[11px] py-2 px-2">
                    🛡️ {{ 'AUTH.DEMO_ADMIN' | translate }}
                  </button>
                </div>
              </div>
            }

            <p class="text-[11px] text-center text-[#6E6288] pt-3">
              {{ 'AUTH.NO_ACCOUNT' | translate }}
              <button type="button" (click)="switchMode('signup')" class="text-[#59358F] font-semibold hover:underline">
                {{ 'AUTH.SIGNUP_LINK' | translate }}
              </button>
            </p>
          </form>
        } @else {
          <form (ngSubmit)="submitSignup()" #signupForm="ngForm" class="space-y-3">
            <!-- Account Type selector -->
            <div>
              <p class="text-xs font-semibold text-[#6E6288] mb-2">{{ 'AUTH.ACCOUNT_TYPE' | translate }}</p>
              <div class="grid grid-cols-2 gap-2.5">
                <button type="button" (click)="accountType.set('USER')"
                        class="p-3 rounded-2xl border text-start transition"
                        [class]="accountType() === 'USER'
                          ? 'border-[#59358F] bg-[#F3EDFC] shadow-sm'
                          : 'border-[#59358F]/15 bg-white hover:bg-[#F3EDFC]/50'">
                  <p class="text-sm font-bold text-[#292044]">🌿 {{ 'AUTH.TYPE_USER' | translate }}</p>
                  <p class="text-[11px] text-[#6E6288] mt-0.5">{{ 'AUTH.TYPE_USER_DESC' | translate }}</p>
                </button>
                <button type="button" (click)="accountType.set('PRO')"
                        class="p-3 rounded-2xl border text-start transition"
                        [class]="accountType() === 'PRO'
                          ? 'border-[#59358F] bg-[#F3EDFC] shadow-sm'
                          : 'border-[#59358F]/15 bg-white hover:bg-[#F3EDFC]/50'">
                  <p class="text-sm font-bold text-[#292044]">🏢 {{ 'AUTH.TYPE_PRO' | translate }}</p>
                  <p class="text-[11px] text-[#6E6288] mt-0.5">{{ 'AUTH.TYPE_PRO_DESC' | translate }}</p>
                </button>
              </div>
            </div>

            <input [(ngModel)]="signupFullName" name="signupFullName" type="text" required minlength="2"
                   [placeholder]="'AUTH.FULL_NAME' | translate" class="mg-input">
            <input [(ngModel)]="signupEmail" name="signupEmail" type="email" required email
                   [placeholder]="'AUTH.EMAIL' | translate" class="mg-input">

            <div class="grid grid-cols-2 gap-2.5">
              <input [(ngModel)]="signupPhone" name="signupPhone" type="tel"
                     [placeholder]="'AUTH.PHONE' | translate" class="mg-input">
              <input [(ngModel)]="signupCity" name="signupCity" type="text" required
                     [placeholder]="'AUTH.CITY' | translate" class="mg-input">
            </div>

            @if (accountType() === 'PRO') {
              <div class="p-3.5 rounded-2xl bg-[#F3EDFC]/65 border border-[#59358F]/15 space-y-2.5">
                <p class="text-[11px] font-bold uppercase tracking-wider text-[#59358F]">
                  🏢 {{ 'NAV.B2B_PROFILE' | translate }}
                </p>
                <input [(ngModel)]="companyName" name="companyName" type="text" required
                       [placeholder]="'AUTH.COMPANY_NAME' | translate" class="mg-input bg-white">
                <div class="grid grid-cols-1 sm:grid-cols-2 gap-2.5">
                  <select [(ngModel)]="activityType" name="activityType" required class="mg-input bg-white">
                    <option value="Entreprise de paysagisme">Entreprise de paysagisme</option>
                    <option value="Bureau d'études">Bureau d'études</option>
                    <option value="Pépinière">Pépinière</option>
                    <option value="Hôtellerie / Riad">Hôtellerie / Riad</option>
                    <option value="Promotion immobilière">Promotion immobilière</option>
                  </select>
                  <select [(ngModel)]="selectedRegionId" name="selectedRegionId" class="mg-input bg-white">
                    <option [ngValue]="null">{{ 'AUTH.REGION' | translate }}</option>
                    @for (r of regions(); track r.id) {
                      <option [ngValue]="r.id">{{ i18n.pick(r.nameFr, r.nameAr, r.nameEn) }}</option>
                    }
                  </select>
                </div>
                <input [(ngModel)]="website" name="website" type="url"
                       [placeholder]="'AUTH.WEBSITE' | translate" class="mg-input bg-white">
                <textarea [(ngModel)]="companyDescription" name="companyDescription" rows="2"
                          [placeholder]="'AUTH.COMPANY_DESC' | translate" class="mg-input bg-white"></textarea>
              </div>
            }

            <div class="relative">
              <input [(ngModel)]="signupPassword" name="signupPassword" [type]="showPassword() ? 'text' : 'password'"
                     required minlength="6" placeholder="Mot de passe (min. 6 caractères)" class="mg-input pe-11">
              <button type="button" (click)="showPassword.set(!showPassword())"
                      class="absolute end-3 top-1/2 -translate-y-1/2 text-xs text-[#6E6288] p-1">
                {{ showPassword() ? '🙈' : '👁️' }}
              </button>
            </div>

            <button type="submit" [disabled]="loading() || !signupForm.valid || (accountType() === 'PRO' && !companyName.trim())"
                    class="mg-btn-primary w-full py-3.5">
              {{ loading() ? ('COMMON.LOADING' | translate) : ('AUTH.SUBMIT_SIGNUP' | translate) }}
            </button>

            <p class="text-[11px] text-center text-[#6E6288] pt-2">
              {{ 'AUTH.HAVE_ACCOUNT' | translate }}
              <button type="button" (click)="switchMode('login')" class="text-[#59358F] font-semibold hover:underline">
                {{ 'AUTH.LOGIN_LINK' | translate }}
              </button>
            </p>
          </form>
        }
      </div>
    </div>
  `
})
export class AuthComponent implements OnInit {
  private readonly auth = inject(AuthService);
  private readonly api = inject(ApiService);
  private readonly route = inject(ActivatedRoute);
  readonly i18n = inject(TranslationService);

  readonly mode = signal<'login' | 'signup'>('login');
  readonly accountType = signal<'USER' | 'PRO'>('USER');
  readonly demoMode = signal(false);
  readonly regions = signal<RegionSummaryDto[]>([]);
  readonly loading = signal(false);
  readonly errorMessage = signal('');
  readonly showPassword = signal(false);
  readonly googleNote = signal(false);

  loginEmail = '';
  loginPassword = '';

  signupFullName = '';
  signupEmail = '';
  signupPhone = '';
  signupCity = 'Tétouan';
  signupPassword = '';

  companyName = '';
  activityType = 'Entreprise de paysagisme';
  selectedRegionId: number | null = null;
  website = '';
  companyDescription = '';

  ngOnInit(): void {
    const paramMode = this.route.snapshot.queryParamMap.get('mode');
    const paramType = this.route.snapshot.queryParamMap.get('type');
    if (paramMode === 'signup') {
      this.mode.set('signup');
    }
    if (paramType === 'PRO') {
      this.accountType.set('PRO');
    }
    const existing = this.auth.currentUser();
    if (existing) {
      this.auth.redirectByRole(existing.role);
      return;
    }
    this.auth.getAuthConfig().subscribe({
      next: (cfg) => this.demoMode.set(!!cfg.demoMode),
      error: () => this.demoMode.set(false)
    });
    this.api.getRegions().subscribe({
      next: (list) => this.regions.set(list),
      error: () => {}
    });
  }

  switchMode(next: 'login' | 'signup'): void {
    this.errorMessage.set('');
    this.googleNote.set(false);
    this.mode.set(next);
  }

  runDemoLogin(role: 'USER' | 'PRO' | 'ADMIN'): void {
    this.errorMessage.set('');
    this.loading.set(true);
    this.auth.demoLogin(role).subscribe({
      next: (res) => {
        this.loading.set(false);
        this.auth.redirectByRole(res.role);
      },
      error: (err) => {
        this.loading.set(false);
        this.errorMessage.set(err?.error?.message || 'Mode démonstration indisponible.');
      }
    });
  }

  submitLogin(): void {
    this.errorMessage.set('');
    this.loading.set(true);
    this.auth.login({ email: this.loginEmail, password: this.loginPassword }).subscribe({
      next: (res) => {
        this.loading.set(false);
        this.auth.redirectByRole(res.role);
      },
      error: (err) => {
        this.loading.set(false);
        this.errorMessage.set(err?.error?.message || 'Identifiants invalides. Vérifiez votre e-mail et mot de passe.');
      }
    });
  }

  submitSignup(): void {
    this.errorMessage.set('');
    if (this.accountType() === 'PRO' && !this.companyName.trim()) {
      this.errorMessage.set('Le nom de l’entreprise est requis pour un compte professionnel.');
      return;
    }
    this.loading.set(true);
    this.auth.register({
      fullName: this.signupFullName,
      email: this.signupEmail,
      password: this.signupPassword,
      phone: this.signupPhone,
      city: this.signupCity,
      languagePref: this.i18n.currentLang(),
      accountType: this.accountType(),
      companyName: this.accountType() === 'PRO' ? this.companyName.trim() : undefined,
      activityType: this.accountType() === 'PRO' ? this.activityType : undefined,
      regionId: this.accountType() === 'PRO' ? this.selectedRegionId : undefined,
      website: this.accountType() === 'PRO' ? this.website || undefined : undefined,
      companyDescription: this.accountType() === 'PRO' ? this.companyDescription || undefined : undefined
    }).subscribe({
      next: (res) => {
        this.loading.set(false);
        this.auth.redirectByRole(res.role);
      },
      error: (err) => {
        this.loading.set(false);
        this.errorMessage.set(err?.error?.message || 'Erreur lors de la création du compte.');
      }
    });
  }
}
