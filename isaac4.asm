Pintar MACRO color, val1,val2
    mov ah,06h
    mov al,00h
    mov bh,color
    mov cx,val1
    mov dx,val2
    int 10h
ENDM

.MODEL SMALL
.STACK 20h
.DATA

    cDescrip DB 'Programa que muestra una pantalla y un pc-Isaac Romero Favela$'

.CODE
eInicio:

    mov ax,@DATA
    mov ds,ax
    
    Pintar 07h,0000h,184Eh

    Pintar 60h,0107h,0123h
    Pintar 60h,0206h,0E06h
    Pintar 60h,0224h,0E24h
    Pintar 60h,0F07h,0F23h
    Pintar 60h,0309h,0321h
    Pintar 60h,0409h,0B09h
    Pintar 60h,0B0Ah,0B21h
    Pintar 60h,0421h,0A21h
    Pintar 60h,0D09h,0D09h
    Pintar 60h,0D0Bh,0D0Bh
    Pintar 60h,0D0Dh,0D0Dh
    Pintar 60h,0D1Eh,0D22h
    Pintar 60h,1010h,1110h
    Pintar 60h,1111h,1118h
    Pintar 60h,1019h,1119h

    Pintar 60h,012Ah,0139h
    Pintar 60h,022Ah,102Bh
    Pintar 60h,102Ch,1037h
    Pintar 60h,0138h,1039h
    Pintar 90h,032Dh,0336h
    Pintar 90h,052Dh,052Dh
    Pintar 90h,0530h,0530h
    Pintar 90h,0533h,0533h
    Pintar 90h,0536h,0536h
    Pintar 90h,092Dh,0936h
    Pintar 90h,0B2Dh,0B36h
    Pintar 90h,0E2Dh,0E32h
    Pintar 90h,0E35h,0E35h

    mov ah,09h
    mov dx,offset cDescrip
    int 21h

    mov ah,08h
    int 21h

    mov ax,4c00h
    int 21h

END eInicio