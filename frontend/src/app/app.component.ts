import { Component, OnDestroy, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterOutlet } from '@angular/router';
import { TranslationService } from './core/services/translation.service';

interface BeforeInstallPromptEvent extends Event {
  prompt: () => Promise<void>;
  userChoice: Promise<{ outcome: 'accepted' | 'dismissed' }>;
}

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, RouterOutlet],
  template: `
    @if (isOffline()) {
      <div class="sticky top-0 z-[60] bg-[#292044] text-white text-xs font-medium px-4 py-2 text-center flex items-center justify-center gap-2 shadow">
        <span>⚠️ Connexion indisponible — mode hors ligne. Aucune fausse donnée n'est affichée tant que le serveur est inaccessible.</span>
        <button type="button" (click)="reloadPage()" class="underline font-bold shrink-0">Réessayer</button>
      </div>
    }

    <router-outlet></router-outlet>

    @if (canInstall() && !installDismissed()) {
      <div class="fixed bottom-20 lg:bottom-5 start-4 z-50 max-w-xs bg-white/95 backdrop-blur-lg rounded-2xl shadow-[0_14px_35px_-12px_rgba(89,53,143,0.35)] border border-[#59358F]/20 p-3 flex items-center gap-3 fade-in-up">
        <img src="/assets/icons/icon-72x72.png" alt="Morning Glory" class="w-10 h-10 rounded-xl shrink-0">
        <div class="min-w-0 flex-1">
          <p class="text-xs font-bold text-[#292044] leading-tight">Installer Morning Glory</p>
          <p class="text-[10px] text-[#6E6288] leading-tight mt-0.5">Accès rapide PC & mobile</p>
        </div>
        <button type="button" (click)="installPwa()" class="px-3 py-1.5 rounded-full bg-[#59358F] text-white text-[11px] font-semibold shrink-0 hover:bg-[#4A2B79]">
          Installer
        </button>
        <button type="button" (click)="installDismissed.set(true)" aria-label="Fermer"
                class="text-xs text-[#6E6288] hover:text-[#292044] px-1 shrink-0">✕</button>
      </div>
    }
  `
})
export class AppComponent implements OnInit, OnDestroy {
  // Initialise la direction LTR/RTL et la langue dès le chargement
  private readonly _i18n = inject(TranslationService);

  readonly isOffline = signal(typeof navigator !== 'undefined' ? !navigator.onLine : false);
  readonly canInstall = signal(false);
  readonly installDismissed = signal(false);

  private deferredPrompt: BeforeInstallPromptEvent | null = null;
  private readonly onOnline = () => this.isOffline.set(false);
  private readonly onOffline = () => this.isOffline.set(true);
  private readonly onBeforeInstall = (event: Event) => {
    event.preventDefault();
    this.deferredPrompt = event as BeforeInstallPromptEvent;
    this.canInstall.set(true);
  };
  private readonly onInstalled = () => {
    this.deferredPrompt = null;
    this.canInstall.set(false);
  };

  ngOnInit(): void {
    window.addEventListener('online', this.onOnline);
    window.addEventListener('offline', this.onOffline);
    window.addEventListener('beforeinstallprompt', this.onBeforeInstall);
    window.addEventListener('appinstalled', this.onInstalled);
    this.registerServiceWorker();
  }

  ngOnDestroy(): void {
    window.removeEventListener('online', this.onOnline);
    window.removeEventListener('offline', this.onOffline);
    window.removeEventListener('beforeinstallprompt', this.onBeforeInstall);
    window.removeEventListener('appinstalled', this.onInstalled);
  }

  async installPwa(): Promise<void> {
    if (!this.deferredPrompt) return;
    await this.deferredPrompt.prompt();
    try {
      await this.deferredPrompt.userChoice;
    } catch {}
    this.deferredPrompt = null;
    this.canInstall.set(false);
  }

  reloadPage(): void {
    window.location.reload();
  }

  private registerServiceWorker(): void {
    if (!('serviceWorker' in navigator)) return;
    const isSecure = window.location.protocol === 'https:' || window.location.hostname === 'localhost' || window.location.hostname === '127.0.0.1';
    if (!isSecure) return;
    window.addEventListener('load', () => {
      navigator.serviceWorker.register('/sw.js').catch(() => {});
    });
  }
}
