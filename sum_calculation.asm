; x86汇编程序 - 计算两个数的和
section .data
    num1    dd  15          ; 第一个数
    num2    dd  25          ; 第二个数
    result  dd  0           ; 存储结果

section .text
    global _start

_start:
    ; 将第一个数加载到eax寄存器
    mov eax, [num1]
    
    ; 将第二个数加载到ebx寄存器
    mov ebx, [num2]
    
    ; 计算和 (eax = eax + ebx)
    add eax, ebx
    
    ; 将结果存储到result变量
    mov [result], eax

    ; 程序退出
    mov eax, 1      ; sys_exit系统调用号
    int 0x80        ; 调用内核