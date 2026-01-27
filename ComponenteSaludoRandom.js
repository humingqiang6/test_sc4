import React from 'react';

const SaludoPersonalizado = ({ nombre, mensaje }) => {
  return (
    <div style={{ padding: '20px', backgroundColor: '#f0f0f0', borderRadius: '8px' }}>
      <h1>¡Hola, {nombre}!</h1>
      <p>{mensaje || 'Bienvenido a mi aplicación.'}</p>
    </div>
  );
};

export default SaludoPersonalizado;
