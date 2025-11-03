import { NgModule, Component, Injectable } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';

// Serviço de exemplo
@Injectable({
  providedIn: 'root'
})
export class DataService {
  getData(): string {
    return 'Dados do serviço';
  }
}

// Componente 1
@Component({
  selector: 'app-header',
  template: `<h1>Cabeçalho do App - {{ title }}</h1>`,
  standalone: false
})
export class HeaderComponent {
  title = 'Exemplo Angular';
}

// Componente 2
@Component({
  selector: 'app-content',
  template: `<div>Conteúdo: {{ content }}</div>`,
  standalone: false
})
export class ContentComponent {
  content: string;

  constructor(private dataService: DataService) {
    this.content = this.dataService.getData();
  }
}

// Componente 3
@Component({
  selector: 'app-footer',
  template: `<footer>Rodapé - {{ year }}</footer>`,
  standalone: false
})
export class FooterComponent {
  year = new Date().getFullYear();
}

// Módulo principal
@NgModule({
  declarations: [
    HeaderComponent,
    ContentComponent,
    FooterComponent
  ],
  imports: [
    BrowserModule
  ],
  providers: [
    DataService
  ],
  bootstrap: [HeaderComponent]
})
export class AppModule { }