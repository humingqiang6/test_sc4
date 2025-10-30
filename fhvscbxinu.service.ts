import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id?: number;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class FhvscbxinuService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario autenticado en localStorage al iniciar
    this.checkStoredSession();
  }

  private checkStoredSession(): void {
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      const user = JSON.parse(storedUser);
      this.currentUserSubject.next(user);
      this.isAuthenticatedSubject.next(true);
    }
  }

  login(username: string, password: string): Observable<boolean> {
    // Simulación de llamada a API de autenticación
    // En una aplicación real, aquí harías una llamada HTTP al backend
    return new Observable(observer => {
      // Simulación de validación de credenciales
      if (username && password) {
        // Usuario simulado
        const mockUser: User = {
          id: 1,
          username: username,
          email: `${username}@example.com`
        };

        // Guardar usuario en localStorage
        localStorage.setItem('currentUser', JSON.stringify(mockUser));
        
        // Actualizar estado del servicio
        this.currentUserSubject.next(mockUser);
        this.isAuthenticatedSubject.next(true);
        
        observer.next(true);
        observer.complete();
      } else {
        observer.next(false);
        observer.complete();
      }
    });
  }

  logout(): void {
    // Eliminar usuario de localStorage
    localStorage.removeItem('currentUser');
    
    // Actualizar estado del servicio
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
  }

  register(userData: { username: string; email: string; password: string }): Observable<boolean> {
    // Simulación de registro de usuario
    // En una aplicación real, aquí harías una llamada HTTP al backend
    return new Observable(observer => {
      // Simulación de proceso de registro
      if (userData.username && userData.email && userData.password) {
        observer.next(true);
        observer.complete();
      } else {
        observer.next(false);
        observer.complete();
      }
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }

  changePassword(oldPassword: string, newPassword: string): Observable<boolean> {
    // Simulación de cambio de contraseña
    return new Observable(observer => {
      // En una aplicación real, aquí harías una llamada HTTP al backend
      if (oldPassword && newPassword) {
        observer.next(true);
        observer.complete();
      } else {
        observer.next(false);
        observer.complete();
      }
    });
  }
}