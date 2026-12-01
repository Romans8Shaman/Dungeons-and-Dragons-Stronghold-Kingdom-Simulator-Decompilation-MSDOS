; reconstructed from STRONG.EXE flat seg 2786 (13282 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    mov es, ax
    add dx, word [es:0x899f]
    cmp dx, 0x94
    jge short L_0048
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    mov es, ax
    add dx, word [es:0x899f]
    jl short L_0048
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    cmp ax, strict word 0x3c
    jge short L_0048
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    jge short L_004c
L_0048:
    TRR 0x33, ax, ax
    jmp short L_007c
L_004c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les dx, [es:0x8a05]
    TRR 0x03, dx, ax
    TRR 0x03, dx, si
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    add dx, word [es:0x899f]
    TRR 0x8b, bx, dx
    pop es
    mov al, byte [es:bx]
    cbw
L_007c:
    pop di
    pop si
    pop bp
    retf
L_0080:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    mov es, ax
    add dx, word [es:0x899f]
    cmp dx, 0x94
    jge short L_00c8
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    mov es, ax
    add dx, word [es:0x899f]
    jl short L_00c8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    cmp ax, strict word 0x3c
    jge short L_00c8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    jge short L_00cc
L_00c8:
    mov al, 3
    jmp short L_00fd
L_00cc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    push es
    mov es, ax
    add dx, word [es:0x899f]
    shl dx, 1
    TRR 0x03, bx, dx
    pop es
    mov al, byte [es:bx]
L_00fd:
    pop di
    pop si
    pop bp
    retf
L_0101:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 8]
    push di
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 4
    les bx, [bp + 0xa]
    mov word [es:bx], ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    sub ax, word [0x742]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, ax, si
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jl short L_0143
    mov al, byte [di + 0x733]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    pop dx
    imul dx
    sar ax, 4
    jmp short L_0155
L_0143:
    mov al, byte [di + 0x733]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    pop dx
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
L_0155:
    pop di
    pop si
    pop bp
    retf
L_0159:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    mov es, ax
    add dx, word [es:0x899f]
    cmp dx, 0x94
    jge short L_01a1
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, si
    mov es, ax
    add dx, word [es:0x899f]
    jl short L_01a1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    cmp ax, strict word 0x3c
    jge short L_01a1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    jge short L_01a6
L_01a1:
    TRR 0x33, ax, ax
    jmp near L_0238
L_01a6:
    mov ax, 0x1410   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    pop es
    add ax, word [es:0x899f]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    mov ax, word [es:bx]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    mov ah, 0
    mov word [0x8f22], ax
    mov ax, 0x1410   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    pop es
    add ax, word [es:0x899f]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x2b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    mov ax, word [es:bx]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
L_0238:
    pop di
    pop si
    pop bp
    retf
L_023c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov word [0x742], 0
    push ss
    lea ax, [bp - 4]
    push ax
    push -1
    push -1
    push cs
    call L_0101
    add sp, 8
    TRR 0x8b, di, ax
    mov word [bp - 2], di
    push ss
    lea ax, [bp - 4]
    push ax
    push -1
    push 0
    push cs
    call L_0101
    add sp, 8
    TRR 0x8b, si, ax
    TRR 0x3b, si, di
    jge short L_0277
    TRR 0x8b, di, si
L_0277:
    cmp si, word [bp - 2]
    jle short L_027f
    mov word [bp - 2], si
L_027f:
    push ss
    lea ax, [bp - 4]
    push ax
    push -1
    push 1
    push cs
    call L_0101
    add sp, 8
    TRR 0x8b, si, ax
    TRR 0x3b, si, di
    jge short L_0297
    TRR 0x8b, di, si
L_0297:
    cmp si, word [bp - 2]
    jle short L_029f
    mov word [bp - 2], si
L_029f:
    push ss
    lea ax, [bp - 4]
    push ax
    push -1
    push 2
    push cs
    call L_0101
    add sp, 8
    TRR 0x8b, si, ax
    TRR 0x3b, si, di
    jge short L_02b7
    TRR 0x8b, di, si
L_02b7:
    push ss
    lea ax, [bp - 4]
    push ax
    push -1
    push -2
    push cs
    call L_0101
    add sp, 8
    TRR 0x8b, si, ax
    TRR 0x3b, si, di
    jge short L_02cf
    TRR 0x8b, di, si
L_02cf:
    mov ax, word [bp - 2]
    TRR 0x2b, ax, di
    cmp ax, strict word 0x5a
    jle short L_02e1
    mov ax, word [bp - 2]
    add ax, strict word 0xffa6
    TRR 0x8b, di, ax
L_02e1:
    TRR 0x8b, ax, di
    mov bx, 3
    cwd
    idiv bx
    mov word [0x742], ax
    pop di
    pop si
    leave
    retf
L_02f0:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_0307
    call 0x130c:0x0020   ; [reloc]
    jmp short L_030c
L_0307:
    call 0x130c:0x0025   ; [reloc]
L_030c:
    call 0x1315:0x0075   ; [reloc]
    pop bp
    retf
L_0313:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    les bx, [bp + 6]
    push word [es:bx + 8]
    les bx, [bp + 6]
    push word [es:bx + 6]
    les bx, [bp + 6]
    push word [es:bx + 4]
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    call 0x12a6:0x0043   ; [reloc]
    add sp, 0xc
    pop bp
    retf
L_0345:
    push bp
    TRR 0x8b, bp, sp
    push si
    les bx, [bp + 6]
    mov si, word [es:bx + 8]
    les bx, [bp + 6]
    mov word [es:bx + 8], 0xa000
    push word [bp + 8]
    push word [bp + 6]
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push si
    push 0xa000
    les bx, [bp + 6]
    push word [es:bx + 6]
    les bx, [bp + 6]
    push word [es:bx + 4]
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    call 0x12a6:0x0043   ; [reloc]
    add sp, 0xc
    push word [bp + 8]
    push word [bp + 6]
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    les bx, [bp + 6]
    mov word [es:bx + 8], si
    pop si
    pop bp
    retf
