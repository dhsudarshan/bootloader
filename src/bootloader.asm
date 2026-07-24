[org 0x7c00] ; tell assembler where code is loaded in RAM
bits 16
_start:
cli ; clear interrupts while clearing segment registers
xor ax, ax
mov ds, ax
mov es, ax
mov ss, ax
mov sp, 0x7c00

mov ax, 0x2401
int 0x15 ; enable a20 gate

lgdt [_gdt_descriptor]


mov eax, cr0
or eax, 1
mov cr0, eax


jmp 0x08:init_pm

[bits 32]
init_pm:
mov ax, 0x10
mov ds, ax
mov es, ax
mov fs, ax
mov gs, ax
mov ss, ax
mov esp, 0x90000


halt_pm:
hlt
jmp halt_pm



_gdt_start:
; 8 bytes null descriptor
dd 0x0
dd 0x0

; code segment descriptor 
dw 0xffff   ; limit
dw 0x0  ; base
db 0x0  ; base
db 0x9a  ; access bytes
db 0xcf ; flags(4 high bits) and limit (low 4 bits)
db 0x0  ; base

; data segment descriptor
dw 0xffff   ; limit
dw 0x0  ; base
db 0x0  ; base
db 0x92    ; access bytes
db 0xcf     ; flags and limit
db 0x0  ;base
_gdt_end

_gdt_descriptor:
dw _gdt_end - _gdt_start - 1
dd _gdt_start

times 510-($-$$) db 0
dw 0xaa55

