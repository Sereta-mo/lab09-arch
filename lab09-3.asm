SECTION .data
    newline: db 0xA

SECTION .text
    global _start

_start:
    pop eax        ; argc
    mov ebx, eax   ; sauvegarde argc

print_args:
    pop eax        ; argv[i]
    test eax, eax
    jz exit

    ; calcul de la longueur de la chaîne
    mov edi, eax
    mov ecx, 0
len_loop:
    cmp byte [edi+ecx], 0
    je len_done
    inc ecx
    jmp len_loop
len_done:

    ; write(1, argv[i], len)
    mov eax, 4
    mov ebx, 1
    mov edx, ecx
    mov ecx, edi
    int 0x80

    ; newline
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80

    jmp print_args

exit:
    mov eax, 1
    mov ebx, 0
    int 0x80
