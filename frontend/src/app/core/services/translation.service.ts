import { Injectable, signal } from '@angular/core';
import { LanguagePref } from '../models/api.models';
import frDict from '../../../assets/i18n/fr.json';
import arDict from '../../../assets/i18n/ar.json';

@Injectable({ providedIn: 'root' })
export class TranslationService {
  private readonly STORAGE_KEY = 'mg_lang';
  private readonly dicts: Record<LanguagePref, Record<string, any>> = {
    FR: frDict as Record<string, any>,
    AR: arDict as Record<string, any>
  };

  readonly currentLang = signal<LanguagePref>('FR');
  private readonly dictionary = signal<Record<string, any>>(this.dicts.FR);

  constructor() {
    const saved = (localStorage.getItem(this.STORAGE_KEY) as LanguagePref | null) || 'FR';
    this.setLanguage(saved === 'AR' ? 'AR' : 'FR');
  }

  setLanguage(lang: LanguagePref): void {
    this.currentLang.set(lang);
    this.dictionary.set(this.dicts[lang]);
    try {
      localStorage.setItem(this.STORAGE_KEY, lang);
    } catch {}
    const html = document.documentElement;
    html.lang = lang === 'AR' ? 'ar' : 'fr';
    html.dir = lang === 'AR' ? 'rtl' : 'ltr';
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
        // fallback FR before ever returning raw key
        let fb: any = this.dicts.FR;
        for (const fp of parts) {
          if (fb && typeof fb === 'object' && fp in fb) fb = fb[fp];
          else return key;
        }
        return typeof fb === 'string' ? fb : key;
      }
    }
    return typeof node === 'string' ? node : key;
  }
}
