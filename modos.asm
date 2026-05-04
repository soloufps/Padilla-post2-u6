; modos.asm
; U6 Post 2 - Modos de direccionamiento x86

org 100h

jmp inicio

array     dw 10, 20, 30, 40, 50
nota1     dw 85
nota2     dw 73
promedio  dw 0
var_x     dw 0FFFFh

inicio:

; MODO 1: INMEDIATO
    mov ax, 100
    mov bx, 0A5h
    add cx, 55
    and dx, 00FFh

; MODO 2: DIRECTO
    mov ax, [var_x]
    mov bx, [array]
    mov cx, [nota1]
    mov [var_x], word 0

; MODO 3: INDIRECTO POR REGISTRO
    mov si, nota1
    mov ax, [si]

    mov si, nota2
    mov bx, [si]

    add ax, bx
    shr ax, 1

    mov si, promedio
    mov [si], ax

; MODO 4: INDEXADO
    mov bx, array
    mov si, 4
    mov ax, [bx + si]

; Suma array = 150
    xor ax, ax
    mov bx, array
    mov cx, 5
    xor si, si

bucle:
    add ax, [bx + si]
    add si, 2
    loop bucle

; Struct: nota1, nota2, promedio
    mov bx, nota1
    mov ax, [bx]
    mov cx, [bx + 2]
    mov dx, [bx + 4]

    int 20h