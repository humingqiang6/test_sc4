# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем

# Генерация случайного имени файла
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"
$filePath = Join-Path -Path $PSScriptRoot -ChildPath $randomFileName

# Получение списка процессов и сохранение в файл
Get-Process | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "Список процессов сохранен в файл: $filePath"