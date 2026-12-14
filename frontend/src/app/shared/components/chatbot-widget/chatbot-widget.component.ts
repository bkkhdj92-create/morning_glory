import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { ChatMessageDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-chatbot-widget',
  standalone: true,
  imports: [CommonModule, FormsModule, TranslatePipe],
  template: `
    <div class="fixed bottom-[76px] end-3 lg:bottom-5 lg:end-5 z-50">
      @if (isOpen()) {
        <div class="w-[calc(100vw-24px)] sm:w-[370px] h-[72dvh] max-h-[520px] bg-white rounded-3xl shadow-2xl border border-[#3B3689]/20 flex flex-col overflow-hidden">
          <div class="bg-[#3B3689] text-white px-4 py-3.5 flex items-center justify-between">
            <div>
              <p class="font-display text-base leading-tight">{{ 'CLIENT.CHAT_TITLE' | translate }}</p>
              <p class="text-[11px] text-[#E7C34A] font-data mt-0.5 truncate max-w-[240px]">
                {{ contextBanner() || 'Connecté à votre jardin' }}
              </p>
            </div>
            <button (click)="isOpen.set(false)" aria-label="Fermer"
                    class="w-9 h-9 rounded-full bg-white/10 text-white hover:bg-white/20 flex items-center justify-center text-base font-bold">✕</button>
          </div>

          <div class="flex-1 overflow-y-auto p-3.5 space-y-2.5 bg-[#F3F0F8]/60">
            @for (m of messages(); track m.id) {
              <div [class]="m.sender === 'USER' ? 'flex justify-end' : 'flex justify-start'">
                <div [class]="m.sender === 'USER'
                  ? 'bg-[#3B3689] text-white rounded-2xl rounded-ee-sm px-3.5 py-2.5 text-sm max-w-[84%]'
                  : 'bg-white text-slate-800 border border-[#3B3689]/10 rounded-2xl rounded-es-sm px-3.5 py-2.5 text-sm max-w-[86%] shadow-sm whitespace-pre-line'">
                  {{ m.messageText }}
                </div>
              </div>
            }
            @if (sending()) {
              <div class="text-xs text-[#7371AD] italic px-2">Analyse des capteurs en cours...</div>
            }
            @if (suggestGardener()) {
              <div class="pt-1">
                <button (click)="goToGardeners()" class="mg-btn-amber w-full text-xs py-2.5">
                  🌿 {{ 'CLIENT.ASK_GARDENER_CTA' | translate }}
                </button>
              </div>
            }
          </div>

          <div class="px-3 py-2 bg-white border-t border-slate-100 flex gap-2 overflow-x-auto no-scrollbar">
            @for (q of quickPrompts; track q) {
              <button (click)="send(q)"
                      class="shrink-0 text-xs font-data bg-[#F3F0F8] active:bg-[#7371AD]/30 text-[#3B3689] px-3 py-1.5 rounded-full transition">
                {{ q }}
              </button>
            }
          </div>

          <form (ngSubmit)="send()" class="p-2.5 bg-white border-t border-slate-200 flex gap-2">
            <input [(ngModel)]="draft" name="draft" type="text"
                   placeholder="Question sur votre jardin..."
                   class="flex-1 text-sm font-data border border-slate-200 rounded-xl px-3.5 py-2.5 focus:outline-none focus:border-[#3B3689]">
            <button type="submit" [disabled]="sending() || !draft.trim()" class="mg-btn-primary px-4 py-2 text-sm shrink-0">
              Envoyer
            </button>
          </form>
        </div>
      } @else {
        <button (click)="open()"
                class="bg-[#3B3689] active:scale-95 text-white rounded-full w-14 h-14 sm:w-auto sm:h-auto sm:px-5 sm:py-3 shadow-xl flex items-center justify-center gap-2 border-2 border-[#E7C34A] transition-transform">
          <span class="text-2xl sm:text-xl">🤖</span>
          <span class="hidden sm:inline font-sans text-sm font-semibold">{{ 'CLIENT.CHAT_TITLE' | translate }}</span>
        </button>
      }
    </div>
  `
})
export class ChatbotWidgetComponent implements OnInit {
  private readonly api = inject(ApiService);
  private readonly router = inject(Router);

  readonly isOpen = signal(false);
  readonly messages = signal<ChatMessageDto[]>([]);
  readonly contextBanner = signal('');
  readonly sending = signal(false);
  readonly suggestGardener = signal(false);

  draft = '';
  readonly quickPrompts = [
    'Dois-je arroser aujourd\'hui ?',
    'Y a-t-il des alertes ?',
    'Feuilles jaunes sur mes rosiers'
  ];

  ngOnInit(): void {
    this.loadContextAndHistory();
  }

  open(): void {
    this.isOpen.set(true);
    this.loadContextAndHistory();
  }

  private loadContextAndHistory(): void {
    this.api.getChatContext().subscribe({
      next: (ctx) => this.contextBanner.set(`Connecté : ${ctx.primaryGardenName} (${ctx.zoneCount} zones)`),
      error: () => {}
    });
    this.api.getChatHistory().subscribe({
      next: (list) => this.messages.set(list),
      error: () => {}
    });
  }

  send(preset?: string): void {
    const text = (preset ?? this.draft).trim();
    if (!text || this.sending()) return;
    if (!preset) this.draft = '';
    this.sending.set(true);

    this.api.sendChatMessage(text).subscribe({
      next: (res) => {
        this.messages.update((prev) => [...prev, res.userMessage, res.botMessage]);
        this.contextBanner.set(`Connecté : ${res.gardenContextSummary}`);
        this.suggestGardener.set(res.suggestGardenerAction);
        this.sending.set(false);
      },
      error: () => this.sending.set(false)
    });
  }

  goToGardeners(): void {
    this.isOpen.set(false);
    this.router.navigate(['/app/gardeners']);
  }
}
