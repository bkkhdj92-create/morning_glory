import { Component, OnInit, inject, signal } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { RouterLink } from '@angular/router';
import { ApiService } from '../../../core/services/api.service';
import { ChatMessageDto } from '../../../core/models/api.models';
import { TranslatePipe } from '../../../core/pipes/translate.pipe';

@Component({
  selector: 'app-client-assistant',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterLink, TranslatePipe],
  template: `
    <div class="mg-card overflow-hidden flex flex-col h-[calc(100dvh-165px)] lg:h-[calc(100vh-140px)] min-h-[460px]">
      <div class="bg-[#3B3689] text-white px-4 sm:px-6 py-3.5 sm:py-4 flex flex-wrap items-center justify-between gap-3">
        <div>
          <h2 class="font-display text-lg sm:text-2xl">{{ 'CLIENT.CHAT_TITLE' | translate }}</h2>
          <p class="font-data text-[11px] sm:text-xs text-[#E7C34A] mt-0.5">{{ contextSummary() || 'Synchronisé avec vos capteurs IoT' }}</p>
        </div>
        @if (suggestGardener()) {
          <a routerLink="/app/gardeners" class="mg-btn-amber text-xs">
            🧑‍🌾 {{ 'CLIENT.ASK_GARDENER_CTA' | translate }}
          </a>
        }
      </div>

      <div class="flex-1 overflow-y-auto p-4 sm:p-6 space-y-3 bg-[#F3F0F8]/50">
        @for (m of messages(); track m.id) {
          <div [class]="m.sender === 'USER' ? 'flex justify-end' : 'flex justify-start'">
            <div [class]="m.sender === 'USER'
              ? 'bg-[#3B3689] text-white rounded-2xl px-4 py-2.5 text-sm max-w-[85%] sm:max-w-xl'
              : 'bg-white text-slate-800 border border-[#3B3689]/10 rounded-2xl px-4 py-2.5 text-sm max-w-[88%] sm:max-w-xl shadow-sm whitespace-pre-line'">
              {{ m.messageText }}
            </div>
          </div>
        }
      </div>

      <div class="px-4 sm:px-6 py-2 bg-white border-t border-slate-100 flex gap-2 overflow-x-auto no-scrollbar">
        @for (q of quickQuestions; track q) {
          <button (click)="send(q)" class="shrink-0 text-xs font-data bg-[#F3F0F8] active:bg-[#7371AD]/25 text-[#3B3689] px-3 py-1.5 rounded-full">
            {{ q }}
          </button>
        }
      </div>

      <form (ngSubmit)="send()" class="p-3 sm:p-4 bg-white border-t border-slate-200 flex gap-2 sm:gap-3">
        <input [(ngModel)]="draft" name="draft" type="text"
               placeholder="Question sur l'arrosage, l'humidité..."
               class="flex-1 min-h-[44px] px-3.5 py-2 rounded-xl border border-slate-200 focus:outline-none focus:border-[#3B3689]">
        <button type="submit" [disabled]="loading() || !draft.trim()" class="mg-btn-primary shrink-0">Envoyer</button>
      </form>
    </div>
  `
})
export class ClientAssistantComponent implements OnInit {
  private readonly api = inject(ApiService);

  readonly messages = signal<ChatMessageDto[]>([]);
  readonly contextSummary = signal('');
  readonly suggestGardener = signal(false);
  readonly loading = signal(false);

  draft = '';
  readonly quickQuestions = [
    'Dois-je arroser aujourd’hui ?',
    'Quelles sont les alertes en cours ?',
    'Comment éviter l’oïdium sur mes rosiers ?',
    'Y a-t-il une fuite détectée ?'
  ];

  ngOnInit(): void {
    this.api.getChatContext().subscribe((c) => this.contextSummary.set(c.summary));
    this.api.getChatHistory().subscribe((list) => this.messages.set(list));
  }

  send(preset?: string): void {
    const text = (preset ?? this.draft).trim();
    if (!text || this.loading()) return;
    if (!preset) this.draft = '';
    this.loading.set(true);

    this.api.sendChatMessage(text).subscribe({
      next: (res) => {
        this.messages.update((prev) => [...prev, res.userMessage, res.botMessage]);
        this.suggestGardener.set(res.suggestGardenerAction);
        this.loading.set(false);
      },
      error: () => this.loading.set(false)
    });
  }
}
