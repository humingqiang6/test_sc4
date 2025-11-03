import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  avatar?: string;
  bio?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-card">
        <div class="profile-header">
          <img 
            *ngIf="user.avatar" 
            [src]="user.avatar" 
            [alt]="user.name" 
            class="profile-avatar"
          >
          <div 
            *ngIf="!user.avatar" 
            class="default-avatar"
          >
            {{ user.name.charAt(0) }}
          </div>
          <div class="profile-basic-info">
            <h2 class="profile-name">{{ user.name }}</h2>
            <p class="profile-email">{{ user.email }}</p>
          </div>
        </div>
        
        <div class="profile-details">
          <div class="detail-item" *ngIf="user.bio">
            <strong>Bio:</strong>
            <span>{{ user.bio }}</span>
          </div>
          
          <div class="detail-item" *ngIf="user.location">
            <strong>Location:</strong>
            <span>{{ user.location }}</span>
          </div>
          
          <div class="detail-item">
            <strong>Member since:</strong>
            <span>{{ user.joinDate | date:'mediumDate' }}</span>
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
    }
    
    .profile-card {
      background: white;
      border-radius: 8px;
      box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      padding: 24px;
      max-width: 500px;
      width: 100%;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      border-bottom: 1px solid #eee;
      padding-bottom: 20px;
    }
    
    .profile-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .default-avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 32px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .profile-name {
      margin: 0 0 8px 0;
      color: #333;
    }
    
    .profile-email {
      margin: 0;
      color: #666;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      margin-bottom: 12px;
      display: flex;
      flex-direction: column;
    }
    
    .detail-item strong {
      margin-bottom: 4px;
      color: #555;
    }
    
    .detail-item span {
      color: #333;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}