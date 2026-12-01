; reconstructed from STRONG.EXE flat seg 509c (173 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_0031
L_0008:
    mov al, byte [si + 0x5dc8]
    mov ah, 0
    shl ax, 2
    push 0
    push ax
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6dfb], dx
    mov word [es:bx - 0x6dfd], ax
    inc si
L_0031:
    cmp si, 3
    jl short L_0008
    pop si
    pop bp
    retf
L_0039:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 6]
    mov al, byte [si - 0x6e00]
    mov byte [bp - 1], al
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5dc7]
    cmp al, byte [bp - 1]
    ja short L_005e
    mov byte [bp - 1], 0
L_005e:
    push 0
    push 0x10
    push word [bp + 0x10]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    mov al, byte [bp + 8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx - 0x6e01]
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    inc byte [bp - 1]
    mov al, byte [bp - 1]
    mov byte [si - 0x6e00], al
    mov byte [0x9202], 1
    pop si
    leave
    retf