L_03a6:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, si, dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_0426
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x448], si
    push 0x1410   ; [reloc]
    push 0x440
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x130c:0x0020   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x440
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x440
    push cs
    call L_0313
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x448], 0xa000
L_0426:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0440
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0489
L_0440:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], si
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x130c:0x0025   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x45e
    push cs
    call L_0313
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], 0xa000
L_0489:
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    call 0x1315:0x0075   ; [reloc]
    pop si
    leave
    retf
L_049f:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 0xe]
    test byte [bp + 0xc], al
    je short L_04ae
    mov al, 0xe2
    jmp short L_04c2
L_04ae:
    mov al, byte [bp + 0xa]
    push ax
    mov al, byte [bp + 8]
    push ax
    mov al, byte [bp + 6]
    push ax
    call 0x12a6:0x003e   ; [reloc]
    add sp, 6
L_04c2:
    pop bp
    retf
L_04c4:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 0xe]
    test byte [bp + 0xc], al
    je short L_04d3
    mov al, 0xe2
    jmp short L_04e7
L_04d3:
    mov al, byte [bp + 0xa]
    push ax
    mov al, byte [bp + 8]
    push ax
    mov al, byte [bp + 6]
    push ax
    call 0x12a6:0x0039   ; [reloc]
    add sp, 6
L_04e7:
    pop bp
    retf
L_04e9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov si, word [es:0x8eea]
    jmp near L_0813
L_04fe:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0x6c0], 0xc
    jge short L_0512
    jmp near L_0812
L_0512:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0xa20], 0xde
    jle short L_0527
    jmp near L_0812
L_0527:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov di, word [es:bx + 0x360]
    push -2
    push di
    push cs
    call L_0000
    add sp, 4
    mov word [bp - 4], ax
    push -2
    TRR 0x8b, ax, di
    inc ax
    push ax
    push cs
    call L_0000
    add sp, 4
    mov word [bp - 6], ax
    push ss
    lea ax, [bp - 8]
    push ax
    push -1
    push di
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0xc], ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push -1
    TRR 0x8b, ax, di
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0xe], ax
    push -1
    push di
    push cs
    call L_0080
    add sp, 4
    mov byte [bp - 0x13], al
    test byte [bp - 0x13], 4
    jne short L_058f
    jmp near L_0674
L_058f:
    push 1
    mov al, byte [bp - 0x13]
    push ax
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x10], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 0x10]
    push 0x96
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xc]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 2
    mov al, byte [bp - 0x13]
    push ax
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 4]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x12], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 0x12]
    push 0x96
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    push 0x96
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_0756
L_0674:
    push 2
    mov al, byte [bp - 0x13]
    push ax
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x10], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 0x10]
    push 0x96
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xc]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 1
    mov al, byte [bp - 0x13]
    push ax
    mov al, byte [bp - 8]
    push ax
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 4]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x12], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 0x12]
    push 0x96
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    push 0x96
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xc]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
L_0756:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, di
    mov es, ax
    add dx, word [es:0x899f]
    push dx
    nop
    push cs
    call L_306b
    add sp, 4
    TRR 0x0a, al, al
    jne short L_077c
    jmp near L_0812
L_077c:
    push word [bp + 8]
    push word [bp + 6]
    mov al, byte [bp - 0x10]
    add al, 0xfe
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xc]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    call 0x12da:0x002a   ; [reloc]
    add sp, 0xe
    push word [bp + 8]
    push word [bp + 6]
    mov al, byte [bp - 0x10]
    add al, 0xff
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xe]
    inc ax
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0xc]
    inc ax
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    call 0x12da:0x002a   ; [reloc]
    add sp, 0xe
L_0812:
    inc si
L_0813:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8ed8], si
    jle short L_0822
    jmp near L_04fe
L_0822:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov si, word [es:0x8eea]
    jmp near L_08db
L_082f:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov di, word [es:bx + 0x360]
    push 0
    push di
    push cs
    call L_0159
    add sp, 4
    mov word [bp - 2], ax
    cmp word [bp - 2], 0
    jne short L_0853
    jmp near L_08da
L_0853:
    push ss
    lea ax, [bp - 8]
    push ax
    push -1
    push di
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0xc], ax
    mov ax, word [bp - 2]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 2
    je short L_08da
    push word [bp + 8]
    push word [bp + 6]
    push 0x10
    push 0x63
    push 0x10
    mov al, byte [0x728]
    mov ah, 0
    sub ax, word [bp - 0xc]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0043   ; [reloc]
    add sp, 0x12
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    sub ax, strict word 0xc
    push ax
    call 0x1322:0x0039   ; [reloc]
    add sp, 2
L_08da:
    inc si
L_08db:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8ed8], si
    jle short L_08ea
    jmp near L_082f
L_08ea:
    pop di
    pop si
    leave
    retf
L_08ee:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov si, word [es:0x8eea]
    jmp near L_0982
L_0903:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov di, word [es:bx + 0x360]
    TRR 0x8b, ax, di
    add ax, strict word 0x2f
    cmp ax, strict word 0xc
    jl short L_0981
    cmp di, 0xde
    jg short L_0981
    push 0
    push di
    push cs
    call L_0159
    add sp, 4
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 5
    je short L_0981
    push 0
    push 0x10
    push word [bp + 8]
    push word [bp + 6]
    push 0x90
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dda]
    push word [es:bx + 0x4dd8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_0981:
    inc si
L_0982:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8ed8], si
    jle short L_0991
    jmp near L_0903
