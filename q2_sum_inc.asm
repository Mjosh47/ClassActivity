; q2_sum_inc.asm - Sum 15..25 using a loop, print with printf
global main
extern printf

section .note.GNU-stack noalloc noexec nowrite progbits

section .data
fmt: db "Sum from 15 to 25 = %lld", 10, 0

section .text
main:
    push rbp
    mov rbp, rsp

    mov rax, 0        ; sum = 0
    mov rbx, 15       ; start = 15
.loop:
    add rax, rbx
    inc rbx
    cmp rbx, 26       ; loop until rbx == 26
    jne .loop

    lea rdi, [rel fmt]   ; use RIP-relative address
    mov rsi, rax
    xor rax, rax         ; clear rax before printf
    call printf

    mov eax, 0
    pop rbp
    ret
