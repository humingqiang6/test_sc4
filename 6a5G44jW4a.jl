# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    """
    Solves a quadratic equation of the form ax^2 + bx + c = 0
    Returns the roots of the equation
    """
    
    # Check if it's actually a quadratic equation
    if a == 0
        if b == 0
            if c == 0
                return "Infinite solutions (0 = 0)"
            else
                return "No solution (contradiction)"
            end
        else
            # Linear equation: bx + c = 0
            return [-c / b]
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return [root1, root2]
    elseif discriminant == 0
        # One real root (repeated)
        root = -b / (2*a)
        return [root]
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return [root1, root2]
    end
end

# Example usage:
println("Example: solving x^2 - 5x + 6 = 0")
result = solve_quadratic(1, -5, 6)
println("Roots: ", result)

println("\nExample: solving x^2 - 2x + 1 = 0")
result = solve_quadratic(1, -2, 1)
println("Roots: ", result)

println("\nExample: solving x^2 + 1 = 0")
result = solve_quadratic(1, 0, 1)
println("Roots: ", result)