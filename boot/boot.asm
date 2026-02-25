[BITS 16]
[ORG 0x7C00]

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00

    ; Load kernel from disk
    mov ah, 0x02
    mov al, 1          ; sectors to read
    mov ch, 0          ; cylinder
    mov cl, 2          ; sector
    mov dh, 0          ; head
    mov bx, 0x1000     ; buffer
    int 0x13

    jc error

    ; Jump to long mode init
    jmp 0x0000:0x1000

error:
    hlt

times 510 - ($ - $$) db 0
dw 0xAA55