L_0991:
    pop di
    pop si
    leave
    retf
L_0995:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x8a
    push si
    push di
    lea ax, [bp - 0x16]
    push ss
    push ax
    push ds
    push 0x745
    mov cx, 6
    call 0x0000:0x094f   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_09ce
    nop
    push cs
    call L_1f99
    call 0x130c:0x0020   ; [reloc]
    call 0x1315:0x0075   ; [reloc]
    jmp near L_1db0
L_09ce:
    call 0x130c:0x0025   ; [reloc]
    push cs
    call L_023c
    call 0x136f:0x0025   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x24
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0a0b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x755
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0a0b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    sar ax, 2
    mov word [bp - 0x10], ax
    mov ax, 0xc
    sub ax, word [bp - 0x10]
    add ax, 0x13f
    cmp ax, strict word 0xc
    jb short L_0a6a
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x440
    push 7
    mov ax, 0xc
    sub ax, word [bp - 0x10]
    push ax
    mov al, byte [0x744]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dl, byte [es:0x693a]
    mov dh, 0
    TRR 0x03, ax, dx
    shl ax, 3
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x70b6]
    push word [es:bx - 0x70b8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_0a6a:
    mov ax, 0xc
    sub ax, word [bp - 0x10]
    add ax, 0x140
    cmp ax, 0xde
    ja short L_0abd
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x440
    push 7
    mov ax, 0xc
    sub ax, word [bp - 0x10]
    add ax, 0x140
    push ax
    mov al, byte [0x744]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dl, byte [es:0x693a]
    mov dh, 0
    TRR 0x03, ax, dx
    shl ax, 3
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x70b2]
    push word [es:bx - 0x70b4]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_0abd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x448]
    push 0xf0
    push 0x56
    push 0xde
    push 0x43
    push 0xc
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x53
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0b0a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x755
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0b0a:
    mov si, 8
    jmp near L_18d5
L_0b10:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:bx - 0x7116]
    jmp near L_103a
L_0b21:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x360]
    mov word [bp - 0x2c], ax
    push ss
    lea ax, [bp - 0x24]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1c], ax
    push ss
    lea ax, [bp - 0x26]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1e], ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    push si
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x20], ax
    push ss
    lea ax, [bp - 0x2a]
    push ax
    push si
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x22], ax
    push si
    push word [bp - 0x2c]
    push cs
    call L_0080
    add sp, 4
    mov byte [bp - 9], al
    mov al, byte [bp - 9]
    mov ah, 0
    test ax, 4
    je short L_0ba3
    jmp near L_0df1
L_0ba3:
    cmp word [bp - 0x2c], 0
    jl short L_0bac
    jmp near L_0ccd
L_0bac:
    push 1
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x28]
    push ax
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x24]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 2
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x2a]
    push ax
    mov al, byte [bp - 0x28]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_1039
L_0ccd:
    push 2
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x2a]
    push ax
    mov al, byte [bp - 0x28]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 1
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x28]
    push ax
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x24]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_1039
    db 0xe9,0x48,0x02
L_0df1:
    cmp word [bp - 0x2c], 0
    jl short L_0dfa
    jmp near L_0f1b
L_0dfa:
    push 1
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x24]
    push ax
    mov al, byte [bp - 0x2a]
    push ax
    mov al, byte [bp - 0x28]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 2
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x2a]
    push ax
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x24]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_1039
L_0f1b:
    push 2
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x2a]
    push ax
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x24]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 1
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x24]
    push ax
    mov al, byte [bp - 0x2a]
    push ax
    mov al, byte [bp - 0x28]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x30], ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 0x30]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
L_1039:
    inc di
L_103a:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x7128], di
    jle short L_104d
    jmp near L_0b21
L_104d:
    cmp si, 5
    jle short L_1055
    jmp near L_18d4
L_1055:
    mov byte [bp - 0x39], 0
    jmp near L_18cb
L_105c:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:bx - 0x7116]
    jmp near L_18b5
L_106d:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x360]
    mov word [bp - 0x2c], ax
    push si
    push word [bp - 0x2c]
    push cs
    call L_0159
    add sp, 4
    mov word [bp - 0xc], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x37
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_10bb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x755
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_10bb:
    cmp word [bp - 0xc], 0xf8
    jl short L_10d9
    push word [bp - 0xc]
    push ds
    push 0x75a
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12a6:0x0057   ; [reloc]
    jmp near L_18b4
L_10d9:
    cmp word [bp - 0xc], 0
    jne short L_10e2
    jmp near L_18b4
L_10e2:
    mov al, byte [bp - 0x39]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1103
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x800
    jne short L_1127
L_1103:
    cmp byte [bp - 0x39], 0
    jne short L_110c
    jmp near L_18b4
L_110c:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x800
    je short L_1127
    jmp near L_18b4
L_1127:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 1
    ja short L_1197
    push ss
    lea ax, [bp - 0x24]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1c], ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    push si
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x20], ax
    push ss
    lea ax, [bp - 0x26]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1e], ax
    push ss
    lea ax, [bp - 0x2a]
    push ax
    push si
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x22], ax
    jmp near L_1268
L_1197:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    ja short L_120a
    push ss
    lea ax, [bp - 0x24]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1c], ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    push si
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x20], ax
    push ss
    lea ax, [bp - 0x26]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x2c]
    add ax, strict word 2
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1e], ax
    push ss
    lea ax, [bp - 0x2a]
    push ax
    push si
    mov ax, word [bp - 0x2c]
    add ax, strict word 2
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x22], ax
    jmp short L_1268
