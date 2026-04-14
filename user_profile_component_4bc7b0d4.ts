import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img [src]="user.avatarUrl" [alt]="user.name" class="avatar" *ngIf="user.avatarUrl">
        <h2>{{ user.name }}</h2>
        <p class="username">@{{ user.username }}</p>
      </div>
      <div class="profile-details">
        <div class="detail-item" *ngIf="user.email">
          <span class="label">Email:</span>
          <span class="value">{{ user.email }}</span>
        </div>
        <div class="detail-item" *ngIf="user.location">
          <span class="label">Location:</span>
          <span class="value">{{ user.location }}</span>
        </div>
        <div class="detail-item" *ngIf="user.bio">
          <span class="label">Bio:</span>
          <span class="value">{{ user.bio }}</span>
        </div>
        <div class="detail-item" *ngIf="user.website">
          <span class="label">Website:</span>
          <a [href]="user.website" target="_blank" rel="noopener noreferrer">{{ user.website }}</a>
        </div>
      </div>
      <div class="profile-stats" *ngIf="user.stats">
        <div class="stat" *ngIf="user.stats.followers !== undefined">
          <span class="stat-value">{{ user.stats.followers }}</span>
          <span class="stat-label">Followers</span>
        </div>
        <div class="stat" *ngIf="user.stats.following !== undefined">
          <span class="stat-value">{{ user.stats.following }}</span>
          <span class="stat-label">Following</span>
        </div>
        <div class="stat" *ngIf="user.stats.posts !== undefined">
          <span class="stat-value">{{ user.stats.posts }}</span>
          <span class="stat-label">Posts</span>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e0e0e0;
      border-radius: 8px;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
      font-family: Arial, sans-serif;
    }

    .profile-header {
      text-align: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #e0e0e0;
    }

    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }

    .profile-header h2 {
      margin: 10px 0 5px;
      color: #333;
    }

    .username {
      color: #666;
      margin: 0;
    }

    .profile-details {
      margin-bottom: 20px;
    }

    .detail-item {
      display: flex;
      margin-bottom: 10px;
    }

    .label {
      font-weight: bold;
      color: #555;
      min-width: 80px;
    }

    .value {
      color: #333;
    }

    .profile-stats {
      display: flex;
      justify-content: space-around;
      padding-top: 20px;
      border-top: 1px solid #e0e0e0;
    }

    .stat {
      text-align: center;
    }

    .stat-value {
      display: block;
      font-size: 1.5em;
      font-weight: bold;
      color: #333;
    }

    .stat-label {
      font-size: 0.9em;
      color: #666;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    name: '',
    username: ''
  };
}

export interface UserProfile {
  name: string;
  username: string;
  avatarUrl?: string;
  email?: string;
  location?: string;
  bio?: string;
  website?: string;
  stats?: {
    followers?: number;
    following?: number;
    posts?: number;
  };
}
