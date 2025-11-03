# Função PowerShell para obter informações do sistema e salvar em um arquivo com nome aleatório
function Get-SystemInfoToFile {
    # Obter informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = $env:PROCESSOR_ARCHITECTURE
        TotalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
        FreeMemory = (Get-Counter '\Memory\Available Bytes').CounterSamples.CookedValue
        Cpu = (Get-CimInstance Win32_Processor).Name
        LastBootTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        CurrentTime = Get-Date
    }

    # Gerar um nome de arquivo aleatório
    $randomFileName = "system_info_" + (Get-Random -Maximum 999999) + ".txt"
    
    # Converter as informações para string formatada
    $output = "=== Informações do Sistema ===`n"
    $output += "Nome do Computador: $($systemInfo.ComputerName)`n"
    $output += "Nome de Usuário: $($systemInfo.UserName)`n"
    $output += "Sistema Operacional: $($systemInfo.OS)`n"
    $output += "Versão do SO: $($systemInfo.OSVersion)`n"
    $output += "Arquitetura: $($systemInfo.Architecture)`n"
    $output += "Memória Total: $([math]::Round($systemInfo.TotalMemory / 1GB, 2)) GB`n"
    $output += "Memória Livre: $([math]::Round($systemInfo.FreeMemory / 1GB, 2)) GB`n"
    $output += "Processador: $($systemInfo.Cpu)`n"
    $output += "Última Inicialização: $($systemInfo.LastBootTime)`n"
    $output += "Data/Hora Atual: $($systemInfo.CurrentTime)`n"
    
    # Salvar as informações no arquivo com nome aleatório
    $output | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    return $randomFileName
}

# Chamar a função
Get-SystemInfoToFile