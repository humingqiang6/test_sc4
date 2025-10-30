import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: string;
  email: string;
  name: string;
}

@Injectable({
  providedIn: 'root'
})
export class QwertyAuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() { }

  login(email: string, password: string): Observable<boolean> {
    // Simulación de autenticación
    // En una aplicación real, aquí iría la lógica para autenticar con un backend
    return new Observable(observer => {
      setTimeout(() => {
        if (email && password) {
          const mockUser: User = {
            id: '1',
            email: email,
            name: email.split('@')[0]
          };
          this.currentUserSubject.next(mockUser);
          this.isAuthenticatedSubject.next(true);
          observer.next(true);
          observer.complete();
        } else {
          observer.next(false);
          observer.complete();
        }
      }, 1000);
    });
  }

  logout(): void {
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
  }

  register(email: string, password: string, name: string): Observable<boolean> {
    // Simulación de registro
    // En una aplicación real, aquí iría la lógica para registrar con un backend
    return new Observable(observer => {
      setTimeout(() => {
        // Simulamos que el registro es exitoso
        const mockUser: User = {
          id: '2',
          email: email,
          name: name
        };
        this.currentUserSubject.next(mockUser);
        this.isAuthenticatedSubject.next(true);
        observer.next(true);
        observer.complete();
      }, 1000);
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  getIsAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }
}