L_120a:
    push ss
    lea ax, [bp - 0x24]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1c], ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    push si
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x20], ax
    push ss
    lea ax, [bp - 0x26]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x2c]
    add ax, strict word 2
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1e], ax
    push ss
    lea ax, [bp - 0x2a]
    push ax
    push si
    mov ax, word [bp - 0x2c]
    add ax, strict word 2
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x22], ax
L_1268:
    mov al, byte [si + 0x73c]
    mov ah, 0
    mov word [bp - 0xe], ax
    mov ax, word [bp - 0x20]
    add ax, word [bp - 0x1c]
    add ax, word [bp - 0x1e]
    add ax, word [bp - 0x22]
    sar ax, 2
    mov word [bp - 0x2e], ax
    mov ax, word [bp - 0x1c]
    sub ax, word [bp - 0xe]
    mov dx, word [bp - 0x1e]
    sub dx, word [bp - 0xe]
    TRR 0x3b, ax, dx
    jge short L_129b
    mov ax, word [bp - 0x1c]
    sub ax, word [bp - 0xe]
    jmp short L_12a1
L_129b:
    mov ax, word [bp - 0x1e]
    sub ax, word [bp - 0xe]
L_12a1:
    cmp ax, word [bp - 0x2e]
    jle short L_12c7
    mov ax, word [bp - 0x1c]
    sub ax, word [bp - 0xe]
    mov dx, word [bp - 0x1e]
    sub dx, word [bp - 0xe]
    TRR 0x3b, ax, dx
    jge short L_12be
    mov ax, word [bp - 0x1c]
    sub ax, word [bp - 0xe]
    jmp short L_12c4
L_12be:
    mov ax, word [bp - 0x1e]
    sub ax, word [bp - 0xe]
L_12c4:
    mov word [bp - 0x2e], ax
L_12c7:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_12e4
    jmp near L_14cf
L_12e4:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_1356
    push 0
    mov al, byte [bp + si - 0x16]
    push ax
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x2e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x693a]
    mov ah, 0
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_18b4
L_1356:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4230]
    or ax, word [es:bx + 0x4232]
    jne short L_1389
    jmp near L_146f
L_1389:
    cmp si, 2
    jle short L_1391
    jmp near L_146f
L_1391:
    cmp word [0x8f22], 8
    jb short L_139b
    jmp near L_146f
L_139b:
    push 0
    mov al, byte [bp + si - 0x16]
    push ax
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x2e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4232]
    push word [es:bx + 0x4230]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    cmp word [0x8f22], 1
    ja short L_13ff
    jmp near L_18b4
L_13ff:
    push 0
    mov ax, word [0x8f22]
    mov dx, 0xff
    imul dx
    shr ax, 3
    push ax
    push 0
    push 0
    mov al, byte [bp + si - 0x16]
    push ax
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x2e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x003e   ; [reloc]
    add sp, 0x16
    jmp near L_18b4
    db 0xe9,0x45,0x04
L_146f:
    push 0
    mov al, byte [bp + si - 0x16]
    push ax
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x2e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_18b4
    db 0xe9,0xe5,0x03
L_14cf:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 0x10
    jne short L_14e9
    jmp near L_1619
L_14e9:
    mov word [bp - 4], 0
    jmp near L_1610
L_14f1:
    mov al, byte [0x8f22]
    push ax
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp + si - 0x15]
    push ax
    mov al, byte [si + 0x729]
    mov ah, 0
    sub ax, word [bp - 0x20]
    mov dx, 5
    sub dx, word [bp - 4]
    imul dx
    mov bx, 5
    cwd
    idiv bx
    mov dl, byte [si + 0x729]
    mov dh, 0
    sub dx, word [bp - 0x22]
    push ax
    TRR 0x8b, ax, dx
    imul word [bp - 4]
    mov bx, 5
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    push dx
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x1440]
    mov dx, 5
    sub dx, word [bp - 4]
    imul dx
    mov bx, 5
    cwd
    idiv bx
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    push ax
    mov ax, word [es:bx + 0xd80]
    imul word [bp - 4]
    mov bx, 5
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp + si - 0x16]
    push ax
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x1c]
    mov dx, 5
    sub dx, word [bp - 4]
    imul dx
    mov bx, 5
    cwd
    idiv bx
    mov dl, byte [si + 0x728]
    mov dh, 0
    sub dx, word [bp - 0x1e]
    push ax
    TRR 0x8b, ax, dx
    imul word [bp - 4]
    mov bx, 5
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    push dx
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    mov dx, 5
    sub dx, word [bp - 4]
    imul dx
    mov bx, 5
    cwd
    idiv bx
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    push ax
    mov ax, word [es:bx + 0x6c0]
    imul word [bp - 4]
    mov bx, 5
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    push dx
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4236]
    push word [es:bx + 0x4234]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0052   ; [reloc]
    add sp, 0x1a
    inc word [bp - 4]
L_1610:
    cmp word [bp - 4], 6
    jge short L_1619
    jmp near L_14f1
L_1619:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 0xa
    jne short L_1633
    jmp near L_1715
L_1633:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    cmp ax, word [es:bx + 0x1440]
    jne short L_16a4
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp + si - 0x15]
    push ax
    mov al, byte [si + 0x729]
    mov ah, 0
    sub ax, word [bp - 0x20]
    push ax
    mov al, byte [bp + si - 0x16]
    push ax
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0043   ; [reloc]
    add sp, 0x12
    jmp short L_1715
L_16a4:
    push 0
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp + si - 0x15]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x20]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1440]
    mov al, byte [bp + si - 0x16]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0048   ; [reloc]
    add sp, 0x16
L_1715:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 8
    jne short L_172f
    jmp near L_1811
L_172f:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xd80]
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    cmp ax, word [es:bx + 0x6c0]
    jne short L_17a0
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp + si - 0x15]
    push ax
    mov al, byte [si + 0x729]
    mov ah, 0
    sub ax, word [bp - 0x22]
    push ax
    mov al, byte [bp + si - 0x16]
    push ax
    mov al, byte [si + 0x728]
    mov ah, 0
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0043   ; [reloc]
    add sp, 0x12
    jmp short L_1811
