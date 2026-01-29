import random
import strutils

proc generateRandomFilename(): string =
  ## Генерирует случайное имя файла с расширением .nim
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  var result = ""
  for _ in 1..10:
    result.add(chars[random(chars.high)])
  return result & ".nim"

proc printMultiplicationTable(n: int = 9) =
  ## Выводит таблицу умножения от 1 до n
  echo "Таблица умножения:"
  echo ""
  
  # Вывод заголовка
  stdout.write "    "
  for i in 1..n:
    stdout.write align($i, 4)
  echo ""
  
  # Вывод разделителя
  stdout.write "    "
  for _ in 1..n:
    stdout.write "----"
  echo ""
  
  # Вывод строк таблицы
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($'(i * j)', 4)
    echo ""

proc saveMultiplicationTableProgram(): string =
  ## Сохраняет программу таблицы умножения в файл со случайным именем
  
  let programCode = """
import random
import strutils

proc generateRandomFilename(): string =
  ## Генерирует случайное имя файла с расширением .nim
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  var result = ""
  for _ in 1..10:
    result.add(chars[random(chars.high)])
  return result & ".nim"

proc printMultiplicationTable(n: int = 9) =
  ## Выводит таблицу умножения от 1 до n
  echo "Таблица умножения:"
  echo ""
  
  # Вывод заголовка
  stdout.write "    "
  for i in 1..n:
    stdout.write align($i, 4)
  echo ""
  
  # Вывод разделителя
  stdout.write "    "
  for _ in 1..n:
    stdout.write "----"
  echo ""
  
  # Вывод строк таблицы
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($'(i * j)', 4)
    echo ""

# Основная программа
printMultiplicationTable(9)
"""
  
  let randomFilename = generateRandomFilename()
  
  try:
    let file = open(randomFilename, fmWrite)
    try:
      file.write(programCode)
    finally:
      file.close()
    echo "Программа сохранена в файл: " & randomFilename
    return randomFilename
  except:
    echo "Ошибка при сохранении файла"
    return ""

# Основная программа
when defined(release):
  printMultiplicationTable(9)
else:
  printMultiplicationTable(9)
  echo ""
  echo "Сохранение программы в случайный файл..."
  let savedFile = saveMultiplicationTableProgram()
