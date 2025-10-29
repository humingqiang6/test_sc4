import React from 'react';

const UserProfile = ({ user }) => {
  const { firstName, lastName, email, bio } = user || {
    firstName: 'John',
    lastName: 'Doe',
    email: 'john.doe@example.com',
    bio: 'Software developer with 5 years of experience'
  };

  return (
    <div className="user-profile">
      <h2>{firstName} {lastName}</h2>
      <p>Email: {email}</p>
      <p>Bio: {bio}</p>
    </div>
  );
};

export default UserProfile;