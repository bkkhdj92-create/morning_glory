import { Injectable, signal } from '@angular/core';
import { LanguagePref } from '../models/api.models';
import frDict from '../../../assets/i18n/fr.json';
import arDict from '../../../assets/i18n/ar.json';
import enDict from '../../../assets/i18n/en.json';

@Injectable({ providedIn: 'root' })
export class TranslationService {
  private readonly STORAGE_KEY = 'mg_lang';
  private readonly dicts: Record<LanguagePref, Record<string, any>> = {
    FR: frDict as Record<string, any>,
    AR: arDict as Record<string, any>,
    EN: enDict as Record<string, any>
  };

  readonly currentLang = signal<LanguagePref>('FR');
  private readonly dictionary = signal<Record<string, any>>(this.dicts.FR);

  constructor() {
    const saved = (localStorage.getItem(this.STORAGE_KEY) as LanguagePref | null) || 'FR';
    this.setLanguage(saved === 'AR' || saved === 'EN' ? saved : 'FR');
  }

  setLanguage(lang: LanguagePref): void {
    const normalized: LanguagePref = lang === 'AR' || lang === 'EN' ? lang : 'FR';
    this.currentLang.set(normalized);
    this.dictionary.set(this.dicts[normalized]);
    try {
      localStorage.setItem(this.STORAGE_KEY, normalized);
    } catch {}
    const html = document.documentElement;
    html.lang = normalized === 'AR' ? 'ar' : normalized === 'EN' ? 'en' : 'fr';
    html.dir = normalized === 'AR' ? 'rtl' : 'ltr';
  }

  toggleLanguage(): void {
    const cur = this.currentLang();
    this.setLanguage(cur === 'FR' ? 'AR' : cur === 'AR' ? 'EN' : 'FR');
  }

  pick(fr?: string | null, ar?: string | null, en?: string | null): string {
    const lang = this.currentLang();
    if (lang === 'AR' && ar) return ar;
    if (lang === 'EN' && en) return en;
    return fr || en || ar || '';
  }

  translate(key: string): string {
    const parts = key.split('.');
    let node: any = this.dictionary();
    for (const part of parts) {
      if (node && typeof node === 'object' && part in node) {
        node = node[part];
      } else {
        // Fallback FR before ever returning raw key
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
