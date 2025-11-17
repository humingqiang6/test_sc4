#!/bin/bash

# 脚本：检查系统内存使用情况
# 作者：AI Assistant
# 日期：$(date)

echo "系统内存使用情况报告"
echo "生成时间：$(date)"
echo "=================================="

# 显示总内存、已用内存、可用内存
echo "内存使用情况："
free -h

echo ""
echo "内存使用率详情："
# 获取内存使用百分比
mem_info=$(free | grep Mem)
total_mem=$(echo $mem_info | awk '{print $2}')
used_mem=$(echo $mem_info | awk '{print $3}')
free_mem=$(echo $mem_info | awk '{print $4}')
mem_percentage=$(echo $mem_info | awk '{printf("%.2f"), $3/$2 * 100.0}')

echo "总内存: $(echo $total_mem | awk '{printf("%.2f", $1/1024/1024)}') GB"
echo "已使用: $(echo $used_mem | awk '{printf("%.2f", $1/1024/1024)}') GB"
echo "可用: $(echo $free_mem | awk '{printf("%.2f", $1/1024/1024)}') GB"
echo "内存使用率: ${mem_percentage}%"

echo ""
echo "内存使用排名前10的进程："
ps aux --sort=-%mem | head -11

echo ""
echo "交换分区使用情况："
free -h | grep Swap

echo ""
echo "内存使用情况报告完成"