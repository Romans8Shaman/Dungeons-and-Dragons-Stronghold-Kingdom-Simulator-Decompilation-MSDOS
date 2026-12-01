; reconstructed from STRONG.EXE flat seg 56df (311 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x4d], 0
    jne short L_0028
    mov al, 0
    jmp near L_0133
L_0028:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push 0
    push word [es:bx + 0x4d]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov bx, word [es:bx + 0x4f]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x64
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x8b, di, ax
    cmp di, 0xc8
    jbe short L_0078
    mov di, 0xc8
L_0078:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push 0
    push word [es:bx + 0x4d]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov bx, word [es:bx + 0x5b]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x64
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp - 2], ax
    cmp word [bp - 2], 0xc8
    jbe short L_00cc
    mov word [bp - 2], 0xc8
L_00cc:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push 0
    push word [es:bx + 0x4d]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x54]
    cwd
    push ax
    push dx
    TRR 0x33, dx, dx
    mov ax, 0x64
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_011c
    TRR 0x33, si, si
L_011c:
    cmp si, 0xc8
    jle short L_0125
    mov si, 0xc8
L_0125:
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    TRR 0x03, ax, si
    mov bx, 6
    TRR 0x33, dx, dx
    div bx
L_0133:
    pop di
    pop si
    leave
    retf
