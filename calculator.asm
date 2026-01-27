section .data
    result_msg db "计算结果: ", 0
    result_fmt db "%d", 10, 0

section .bss
    result resd 1

section .text
    global _start

_start:
    ; 将数值加载到寄存器
    mov eax, 10      ; 第一个数
    mov ebx, 20      ; 第二个数
    
    ; 使用寄存器进行加法计算
    add eax, ebx     ; eax = eax + ebx
    
    ; 保存结果到内存
    mov [result], eax
    
    ; 调用sys_write输出结果（Linux系统调用）
    mov ecx, result_msg
    mov edx, 13
    mov ebx, 1       ; stdout
    mov eax, 4       ; sys_write
    int 0x80
    
    ; 将结果转换为字符串并输出
    push dword [result]
    push result_fmt
    call printf
    add esp, 8
    
    ; 退出程序
    mov eax, 1       ; sys_exit
    xor ebx, ebx     ; 返回码0
    int 0x80

extern printf