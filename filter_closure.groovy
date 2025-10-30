// Groovy closure for filtering a list
def filterClosure = { item ->
    // Example filter: keep only even numbers or strings that start with 'A'
    if (item instanceof Number) {
        return item % 2 == 0
    } else if (item instanceof String) {
        return item.toUpperCase().startsWith('A')
    }
    return false
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def strings = ['Apple', 'Banana', 'Avocado', 'Cherry', 'Apricot']

def filteredNumbers = numbers.findAll(filterClosure)
def filteredStrings = strings.findAll(filterClosure)

println "Original numbers: ${numbers}"
println "Filtered numbers (even): ${filteredNumbers}"

println "Original strings: ${strings}"
println "Filtered strings (start with 'A'): ${filteredStrings}"

// Return the closure for external use
return filterClosure