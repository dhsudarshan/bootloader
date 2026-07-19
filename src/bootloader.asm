[org 0x7c00] ; tell assembler where code is loaded in RAM
bits 16
_start:
cli ; clear interrupts while clearing segment registers
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax

mov sp, 0x7c00
sti ; set interrupts
mov si, mystring;
mov ah, 0x00; set video mode
mov al, 0x03; 80x25 text mode, 16 colors
int 0x10 ; video service interrupt
mov bh, 0x00;
mov ah, 0x0e; teletype function
cld ; clear DF to ensure si moves forward
_printloop:
lodsb ; mov current byte from address read by si to al, increments si by 1
cmp al, 0
je halt
int 0x10 ; video service interrupt
jmp _printloop

halt:
jmp $ ; infinite loop so data portion below wont be executed

mystring db "Hello World",0 ; null terminator 0
times 510-($-$$) db 0
dw 0xaa55

