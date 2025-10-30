<?php
/**
 * Función para validar un correo electrónico
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Usamos filter_var con el filtro FILTER_VALIDATE_EMAIL
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
// echo validarEmail('ejemplo@dominio.com') ? 'Válido' : 'Inválido';
?>