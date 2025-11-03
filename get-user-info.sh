#!/bin/bash

# 获取当前用户信息
echo "获取当前用户信息..."

# 在Linux/Mac系统上获取用户信息
username=$(whoami)
hostname=$(hostname)
current_date=$(date)
home_dir=$HOME
user_id=$(id -u)
user_group=$(id -g)

# 创建包含用户信息的PowerShell脚本内容
random_number=$((RANDOM % 10000))
random_filename="UserInfo_${random_number}.ps1"

# 生成PowerShell脚本内容
cat > "$random_filename" << EOF
# 当前用户信息 - 生成时间: $current_date
\$userInfo = @{
    UserName = "$username"
    HostName = "$hostname"
    HomeDirectory = "$home_dir"
    UserID = "$user_id"
    GroupID = "$user_group"
    CurrentDate = "$current_date"
}
Write-Host "用户信息已加载" -ForegroundColor Green
EOF

echo "当前用户信息："
echo "用户名: $username"
echo "主机名: $hostname"
echo "家目录: $home_dir"
echo "用户ID: $user_id"
echo "组ID: $user_group"
echo "当前日期: $current_date"

echo ""
echo "用户信息已保存到随机命名的PowerShell文件: $random_filename"