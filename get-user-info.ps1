# 获取当前用户信息的PowerShell脚本

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserProfile = $env:USERPROFILE
    CurrentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
    IsAdministrator = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")
}

# 显示用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
foreach ($key in $currentUserInfo.Keys) {
    Write-Host "$key : $($currentUserInfo[$key])"
}

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 创建包含用户信息的脚本内容
$scriptContent = @"
# 当前用户信息 - 生成时间: $(Get-Date)
`$userInfo = @{
    UserName = "$($currentUserInfo.UserName)"
    UserDomain = "$($currentUserInfo.UserDomain)"
    ComputerName = "$($currentUserInfo.ComputerName)"
    UserProfile = "$($currentUserInfo.UserProfile)"
    CurrentUser = "$($currentUserInfo.CurrentUser)"
    IsAdministrator = $($currentUserInfo.IsAdministrator)
}
"@

# 将用户信息保存到随机命名的.ps1文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8
Write-Host "用户信息已保存到随机命名的PowerShell文件: $randomFileName" -ForegroundColor Yellow