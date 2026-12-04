Imprimir MACRO cadena
    mov ah,09h
    mov dx,offset cadena
    int 21h
ENDM

Dibujar MACRO color,inicio,fin
mov ah,06h
mov al,00h
mov bh,color
mov cx,inicio
mov dx,fin
int 10h
ENDM

ReadKey MACRO
    mov ah,08h
    int 21h
ENDM

.MODEL SMALL
.STACK 20h
.DATA

    cDescrip DB 'Programa que pinta un cuadro en pantalla y lo desplaza',10,10,13,'$'
    cFinProg DB 10,13,'***Fin del programa***$'

.CODE
eInicio:
    mov ax,@DATA
    mov ds,ax

    Imprimir cDescrip
    ReadKey
    
    Dibujar 27h,0500h,0704h
    ReadKey

    eDesplaza:
        Dibujar 07h,cx,dx
        add cl,05h
        add dl,05h
        Dibujar 27h,cx,dx
        ReadKey
        cmp dl,4Fh
        jb eDesplaza

        Imprimir cFinProg
        ReadKey
        call Salida

Salida Proc Near
mov ah,08h
int 21h

mov ax,4c00h
int 21
ret
Salida ENDP
END eInicio