import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  company?: {
    name: string;
    catchPhrase?: string;
    bs?: string;
  };
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
    geo?: {
      lat: string;
      lng: string;
    };
  };
}

@Component({
  selector: 'app-user-info-display',
  template: `
    <div class="user-info-container">
      <header class="user-header">
        <h1>Profile Information</h1>
      </header>
      
      <main class="user-main">
        <section class="basic-info">
          <h2>Basic Information</h2>
          <div class="info-grid">
            <div class="info-item">
              <label>Name:</label>
              <span>{{ user?.name }}</span>
            </div>
            <div class="info-item">
              <label>Username:</label>
              <span>{{ user?.username }}</span>
            </div>
            <div class="info-item">
              <label>Email:</label>
              <span>{{ user?.email }}</span>
            </div>
            <div class="info-item">
              <label>Phone:</label>
              <span>{{ user?.phone }}</span>
            </div>
            <div class="info-item">
              <label>Website:</label>
              <span>{{ user?.website }}</span>
            </div>
          </div>
        </section>
        
        <section class="address-info" *ngIf="user?.address">
          <h2>Address Details</h2>
          <div class="info-grid">
            <div class="info-item">
              <label>Street:</label>
              <span>{{ user?.address.street }}</span>
            </div>
            <div class="info-item">
              <label>Suite:</label>
              <span>{{ user?.address.suite }}</span>
            </div>
            <div class="info-item">
              <label>City:</label>
              <span>{{ user?.address.city }}</span>
            </div>
            <div class="info-item">
              <label>Zipcode:</label>
              <span>{{ user?.address.zipcode }}</span>
            </div>
            <div class="info-item" *ngIf="user?.address?.geo">
              <label>Coordinates:</label>
              <span>Lat: {{ user?.address.geo.lat }}, Lng: {{ user?.address.geo.lng }}</span>
            </div>
          </div>
        </section>
        
        <section class="company-info" *ngIf="user?.company">
          <h2>Company Information</h2>
          <div class="info-grid">
            <div class="info-item">
              <label>Company Name:</label>
              <span>{{ user?.company.name }}</span>
            </div>
            <div class="info-item" *ngIf="user?.company.catchPhrase">
              <label>Catch Phrase:</label>
              <span>{{ user?.company.catchPhrase }}</span>
            </div>
            <div class="info-item" *ngIf="user?.company.bs">
              <label>Business:</label>
              <span>{{ user?.company.bs }}</span>
            </div>
          </div>
        </section>
      </main>
    </div>
  `,
  styles: [`
    .user-info-container {
      max-width: 800px;
      margin: 0 auto;
      padding: 20px;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    
    .user-header {
      text-align: center;
      margin-bottom: 30px;
    }
    
    .user-header h1 {
      color: #2c3e50;
      border-bottom: 2px solid #3498db;
      padding-bottom: 10px;
      display: inline-block;
    }
    
    .user-main {
      background: #ecf0f1;
      border-radius: 8px;
      padding: 25px;
    }
    
    section {
      margin-bottom: 30px;
      padding: 20px;
      background: white;
      border-radius: 6px;
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    }
    
    h2 {
      color: #34495e;
      margin-top: 0;
      padding-bottom: 15px;
      border-bottom: 1px solid #eee;
    }
    
    .info-grid {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
      gap: 15px;
    }
    
    .info-item {
      display: flex;
      flex-direction: column;
      padding: 10px 0;
    }
    
    .info-item label {
      font-weight: bold;
      color: #7f8c8d;
      margin-bottom: 3px;
      font-size: 0.9em;
    }
    
    .info-item span {
      color: #2c3e50;
      word-break: break-word;
    }
  `]
})
export class UserInfoDisplayComponent {
  @Input() user: User | undefined;
}