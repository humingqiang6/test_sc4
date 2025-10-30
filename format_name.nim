import strutils, random, os

# Initialize random number generator
randomize()

# Function to format a full name
proc formatFullName(firstName, lastName: string): string =
  result = firstName.capitalizeAscii & " " & lastName.capitalizeAscii

# Example names
let firstName = "juan"
let lastName = "perez"

# Format the full name
let fullName = formatFullName(firstName, lastName)

# Generate a random filename
let randomFileName = "formatted_name_" & $rand(100000..999999) & ".txt"

# Write the formatted name to the file
writeFile(randomFileName, fullName)

echo "Nombre formateado guardado en: ", randomFileName