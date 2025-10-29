; fact_asm.asm — compute n! (unsigned long long) and return in RAX
; called from C: extern unsigned long long fact_asm(unsigned long long n);

global fact_asm

section .note.GNU-stack noalloc noexec nowrite progbits

section .text
fact_asm:
    push rbp
    mov rbp, rsp

    mov rax, 1          ; result = 1
    mov rcx, rdi        ; rcx = n
    cmp rcx, 1
    jbe .done           ; if n <= 1, skip loop

.loop:
    mul rcx             ; rax *= rcx  (64-bit unsigned multiply)
    dec rcx
    cmp rcx, 1
    ja .loop

.done:
    pop rbp
    ret
