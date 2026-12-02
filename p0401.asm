
Pintar MACRO val1,val2,color
    mov ah,06h  ;funcion para video en dos
        mov al,00h
    mov bh,color  ;Color de fondo (Decena) y fuente (Unidad)
    mov cx,val1 ;Esquina superior izquierda (Renglon -Columna)
    mov dx,val2 ;Esquina inferior derecha (renglon -Columna)
    int 10h

ENDM

.MODEL SMALL
.STACK 20h
.DATA
    cNombre DB 'Figura:Edificio - Lenguajes de Interfaz-Isaac Romero Favela',10,10,13,'$'
.CODE
eInicio:
    mov ax,@DATA
    mov ds,ax
    Pintar 0000h,174Fh,05h
    Pintar 0215h,1425h,70h
    Pintar 0318h,071Ch,30h
    Pintar 031Fh,0723h,30h
    Pintar 0918h,0D1Ch,30h
    Pintar 091Fh,0D23h,30h
    Pintar 0F18h,121Ch,30h
    Pintar 0F1Fh,1223h,30h
    



    mov ah,09h
    mov dx,offset cNombre
    int 21h

        mov ah,08h
        int 21h

        mov ax,4c00h
        int 21h

END eInicio
