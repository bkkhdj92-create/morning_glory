import { Component, OnInit, computed, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { AuthService } from '../../../core/services/auth.service';
import { TranslationService } from '../../../core/services/translation.service';
import { ChatMessageDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-chatbot-widget',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="fixed bottom-[76px] end-4 lg:bottom-6 lg:end-6 z-50">
      @if (isOpen()) {
        <div class="w-[calc(100vw-32px)] sm:w-[375px] h-[70dvh] max-h-[540px] bg-white rounded-[2rem] shadow-[0_24px_60px_-15px_rgba(89,53,143,0.35)] border border-[#59358F]/15 flex flex-col overflow-hidden fade-in-up">
          <div class="bg-gradient-to-r from-[#59358F] to-[#6E45AA] text-white px-4 py-3.5 flex items-center justify-between gap-2">
            <div class="flex items-center gap-2.5 min-w-0">
              <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-9 h-9 bg-white rounded-full p-0.5 shrink-0">
              <div class="min-w-0">
                <p class="font-display text-sm font-bold leading-tight truncate">{{ 'CLIENT.CHAT_TITLE' | translate }}</p>
                <p class="text-[10px] text-[#E9DDF7] truncate">{{ contextBanner() || 'Mode MOCK · Base PostgreSQL' }}</p>
              </div>
            </div>
            <button (click)="isOpen.set(false)" aria-label="Fermer"
                    class="w-8 h-8 rounded-full bg-white/15 hover:bg-white/25 text-white flex items-center justify-center font-bold shrink-0">✕</button>
          </div>

          <div class="flex-1 overflow-y-auto p-3.5 space-y-2.5 bg-[#F3EDFC]/55">
            @if (errorMsg()) {
              <div class="p-2.5 rounded-xl bg-red-50 border border-red-200 text-red-700 text-[11px]">
                ⚠️ {{ errorMsg() }}
              </div>
            }
            @for (m of messages(); track m.id) {
              <div [class]="m.sender === 'USER' ? 'flex justify-end' : 'flex justify-start'">
                <div [class]="m.sender === 'USER'
                  ? 'bg-[#59358F] text-white rounded-2xl rounded-ee-sm px-3.5 py-2.5 text-sm max-w-[84%]'
                  : 'bg-white text-[#292044] border border-[#59358F]/10 rounded-2xl rounded-es-sm px-3.5 py-2.5 text-sm max-w-[86%] shadow-sm whitespace-pre-line'">
                  {{ m.messageText }}
                </div>
              </div>
            }
            @if (sending()) {
              <div class="text-xs text-[#6E6288] italic px-2">Recherche dans la base Morning Glory...</div>
            }
            @if (suggestGardener()) {
              <button (click)="goToGardeners()" class="mg-btn-amber w-full text-xs py-2.5">
                🛠️ {{ 'CLIENT.ASK_GARDENER_CTA' | translate }}
              </button>
            }
          </div>

          <div class="px-3 py-2 bg-white border-t border-[#59358F]/10 flex gap-1.5 overflow-x-auto no-scrollbar">
            @for (q of quickPrompts(); track q) {
              <button (click)="send(q)" [disabled]="sending()" class="shrink-0 text-[11px] font-medium bg-[#F3EDFC] hover:bg-[#E9DDF7] text-[#59358F] px-3 py-1.5 rounded-full">
                {{ q }}
              </button>
            }
          </div>

          <form (ngSubmit)="send()" class="p-2.5 bg-white border-t border-[#59358F]/10 flex gap-2">
            <input [(ngModel)]="draft" name="draft" type="text" placeholder="Question..."
                   class="mg-input py-2 min-h-[42px] text-sm flex-1">
            <button type="submit" [disabled]="sending() || !draft.trim()" class="mg-btn-primary px-4 py-2 min-h-[42px] text-xs shrink-0">
              Envoyer
            </button>
          </form>
        </div>
      } @else {
        <button (click)="open()"
                class="bg-gradient-to-r from-[#59358F] to-[#6E45AA] hover:scale-105 active:scale-95 text-white rounded-full w-14 h-14 sm:w-auto sm:h-auto sm:px-5 sm:py-3 shadow-[0_14px_30px_-8px_rgba(89,53,143,0.6)] flex items-center justify-center gap-2 transition-transform">
          <span class="text-xl">💬</span>
          <span class="hidden sm:inline text-sm font-semibold">Assistant MG</span>
        </button>
      }
    </div>
  `
})
export class ChatbotWidgetComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);
  readonly auth = inject(AuthService);
  readonly i18n = inject(TranslationService);

  readonly isOpen = signal(false);
  readonly messages = signal<ChatMessageDto[]>([]);
  readonly contextBanner = signal('');
  readonly sending = signal(false);
  readonly suggestGardener = signal(false);
  readonly errorMsg = signal('');

  draft = '';

  readonly quickPrompts = computed(() => {
    const lang = this.i18n.currentLang();
    if (lang === 'AR') return ['هل أسقي اليوم؟', 'الخدمات', 'الخزامى'];
    if (lang === 'EN') return ['Water today?', 'Services', 'Lavender'];
    return ['Dois-je arroser ?', 'Services', 'Laurier-rose', 'Oïdium'];
  });

  ngOnInit(): void {
    if (this.auth.isAuthenticated()) {
      this.loadContextAndHistory();
    }
  }

  open(): void {
    this.isOpen.set(true);
    this.loadContextAndHistory();
  }

  private loadContextAndHistory(): void {
    this.errorMsg.set('');
    this.api.getChatContext().subscribe({
      next: (ctx) => this.contextBanner.set(`${ctx.primaryGardenName} (${ctx.zoneCount} zones)`),
      error: () => this.contextBanner.set('Mode MOCK · Base PostgreSQL')
    });
    this.api.getChatHistory().subscribe({
      next: (list) => this.messages.set(list),
      error: () => this.errorMsg.set('API chatbot indisponible.')
    });
  }

  send(preset?: string): void {
    const text = (preset ?? this.draft).trim();
    if (!text || this.sending()) return;
    this.errorMsg.set('');
    if (!preset) this.draft = '';
    this.sending.set(true);

    this.api.sendChatMessage(text).subscribe({
      next: (res) => {
        this.messages.update((prev) => [...prev, res.userMessage, res.botMessage]);
        this.contextBanner.set(res.gardenContextSummary);
        this.suggestGardener.set(res.suggestGardenerAction);
        this.sending.set(false);
      },
      error: (err) => {
        this.sending.set(false);
        if (!preset) this.draft = text;
        this.errorMsg.set(err?.error?.message || 'Serveur indisponible. Réessayez.');
      }
    });
  }

  goToGardeners(): void {
    this.isOpen.set(false);
    this.router.navigate([this.auth.isPro() ? '/b2b/requests' : '/b2c/services']);
  }
}
