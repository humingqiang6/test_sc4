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
  selector: 'app-profile-display',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <h1>User Profile</h1>
          <div class="profile-identifier">
            <h2>{{ user?.name }}</h2>
            <p class="username">@{{ user?.username }}</p>
          </div>
        </div>
        
        <div class="profile-content">
          <div class="contact-info">
            <h3>Contact Information</h3>
            <ul>
              <li><strong>Email:</strong> {{ user?.email }}</li>
              <li><strong>Phone:</strong> {{ user?.phone }}</li>
              <li><strong>Website:</strong> {{ user?.website }}</li>
            </ul>
          </div>
          
          <div class="address-info" *ngIf="user?.address">
            <h3>Address</h3>
            <p><strong>Street:</strong> {{ user?.address.street }}, {{ user?.address.suite }}</p>
            <p><strong>City:</strong> {{ user?.address.city }}</p>
            <p><strong>Zipcode:</strong> {{ user?.address.zipcode }}</p>
            
            <div class="coordinates" *ngIf="user?.address?.geo">
              <p><strong>Coordinates:</strong> Lat {{ user?.address.geo.lat }}, Lng {{ user?.address.geo.lng }}</p>
            </div>
          </div>
          
          <div class="company-info" *ngIf="user?.company">
            <h3>Company</h3>
            <p><strong>Name:</strong> {{ user?.company.name }}</p>
            <p *ngIf="user?.company.catchPhrase"><strong>Catch Phrase:</strong> {{ user?.company.catchPhrase }}</p>
            <p *ngIf="user?.company.bs"><strong>Business:</strong> {{ user?.company.bs }}</p>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      display: flex;
      justify-content: center;
      padding: 20px;
      background-color: #f5f5f5;
    }
    
    .profile-card {
      background: white;
      border-radius: 10px;
      box-shadow: 0 4px 8px rgba(0,0,0,0.1);
      max-width: 600px;
      width: 100%;
      overflow: hidden;
    }
    
    .profile-header {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      padding: 30px;
      text-align: center;
    }
    
    .profile-identifier h2 {
      margin: 10px 0 5px 0;
      font-size: 1.8em;
    }
    
    .username {
      opacity: 0.8;
      font-style: italic;
    }
    
    .profile-content {
      padding: 30px;
    }
    
    h3 {
      color: #333;
      border-bottom: 2px solid #eee;
      padding-bottom: 10px;
      margin-top: 25px;
    }
    
    ul {
      list-style: none;
      padding: 0;
    }
    
    li {
      padding: 8px 0;
      border-bottom: 1px solid #f0f0f0;
    }
    
    p {
      padding: 5px 0;
      line-height: 1.5;
    }
    
    .coordinates {
      margin-top: 10px;
      font-style: italic;
      color: #666;
    }
  `]
})
export class ProfileDisplayComponent {
  @Input() user: User | undefined;
}