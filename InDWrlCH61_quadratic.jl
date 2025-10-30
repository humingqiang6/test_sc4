# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x,)
    else
        # Complex solutions
        sqrt_neg_discriminant = sqrt(-discriminant)
        real_part = -b / (2*a)
        imag_part = sqrt_neg_discriminant / (2*a)
        return (complex(real_part, imag_part), complex(real_part, -imag_part))
    end
end

# Example usage:
# println(solve_quadratic(1.0, -5.0, 6.0))  # Should return (3.0, 2.0)
# println(solve_quadratic(1.0, -2.0, 1.0))  # Should return (1.0,)
# println(solve_quadratic(1.0, 0.0, 1.0))   # Should return complex solutions