L_17a0:
    push 0
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp + si - 0x15]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x70f2]
    sub ax, word [bp - 0x22]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xd80]
    mov al, byte [bp + si - 0x16]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0048   ; [reloc]
    add sp, 0x16
L_1811:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 4
    jne short L_1843
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 1
    je short L_18b4
    TRR 0x0b, si, si
    je short L_18b4
L_1843:
    push 0
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp + si - 0x16]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1e]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0x6c0]
    mov al, byte [bp + si - 0x16]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7104]
    sub ax, word [bp - 0x1c]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0048   ; [reloc]
    add sp, 0x16
L_18b4:
    inc di
L_18b5:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x7128], di
    jle short L_18c8
    jmp near L_106d
L_18c8:
    inc byte [bp - 0x39]
L_18cb:
    cmp byte [bp - 0x39], 1
    ja short L_18d4
    jmp near L_105c
L_18d4:
    dec si
L_18d5:
    TRR 0x0b, si, si
    jl short L_18dc
    jmp near L_0b10
L_18dc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_190b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x755
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_190b:
    push 0x1410   ; [reloc]
    push 0x440
    push cs
    call L_04e9
    add sp, 4
    mov word [bp - 6], 0
    mov word [bp - 8], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:0x8eea]
    jmp near L_1ab5
L_192f:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0x6c0], 0xc
    jge short L_1943
    jmp near L_1ab4
L_1943:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0xa20], 0xde
    jle short L_1958
    jmp near L_1ab4
L_1958:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x360]
    mov word [bp - 0x2c], ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    push -1
    push word [bp - 0x2c]
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x18], ax
    push ss
    lea ax, [bp - 0x2a]
    push ax
    push -1
    mov ax, word [bp - 0x2c]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov word [bp - 0x1a], ax
    push -1
    push word [bp - 0x2c]
    push cs
    call L_0080
    add sp, 4
    mov byte [bp - 9], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0x18]
    mov word [bp - 0x34], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8efc]
    sub ax, word [bp - 0x1a]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8efc]
    sub dx, word [bp - 0x18]
    TRR 0x2b, ax, dx
    mov word [bp - 0x36], ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x6c0]
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    sub ax, word [es:bx + 0xa20]
    mov word [bp - 0x38], ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    mov word [bp - 0x32], ax
    jmp near L_1a9e
L_1a02:
    cmp word [bp - 0x32], 0xc
    jge short L_1a0b
    jmp near L_1a9b
L_1a0b:
    cmp word [bp - 0x32], 0xde
    jle short L_1a15
    jmp near L_1a9b
L_1a15:
    mov bx, word [bp - 0x32]
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    push bx
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov cx, word [bp - 0x32]
    mov es, dx
    sub cx, word [es:bx + 0xa20]
    push ax
    mov ax, word [bp - 0x36]
    imul cx
    cwd
    idiv word [bp - 0x38]
    mov dx, word [bp - 0x34]
    TRR 0x03, dx, ax
    pop es
    pop bx
    mov word [es:bx + 0x34c], dx
    mov bx, word [bp - 0x32]
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    mov dx, word [bp - 0x36]
    neg dx
    mov es, ax
    mov word [es:bx + 0x1a6], dx
    test byte [bp - 9], 3
    je short L_1a87
    mov bx, word [bp - 0x32]
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    mov es, ax
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
    test byte [bp - 9], 3
    je short L_1a82
    inc word [bp - 8]
L_1a82:
    inc word [bp - 6]
    jmp short L_1a9b
L_1a87:
    mov bx, word [bp - 0x32]
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    mov es, ax
    db 0x26,0xc7,0x87,0x00,0x00,0x01,0x00   ; mov word ptr es:[bx], 1
L_1a9b:
    inc word [bp - 0x32]
L_1a9e:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x6c0]
    cmp ax, word [bp - 0x32]
    jl short L_1ab4
    jmp near L_1a02
L_1ab4:
    inc di
L_1ab5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8ed8], di
    jle short L_1ac4
    jmp near L_192f
L_1ac4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x564c], 0
    je short L_1ae1
    call 0x1322:0x0093   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x564c], 0
L_1ae1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9202], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x26
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1b1b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x755
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1b1b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x430]
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x448]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x430], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xb6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1bae
    push 0xe0
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push ds
    push 0x76b
    push ss
    lea ax, [bp - 0x8a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_1bae:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov es, ax
    mov word [es:0x430], dx
    call 0x12ff:0x0025   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x27
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_1bdc
    jmp near L_1dab
L_1bdc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899f]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x12a]
    and ax, strict word 3
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899f]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x128]
    and ax, strict word 3
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899f]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x126]
    and ax, strict word 3
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899f]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x124]
    and ax, strict word 3
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899f]
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    mov ax, word [es:bx + 2]
    shr ax, 4
    and ax, strict word 0xf
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899f]
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    mov ax, word [es:bx]
    shr ax, 4
    and ax, strict word 0xf
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899f]
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    mov ax, word [es:bx - 2]
    shr ax, 4
    and ax, strict word 0xf
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899f]
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    mov ax, word [es:bx - 4]
    shr ax, 4
    and ax, strict word 0xf
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    push ds
    push 0x774
    call 0x0000:0x2747   ; [reloc]
    add sp, 0x18
L_1dab:
    call 0x1315:0x0075   ; [reloc]
L_1db0:
    pop di
    pop si
    leave
    retf
L_1db4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, si, dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x448], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], si
    push 0x1410   ; [reloc]
    push 0x440
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_0995
    push 0x1410   ; [reloc]
    push 0x440
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x440
    push cs
    call L_0313
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x45e
    push cs
    call L_0313
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x448], 0xa000
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    pop si
    leave
    retf
