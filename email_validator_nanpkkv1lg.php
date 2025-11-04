<?php
/**
 * Función para validar un correo electrónico
 * 
 * @param string $email El correo electrónico a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    // Usar filter_var con el filtro FILTER_VALIDATE_EMAIL
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplo de uso:
/*
$email_prueba = "usuario@ejemplo.com";
if (validarEmail($email_prueba)) {
    echo "El correo electrónico es válido.";
} else {
    echo "El correo electrónico no es válido.";
}
*/
?>