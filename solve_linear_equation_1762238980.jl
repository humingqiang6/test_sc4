# Función para resolver una ecuación lineal ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones"
        else
            return "No tiene solución"
        end
    else
        return -b / a
    end
end

# Ejemplo de uso
println("Ejemplo: solve_linear(2, -4) = ", solve_linear(2, -4))
