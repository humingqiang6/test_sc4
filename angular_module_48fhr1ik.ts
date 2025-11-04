import { NgModule, Component, Injectable } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';

// Exemplo de serviço
@Injectable({
  providedIn: 'root'
})
export class DataService {
  getData(): string {
    return 'Dados do serviço';
  }
}

// Exemplo de componente 1
@Component({
  selector: 'app-header',
  template: `
    <header>
      <h1>{{ title }}</h1>
    </header>
  `,
  styles: [`
    header {
      background-color: #3f51b5;
      color: white;
      padding: 1rem;
      text-align: center;
    }
  `]
})
export class HeaderComponent {
  title = 'Exemplo de Módulo Angular';
}

// Exemplo de componente 2
@Component({
  selector: 'app-content',
  template: `
    <main>
      <p>{{ content }}</p>
      <button (click)="updateContent()">Atualizar Conteúdo</button>
    </main>
  `,
  styles: [`
    main {
      padding: 2rem;
      text-align: center;
    }
    
    button {
      background-color: #4caf50;
      color: white;
      border: none;
      padding: 0.5rem 1rem;
      cursor: pointer;
      border-radius: 4px;
    }
  `]
})
export class ContentComponent {
  content = 'Conteúdo inicial do componente';

  constructor(private dataService: DataService) {}

  updateContent() {
    this.content = this.dataService.getData();
  }
}

// Exemplo de componente 3
@Component({
  selector: 'app-footer',
  template: `
    <footer>
      <p>{{ footerText }}</p>
    </footer>
  `,
  styles: [`
    footer {
      background-color: #f5f5f5;
      padding: 1rem;
      text-align: center;
      position: fixed;
      bottom: 0;
      width: 100%;
    }
  `]
})
export class FooterComponent {
  footerText = 'Rodapé do módulo Angular';
}

// Módulo principal
@NgModule({
  declarations: [
    HeaderComponent,
    ContentComponent,
    FooterComponent
  ],
  imports: [
    BrowserModule,
    CommonModule
  ],
  providers: [
    DataService
  ],
  bootstrap: []
})
export class AppModule { }