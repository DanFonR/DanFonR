section .data
    height: equ 20
    str: db "* "
    strlen: equ $ - str
    newl: db 10 ; "\n"
    sys_write: equ 1
    sys_exit: equ 60
    stdout: equ 1

section .text
    global _start

_start:
    mov rdi, stdout
    xor r9, r9
    mov rsi, str
    mov rdx, strlen

loop.outer:
    cmp r9, height
    je loop.done
    inc r9
    xor r10, r10

loop.inner:
    mov rax, sys_write
    cmp r10, r9
    je loop.newline
    inc r10
    syscall
    jmp loop.inner

loop.newline:
    mov rsi, newl
    mov rdx, 1
    syscall
    mov rsi, str
    mov rdx, strlen
    jmp loop.outer

loop.done:
    mov rax, sys_exit
    xor rdi, rdi
    syscall
