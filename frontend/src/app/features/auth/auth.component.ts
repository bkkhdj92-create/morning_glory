import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, RouterLink } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TranslationService } from '../../core/services/translation.service';
import { TranslatePipe } from '../../core/pipes/translate.pipe';

@Component({
  selector: 'app-auth',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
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
        <button (click)="i18n.toggleLanguage()"
                class="text-xs font-semibold px-3.5 py-2 rounded-full bg-white/85 backdrop-blur border border-[#59358F]/15 text-[#59358F] shadow-sm hover:bg-white transition">
          {{ i18n.currentLang() === 'FR' ? 'FR | AR' : 'AR | FR' }}
        </button>
      </div>

      <!-- Centered Auth Card faithful to mockup -->
      <div class="relative z-10 w-full max-w-[440px] bg-white/95 backdrop-blur-xl rounded-[2rem] shadow-[0_24px_60px_-20px_rgba(89,53,143,0.28)] border border-white p-6 sm:p-9 mt-12 fade-in-up">
        <!-- Crest logo -->
        <div class="text-center mb-6">
          <img src="/assets/images/morning-glory-logo.svg" alt="Morning Glory" class="w-24 h-24 mx-auto mb-1">
          <p class="text-[11px] font-bold tracking-[0.2em] uppercase text-[#59358F]">{{ 'BRAND.SUBTITLE' | translate }}</p>
          <h1 class="font-display text-2xl sm:text-3xl font-bold text-[#292044] mt-3">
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
              {{ loading() ? 'Connexion...' : ('AUTH.SUBMIT_LOGIN' | translate) }}
            </button>

            <div class="relative my-3 text-center">
              <span class="absolute inset-x-0 top-1/2 h-px bg-[#59358F]/10"></span>
              <span class="relative bg-white px-3 text-xs text-[#6E6288]">Ou</span>
            </div>

            <button type="button" (click)="googleNote.set(true)"
                    class="w-full min-h-[44px] rounded-full border border-[#59358F]/15 bg-white hover:bg-[#F3EDFC] text-sm font-medium text-[#292044] inline-flex items-center justify-center gap-2 transition">
              <span class="font-bold text-[#59358F]">G</span>
              Continuer avec Google
            </button>

            <!-- Quick demo credentials -->
            <div class="pt-4 mt-2 border-t border-[#59358F]/10">
              <p class="text-[11px] font-semibold uppercase tracking-wider text-[#6E6288] text-center mb-2.5">
                {{ 'AUTH.DEMO_TITLE' | translate }}
              </p>
              <div class="grid grid-cols-2 gap-2.5">
                <button type="button" (click)="demoLogin('client@morningglory.ma', 'Client123!')"
                        class="mg-btn-sage text-xs py-2.5">
                  🌿 {{ 'AUTH.DEMO_CLIENT' | translate }}
                </button>
                <button type="button" (click)="demoLogin('admin@morningglory.ma', 'Admin123!')"
                        class="mg-btn-secondary text-xs py-2.5">
                  🛡️ {{ 'AUTH.DEMO_ADMIN' | translate }}
                </button>
              </div>
              <p class="text-[11px] text-center text-[#6E6288] mt-3">
                {{ 'AUTH.NO_ACCOUNT' | translate }}
                <button type="button" (click)="switchMode('signup')" class="text-[#59358F] font-semibold hover:underline">
                  {{ 'AUTH.SIGNUP_LINK' | translate }}
                </button>
              </p>
            </div>
          </form>
        } @else {
          <form (ngSubmit)="submitSignup()" #signupForm="ngForm" class="space-y-3">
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
            <div class="relative">
              <input [(ngModel)]="signupPassword" name="signupPassword" [type]="showPassword() ? 'text' : 'password'"
                     required minlength="6" placeholder="Mot de passe (min. 6 caractères)" class="mg-input pe-11">
              <button type="button" (click)="showPassword.set(!showPassword())"
                      class="absolute end-3 top-1/2 -translate-y-1/2 text-xs text-[#6E6288] p-1">
                {{ showPassword() ? '🙈' : '👁️' }}
              </button>
            </div>
            <p class="text-[11px] text-[#6E6288] bg-[#F3EDFC] px-3 py-2 rounded-xl">
              Rôles backend disponibles : <strong class="text-[#59358F]">ROLE_USER</strong> (Client & Espace Pro B2B) et <strong class="text-[#59358F]">ROLE_ADMIN</strong>.
            </p>
            <button type="submit" [disabled]="loading() || !signupForm.valid" class="mg-btn-primary w-full py-3.5">
              {{ loading() ? 'Création...' : ('AUTH.SUBMIT_SIGNUP' | translate) }}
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
  private readonly route = inject(ActivatedRoute);
  readonly i18n = inject(TranslationService);

  readonly mode = signal<'login' | 'signup'>('login');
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

  ngOnInit(): void {
    const paramMode = this.route.snapshot.queryParamMap.get('mode');
    if (paramMode === 'signup') {
      this.mode.set('signup');
    }
    const existing = this.auth.currentUser();
    if (existing) {
      this.auth.redirectByRole(existing.role);
    }
  }

  switchMode(next: 'login' | 'signup'): void {
    this.errorMessage.set('');
    this.googleNote.set(false);
    this.mode.set(next);
  }

  demoLogin(email: string, password: string): void {
    this.loginEmail = email;
    this.loginPassword = password;
    this.submitLogin();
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
    this.loading.set(true);
    this.auth.register({
      fullName: this.signupFullName,
      email: this.signupEmail,
      password: this.signupPassword,
      phone: this.signupPhone,
      city: this.signupCity,
      languagePref: this.i18n.currentLang()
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
