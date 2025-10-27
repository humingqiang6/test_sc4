import { Component, OnInit } from '@angular/core';

export interface UserProfile {
  id: number;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  dateOfBirth: Date;
  address: string;
  avatar: string;
  bio: string;
  isActive: boolean;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile-container">
      <div class="profile-header">
        <img [src]="userProfile.avatar" alt="User Avatar" class="avatar" />
        <h1>{{ userProfile.firstName }} {{ userProfile.lastName }}</h1>
        <p class="status" [class.active]="userProfile.isActive" [class.inactive]="!userProfile.isActive">
          {{ userProfile.isActive ? 'Active' : 'Inactive' }}
        </p>
      </div>
      
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ userProfile.email }}</span>
        </div>
        
        <div class="detail-item">
          <label>Phone:</label>
          <span>{{ userProfile.phone }}</span>
        </div>
        
        <div class="detail-item">
          <label>Date of Birth:</label>
          <span>{{ userProfile.dateOfBirth | date:'mediumDate' }}</span>
        </div>
        
        <div class="detail-item">
          <label>Address:</label>
          <span>{{ userProfile.address }}</span>
        </div>
        
        <div class="detail-item">
          <label>Bio:</label>
          <p class="bio">{{ userProfile.bio }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 10px;
    }
    
    .status {
      padding: 4px 8px;
      border-radius: 4px;
      font-size: 12px;
      font-weight: bold;
    }
    
    .status.active {
      background-color: #d4edda;
      color: #155724;
    }
    
    .status.inactive {
      background-color: #f8d7da;
      color: #721c24;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 12px;
      padding-bottom: 12px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      margin-right: 10px;
      color: #555;
    }
    
    .bio {
      margin: 0;
      padding: 8px 0;
      color: #666;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  userProfile: UserProfile = {
    id: 1,
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    phone: '+1 (555) 123-4567',
    dateOfBirth: new Date(1985, 5, 15),
    address: '123 Main Street, New York, NY 10001',
    avatar: 'https://via.placeholder.com/100x100/4285f4/ffffff?text=JD',
    bio: 'Software engineer with 8+ years of experience specializing in web development. Passionate about creating user-friendly applications and solving complex problems.',
    isActive: true
  };

  constructor() { }

  ngOnInit(): void {
    // Component initialization logic can go here
  }
}