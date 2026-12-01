; reconstructed from STRONG.EXE flat seg 58f5 (2939 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0xd9], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_003d
    mov al, byte [bp + 0xe]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x13e3:0x0025   ; [reloc]
    add sp, 6
    jmp near L_011b
L_003d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0xb
    imul dx
    add ax, 0x98
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    TRR 0x8b, si, ax
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    je short L_008c
    cmp si, 0x140
    jge short L_009f
L_008c:
    mov ax, 0x140
    TRR 0x2b, ax, si
    shr ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add word [es:0x42c], ax
    jmp short L_00e1
L_009f:
    mov ax, word [bp + 0xc]
    mov dx, word [bp + 0xa]
    mov word [bp + 8], ax
    mov word [bp + 6], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    TRR 0x8b, si, ax
    cmp si, 0x140
    jge short L_00e1
    mov ax, 0x140
    TRR 0x2b, ax, si
    shr ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add word [es:0x42c], ax
L_00e1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 1
    mov al, byte [bp + 0x10]
    push ax
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 0
L_011b:
    pop si
    pop bp
    retf
L_011e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x304
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov di, 0xa
    jmp short L_01a4
L_0143:
    TRR 0x33, si, si
    jmp short L_015d
L_0147:
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    mov ah, 0
    imul di
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    mov byte [bp + si - 0x304], al
    inc si
L_015d:
    cmp si, 0x300
    jl short L_0147
    push ss
    lea ax, [bp - 0x304]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
L_0171:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [bp - 2]
    jne short L_018c
    cmp dx, word [bp - 4]
    je short L_0171
L_018c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    dec di
L_01a4:
    TRR 0x0b, di, di
    jge short L_0143
    pop di
    pop si
    leave
    retf
L_01ac:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x304
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    TRR 0x33, di, di
    jmp short L_0231
L_01d0:
    TRR 0x33, si, si
    jmp short L_01ea
L_01d4:
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    mov ah, 0
    imul di
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    mov byte [bp + si - 0x304], al
    inc si
L_01ea:
    cmp si, 0x300
    jb short L_01d4
    push ss
    lea ax, [bp - 0x304]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
L_01fe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [bp - 2]
    jne short L_0219
    cmp dx, word [bp - 4]
    je short L_01fe
L_0219:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    inc di
L_0231:
    cmp di, 0xa
    jbe short L_01d0
    pop di
    pop si
    leave
    retf
L_023a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xd4
    push word [0x92d2]
    push word [0x92d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 0xcf
    mov ax, word [bp - 4]
    add ax, 0x231
    push word [bp - 2]
    push ax
    push ss
    lea ax, [bp - 0xd4]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 0xc
    mov ax, word [bp - 4]
    add ax, 0x2ac
    push word [bp - 2]
    push ax
    push ss
    lea ax, [bp - 0x29]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    cmp byte [bp + 6], 4
    jne short L_02cd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x933e]
    push word [es:0x933c]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_02f4
L_02cd:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6d2a]
    push word [es:bx - 0x6d2c]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
L_02f4:
    push 0xcf
    push ss
    lea ax, [bp - 0xd4]
    push ax
    mov ax, word [bp - 4]
    add ax, 0x231
    push word [bp - 2]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_0317:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x304
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push ss
    lea ax, [bp - 0x304]
    push ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x13c2:0x002f   ; [reloc]
    add sp, 8
    cmp byte [bp + 6], 0
    je short L_0364
    push ss
    lea ax, [bp - 0x304]
    push ax
    push cs
    call L_01ac
    add sp, 4
    jmp short L_0371
L_0364:
    push ss
    lea ax, [bp - 0x304]
    push ax
    push cs
    call L_011e
    add sp, 4
L_0371:
    leave
    retf
L_0373:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 8]
    les bx, [bp + 0xa]
    push word [es:bx + 8]
    push 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6d12]
    push word [es:bx - 0x6d14]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0
    TRR 0x8b, ax, si
    sar ax, 1
    neg ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6d02]
    push word [es:bx - 0x6d04]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0
    TRR 0x8b, ax, si
    sar ax, 1
    neg ax
    add ax, 0xdc
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6cf2]
    push word [es:bx - 0x6cf4]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0
    TRR 0x8b, ax, si
    neg ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6ce2]
    push word [es:bx - 0x6ce4]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0
    TRR 0x8b, ax, si
    neg ax
    add ax, 0x118
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6cd2]
    push word [es:bx - 0x6cd4]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    pop si
    pop bp
    retf
L_047f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
L_0485:
    mov byte [bp - 1], 0
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_049b
    call 0x12bb:0x007a   ; [reloc]
    mov byte [bp - 1], 1
L_049b:
    call 0x12a6:0x0020   ; [reloc]
    TRR 0x0b, ax, ax
    je short L_04a8
    mov byte [bp - 1], 1
L_04a8:
    cmp byte [bp - 1], 0
    jne short L_0485
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8baf], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8bae], 0
    leave
    retf
