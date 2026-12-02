
Pintar MACRO val1,val2,color
    mov al,00h
    mov ah,06h  ;funcion para video en dos
    mov bh,color  ;Color de fondo (Decena) y fuente (Unidad)
    mov cx,val1 ;Esquina superior izquierda (Renglon -Columna)
    mov dx,val2 ;Esquina inferior derecha (renglon -Columna)
    int 10h

ENDM

.MODEL SMALL
.STACK 20h
.DATA
    cNombre DB 'Lenguajes de Interfaz-Isaac Romero Favela',10,10,13,'$'
.CODE
eInicio:
    mov ax,@DATA
    mov ds,ax

    Pintar 0000h,174Fh,00h
    Pintar 030Ah,0D0Ch,60h
    Pintar 0C0Ch,0D11h,60h
    Pintar 0313h,0D15h,60h
    Pintar 0619h,0622h,70h
    Pintar 071Dh,0C1Eh,70h
    Pintar 0D19h,0D22h,70h
    Pintar 0626h,0D27h,70h
    Pintar 0628h,062Dh,70h
    Pintar 0928h,092Ah,70h
    



    mov ah,09h
    mov dx,offset cNombre
    int 21h
        mov ah,08h
        int 21h

        mov ax,4c00h
        int 21h

END eInicio
