.MODEL SMALL
.STACK 100h
.DATA
    num1 dw 0
    num2 dw 0
    opcion dw 0
    resultado dw 0
    salida0 db '=== CALCULADORA ===','$'
    salida1 db '1. Suma','$'
    salida2 db '2. Resta','$'
    salida3 db '3. Multiplicacion','$'
    salida4 db 'Ingresa una opcion','$'
    salida5 db 'Ingresa el primer numero','$'
    salida6 db 'Ingresa el segundo numero','$'
    salida9 db 'Realizando suma','$'
    salida11 db 'Realizando resta','$'
    salida13 db 'Realizando multiplicacion','$'
    salida14 db 'Opcion incorrecta','$'
    salida15 db '=== RESULTADO ===','$'
    salida16 db 'Numero 1: ','$'
    salida17 db 'Numero 2: ','$'
    salida18 db 'Resultado: ','$'
    salida19 db '=== FIN ===','$'
    numero dw 0
    digitos db 6 dup('$')
.CODE
main PROC
    mov ax, @data
    mov ds, ax
    mov es, ax
    mov ax, 0
    mov resultado, ax
    lea dx, salida0
    mov ah, 09h
    int 21h
    lea dx, salida1
    mov ah, 09h
    int 21h
    lea dx, salida2
    mov ah, 09h
    int 21h
    lea dx, salida3
    mov ah, 09h
    int 21h
    lea dx, salida4
    mov ah, 09h
    int 21h
    call leer_entero
    mov opcion, ax
    lea dx, salida5
    mov ah, 09h
    int 21h
    call leer_entero
    mov num1, ax
    lea dx, salida6
    mov ah, 09h
    int 21h
    call leer_entero
    mov num2, ax
    mov ax, opcion
    cmp ax, 1
    jne case_siguiente8
    mov ax, num1
    push ax
    mov ax, num2
    mov bx, ax
    pop ax
    add ax, bx
    mov resultado, ax
    lea dx, salida9
    mov ah, 09h
    int 21h
    jmp fin_switch7
    jmp fin_switch7
case_siguiente8:
    cmp ax, 2
    jne case_siguiente10
    mov ax, num1
    push ax
    mov ax, num2
    mov bx, ax
    pop ax
    sub ax, bx
    mov resultado, ax
    lea dx, salida11
    mov ah, 09h
    int 21h
    jmp fin_switch7
    jmp fin_switch7
case_siguiente10:
    cmp ax, 3
    jne case_siguiente12
    mov ax, num1
    push ax
    mov ax, num2
    mov bx, ax
    pop ax
    imul bx
    mov resultado, ax
    lea dx, salida13
    mov ah, 09h
    int 21h
    jmp fin_switch7
    jmp fin_switch7
case_siguiente12:
    lea dx, salida14
    mov ah, 09h
    int 21h
    jmp fin_switch7
fin_switch7:
    lea dx, salida15
    mov ah, 09h
    int 21h
    lea dx, salida16
    mov ah, 09h
    int 21h
    mov ax, num1
    call imprimir_entero
    lea dx, salida17
    mov ah, 09h
    int 21h
    mov ax, num2
    call imprimir_entero
    lea dx, salida18
    mov ah, 09h
    int 21h
    mov ax, resultado
    call imprimir_entero
    lea dx, salida19
    mov ah, 09h
    int 21h
fin_programa:
    mov ax, 4C00h
    int 21h
main ENDP

imprimir_entero PROC
    push ax
    push bx
    push cx
    push dx
    mov bx, 10
    xor cx, cx
    cmp ax, 0
    jge conv_pos
    push ax
    mov dl, '-'
    mov ah, 02h
    int 21h
    pop ax
    neg ax
conv_pos:
    xor dx, dx
conv_loop:
    div bx
    push dx
    inc cx
    xor dx, dx
    cmp ax, 0
    jne conv_loop
conv_print:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop conv_print
    pop dx
    pop cx
    pop bx
    pop ax
    ret
imprimir_entero ENDP
leer_entero PROC
    push bx
    push cx
    push dx
    xor bx, bx
leer_digito:
    mov ah, 01h
    int 21h
    cmp al, 13
    je leer_fin
    cmp al, '0'
    jb leer_digito
    cmp al, '9'
    ja leer_digito
    sub al, '0'
    xor ah, ah
    mov cx, ax
    mov ax, bx
    mov dx, 10
    mul dx
    add ax, cx
    mov bx, ax
    jmp leer_digito
leer_fin:
    mov ax, bx
    pop dx
    pop cx
    pop bx
    ret
leer_entero ENDP
imprimir_cadena PROC
    push ax
    push dx
    mov ah, 09h
    int 21h
    pop dx
    pop ax
    ret
imprimir_cadena ENDP
copiar_cadena PROC
    push ax
    push si
    push di
copiar_loop:
    lodsb
    cmp al, '$'
    je copiar_fin
    stosb
    jmp copiar_loop
copiar_fin:
    mov al, '$'
    stosb
    pop di
    pop si
    pop ax
    ret
copiar_cadena ENDP
terminar_cadena PROC
    push ax
    push bx
    push di
    push si
    mov si, dx
    xor bx, bx
    mov bl, [si+1]
    lea di, [si+2]
    add di, bx
    mov byte ptr [di], '$'
    pop si
    pop di
    pop bx
    pop ax
    ret
terminar_cadena ENDP

END main
