import { Injectable, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { firstValueFrom } from 'rxjs';
import { LanguagePref } from '../models/api.models';

@Injectable({ providedIn: 'root' })
export class TranslationService {
  private readonly STORAGE_KEY = 'mg_lang';
  readonly currentLang = signal<LanguagePref>('FR');
  private readonly dictionary = signal<Record<string, any>>({});

  constructor(private http: HttpClient) {
    const saved = (localStorage.getItem(this.STORAGE_KEY) as LanguagePref | null) || 'FR';
    this.setLanguage(saved);
  }

  async setLanguage(lang: LanguagePref): Promise<void> {
    this.currentLang.set(lang);
    localStorage.setItem(this.STORAGE_KEY, lang);
    const html = document.documentElement;
    html.lang = lang === 'AR' ? 'ar' : 'fr';
    html.dir = lang === 'AR' ? 'rtl' : 'ltr';

    try {
      const data = await firstValueFrom(
        this.http.get<Record<string, any>>(`/assets/i18n/${lang.toLowerCase()}.json`)
      );
      this.dictionary.set(data);
    } catch {
      // Fallback silencieux si le dictionnaire est en cours de chargement
    }
  }

  toggleLanguage(): void {
    this.setLanguage(this.currentLang() === 'FR' ? 'AR' : 'FR');
  }

  translate(key: string): string {
    const parts = key.split('.');
    let node: any = this.dictionary();
    for (const part of parts) {
      if (node && typeof node === 'object' && part in node) {
        node = node[part];
      } else {
        return key;
      }
    }
    return typeof node === 'string' ? node : key;
  }
}