L_04c6:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x26a
    push si
    push di
    lea ax, [bp - 0x5a]
    push ss
    push ax
    push ds
    push 0x6b3a
    mov cx, 0x3c
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x6a]
    push ss
    push ax
    push ds
    push 0x6b76
    mov cx, 0x10
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x12]
    push ss
    push ax
    push ds
    push 0x6b86
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    mov byte [bp - 0x1b], 0
    call 0x12f8:0x002a   ; [reloc]
    push cs
    call L_047f
    call 0x12bb:0x0039   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4e0], 0
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0x14], dx
    mov word [bp - 0x16], ax
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 0xa], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_055b
    push 0
    push cs
    call L_0317
    add sp, 2
L_055b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e1], 1
    push 0xa000
    push 0xec
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0xa000
    push 0xb400
    push word [0x92ea]
    push word [0x92e8]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    cmp byte [bp + 6], 2
    jne short L_05a0
    mov byte [bp - 0x1d], 2
    jmp short L_05a4
L_05a0:
    mov byte [bp - 0x1d], 0xfe
L_05a4:
    cmp byte [bp + 6], 4
    jne short L_05c8
    push 0xa000
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x935e]
    push word [es:0x935c]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    jmp short L_05f5
L_05c8:
    cmp byte [bp - 0x1d], 0
    jge short L_05e3
    push ss
    lea ax, [bp - 0x12]
    push ax
    push 0xef
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0373
    add sp, 8
    jmp short L_05f5
L_05e3:
    push ss
    lea ax, [bp - 0x12]
    push ax
    push 0
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0373
    add sp, 8
L_05f5:
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_023a
    add sp, 2
    mov word [bp - 0x18], dx
    mov word [bp - 0x1a], ax
    cmp byte [bp + 0x10], 4
    jne short L_0619
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x44
    jmp short L_063d
L_0619:
    cmp byte [bp + 0x10], 0
    je short L_0632
    cmp byte [bp + 0x10], 6
    je short L_0632
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x2d
    jmp short L_063d
L_0632:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x21
L_063d:
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7a6]
    push ax
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push word [bp - 0x18]
    push word [bp - 0x1a]
    push cs
    call L_01ac
    add sp, 4
    cmp byte [bp + 0x10], 2
    jne short L_06af
    push 0xf2
    push 0
    push word [bp - 0x48]
    push word [bp - 0x4a]
    push word [bp - 0x48]
    push word [bp - 0x4a]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 1
    push word [bp - 0x44]
    push word [bp - 0x46]
    push word [bp - 0x44]
    push word [bp - 0x46]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 2
    push word [bp - 0x44]
    push word [bp - 0x46]
    push word [bp - 0x20]
    push word [bp - 0x22]
    push cs
    call L_0000
    add sp, 0xc
    jmp near L_086e
L_06af:
    cmp byte [bp + 0x10], 3
    jne short L_0700
    push 0xf2
    push 0
    push word [bp - 0x40]
    push word [bp - 0x42]
    push word [bp - 0x40]
    push word [bp - 0x42]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 1
    push word [bp - 0x3c]
    push word [bp - 0x3e]
    push word [bp - 0x3c]
    push word [bp - 0x3e]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 2
    push word [bp - 0x38]
    push word [bp - 0x3a]
    push word [bp - 0x38]
    push word [bp - 0x3a]
    push cs
    call L_0000
    add sp, 0xc
    jmp near L_086e
L_0700:
    cmp byte [bp + 0x10], 4
    je short L_070c
    cmp byte [bp + 0x10], 6
    jne short L_074f
