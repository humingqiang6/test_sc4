/**
 * Функция для фильтрации списка строк по заданному критерию
 * @param strings Список строк для фильтрации
 * @param predicate Функция-предикат для определения, какие строки должны быть включены в результат
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter(predicate)
}

// Пример использования функции
fun main() {
    val stringList = listOf("hello", "world", "kotlin", "programming", "filter")
    
    // Фильтрация строк, которые длиннее 5 символов
    val filteredByLength = filterStrings(stringList) { it.length > 5 }
    println("Строки длиннее 5 символов: $filteredByLength")
    
    // Фильтрация строк, которые содержат букву 'o'
    val filteredByContent = filterStrings(stringList) { it.contains('o') }
    println("Строки, содержащие букву 'o': $filteredByContent")
    
    // Фильтрация строк, начинающихся с определенной буквы
    val filteredByStart = filterStrings(stringList) { it.startsWith('k') }
    println("Строки, начинающиеся с 'k': $filteredByStart")
}