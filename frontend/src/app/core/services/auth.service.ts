import { Injectable, computed, signal } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Router } from '@angular/router';
import { Observable, tap } from 'rxjs';
import { AuthResponse, LanguagePref, Role } from '../models/api.models';
import { TranslationService } from './translation.service';

@Injectable({ providedIn: 'root' })
export class AuthService {
  private readonly TOKEN_KEY = 'mg_token';
  private readonly USER_KEY = 'mg_user';

  readonly currentUser = signal<AuthResponse | null>(this.loadStoredUser());
  readonly isAuthenticated = computed(() => !!this.currentUser()?.token);
  readonly isAdmin = computed(() => this.currentUser()?.role === 'ROLE_ADMIN');

  constructor(
    private http: HttpClient,
    private router: Router,
    private translation: TranslationService
  ) {}

  register(payload: {
    fullName: string;
    email: string;
    password: string;
    phone?: string;
    city?: string;
    languagePref?: LanguagePref;
  }): Observable<AuthResponse> {
    return this.http.post<AuthResponse>('/api/auth/register', payload).pipe(
      tap((res) => this.persistSession(res))
    );
  }

  login(payload: { email: string; password: string }): Observable<AuthResponse> {
    return this.http.post<AuthResponse>('/api/auth/login', payload).pipe(
      tap((res) => this.persistSession(res))
    );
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

  redirectByRole(role: Role): void {
    if (role === 'ROLE_ADMIN') {
      this.router.navigate(['/admin/overview']);
    } else {
      this.router.navigate(['/app/dashboard']);
    }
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