L_1e76:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 6]
    mov es, ax
    mov word [es:0x466], dx
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    nop
    push cs
    call L_1f99
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x45e
    push cs
    call L_0313
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], 0xa000
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    leave
    retf
L_1efc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, si, dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x448], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x22
    push cs
    call L_0995
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x23
    push 0x1410   ; [reloc]
    push 0x440
    push cs
    call L_0313
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x45e
    push cs
    call L_0313
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x448], 0xa000
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    pop si
    leave
    retf
L_1f99:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2a
    push si
    push di
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x74f
    mov cx, 6
    call 0x0000:0x094f   ; [reloc]
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1fc5
    call 0x130c:0x0025   ; [reloc]
    jmp near L_3067
L_1fc5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov dx, 6
    imul dx
    sar ax, 6
    mov word [bp - 4], ax
    mov ax, 0xef
    sub ax, word [bp - 4]
    add ax, strict word 0x77
    cmp ax, 0xef
    jl short L_2029
    push 0
    push 6
    push 0x1410   ; [reloc]
    push 0x45e
    push 7
    mov ax, 0xef
    sub ax, word [bp - 4]
    push ax
    mov al, byte [0x744]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dl, byte [es:0x693a]
    mov dh, 0
    TRR 0x03, ax, dx
    shl ax, 3
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x70b6]
    push word [es:bx - 0x70b8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_2029:
    mov ax, 0xef
    sub ax, word [bp - 4]
    add ax, strict word 0x78
    cmp ax, 0x134
    jg short L_207c
    push 0
    push 6
    push 0x1410   ; [reloc]
    push 0x45e
    push 7
    mov ax, 0xef
    sub ax, word [bp - 4]
    add ax, 0x140
    push ax
    mov al, byte [0x744]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dl, byte [es:0x693a]
    mov dh, 0
    TRR 0x03, ax, dx
    shl ax, 3
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x70b2]
    push word [es:bx - 0x70b4]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_207c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x466]
    push 0xf0
    push 0x24
    push 0x134
    push 0x1d
    push 0xef
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push cs
    call L_023c
    mov si, 2
    jmp near L_2c65
L_20a5:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:bx - 0x7334]
    jmp near L_25e7
L_20b6:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x72da]
    mov word [bp - 0x22], ax
    push ss
    lea ax, [bp - 0x1a]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push word [bp - 0x22]
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x12], ax
    push ss
    lea ax, [bp - 0x1c]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x22]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x14], ax
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push si
    push word [bp - 0x22]
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x16], ax
    push ss
    lea ax, [bp - 0x20]
    push ax
    push si
    mov ax, word [bp - 0x22]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x18], ax
    push si
    push word [bp - 0x22]
    push cs
    call L_0080
    add sp, 4
    mov byte [bp - 0x29], al
    mov al, byte [bp - 0x29]
    mov ah, 0
    test ax, 4
    je short L_2150
    jmp near L_239e
L_2150:
    cmp word [bp - 0x22], 0
    jl short L_2159
    jmp near L_227a
L_2159:
    push 1
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 2
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_25e6
L_227a:
    push 2
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 1
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_25e6
    db 0xe9,0x48,0x02
L_239e:
    cmp word [bp - 0x22], 0
    jl short L_23a7
    jmp near L_24c8
L_23a7:
    push 1
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 2
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_25e6
L_24c8:
    push 2
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 1
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    push cs
    call L_049f
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
L_25e6:
    inc di
L_25e7:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x733a], di
    jle short L_25fa
    jmp near L_20b6
L_25fa:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:bx - 0x7334]
    jmp near L_2c51
L_260b:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x72da]
    mov word [bp - 0x22], ax
    push si
    push word [bp - 0x22]
    push cs
    call L_0159
    add sp, 4
    mov word [bp - 0xc], ax
    cmp word [bp - 0xc], 0
    jne short L_2633
    jmp near L_2c50
L_2633:
    push ss
    lea ax, [bp - 0x1a]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push word [bp - 0x22]
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x12], ax
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push si
    push word [bp - 0x22]
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x16], ax
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 1
    ja short L_26bb
    push ss
    lea ax, [bp - 0x1c]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x22]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x14], ax
    push ss
    lea ax, [bp - 0x20]
    push ax
    push si
    mov ax, word [bp - 0x22]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x18], ax
    jmp near L_274e
L_26bb:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    ja short L_2711
    push ss
    lea ax, [bp - 0x1c]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x22]
    add ax, strict word 2
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x14], ax
    push ss
    lea ax, [bp - 0x20]
    push ax
    push si
    mov ax, word [bp - 0x22]
    add ax, strict word 2
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x18], ax
    jmp short L_274e
L_2711:
    push ss
    lea ax, [bp - 0x1c]
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    mov ax, word [bp - 0x22]
    add ax, strict word 4
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x14], ax
    push ss
    lea ax, [bp - 0x20]
    push ax
    push si
    mov ax, word [bp - 0x22]
    add ax, strict word 4
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x18], ax
L_274e:
    mov ax, word [bp - 0x16]
    add ax, word [bp - 0x12]
    add ax, word [bp - 0x14]
    add ax, word [bp - 0x18]
    sar ax, 2
    mov word [bp - 0x24], ax
    mov al, byte [si + 0x73e]
    mov ah, 0
    mov word [bp - 2], ax
    mov ax, word [bp - 0x12]
    sub ax, word [bp - 2]
    mov dx, word [bp - 0x14]
    sub dx, word [bp - 2]
    TRR 0x3b, ax, dx
    jge short L_2781
    mov ax, word [bp - 0x12]
    sub ax, word [bp - 2]
    jmp short L_2787
