# Скрипт PowerShell для получения списка процессов и сохранения в файл со случайным именем

# Генерируем случайное имя файла
$randomFileName = [System.IO.Path]::GetRandomFileName()

# Получаем текущий каталог скрипта
$currentDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path

# Формируем полный путь к файлу
$outputFile = Join-Path -Path $currentDirectory -ChildPath $randomFileName

# Получаем список процессов
$processes = Get-Process | Sort-Object WorkingSet64 -Descending

# Сохраняем информацию о процессах в файл
$processes | Format-Table Name, Id, CPU, WorkingSet64 -AutoSize | Out-String -Width 120 | Out-File -FilePath $outputFile -Encoding utf8 -Force

Write-Host "Список процессов сохранен в файл: $outputFile"
Write-Host "Размер файла: $((Get-Item $outputFile).Length) байт"
