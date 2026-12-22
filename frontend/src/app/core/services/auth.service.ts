import { Injectable, computed, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Router } from '@angular/router';
import { Observable, tap } from 'rxjs';
import {
  AuthConfigResponse,
  AuthResponse,
  LanguagePref,
  RegisterRequestPayload,
  Role
} from '../models/api.models';
import { TranslationService } from './translation.service';

@Injectable({ providedIn: 'root' })
export class AuthService {
  private readonly TOKEN_KEY = 'mg_token';
  private readonly USER_KEY = 'mg_user';

  readonly currentUser = signal<AuthResponse | null>(this.loadStoredUser());
  readonly isAuthenticated = computed(() => !!this.currentUser()?.token);
  readonly isAdmin = computed(() => this.currentUser()?.role === 'ROLE_ADMIN');
  readonly isPro = computed(() => this.currentUser()?.role === 'ROLE_PRO');
  readonly isClient = computed(() => this.currentUser()?.role === 'ROLE_USER');

  readonly spaceBasePath = computed(() => {
    const role = this.currentUser()?.role;
    if (role === 'ROLE_ADMIN') return '/admin';
    if (role === 'ROLE_PRO') return '/b2b';
    return '/b2c';
  });

  constructor(
    private http: HttpClient,
    private router: Router,
    private translation: TranslationService
  ) {}

  getAuthConfig(): Observable<AuthConfigResponse> {
    return this.http.get<AuthConfigResponse>('/api/auth/config');
  }

  demoLogin(role: 'USER' | 'PRO' | 'ADMIN'): Observable<AuthResponse> {
    return this.http.post<AuthResponse>('/api/auth/demo-login', { role }).pipe(
      tap((res) => this.persistSession(res))
    );
  }

  register(payload: RegisterRequestPayload): Observable<AuthResponse> {
    return this.http.post<AuthResponse>('/api/auth/register', payload).pipe(
      tap((res) => this.persistSession(res))
    );
  }

  login(payload: { email: string; password: string }): Observable<AuthResponse> {
    return this.http.post<AuthResponse>('/api/auth/login', payload).pipe(
      tap((res) => this.persistSession(res))
    );
  }

  updateLanguagePreference(languagePref: LanguagePref): void {
    this.translation.setLanguage(languagePref);
    if (!this.isAuthenticated()) {
      return;
    }
    this.http.patch<{ languagePref: LanguagePref }>('/api/auth/language', { languagePref }).subscribe({
      next: () => {
        const user = this.currentUser();
        if (user) {
          const updated: AuthResponse = { ...user, languagePref };
          localStorage.setItem(this.USER_KEY, JSON.stringify(updated));
          this.currentUser.set(updated);
        }
      },
      error: () => {}
    });
  }

  logout(): void {
    localStorage.removeItem(this.TOKEN_KEY);
    localStorage.removeItem(this.USER_KEY);
    this.currentUser.set(null);
    this.router.navigate(['/auth']);
  }

  getToken(): string | null {
    return localStorage.getItem(this.TOKEN_KEY);
  }

  roleHomePath(role?: Role | null): string {
    if (role === 'ROLE_ADMIN') return '/admin/overview';
    if (role === 'ROLE_PRO') return '/b2b/dashboard';
    if (role === 'ROLE_USER') return '/b2c/dashboard';
    return '/auth';
  }

  redirectByRole(role: Role): void {
    this.router.navigate([this.roleHomePath(role)]);
  }

  private persistSession(res: AuthResponse): void {
    localStorage.setItem(this.TOKEN_KEY, res.token);
    localStorage.setItem(this.USER_KEY, JSON.stringify(res));
    this.currentUser.set(res);
    if (res.languagePref) {
      this.translation.setLanguage(res.languagePref);
    }
  }

  private loadStoredUser(): AuthResponse | null {
    try {
      const raw = localStorage.getItem(this.USER_KEY);
      return raw ? (JSON.parse(raw) as AuthResponse) : null;
    } catch {
      return null;
    }
  }
}
