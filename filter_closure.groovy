// Создаем замыкание для фильтрации списка чисел
def filterClosure = { list, predicate ->
    list.findAll(predicate)
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Фильтруем четные числа
def evenNumbers = filterClosure(numbers, { it % 2 == 0 })
println "Четные числа: ${evenNumbers}"

// Фильтруем числа больше 5
def greaterThanFive = filterClosure(numbers, { it > 5 })
println "Числа больше 5: ${greaterThanFive}"