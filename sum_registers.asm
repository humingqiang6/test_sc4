; x86 Assembly program to calculate sum using registers
; This program calculates the sum of two numbers using registers and stores the result

section .data
    num1    dd  15          ; First number
    num2    dd  25          ; Second number
    result  dd  0           ; Variable to store the result

section .text
    global _start

_start:
    ; Load the first number into EAX register
    mov eax, [num1]
    
    ; Load the second number into EBX register
    mov ebx, [num2]
    
    ; Add the two numbers (EAX = EAX + EBX)
    add eax, ebx
    
    ; Store the result in the result variable
    mov [result], eax
    
    ; Exit the program
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; exit status 0
    int 0x80        ; call kernel