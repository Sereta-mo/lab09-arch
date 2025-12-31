%include 'in_out.asm'

SECTION .data
    msg: DB 'Введите x: ',0
    result: DB 'f(g(x))=2*(3x-1)+7=',0

SECTION .bss
    x: RESB 80
    res: RESB 80

SECTION .text
GLOBAL _start
_start:

    mov eax, msg
    call sprint

    mov ecx, x
    mov edx, 80
    call sread

    mov eax,x
    call atoi

    call _calcul

    mov eax,result
    call sprint
    mov eax,[res]
    call iprintLF

    call quit

_calcul:
    call _subcalcul   ; eax = g(x) = 3x - 1
    mov ebx,2
    mul ebx          ; eax = 2*g(x)
    add eax,7        ; eax = 2*g(x) + 7
    mov [res],eax
    ret

_subcalcul:
    mov ebx,3
    mul ebx          ; eax = 3*x
    sub eax,1        ; eax = 3x - 1
    ret
