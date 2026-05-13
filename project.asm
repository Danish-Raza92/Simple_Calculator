.model small
.stack 100h

.data

msg1 db 13,10,'Enter first number: $'

menu db 13,10,'1.Add',13,10
     db '2.Sub',13,10
     db '3.Mul',13,10
     db '4.Div',13,10
     db '5.Square',13,10
     db '6.Sqrt',13,10
     db '7.Exit',13,10
     db 'Choose option: $'

msg2 db 13,10,'Enter second number: $'
resultmsg db 13,10,'Result: $'
newline db 13,10,'$'

num1 dw ?
num2 dw ?
choice db ?

.code

main proc

    mov ax,@data
    mov ds,ax

start:

    ; INPUT FIRST NUMBER
    lea dx,msg1
    mov ah,9
    int 21h

    call input_num
    mov num1,ax

    ; DISPLAY MENU
    lea dx,menu
    mov ah,9
    int 21h

    ; INPUT CHOICE
    mov ah,1
    int 21h

    sub al,'0'
    mov choice,al

    ; EXIT
    cmp choice,7
    je exit_program

    ; SQUARE
    cmp choice,5
    je square_op

    ; SQRT
    cmp choice,6
    je sqrt_op

    ; INPUT SECOND NUMBER
    lea dx,msg2
    mov ah,9
    int 21h

    call input_num
    mov num2,ax

    ; PRINT RESULT MESSAGE
    lea dx,resultmsg
    mov ah,9
    int 21h

    ; OPERATIONS
    cmp choice,1
    je add_op

    cmp choice,2
    je sub_op

    cmp choice,3
    je mul_op

    cmp choice,4
    je div_op

; =====================================
; ADDITION
; =====================================

add_op:

    mov ax,num1
    add ax,num2

    call print_num_signed
    jmp done

; =====================================
; SUBTRACTION
; =====================================

sub_op:

    mov ax,num1
    sub ax,num2

    call print_num_signed
    jmp done

; =====================================
; MULTIPLICATION
; =====================================

mul_op:

    mov ax,num1
    mov bx,num2

    mul bx

    call print_num_signed
    jmp done

; =====================================
; DIVISION
; =====================================

div_op:

    mov ax,num1
    mov bx,num2

    cmp bx,0
    je done

    xor dx,dx
    div bx

    call print_num_signed
    jmp done

; =====================================
; SQUARE
; =====================================

square_op:

    lea dx,resultmsg
    mov ah,9
    int 21h

    mov ax,num1
    mul ax

    call print_num_signed
    jmp done

; =====================================
; SQUARE ROOT
; =====================================

sqrt_op:

    lea dx,resultmsg
    mov ah,9
    int 21h

    mov bx,0

sqrt_loop:

    mov ax,bx
    mul bx

    cmp ax,num1
    ja sqrt_done

    inc bx
    jmp sqrt_loop

sqrt_done:

    dec bx
    mov ax,bx

    call print_num_signed
    jmp done

; =====================================
; DONE
; =====================================

done:

    lea dx,newline
    mov ah,9
    int 21h

    jmp start

; =====================================
; EXIT PROGRAM
; =====================================

exit_program:

    mov ah,4ch
    int 21h

main endp

; =====================================
; INPUT NUMBER PROCEDURE
; =====================================

input_num proc

    xor bx,bx

read_digit:

    mov ah,1
    int 21h

    cmp al,13
    je input_done

    sub al,'0'

    mov ah,0

    push ax

    mov ax,bx
    mov cx,10
    mul cx

    mov bx,ax

    pop ax

    add bx,ax

    jmp read_digit

input_done:

    mov ax,bx
    ret

input_num endp

; =====================================
; PRINT SIGNED NUMBER PROCEDURE
; FULLY FIXED
; =====================================

print_num_signed proc

    push ax
    push bx
    push cx
    push dx

    ; CHECK NEGATIVE
    cmp ax,0
    jge positive

    ; PRINT MINUS
    mov dl,'-'
    mov ah,2
    int 21h

    neg ax

positive:

    mov bx,10
    xor cx,cx

convert_loop:

    xor dx,dx
    div bx

    push dx
    inc cx

    cmp ax,0
    jne convert_loop

print_loop:

    pop dx
    add dl,'0'

    mov ah,2
    int 21h

    dec cx
    jnz print_loop

    pop dx
    pop cx
    pop bx
    pop ax

    ret

print_num_signed endp

end main