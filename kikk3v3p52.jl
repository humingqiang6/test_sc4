# Function to solve linear equations of the form ax + b = 0
function solve_linear_equation(a, b)
    if a == 0
        if b == 0
            return "Infinite solutions (any x satisfies the equation)"
        else
            return "No solution (equation is inconsistent)"
        end
    else
        return -b / a
    end
end

# Example usage:
# result = solve_linear_equation(2, -6)  # Solves 2x - 6 = 0, result = 3.0
# println("Solution: x = $result")