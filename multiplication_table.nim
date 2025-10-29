# Процедура для вывода таблицы умножения
import strutils

proc printMultiplicationTable(size: int) =
  # Выводим заголовок
  var header = "   |"
  for i in 1..size:
    header.add($i)
    header.add("   ")
  echo header
  
  # Выводим разделитель
  var separator = "---+"
  for i in 1..size:
    separator.add("----")
  echo separator
  
  # Выводим строки таблицы
  for i in 1..size:
    var row = $i
    if i < 10:
      row.add("  |")
    else:
      row.add(" |")
    for j in 1..size:
      let result = i * j
      row.add($result)
      row.add("   ")
    echo row

# Пример использования
printMultiplicationTable(10)