// Groovy closure for filtering a list
def evenNumbersOnly = { number -> number % 2 == 0 }

// Another example: filter strings by length
def longStringsOnly = { string -> string.length() > 5 }

// Generic filter closure that checks if item matches a condition
def createFilter = { condition ->
    return { item -> condition(item) }
}

// Example usage:
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filtered = numbers.findAll(evenNumbersOnly)
println "Even numbers: ${filtered}"

def words = ['cat', 'elephant', 'dog', 'hippopotamus', 'ant']
def longWords = words.findAll(longStringsOnly)
println "Long words: ${longWords}"

// Using the generic filter creator
def startsWithEFilter = createFilter { it.startsWith('e') }
def wordsStartingWithE = words.findAll(startsWithEFilter)
println "Words starting with 'e': ${wordsStartingWithE}"

return [evenNumbersOnly, longStringsOnly, createFilter]