L_2781:
    mov ax, word [bp - 0x14]
    sub ax, word [bp - 2]
L_2787:
    cmp ax, word [bp - 0x24]
    jle short L_27ad
    mov ax, word [bp - 0x12]
    sub ax, word [bp - 2]
    mov dx, word [bp - 0x14]
    sub dx, word [bp - 2]
    TRR 0x3b, ax, dx
    jge short L_27a4
    mov ax, word [bp - 0x12]
    sub ax, word [bp - 2]
    jmp short L_27aa
L_27a4:
    mov ax, word [bp - 0x14]
    sub ax, word [bp - 2]
L_27aa:
    mov word [bp - 0x24], ax
L_27ad:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_27ca
    jmp near L_29b5
L_27ca:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_283c
    push 0
    mov al, byte [bp + si - 8]
    push ax
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [si + 0x74b]
    mov ah, 0
    sub ax, word [bp - 0x24]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x693a]
    mov ah, 0
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_2c50
L_283c:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7322]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4230]
    or ax, word [es:bx + 0x4232]
    jne short L_286f
    jmp near L_2955
L_286f:
    cmp si, 1
    jle short L_2877
    jmp near L_2955
L_2877:
    cmp word [0x8f22], 7
    jbe short L_2881
    jmp near L_2955
L_2881:
    push 0
    mov al, byte [bp + si - 8]
    push ax
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [si + 0x74b]
    mov ah, 0
    sub ax, word [bp - 0x24]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7322]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4232]
    push word [es:bx + 0x4230]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    cmp word [0x8f22], 1
    ja short L_28e5
    jmp near L_2c50
L_28e5:
    push 0
    mov ax, word [0x8f22]
    mov dx, 0xff
    imul dx
    shr ax, 3
    push ax
    push 0
    push 0
    mov al, byte [bp + si - 8]
    push ax
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [si + 0x74b]
    mov ah, 0
    sub ax, word [bp - 0x24]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7322]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x003e   ; [reloc]
    add sp, 0x16
    jmp near L_2c50
    db 0xe9,0xfb,0x02
L_2955:
    push 0
    mov al, byte [bp + si - 8]
    push ax
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [si + 0x74b]
    mov ah, 0
    sub ax, word [bp - 0x24]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7322]
    shl ax, 2
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_2c50
    db 0xe9,0x9b,0x02
L_29b5:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 0xa
    jne short L_29cf
    jmp near L_2ab1
L_29cf:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x724a]
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:bx - 0x7172]
    jne short L_2a40
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp + si - 7]
    push ax
    mov al, byte [si + 0x74c]
    mov ah, 0
    sub ax, word [bp - 0x16]
    push ax
    mov al, byte [bp + si - 8]
    push ax
    mov al, byte [si + 0x74b]
    mov ah, 0
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0043   ; [reloc]
    add sp, 0x12
    jmp short L_2ab1
L_2a40:
    push 0
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp + si - 7]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x16]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7172]
    mov al, byte [bp + si - 8]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0048   ; [reloc]
    add sp, 0x16
L_2ab1:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 8
    jne short L_2acb
    jmp near L_2bad
L_2acb:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7202]
    TRR 0x8b, bx, di
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:bx - 0x7292]
    jne short L_2b3c
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp + si - 7]
    push ax
    mov al, byte [si + 0x74c]
    mov ah, 0
    sub ax, word [bp - 0x18]
    push ax
    mov al, byte [bp + si - 8]
    push ax
    mov al, byte [si + 0x74b]
    mov ah, 0
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0043   ; [reloc]
    add sp, 0x12
    jmp short L_2bad
L_2b3c:
    push 0
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp + si - 7]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7328]
    sub ax, word [bp - 0x18]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7202]
    mov al, byte [bp + si - 8]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0048   ; [reloc]
    add sp, 0x16
L_2bad:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 4
    jne short L_2bdf
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 1
    je short L_2c50
    TRR 0x0b, si, si
    je short L_2c50
L_2bdf:
    push 0
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp + si - 8]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x14]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov al, byte [bp + si - 8]
    push ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x732e]
    sub ax, word [bp - 0x12]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd2]
    push word [es:bx + 0x4dd0]
    call 0x12d3:0x0048   ; [reloc]
    add sp, 0x16
L_2c50:
    inc di
L_2c51:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x733a], di
    jle short L_2c64
    jmp near L_260b
L_2c64:
    dec si
L_2c65:
    TRR 0x0b, si, si
    jl short L_2c6c
    jmp near L_20a5
L_2c6c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:0x8ccc]
    jmp near L_2f52
L_2c79:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x7292], 0xef
    jge short L_2c8e
    jmp near L_2f51
L_2c8e:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x724a], 0x134
    jle short L_2ca3
    jmp near L_2f51
L_2ca3:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x72da]
    mov word [bp - 0x22], ax
    push -2
    push word [bp - 0x22]
    push cs
    call L_0000
    add sp, 4
    mov word [bp - 0x1a], ax
    push -2
    mov ax, word [bp - 0x22]
    inc ax
    push ax
    push cs
    call L_0000
    add sp, 4
    mov word [bp - 0x1c], ax
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push -1
    push word [bp - 0x22]
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0xe], ax
    push ss
    lea ax, [bp - 0x20]
    push ax
    push -1
    mov ax, word [bp - 0x22]
    inc ax
    push ax
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0x10], ax
    push -1
    push word [bp - 0x22]
    push cs
    call L_0080
    add sp, 4
    mov byte [bp - 0x29], al
    test byte [bp - 0x29], 4
    jne short L_2d22
    jmp near L_2e04
