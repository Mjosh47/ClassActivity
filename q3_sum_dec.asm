; q3_sum_dec.asm — sum numbers 25 down to 15 and print
global main
extern printf

section .note.GNU-stack noalloc noexec nowrite progbits

section .data
fmt: db "Sum from 25 down to 15 = %lld", 10, 0

section .text
main:
    push rbp
    mov rbp, rsp

    mov rax, 0        ; sum = 0
    mov rbx, 25       ; start = 25

.loop:
    add rax, rbx
    dec rbx
    cmp rbx, 14       ; stop when rbx == 14
    jne .loop

    ; print result
    lea rdi, [rel fmt]  ; RIP-relative addressing for PIE
    mov rsi, rax
    xor rax, rax
    call printf

    mov eax, 0
    pop rbp
    ret
