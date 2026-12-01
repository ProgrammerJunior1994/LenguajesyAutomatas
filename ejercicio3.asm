.MODEL SMALL
.STACK 100h
.DATA
    cal1 dw 0
    cal2 dw 0
    cal3 dw 0
    cal4 dw 0
    cal5 dw 0
    cal6 dw 0
    cal7 dw 0
    suma dw 0
    promedio dw 0
    salida0 db 'Promedio de 7 materias','$'
    salida1 db 'Ingresa calificacion 1','$'
    salida2 db 'Ingresa calificacion 2','$'
    salida3 db 'Ingresa calificacion 3','$'
    salida4 db 'Ingresa calificacion 4','$'
    salida5 db 'Ingresa calificacion 5','$'
    salida6 db 'Ingresa calificacion 6','$'
    salida7 db 'Ingresa calificacion 7','$'
    salida8 db 'Calculando promedio','$'
    salida9 db 'Suma de calificaciones','$'
    salida10 db 'Promedio final','$'
    salida15 db 'Alumno aprobado','$'
    salida16 db 'Alumno reprobado','$'
    salida17 db 'Fin del programa','$'
    numero dw 0
    digitos db 6 dup('$')
.CODE
main PROC
    mov ax, @data
    mov ds, ax
    mov es, ax
    mov ax, 0
    mov suma, ax
    lea dx, salida0
    mov ah, 09h
    int 21h
    lea dx, salida1
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal1, ax
    lea dx, salida2
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal2, ax
    lea dx, salida3
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal3, ax
    lea dx, salida4
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal4, ax
    lea dx, salida5
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal5, ax
    lea dx, salida6
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal6, ax
    lea dx, salida7
    mov ah, 09h
    int 21h
    call leer_entero
    mov cal7, ax
    lea dx, salida8
    mov ah, 09h
    int 21h
    mov ax, cal1
    push ax
    mov ax, cal2
    mov bx, ax
    pop ax
    add ax, bx
    push ax
    mov ax, cal3
    mov bx, ax
    pop ax
    add ax, bx
    push ax
    mov ax, cal4
    mov bx, ax
    pop ax
    add ax, bx
    push ax
    mov ax, cal5
    mov bx, ax
    pop ax
    add ax, bx
    push ax
    mov ax, cal6
    mov bx, ax
    pop ax
    add ax, bx
    push ax
    mov ax, cal7
    mov bx, ax
    pop ax
    add ax, bx
    mov suma, ax
    mov ax, suma
    push ax
    mov ax, 7
    mov bx, ax
    pop ax
    cwd
    idiv bx
    mov promedio, ax
    lea dx, salida9
    mov ah, 09h
    int 21h
    mov ax, suma
    call imprimir_entero
    lea dx, salida10
    mov ah, 09h
    int 21h
    mov ax, promedio
    call imprimir_entero
    mov ax, promedio
    push ax
    mov ax, 70
    mov bx, ax
    pop ax
    cmp ax, bx
    jge verdadero11
    mov ax, 0
    jmp comparacion_fin12
verdadero11:
    mov ax, 1
comparacion_fin12:
    cmp ax, 0
    je sino13
    lea dx, salida15
    mov ah, 09h
    int 21h
    jmp fin_si14
sino13:
    lea dx, salida16
    mov ah, 09h
    int 21h
fin_si14:
    lea dx, salida17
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