L_2d22:
    push 1
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x26], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x26]
    push 0x36
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0x10]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 2
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    push 0x36
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    push 0x36
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0x10]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    jmp near L_2ee3
L_2e04:
    push 2
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x26], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x26]
    push 0x36
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0x10]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
    push 1
    mov al, byte [bp - 0x29]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push cs
    call L_04c4
    add sp, 0xa
    mov ah, 0
    mov word [bp - 0x28], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 0x28]
    push 0x36
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    push 0x36
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    call 0x12da:0x0020   ; [reloc]
    add sp, 0x12
L_2ee3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 0x22]
    mov es, ax
    add dx, word [es:0x899f]
    push dx
    nop
    push cs
    call L_306b
    add sp, 4
    TRR 0x0a, al, al
    je short L_2f51
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp - 0x26]
    add al, 0xff
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0x10]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7292]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8cd2]
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    call 0x12da:0x002a   ; [reloc]
    add sp, 0xe
L_2f51:
    inc di
L_2f52:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8cc6], di
    jle short L_2f61
    jmp near L_2c79
L_2f61:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:0x8ccc]
    jmp near L_3058
L_2f6e:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x72da]
    mov word [bp - 0x22], ax
    push 0
    push word [bp - 0x22]
    push cs
    call L_0159
    add sp, 4
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 2
    je short L_3003
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push -1
    push word [bp - 0x22]
    push cs
    call L_0101
    add sp, 8
    mov bx, 3
    cwd
    idiv bx
    mov word [bp - 0xe], ax
    push 0x1410   ; [reloc]
    push 0x45e
    push 6
    push 0x27
    push 6
    mov al, byte [0x74b]
    mov ah, 0
    sub ax, word [bp - 0xe]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dd6]
    push word [es:bx + 0x4dd4]
    call 0x12d3:0x0043   ; [reloc]
    add sp, 0x12
L_3003:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 1
    je short L_3057
    push 0
    mov al, byte [bp - 8]
    push ax
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x33
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x724a]
    mov ax, word [bp - 0xc]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4dda]
    push word [es:bx + 0x4dd8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_3057:
    inc di
L_3058:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8cc6], di
    jle short L_3067
    jmp near L_2f6e
L_3067:
    pop di
    pop si
    leave
    retf
L_306b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x0b, si, si
    jl short L_3091
    TRR 0x0b, di, di
    jl short L_3091
    TRR 0x8b, ax, si
    inc ax
    cmp ax, 0x94
    jge short L_3091
    TRR 0x8b, ax, di
    inc ax
    cmp ax, strict word 0x3c
    jl short L_309b
L_3091:
    mov byte [0x8f90], 2
    mov al, 0
    jmp near L_316e
L_309b:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 3
    jne short L_30e4
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    je short L_30ee
L_30e4:
    mov byte [0x8f90], 1
    mov al, 0
    jmp near L_316e
L_30ee:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x94]
    cbw
    mov word [bp - 0xa], ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x95]
    cbw
    mov word [bp - 8], ax
    mov ax, word [bp - 0xa]
    TRR 0x8b, cx, ax
    mov ax, word [bp - 0xa]
    mov word [bp - 2], ax
    mov ax, word [bp - 8]
    TRR 0x3b, ax, cx
    jge short L_314b
    mov ax, word [bp - 8]
    TRR 0x8b, cx, ax
L_314b:
    mov ax, word [bp - 8]
    cmp ax, word [bp - 2]
    jle short L_3159
    mov ax, word [bp - 8]
    mov word [bp - 2], ax
L_3159:
    mov ax, word [bp - 2]
    TRR 0x2b, ax, cx
    cmp ax, strict word 9
    jge short L_316c
    mov byte [0x8f90], 3
    mov al, 1
    jmp short L_316e
L_316c:
    mov al, 0
L_316e:
    pop di
    pop si
    leave
    retf
L_3172:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 8], ax
    test word [bp - 8], 3
    je short L_31ab
    mov al, 0
    jmp near L_33de
L_31ab:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x12a]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    or ax, word [es:bx - 0x128]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    or ax, word [es:bx - 0x126]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    or ax, word [es:bx - 2]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    or ax, word [es:bx + 2]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    or ax, word [es:bx + 0x126]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    or ax, word [es:bx + 0x128]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    or ax, word [es:bx + 0x12a]
    mov word [bp - 0xa], ax
    test word [bp - 0xa], 3
    je short L_32e0
    mov al, 1
    jmp near L_33de
L_32e0:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x94]
    mov byte [bp - 3], al
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x95]
    mov byte [bp - 4], al
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    mov byte [bp - 5], al
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    mov byte [bp - 6], al
    test word [bp - 8], 4
    je short L_338e
    mov al, byte [bp - 3]
    push ax
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 5]
    push ax
    call 0x12a6:0x0039   ; [reloc]
    add sp, 6
    mov byte [bp - 1], al
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 3]
    push ax
    call 0x12a6:0x0039   ; [reloc]
    add sp, 6
    mov byte [bp - 2], al
    jmp short L_33bc
L_338e:
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 5]
    push ax
    call 0x12a6:0x0039   ; [reloc]
    add sp, 6
    mov byte [bp - 1], al
    mov al, byte [bp - 5]
    push ax
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 3]
    push ax
    call 0x12a6:0x0039   ; [reloc]
    add sp, 6
    mov byte [bp - 2], al
L_33bc:
    cmp byte [bp - 1], 0xfa
    jae short L_33c8
    cmp byte [bp - 2], 0xfa
    jb short L_33cc
L_33c8:
    mov al, 4
    jmp short L_33de
L_33cc:
    cmp byte [bp - 1], 0xf5
    jae short L_33d8
    cmp byte [bp - 2], 0xf5
    jb short L_33dc
L_33d8:
    mov al, 3
    jmp short L_33de
L_33dc:
    mov al, 2
L_33de:
    pop di
    pop si
    leave
    retf
