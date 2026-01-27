# Función para resolver una ecuación lineal de la forma ax + b = 0
function resolver_ecuacion_lineal(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones"
        else
            return "No hay solución"
        end
    end
    
    x = -b / a
    return x
end

# Ejemplo de uso
println("Resolviendo ecuación lineal: 2x + 6 = 0")
resultado = resolver_ecuacion_lineal(2, 6)
println("Solución: x = ", resultado)
