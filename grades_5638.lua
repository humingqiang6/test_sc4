-- Lua table to store student grades
local student_grades = {
    Alice = 85,
    Bob = 92,
    Charlie = 78,
    Diana = 96,
    Edward = 88,
    Fiona = 91,
    George = 83,
    Helen = 94,
}

-- Function to calculate average grade
function calculate_average(grades)
    local sum = 0
    local count = 0
    for name, grade in pairs(grades) do
        sum = sum + grade
        count = count + 1
    end
    if count > 0 then
        return sum / count
    else
        return 0
    end
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

print("Student Grades:")
for name, grade in pairs(student_grades) do
    print(name .. ": " .. grade)
end

print("Average Grade: " .. string.format("%.2f", average_grade))

return {
    grades = student_grades,
    average = average_grade
}