L_070c:
    push word [bp + 0xa]
    push word [bp + 8]
    push ss
    lea ax, [bp - 0x26a]
    push ax
    call 0x1322:0x002a   ; [reloc]
    add sp, 8
    push 0xf2
    push 1
    push 0
    push 0
    push ss
    lea ax, [bp - 0x26a]
    push ax
    push word [bp - 0x28]
    push word [bp - 0x2a]
    push ss
    lea ax, [bp - 0x16a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_0000
    add sp, 0xc
    jmp near L_086e
L_074f:
    cmp byte [bp + 0x10], 5
    jne short L_07ae
    push word [bp + 0xa]
    push word [bp + 8]
    push ss
    lea ax, [bp - 0x26a]
    push ax
    call 0x1322:0x002a   ; [reloc]
    add sp, 8
    push 0xf2
    push 0
    push 0
    push 0
    push ss
    lea ax, [bp - 0x26a]
    push ax
    push word [bp - 0x28]
    push word [bp - 0x2a]
    push ss
    lea ax, [bp - 0x16a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 1
    push 0
    push 0
    push word [bp - 0x24]
    push word [bp - 0x26]
    push cs
    call L_0000
    add sp, 0xc
    jmp near L_086e
L_07ae:
    push 0xf2
    push 0
    push word [bp - 0x58]
    push word [bp - 0x5a]
    push word [bp - 0x58]
    push word [bp - 0x5a]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 1
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp - 0x64]
    push word [bp - 0x66]
    push ss
    lea ax, [bp - 0x26a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp - 0x54]
    push word [bp - 0x56]
    push ss
    lea ax, [bp - 0x16a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 2
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov al, byte [bp + 0x10]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x62]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push ss
    lea ax, [bp - 0x26a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov al, byte [bp + 0x10]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x52]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push ss
    lea ax, [bp - 0x16a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_0000
    add sp, 0xc
L_086e:
    push cs
    call L_047f
    call 0x12de:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    cmp byte [bp + 6], 4
    jne short L_08b2
    push 0
    push 0xb4
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jae short L_08a8
    jmp near L_0af0
L_08a8:
    mov byte [bp - 0x1b], 2
    jmp near L_0af0
    db 0xe9,0x3e,0x02
L_08b2:
    cmp byte [bp - 0x1d], 0
    jge short L_08bd
    mov di, 0xee
    jmp short L_08c0
L_08bd:
    mov di, 1
L_08c0:
    mov byte [bp - 0x1c], 0x77
    jmp near L_09bc
L_08c7:
    cmp di, 0x64
    jne short L_0930
    cmp byte [bp + 0x10], 2
    jne short L_0930
    push 0xa000
    push 0xb400
    push word [0x92ea]
    push word [0x92e8]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0xf2
    push 0
    push word [bp - 0x34]
    push word [bp - 0x36]
    push word [bp - 0x34]
    push word [bp - 0x36]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 1
    push word [bp - 0x30]
    push word [bp - 0x32]
    push word [bp - 0x30]
    push word [bp - 0x32]
    push cs
    call L_0000
    add sp, 0xc
    push 0xf2
    push 2
    push word [bp - 0x2c]
    push word [bp - 0x2e]
    push word [bp - 0x2c]
    push word [bp - 0x2e]
    push cs
    call L_0000
    add sp, 0xc
L_0930:
    push ss
    lea ax, [bp - 0x12]
    push ax
    push di
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0373
    add sp, 8
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_0963
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x8b, si, ax
    cmp si, 0x11b
    jne short L_095d
    mov byte [bp - 0x1b], 2
    jmp short L_09c9
L_095d:
    cmp si, 0x1c0d
    je short L_09c9
L_0963:
    call 0x12de:0x003e   ; [reloc]
    TRR 0x0b, ax, ax
    jne short L_09c9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_097f
    mov byte [bp - 0x1b], 2
    jmp short L_09c9
L_097f:
    call 0x12f8:0x003e   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [bp - 6]
    jne short L_099f
    cmp dx, word [bp - 8]
    je short L_097f
L_099f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    mov al, byte [bp - 0x1d]
    cbw
    TRR 0x03, di, ax
L_09bc:
    mov al, byte [bp - 0x1c]
    dec byte [bp - 0x1c]
    TRR 0x0a, al, al
    je short L_09c9
    jmp near L_08c7
L_09c9:
    cmp byte [bp - 0x1d], 0
    jle short L_09e4
    push ss
    lea ax, [bp - 0x12]
    push ax
    push 0xef
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0373
    add sp, 8
    jmp short L_09f6
L_09e4:
    push ss
    lea ax, [bp - 0x12]
    push ax
    push 0
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0373
    add sp, 8
L_09f6:
    push cs
    call L_047f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8baf], 0
    cmp byte [bp + 0x10], 2
    je short L_0a11
    cmp byte [bp + 0x10], 3
    jne short L_0a51
L_0a11:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    mov al, byte [bp - 0x1b]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0a3c
    jmp near L_0af0
L_0a3c:
    push 0
    push 0x48
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    mov byte [bp - 0x1b], al
    jmp near L_0af0
    db 0xe9,0x9f,0x00
L_0a51:
    push 0xa000
    push 0xe908
    push word [0x92e6]
    push word [0x92e4]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e0], 0
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_0a80:
    call 0x12f8:0x003e   ; [reloc]
    push ss
    lea ax, [bp - 4]
    push ax
    push ss
    lea ax, [bp - 2]
    push ax
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    je short L_0ab7
    cmp word [bp - 2], 0x88
    jb short L_0ab7
    cmp word [bp - 4], 0xba
    jb short L_0ab7
    cmp word [bp - 2], 0xd5
    ja short L_0ab7
    cmp word [bp - 4], 0xc5
    jbe short L_0af0
L_0ab7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_0aca
    mov byte [bp - 0x1b], 2
    jmp short L_0af0
L_0aca:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_0a80
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x8b, si, ax
    cmp si, 0x11b
    jne short L_0ae6
    mov byte [bp - 0x1b], 2
    jmp short L_0af0
L_0ae6:
    cmp si, 0x1c0d
    jne short L_0a80
    jmp short L_0af0
    db 0xeb,0x90
L_0af0:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x12de:0x0039   ; [reloc]
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_023a
    add sp, 2
    mov word [bp - 0x18], dx
    mov word [bp - 0x1a], ax
    push word [bp - 0x18]
    push word [bp - 0x1a]
    push cs
    call L_011e
    add sp, 4
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    call 0x12e3:0x0043   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b5c
    push 1
    push cs
    call L_0317
    add sp, 2
L_0b5c:
    call 0x1391:0x0057   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov al, byte [bp - 0x1b]
    pop di
    pop si
    leave
    retf
