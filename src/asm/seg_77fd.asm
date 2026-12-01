; reconstructed from STRONG.EXE flat seg 77fd (352 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x13
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xc
    jmp short L_006f
L_001e:
    push 0xed
    push 0xd7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    TRR 0x8b, si, ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x3b, ax, si
    jbe short L_0080
    add word [bp + 6], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x13
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xb
L_006f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42e]
    add ax, strict word 9
    cmp ax, 0xc7
    jbe short L_001e
L_0080:
    pop si
    pop bp
    retf
L_0083:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6c6e]
    push word [es:bx - 0x6c70]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx - 0x6c70]
    mov si, word [es:bx + 5]
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    TRR 0x0b, si, si
    je short L_00ee
    les bx, [bp - 4]
    mov byte [es:bx + si - 1], 0
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_0000
    add sp, 4
L_00ee:
    pop si
    leave
    retf
L_00f1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x28
    lea ax, [bp - 0x28]
    push ss
    push ax
    push ds
    push 0x84a8
    mov cx, 0x24
    call 0x0000:0x094f   ; [reloc]
    mov byte [bp - 3], 0
L_010c:
    call 0x1356:0x0048   ; [reloc]
    mov al, byte [bp - 3]
    push ax
    push cs
    call L_0083
    add sp, 2
    push 0
    push 0
    push 0
    push 9
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov byte [bp - 1], al
    cmp byte [bp - 1], 9
    je short L_0143
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0149
L_0143:
    mov byte [bp - 2], 1
    jmp short L_0155
L_0149:
    mov byte [bp - 2], 0
    mov al, byte [bp - 1]
    add al, 0xff
    mov byte [bp - 3], al
L_0155:
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_010c
    leave
    retf
