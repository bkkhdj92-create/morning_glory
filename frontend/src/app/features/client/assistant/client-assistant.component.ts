import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AuthService } from '../../../core/services/auth.service';
import { TranslationService } from '../../../core/services/translation.service';
import { ChatMessageDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-assistant',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
  template: `
    <div class="mg-card overflow-hidden flex flex-col h-[calc(100dvh-165px)] lg:h-[calc(100vh-140px)] min-h-[500px] fade-in-up">
      <div class="bg-gradient-to-r from-[#59358F] to-[#6E45AA] text-white px-5 py-4 flex flex-wrap items-center justify-between gap-3">
        <div class="flex items-center gap-3">
          <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-10 h-10 bg-white rounded-full p-0.5 shrink-0">
          <div>
            <h1 class="font-display text-lg sm:text-xl font-bold">{{ 'CLIENT.CHAT_TITLE' | translate }}</h1>
            <p class="text-[11px] text-[#E9DDF7]">
              Réponses issues de la base de connaissances PostgreSQL (mode MOCK — pas d'IA externe connectée) · {{ contextSummary() || 'Connecté' }}
            </p>
          </div>
        </div>
        @if (suggestGardener()) {
          <a [routerLink]="auth.isPro() ? '/b2b/requests' : '/b2c/services'" class="mg-btn-amber text-xs py-2 min-h-[38px]">
            🛠️ {{ 'CLIENT.ASK_GARDENER_CTA' | translate }}
          </a>
        }
      </div>

      <div class="px-4 py-2 bg-[#FBF2D6]/55 border-b border-[#D9B24C]/30 text-[11px] text-[#6A5010]">
        ⚠️ {{ 'COMMON.HEALTH_DISCLAIMER' | translate }}
      </div>

      @if (errorMsg()) {
        <div class="mx-4 mt-3 p-3 rounded-2xl bg-red-50 border border-red-200 text-red-700 text-xs flex items-center justify-between gap-2">
          <span>⚠️ {{ errorMsg() }}</span>
          <button type="button" (click)="retryLast()" class="font-bold underline shrink-0">Réessayer</button>
        </div>
      }

      <div class="flex-1 overflow-y-auto p-4 sm:p-6 space-y-3 bg-[#F3EDFC]/50">
        @if (loadingHistory()) {
          <p class="text-xs text-[#6E6288] italic">Chargement de l'historique...</p>
        } @else if (messages().length === 0) {
          <div class="bg-white border border-[#59358F]/10 rounded-3xl p-5 text-sm text-[#5C5076] max-w-xl shadow-sm">
            Posez-moi une question sur l'arrosage de votre jardin, une plante (lavande, olivier, laurier-rose...), une maladie (oïdium, pucerons), une région du Maroc ou les services Morning Glory.
          </div>
        }

        @for (m of messages(); track m.id) {
          <div [class]="m.sender === 'USER' ? 'flex justify-end' : 'flex justify-start'">
            <div [class]="m.sender === 'USER'
              ? 'bg-[#59358F] text-white rounded-3xl rounded-ee-md px-4 py-2.5 text-sm max-w-[85%] sm:max-w-xl shadow-sm'
              : 'bg-white text-[#292044] border border-[#59358F]/10 rounded-3xl rounded-es-md px-4 py-3 text-sm max-w-[88%] sm:max-w-xl shadow-sm whitespace-pre-line'">
              {{ m.messageText }}
            </div>
          </div>
        }

        @if (loading()) {
          <div class="text-xs text-[#6E6288] italic px-2">Recherche dans la base de connaissances Morning Glory...</div>
        }
      </div>

      <div class="px-4 py-2.5 bg-white border-t border-[#59358F]/10 flex gap-2 overflow-x-auto no-scrollbar">
        @for (q of quickQuestions(); track q) {
          <button type="button" (click)="send(q)" [disabled]="loading()"
                  class="shrink-0 text-xs font-medium bg-[#F3EDFC] hover:bg-[#E9DDF7] text-[#59358F] px-3.5 py-1.5 rounded-full transition">
            {{ q }}
          </button>
        }
      </div>

      <form (ngSubmit)="send()" class="p-3 sm:p-4 bg-white border-t border-[#59358F]/10 flex gap-2.5">
        <input [(ngModel)]="draft" name="draft" type="text"
               placeholder="Posez une question sur vos plantes, l'arrosage, les maladies, nos services..."
               class="mg-input flex-1">
        <button type="submit" [disabled]="loading() || !draft.trim()" class="mg-btn-primary shrink-0 px-6">
          {{ loading() ? '...' : 'Envoyer' }}
        </button>
      </form>
    </div>
  `
})
export class ClientAssistantComponent implements OnInit {
  private readonly api = inject(ApiService);
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);

  readonly messages = signal<ChatMessageDto[]>([]);
  readonly contextSummary = signal('');
  readonly suggestGardener = signal(false);
  readonly loadingHistory = signal(true);
  readonly loading = signal(false);
  readonly errorMsg = signal('');

  draft = '';
  private lastFailedText = '';

  readonly quickQuestions = computed(() => {
    const lang = this.i18n.currentLang();
    if (lang === 'AR') {
      return [
        'هل يجب السقي اليوم؟',
        'ما هي خدمات Morning Glory؟',
        'كيف أستعمل التصميم 3D؟',
        'معلومات عن جهة مراكش',
        'ما هي الأمراض الشائعة؟'
      ];
    }
    if (lang === 'EN') {
      return [
        'Should I water today?',
        'What are your services?',
        'Tell me about lavender',
        'How does 3D Design work?',
        'Tell me about Marrakech region'
      ];
    }
    return [
      'Dois-je arroser aujourd’hui ?',
      'Quels sont vos services ?',
      'Parle-moi du laurier-rose',
      'Comment prévenir l’oïdium ?',
      'Infos sur la région Marrakech'
    ];
  });

  ngOnInit(): void {
    this.loadInitial();
  }

  loadInitial(): void {
    this.loadingHistory.set(true);
    this.api.getChatContext().subscribe({
      next: (c) => this.contextSummary.set(c.summary),
      error: () => this.contextSummary.set('Contexte jardin indisponible')
    });
    this.api.getChatHistory().subscribe({
      next: (list) => {
        this.messages.set(list);
        this.loadingHistory.set(false);
      },
      error: () => {
        this.loadingHistory.set(false);
        this.errorMsg.set('Impossible de charger l’historique du chatbot. Vérifiez que le backend est actif.');
      }
    });
  }

  send(preset?: string): void {
    const text = (preset ?? this.draft).trim();
    if (!text || this.loading()) return;
    this.errorMsg.set('');
    this.lastFailedText = text;
    if (!preset) this.draft = '';
    this.loading.set(true);

    this.api.sendChatMessage(text).subscribe({
      next: (res) => {
        this.messages.update((prev) => [...prev, res.userMessage, res.botMessage]);
        this.suggestGardener.set(res.suggestGardenerAction);
        this.loading.set(false);
        this.lastFailedText = '';
      },
      error: (err) => {
        this.loading.set(false);
        if (!preset) this.draft = text;
        this.errorMsg.set(
          err?.error?.message || 'Service chatbot temporairement indisponible. Vérifiez votre connexion au serveur.'
        );
      }
    });
  }

  retryLast(): void {
    if (this.lastFailedText) {
      this.send(this.lastFailedText);
    } else {
      this.loadInitial();
    }
  }
}
