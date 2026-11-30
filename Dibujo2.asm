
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
.CODE
eInicio:
    mov ax,@DATA
    mov ds,ax

    Pintar 0000h,1814h,57h
    Pintar 0014h,1828h,48h
    Pintar 0028h,183Ch,23h
    Pintar 003Ch,184Fh,32h

        mov ah,08h
        int 21h

        mov ax,4c00h
        int 21h

END eInicio