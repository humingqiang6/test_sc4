import React from 'react';

const SaludoPersonalizado = ({ nombre, apellido }) => {
  return (
    <div>
      <h1>Hola, {nombre} {apellido}!</h1>
      <p>Bienvenido a tu aplicación React.</p>
    </div>
  );
};

export default SaludoPersonalizado;
