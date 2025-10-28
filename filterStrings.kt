fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("hello", "hi", "world", "fun", "Kotlin", "a", "code")
    val filtered = filterStrings(strings)
    println("Original: $strings")
    println("Filtered: $filtered")
}