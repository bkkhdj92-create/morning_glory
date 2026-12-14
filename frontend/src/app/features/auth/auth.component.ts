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
    <div class="min-h-screen bg-[#F3F0F8] flex flex-col lg:items-center lg:justify-center lg:p-8">
      <div class="lg:max-w-5xl w-full bg-white lg:rounded-3xl lg:shadow-2xl overflow-hidden grid lg:grid-cols-2 lg:border lg:border-[#3B3689]/10 min-h-screen lg:min-h-0">
        <!-- Mobile-Compact / Desktop Full Botanical Panel -->
        <div class="relative bg-[#3B3689] text-white p-5 sm:p-8 lg:p-12 flex flex-col justify-between lg:min-h-[420px]">
          <img src="https://images.unsplash.com/photo-1597848212624-a19eb35e2651?auto=format&fit=crop&w=1000&q=80"
               alt="Morning Glory Flower"
               class="absolute inset-0 w-full h-full object-cover opacity-25">
          <div class="relative z-10 flex items-center justify-between">
            <a routerLink="/" class="flex items-center gap-2">
              <span class="w-9 h-9 rounded-full bg-white/15 flex items-center justify-center">🌸</span>
              <span class="font-display text-xl sm:text-2xl text-white">Morning Glory</span>
            </a>
            <button (click)="i18n.toggleLanguage()"
                    class="font-data text-xs px-3 py-1.5 rounded-full bg-white/15 active:bg-white/25">
              {{ i18n.currentLang() }}
            </button>
          </div>

          <div class="relative z-10 my-4 lg:my-8 space-y-2 lg:space-y-4">
            <span class="inline-block px-3 py-1 rounded-full bg-[#E7C34A] text-[#231f58] font-data text-[11px] font-bold">
              Tétouan · Maroc
            </span>
            <h2 class="font-display text-2xl sm:text-3xl leading-snug">
              {{ mode() === 'login' ? ('AUTH.WELCOME_BACK' | translate) : ('AUTH.CREATE_ACCOUNT' | translate) }}
            </h2>
            <p class="hidden sm:block text-sm text-[#F3F0F8]/90 italic leading-relaxed">
              {{ 'AUTH.QUOTE' | translate }}
            </p>
          </div>

          <div class="hidden lg:block relative z-10 text-xs font-data text-white/75">
            Capteurs IoT · Caméras IA · Économie d'eau -34%
          </div>
        </div>

        <!-- Mobile-First Interactive Form -->
        <div class="p-5 sm:p-8 lg:p-10 flex flex-col justify-center">
          <div class="relative bg-[#F3F0F8] p-1 rounded-2xl grid grid-cols-2 mb-6">
            <div class="absolute top-1 bottom-1 w-[calc(50%-4px)] bg-[#3B3689] rounded-xl transition-transform duration-300"
                 [style.transform]="mode() === 'login' ? 'translateX(0%)' : (i18n.currentLang() === 'AR' ? 'translateX(-100%)' : 'translateX(100%)')">
            </div>
            <button type="button" (click)="switchMode('login')"
                    class="relative z-10 min-h-[44px] py-2.5 text-sm font-sans font-semibold transition-colors"
                    [class.text-white]="mode() === 'login'"
                    [class.text-[#3B3689]]="mode() !== 'login'">
              {{ 'AUTH.LOGIN_TAB' | translate }}
            </button>
            <button type="button" (click)="switchMode('signup')"
                    class="relative z-10 min-h-[44px] py-2.5 text-sm font-sans font-semibold transition-colors"
                    [class.text-white]="mode() === 'signup'"
                    [class.text-[#3B3689]]="mode() !== 'signup'">
              {{ 'AUTH.SIGNUP_TAB' | translate }}
            </button>
          </div>

          @if (errorMessage()) {
            <div class="mb-4 p-3 rounded-xl bg-red-50 border border-red-200 text-red-700 text-sm font-data">
              {{ errorMessage() }}
            </div>
          }

          @if (mode() === 'login') {
            <form (ngSubmit)="submitLogin()" class="space-y-4">
              <div>
                <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.EMAIL' | translate }}</label>
                <input [(ngModel)]="loginEmail" name="loginEmail" type="email" required autocomplete="email"
                       class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
              </div>
              <div>
                <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.PASSWORD' | translate }}</label>
                <input [(ngModel)]="loginPassword" name="loginPassword" type="password" required autocomplete="current-password"
                       class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
              </div>

              <button type="submit" [disabled]="loading()" class="mg-btn-primary w-full py-3">
                {{ loading() ? '...' : ('AUTH.SUBMIT_LOGIN' | translate) }}
              </button>

              <div class="pt-4 border-t border-slate-100">
                <p class="text-xs font-data text-slate-500 text-center mb-2.5">Accès rapide pour démonstration :</p>
                <div class="grid grid-cols-2 gap-3">
                  <button type="button" (click)="demoLogin('client@morningglory.ma', 'Client123!')"
                          class="mg-btn-sage text-xs">
                    🌿 {{ 'AUTH.DEMO_CLIENT' | translate }}
                  </button>
                  <button type="button" (click)="demoLogin('admin@morningglory.ma', 'Admin123!')"
                          class="mg-btn-amber text-xs">
                    🛡️ {{ 'AUTH.DEMO_ADMIN' | translate }}
                  </button>
                </div>
              </div>
            </form>
          } @else {
            <form (ngSubmit)="submitSignup()" class="space-y-3.5">
              <div>
                <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.FULL_NAME' | translate }}</label>
                <input [(ngModel)]="signupFullName" name="signupFullName" type="text" required
                       placeholder="Ex: Nadia El Khattabi"
                       class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
              </div>
              <div>
                <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.EMAIL' | translate }}</label>
                <input [(ngModel)]="signupEmail" name="signupEmail" type="email" required
                       class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
              </div>
              <div class="grid grid-cols-2 gap-3">
                <div>
                  <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.PHONE' | translate }}</label>
                  <input [(ngModel)]="signupPhone" name="signupPhone" type="tel" placeholder="+212 6 ..."
                         class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
                </div>
                <div>
                  <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.CITY' | translate }}</label>
                  <input [(ngModel)]="signupCity" name="signupCity" type="text"
                         class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
                </div>
              </div>
              <div>
                <label class="block text-xs font-data font-semibold text-slate-600 mb-1">{{ 'AUTH.PASSWORD' | translate }}</label>
                <input [(ngModel)]="signupPassword" name="signupPassword" type="password" minlength="6" required
                       class="w-full min-h-[48px] px-4 py-2.5 rounded-xl border border-slate-200 focus:border-[#3B3689] focus:outline-none">
              </div>
              <button type="submit" [disabled]="loading()" class="mg-btn-primary w-full py-3 mt-1">
                {{ loading() ? '...' : ('AUTH.SUBMIT_SIGNUP' | translate) }}
              </button>
            </form>
          }
        </div>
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
        this.errorMessage.set(err?.error?.message || 'Identifiants invalides.');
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
