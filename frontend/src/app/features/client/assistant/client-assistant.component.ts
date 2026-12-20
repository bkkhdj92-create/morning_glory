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
    <div class="mg-card overflow-hidden flex flex-col h-[calc(100dvh-165px)] lg:h-[calc(100vh-140px)] min-h-[480px] fade-in-up">
      <div class="bg-gradient-to-r from-[#59358F] to-[#6E45AA] text-white px-5 py-4 flex flex-wrap items-center justify-between gap-3">
        <div class="flex items-center gap-3">
          <img src="/assets/images/morning-glory-logo.svg" alt="MG" class="w-10 h-10 bg-white rounded-full p-0.5 shrink-0">
          <div>
            <h1 class="font-display text-lg sm:text-xl font-bold">{{ 'CLIENT.CHAT_TITLE' | translate }}</h1>
            <p class="text-[11px] text-[#E9DDF7]">
              Mode MOCK enrichi (base PostgreSQL · 73 plantes, 28 maladies, 20 fiches) · {{ contextSummary() || 'Connecté' }}
            </p>
          </div>
        </div>
        @if (suggestGardener()) {
          <a routerLink="/app/gardeners" class="mg-btn-amber text-xs py-2 min-h-[38px]">
            🛠️ {{ 'CLIENT.ASK_GARDENER_CTA' | translate }}
          </a>
        }
      </div>

      <div class="flex-1 overflow-y-auto p-4 sm:p-6 space-y-3 bg-[#F3EDFC]/50">
        @for (m of messages(); track m.id) {
          <div [class]="m.sender === 'USER' ? 'flex justify-end' : 'flex justify-start'">
            <div [class]="m.sender === 'USER'
              ? 'bg-[#59358F] text-white rounded-3xl rounded-ee-md px-4 py-2.5 text-sm max-w-[85%] sm:max-w-xl shadow-sm'
              : 'bg-white text-[#292044] border border-[#59358F]/10 rounded-3xl rounded-es-md px-4 py-3 text-sm max-w-[88%] sm:max-w-xl shadow-sm whitespace-pre-line'">
              {{ m.messageText }}
            </div>
          </div>
        }
      </div>

      <div class="px-4 py-2.5 bg-white border-t border-[#59358F]/10 flex gap-2 overflow-x-auto no-scrollbar">
        @for (q of quickQuestions; track q) {
          <button (click)="send(q)" class="shrink-0 text-xs font-medium bg-[#F3EDFC] hover:bg-[#E9DDF7] text-[#59358F] px-3.5 py-1.5 rounded-full transition">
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

  readonly messages = signal<ChatMessageDto[]>([]);
  readonly contextSummary = signal('');
  readonly suggestGardener = signal(false);
  readonly loading = signal(false);

  draft = '';
  readonly quickQuestions = [
    'Dois-je arroser aujourd’hui ?',
    'Parle-moi de la lavande',
    'Comment prévenir l’oïdium ?',
    'Quels sont vos services ?',
    'Comment utiliser le Design 3D ?'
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
