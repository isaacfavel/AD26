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
    
    Dibujar 27h,0000h,0610h
    ReadKey

    eDesplaza:
        add dl,09h
        Dibujar 70h,cx,dx
        ReadKey
        cmp dl,4Fh
        jb eDesplaza

        add ch,06h
        add dh,06h
        mov dl,10h

        cmp cl,18h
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