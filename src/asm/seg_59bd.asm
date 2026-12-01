; reconstructed from STRONG.EXE flat seg 59bd (10867 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    cmp word [bp + 6], 1
    jne short L_0010
    mov dx, ds
    mov ax, 0x6e74
    jmp short L_0015
L_0010:
    mov dx, ds
    mov ax, 0x6e75
L_0015:
    pop bp
    retf
L_0017:
    push bp
    TRR 0x8b, bp, sp
    cmp word [bp + 6], 1
    jne short L_0027
    mov dx, ds
    mov ax, 0x6e74
    jmp short L_002c
L_0027:
    mov dx, ds
    mov ax, 0x6e75
L_002c:
    pop bp
    retf
L_002e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    add ax, 0x26d6
    mov word [bp - 2], 0x95d   ; [reloc]
    mov word [bp - 4], ax
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x46]
    mov byte [bp - 5], al
    cmp byte [bp - 5], 0xff
    jne short L_0061
    mov byte [bp - 5], 0
L_0061:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    db 0x26,0x0b,0x87,0x02,0x00   ; or ax, word ptr es:[bx + 2]
    jne short L_00c9
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    add dx, 1
    adc ax, strict word 0
    les bx, [bp + 6]
    mov word [es:bx + 0x12], ax
    mov word [es:bx + 0x10], dx
    jmp near L_0169
L_00c9:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    les bx, [bp + 6]
    cmp ax, word [es:bx + 0x12]
    ja short L_0169
    jne short L_0103
    cmp dx, word [es:bx + 0x10]
    ja short L_0169
L_0103:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    add dx, 1
    adc ax, strict word 0
    les bx, [bp + 6]
    mov word [es:bx + 0x12], ax
    mov word [es:bx + 0x10], dx
    les bx, [bp + 6]
    inc byte [es:bx + 0xf]
    push word [bp + 8]
    push word [bp + 6]
    call 0x1322:0x004d   ; [reloc]
    add sp, 4
    mov byte [bp - 6], al
    les bx, [bp + 6]
    mov al, byte [bp - 6]
    add byte [es:bx + 0x31], al
    les bx, [bp + 6]
    mov al, byte [bp - 6]
    add byte [es:bx + 0x32], al
L_0169:
    leave
    retf
L_016b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_01e5
    les bx, [bp + 0xc]
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    je short L_01e5
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_29ea
    add sp, 4
    mov bl, byte [bp + 0xa]
    mov bh, 0
    push ax
    push dx
    TRR 0x33, dx, dx
    TRR 0x8b, ax, bx
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x1322:0x0052   ; [reloc]
    add sp, 8
    les bx, [bp + 0xc]
    add word [es:bx + 0x10], ax
    adc word [es:bx + 0x12], dx
    push word [bp + 0xe]
    push word [bp + 0xc]
    push cs
    call L_002e
    add sp, 4
L_01e5:
    leave
    retf
L_01e7:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0203
    push ds
    push 0x6e77
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
L_0203:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xe], 0
    je short L_021c
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    dec byte [es:bx + 0xe]
L_021c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff5], 1
    pop bp
    retf
L_0229:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0xae4
    jne short L_0244
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_01e7
    add sp, 4
L_0244:
    pop bp
    retf
L_0246:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    inc byte [es:bx + 0xe]
    pop bp
    retf
L_0256:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov di, word [bp + 6]
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x19,0x00   ; mov ax, word ptr es:[bx + 0x19]
    db 0x26,0x8b,0x97,0x17,0x00   ; mov dx, word ptr es:[bx + 0x17]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    mov word [bp - 8], ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    call 0x12ff:0x00bb   ; [reloc]
    add sp, 2
    mov byte [bp - 1], 0
    TRR 0x33, si, si
    jmp near L_033c
L_02aa:
    TRR 0x3b, si, di
    je short L_02ca
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    cmp ax, word [bp - 8]
    jne short L_02ca
    mov byte [bp - 1], 1
L_02ca:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0c,0x00,0xff   ; cmp byte ptr es:[bx + 0xc], 0xff
    je short L_033b
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x3b, ax, di
    jle short L_030e
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x8f,0x0c,0x00   ; dec byte ptr es:[bx + 0xc]
    jmp short L_033b
L_030e:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x3b, ax, di
    jne short L_033b
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0c,0x00,0xff   ; mov byte ptr es:[bx + 0xc], 0xff
L_033b:
    inc si
L_033c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_034e
    jmp near L_02aa
L_034e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x8b, dx, di
    inc dx
    TRR 0x3b, ax, dx
    jle short L_0398
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x2b, ax, di
    dec ax
    mov dx, 0x34
    imul dx
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0x34
    push 0x726   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_0398:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8ffe]
    cmp word [bp + 8], 0
    je short L_041e
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_041e
    les bx, [bp - 6]
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_041e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    les bx, [bp - 6]
    cmp ax, word [es:bx]
    ja short L_041e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    les bx, [bp - 6]
    cmp ax, word [es:bx]
    ja short L_041e
    les bx, [bp - 6]
    mov ax, word [es:bx + 4]
    les bx, [bp - 6]
    mov word [es:bx + 8], ax
    les bx, [bp - 6]
    mov ax, word [es:bx + 6]
    les bx, [bp - 6]
    mov word [es:bx + 0xa], ax
    les bx, [bp - 6]
    mov al, byte [es:bx + 0xc]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x1315:0x0057   ; [reloc]
    add sp, 6
L_041e:
    pop di
    pop si
    leave
    retf
L_0422:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov cl, byte [bp + 6]
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    jne short L_0445
    mov dx, ds
    mov ax, 0x6e74
    jmp short L_04a7
L_0445:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    cmp word [bp + 8], 1
    jne short L_048e
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov dx, word [es:bx + 0x125]
    mov ax, word [es:bx + 0x123]
    jmp short L_04a7
L_048e:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov dx, word [es:bx + 0x109]
    mov ax, word [es:bx + 0x107]
L_04a7:
    leave
    retf
L_04a9:
    push bp
    TRR 0x8b, bp, sp
    cmp word [bp + 6], 1
    je short L_04b9
    mov dx, ds
    mov ax, 0x6e7f
    jmp short L_04be
L_04b9:
    mov dx, ds
    mov ax, 0x6e83
L_04be:
    pop bp
    retf
L_04c0:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x7c
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    jne short L_04df
    jmp near L_05a9
L_04df:
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_0513
L_04e5:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    pop ax
    cmp al, byte [es:bx + 0x1a]
    jne short L_0512
    inc di
L_0512:
    inc si
L_0513:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    ja short L_04e5
    push ss
    lea ax, [bp - 3]
    push ax
    push ss
    lea ax, [bp - 2]
    push ax
    push ss
    lea ax, [bp - 1]
    push ax
    mov al, byte [bp + 6]
    push ax
    call 0x1315:0x004d   ; [reloc]
    add sp, 0xe
    push 0xa000
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    mov al, byte [bp - 2]
    mov ah, 0
    push ax
    mov al, byte [bp - 3]
    mov ah, 0
    push ax
    push di
    push cs
    call L_04a9
    add sp, 2
    push dx
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push di
    push cs
    call L_0000
    add sp, 2
    push dx
    push ax
    push di
    push ds
    push 0x6e86
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x1c
    push dx
    push ax
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
L_05a9:
    pop di
    pop si
    leave
    retf
L_05ad:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x438]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_063b
    TRR 0x33, di, di
    jmp short L_05f8
L_05c5:
    TRR 0x33, si, si
    jmp short L_05f2
L_05c9:
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    mov dx, 0xa000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x69
    push dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    add al, 0x40
    pop es
    pop bx
    mov byte [es:bx + si - 0x1280], al
    inc si
L_05f2:
    cmp si, 0x69
    jl short L_05c9
    inc di
L_05f8:
    cmp di, 0xa
    jl short L_05c5
    TRR 0x33, di, di
    jmp short L_0636
L_0601:
    TRR 0x33, si, si
    jmp short L_0630
L_0605:
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    add ax, 0xed80
    mov dx, 0xa000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x69
    push dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    add al, 0x40
    pop es
    pop bx
    mov byte [es:bx + si + 0x73], al
    inc si
L_0630:
    cmp si, 0x69
    jl short L_0605
    inc di
L_0636:
    cmp di, 0xa
    jl short L_0601
L_063b:
    pop di
    pop si
    pop bp
    retf
L_063f:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 0xa]
    cmp byte [es:bx + 0x24], 2
    jne short L_0651
    mov al, 0
    jmp near L_076d
L_0651:
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_068b
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx]
    les bx, [bp + 6]
    cmp al, byte [es:bx + 0x2f]
    jne short L_068b
    les bx, [bp + 6]
    push word [es:bx + 0x19]
    push word [es:bx + 0x17]
    push 1
    les bx, [bp + 0xa]
    push word [es:bx + 0x19]
    push word [es:bx + 0x17]
    push cs
    call L_016b
    add sp, 0xa
L_068b:
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_06ce
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    mov bx, 0x10
    cwd
    idiv bx
    cmp dx, 1
    je short L_06ce
    les bx, [bp + 0xa]
    test word [es:bx + 0x2b], 0xae4
    jne short L_06ce
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 4
    je short L_06f1
L_06ce:
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x21], 0
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x23], 0xa
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x24], 2
    les bx, [bp + 0xa]
    mov word [es:bx + 6], 0
    jmp short L_071c
L_06f1:
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x3b]
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x21], al
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x23], 6
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x24], 1
    les bx, [bp + 0xa]
    mov word [es:bx + 6], 0
L_071c:
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0x1b]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x137f:0x002a   ; [reloc]
    add sp, 2
    les bx, [bp + 0xa]
    test word [es:bx + 0x2b], 0xae4
    jne short L_076b
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_01e7
    add sp, 4
    mov al, 1
    jmp short L_076d
L_076b:
    mov al, 0
L_076d:
    pop bp
    retf
L_076f:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x9096]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0785
    jmp near L_0804
L_0785:
    TRR 0x33, si, si
    jmp short L_07f5
L_0789:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x00,0x08   ; test word ptr es:[bx + 0x2b], 0x800
    jne short L_07f4
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_0229
    add sp, 4
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0x8f,0x2b,0x00,0x00,0x08   ; or word ptr es:[bx + 0x2b], 0x800
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    call 0x1315:0x0070   ; [reloc]
    jmp short L_0804
L_07f4:
    inc si
L_07f5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_0789
L_0804:
    pop si
    pop bp
    retf
L_0807:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov ax, word [bp + 6]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 2], 0x726   ; [reloc]
    mov word [bp - 4], ax
    les bx, [bp - 4]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 4
    jne short L_0834
    jmp near L_08be
L_0834:
    TRR 0x33, si, si
    jmp short L_08ac
L_0838:
    cmp si, word [bp + 6]
    je short L_08ab
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 4]
    push ax
    mov ax, word [es:bx]
    mov es, dx
    pop bx
    db 0x26,0x2b,0x87,0x00,0x00   ; sub ax, word ptr es:[bx]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    cmp ax, strict word 0x32
    jge short L_08ab
    push 6
    push 6
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x8b, di, ax
    push 1
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x1389:0x003e   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_088e
    sar di, 1
L_088e:
    push di
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push word [bp - 2]
    push word [bp - 4]
    nop
    push cs
    call L_1c74
    add sp, 0xa
L_08ab:
    inc si
L_08ac:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_08be
    jmp near L_0838
L_08be:
    pop di
    pop si
    leave
    retf
L_08c2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov di, word [bp + 6]
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x6e00
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x8b, si, ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x06,0x00   ; mov ax, word ptr es:[bx + 6]
    mov word [bp - 0xa], ax
    cmp word [bp - 0xa], 3
    jl short L_0916
    mov word [bp - 0xa], 3
L_0916:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0965
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    mov bx, word [bp - 0xa]
    shl bx, 1
    lea dx, [bp - 8]
    TRR 0x03, bx, dx
    add ax, word [ss:bx]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    jmp short L_099a
L_0965:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    mov bx, word [bp - 0xa]
    shl bx, 1
    lea dx, [bp - 8]
    TRR 0x03, bx, dx
    sub ax, word [ss:bx]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
L_099a:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xbf,0x00,0x00,0xd2,0x00   ; cmp word ptr es:[bx], 0xd2
    jle short L_09c6
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0xd2,0x00   ; mov word ptr es:[bx], 0xd2
L_09c6:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x00,0x00,0x00   ; cmp word ptr es:[bx], 0
    jge short L_09f1
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
L_09f1:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x89,0x87,0x02,0x00   ; mov word ptr es:[bx + 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x05,0x00,0x00   ; mov byte ptr es:[bx + 5], 0
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x04,0x00,0x00   ; mov byte ptr es:[bx + 4], 0
    pop di
    pop si
    leave
    retf
L_0a45:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 8]
    push ax
    call 0x12ff:0x004d   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    add ax, strict word 2
    mov dl, byte [bp + 6]
    mov dh, 0
    TRR 0x3b, ax, dx
    jge short L_0a6f
    mov al, 0xd
    jmp short L_0aa5
L_0a6f:
    mov al, byte [bp - 1]
    mov ah, 0
    add ax, strict word 2
    mov dl, byte [bp + 6]
    mov dh, 0
    TRR 0x3b, ax, dx
    jne short L_0a84
    mov al, 0xb
    jmp short L_0aa5
L_0a84:
    mov al, byte [bp - 1]
    mov ah, 0
    inc ax
    mov dl, byte [bp + 6]
    mov dh, 0
    TRR 0x3b, ax, dx
    jne short L_0a97
    mov al, 9
    jmp short L_0aa5
L_0a97:
    mov al, byte [bp - 1]
    cmp al, byte [bp + 6]
    jne short L_0aa3
    mov al, 7
    jmp short L_0aa5
L_0aa3:
    mov al, 2
L_0aa5:
    leave
    retf
L_0aa7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 8]
    push ax
    call 0x12ff:0x004d   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp + 6]
    mov ah, 0
    add ax, strict word 0xf
    mov dl, byte [bp - 1]
    mov dh, 0
    inc dx
    TRR 0x3b, ax, dx
    jg short L_0adc
    push 6
    push 4
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    jmp short L_0b08
L_0adc:
    mov al, byte [bp + 6]
    mov ah, 0
    add ax, strict word 0xa
    mov dl, byte [bp - 1]
    mov dh, 0
    inc dx
    TRR 0x3b, ax, dx
    jg short L_0afc
    push 6
    push 3
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    jmp short L_0b08
L_0afc:
    push 6
    push 2
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
L_0b08:
    leave
    retf
L_0b0a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 8]
    push ax
    call 0x12ff:0x004d   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp + 6]
    mov ah, 0
    add ax, strict word 4
    mov dl, byte [bp - 1]
    mov dh, 0
    inc dx
    TRR 0x3b, ax, dx
    jg short L_0b35
    mov al, 1
    jmp short L_0b37
L_0b35:
    mov al, 0
L_0b37:
    leave
    retf
L_0b39:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa8
    push si
    push di
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 2
    jne short L_0b52
    mov al, 0
    jmp near L_0fbd
L_0b52:
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
    les bx, [bp + 6]
    and word [es:bx + 0x2b], 0xfffd
    les bx, [bp + 6]
    cmp byte [es:bx + 0xc], 0xff
    jne short L_0b71
    mov al, 0
    jmp near L_0fbd
L_0b71:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 6], 0x726   ; [reloc]
    mov word [bp - 8], ax
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x42]
    mov byte [bp - 4], al
    mov al, byte [bp - 4]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ba6
    mov al, 0
    jmp near L_0fbd
L_0ba6:
    push 6
    push 2
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x42]
    push ax
    push cs
    call L_0a45
    add sp, 4
    pop dx
    TRR 0x3a, dl, al
    jae short L_0c2f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6ed6
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    mov al, 1
    jmp near L_0fbd
L_0c2f:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x42]
    push ax
    push cs
    call L_0aa7
    add sp, 4
    mov ah, 0
    TRR 0x8b, di, ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x42]
    push ax
    push cs
    call L_0b0a
    add sp, 4
    mov byte [bp - 2], al
    mov byte [bp - 3], 0
    TRR 0x33, si, si
    jmp near L_0e8d
L_0c7d:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    cmp byte [es:bx + 0x42], 0
    jne short L_0c9a
    jmp near L_0e8c
L_0c9a:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2f,0x00   ; mov al, byte ptr es:[bx + 0x2f]
    les bx, [bp + 6]
    cmp al, byte [es:bx + 0x2f]
    jne short L_0cb9
    jmp near L_0e8c
L_0cb9:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x04,0x00   ; test word ptr es:[bx + 0x2b], 4
    je short L_0cd3
    jmp near L_0e8c
L_0cd3:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x24,0x00   ; mov al, byte ptr es:[bx + 0x24]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0cef
    jmp near L_0e8c
L_0cef:
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0d18
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x3b, ax, di
    jle short L_0d18
    jmp near L_0e8c
L_0d18:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx + 0x42]
    cmp al, byte [bp - 4]
    jbe short L_0d37
    jmp near L_0e8c
L_0d37:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    je short L_0d55
    mov byte [bp - 1], 1
    jmp near L_0e7f
L_0d55:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xe]
    mov byte [bp - 1], al
    jmp near L_0e7f
    db 0xe9,0x0a,0x01
L_0d75:
    cmp byte [bp - 2], 0
    je short L_0d99
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_063f
    add sp, 8
    jmp near L_0e3d
L_0d99:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_0229
    add sp, 4
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x04,0x00,0x00   ; mov byte ptr es:[bx + 4], 0
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x05,0x00,0x00   ; mov byte ptr es:[bx + 5], 0
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0x8f,0x2b,0x00,0x04   ; or word ptr es:[bx + 0x2b], 4
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x24,0x00,0x01   ; mov byte ptr es:[bx + 0x24], 1
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x06,0x00,0x00,0x00   ; mov word ptr es:[bx + 6], 0
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x23,0x00,0x05   ; mov byte ptr es:[bx + 0x23], 5
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
L_0e3d:
    inc byte [bp - 3]
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x3b, ax, di
    jg short L_0e7a
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x2b, di, ax
    jmp short L_0e7c
L_0e7a:
    TRR 0x33, di, di
L_0e7c:
    dec byte [bp - 1]
L_0e7f:
    cmp byte [bp - 1], 0
    je short L_0e8c
    TRR 0x0b, di, di
    je short L_0e8c
    jmp near L_0d75
L_0e8c:
    inc si
L_0e8d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_0ea3
    TRR 0x0b, di, di
    je short L_0ea3
    jmp near L_0c7d
L_0ea3:
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ef4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6ee8
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp near L_0fad
L_0ef4:
    cmp byte [bp - 2], 0
    je short L_0f47
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    mov al, byte [bp - 3]
    mov ah, 0
    push ax
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6ef8
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp short L_0f92
L_0f47:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    mov al, byte [bp - 3]
    mov ah, 0
    push ax
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6f0f
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0f92:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x3b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_0fad:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    mov al, 1
L_0fbd:
    pop di
    pop si
    leave
    retf
L_0fc1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x52
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899d]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov si, word [es:bx - 0x78]
    cmp si, 0xf8
    jge short L_1004
    jmp near L_1087
L_1004:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp + 6]
    add byte [bp - 1], al
    cmp byte [bp - 1], 0xf8
    jb short L_102d
    mov byte [bp - 1], 0
L_102d:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [bp - 1]
    mov byte [es:bx], al
    call 0x12ef:0x0039   ; [reloc]
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    push ds
    push 0x6f23
    push ss
    lea ax, [bp - 0x52]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_1087:
    pop si
    leave
    retf
L_108a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    push si
    TRR 0x33, si, si
    jmp near L_11a0
L_1096:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    jbe short L_10bf
    jmp near L_119f
L_10bf:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    jae short L_10e6
    jmp near L_119f
L_10e6:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    je short L_110c
    jmp near L_119f
L_110c:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    inc byte [es:bx + 0xd]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xd], 0x2a
    jb short L_1155
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0xd], 0
L_1155:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ds
    push 0x6f33
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_119f:
    inc si
L_11a0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_11af
    jmp near L_1096
L_11af:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0xd9], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 1
    nop
    push cs
    call L_11d2
    add sp, 2
    pop si
    leave
    retf
L_11d2:
    push bp
    TRR 0x8b, bp, sp
    push si
    call 0x12bb:0x0039   ; [reloc]
    call 0x12f8:0x002a   ; [reloc]
    cmp byte [bp + 6], 0
    je short L_120c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x31
    je short L_120c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x34
    je short L_120c
    push 0
    push 6
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_120c:
    call 0x13b6:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x899c], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1248
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1248
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x899c], 1
L_1248:
    call 0x1391:0x0034   ; [reloc]
    call 0x12d3:0x004d   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1281
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1281:
    call 0x12c4:0x0048   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_12b5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_12b5:
    call 0x1322:0x0093   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_12e9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_12e9:
    call 0x12ef:0x0048   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_131d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_131d:
    call 0x1315:0x0025   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1351
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1351:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_13ba
    TRR 0x33, si, si
    jmp short L_1386
L_1370:
    push si
    call 0x12bb:0x007f   ; [reloc]
    add sp, 2
    push 0xa000
    push si
    call 0x12bb:0x0048   ; [reloc]
    add sp, 4
    inc si
L_1386:
    cmp si, 4
    jle short L_1370
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_13ba
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_13ba:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_13e9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_13e9:
    call 0x1342:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_141d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_141d:
    nop
    push cs
    call L_1a4c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x11
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1451
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1451:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90ae]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_146a
    push 8
    nop
    push cs
    call L_1aa1
    add sp, 2
L_146a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x12
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1499
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1499:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x13
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_14c8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_14c8:
    call 0x12bb:0x005c   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x14
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_14fc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_14fc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x439], 0
    je short L_151d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_151d
    call 0x1391:0x0052   ; [reloc]
L_151d:
    pop si
    pop bp
    retf
L_1520:
    push bp
    TRR 0x8b, bp, sp
    push si
    call 0x12d3:0x004d   ; [reloc]
    call 0x12c4:0x0048   ; [reloc]
    call 0x1322:0x0093   ; [reloc]
    call 0x1315:0x0025   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    TRR 0x33, si, si
    jmp short L_155e
L_1548:
    push si
    call 0x12bb:0x007f   ; [reloc]
    add sp, 2
    push 0xa000
    push si
    call 0x12bb:0x0048   ; [reloc]
    add sp, 4
    inc si
L_155e:
    cmp si, 4
    jle short L_1548
    call 0x1342:0x0020   ; [reloc]
    nop
    push cs
    call L_1a4c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90ae]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1586
    push 8
    nop
    push cs
    call L_1aa1
    add sp, 2
L_1586:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8971]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8980], al
    call 0x12bb:0x005c   ; [reloc]
    pop si
    pop bp
    retf
L_15a0:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    cmp byte [bp + 8], 0
    jne short L_15c9
    jmp near L_16bb
L_15c9:
    mov al, byte [bp + 6]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_15d8
    jmp near L_16bb
L_15d8:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x3f,0x18   ; jmp word ptr cs:[bx + 0x183f]
    db 0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x3e,0x9d,0x89,0x08,0x7f,0x03,0xe9,0xcc,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x00,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x2e,0x9d,0x89,0x08,0xc6,0x46,0x06,0xff,0xe9,0xa5,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa1,0x9f,0x89,0x05,0x11,0x00,0x3d,0x94,0x00,0x7c,0x03,0xe9,0x91,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x02,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x06,0x9f,0x89,0x10,0xc6,0x46,0x06,0xff,0xeb,0x6b,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa1,0x9d,0x89,0x05,0x08,0x00,0x3d,0x39,0x00,0x7f,0x5a,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x04,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x06,0x9d,0x89,0x08,0xc6,0x46,0x06,0xff,0xeb,0x34,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa1,0x9f,0x89,0x05,0xef,0xff,0x7c,0x26,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x06,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x2e,0x9f,0x89,0x10,0xc6,0x46,0x06,0xff,0xeb,0x00
L_16bb:
    mov al, byte [bp + 6]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_16ca
    jmp near L_179f
L_16ca:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x37,0x18   ; jmp word ptr cs:[bx + 0x1837]
    db 0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x3e,0x9d,0x89,0x00,0x7f,0x03,0xe9,0x54,0x01,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x00,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x0e,0x9d,0x89,0xe9,0x9c,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa1,0x9f,0x89,0x05,0x05,0x00,0x3d,0x94,0x00,0x7c,0x03,0xe9,0x1e,0x01,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x02,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x06,0x9f,0x89,0x04,0xeb,0x66,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa1,0x9d,0x89,0x40,0x3d,0x39,0x00,0x7e,0x03,0xe9,0xea,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x04,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x06,0x9d,0x89,0xeb,0x33,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa1,0x9f,0x89,0x05,0xfa,0xff,0x7d,0x03,0xe9,0xb8,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xd8,0x00,0x06,0x9a,0x5c,0x00,0xbb,0x12,0x9a,0x20,0x00,0x15,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x2e,0x9f,0x89,0x04,0xeb,0x00
L_179f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0xd9], 0
    je short L_17b8
    push ds
    push 0x6e74
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_17b8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0xd9], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x33
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_17fd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_17fd:
    push 1
    push cs
    call L_11d2
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x35
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1835
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x6f3d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1835:
    pop bp
    retf
    db 0xd1,0x16,0x03,0x17,0x39,0x17,0x6c,0x17,0xdf,0x15,0x16,0x16,0x50,0x16,0x87,0x16
L_1847:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899b]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x899b], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x899c], al
    call 0x1391:0x0039   ; [reloc]
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_18a3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x899c], 1
    push ds
    push 0x6f42
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    call 0x12f8:0x002a   ; [reloc]
    jmp short L_18c4
L_18a3:
    call 0x1322:0x0093   ; [reloc]
    call 0x12ef:0x0048   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_18bf
    call 0x12f8:0x002a   ; [reloc]
L_18bf:
    call 0x1391:0x0052   ; [reloc]
L_18c4:
    pop bp
    retf
L_18c6:
    push bp
    TRR 0x8b, bp, sp
    call 0x12bb:0x0025   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8971]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8980], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8970]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x896f], al
    push 0
    push cs
    call L_11d2
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 5
    jbe short L_193b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 5
    jmp short L_193b
    db 0xeb,0x24
L_1917:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_1930
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8980]
    jmp short L_193b
L_1930:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 5
L_193b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 5
    je short L_1962
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    je short L_1917
L_1962:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1976
    call 0x12bb:0x005c   ; [reloc]
L_1976:
    call 0x12bb:0x0061   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9072], ax
    mov word [es:0x9070], dx
    pop bp
    retf
L_199c:
    push bp
    TRR 0x8b, bp, sp
    call 0x12bb:0x0039   ; [reloc]
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8971], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896f]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8970], al
    push 0xa000
    push 0xe249
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89bb]
    push word [es:0x89b9]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0xa000
    push 0xe249
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89bf]
    push word [es:0x89bd]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x132e:0x0020   ; [reloc]
    push 0xa000
    push 0xe249
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89bb]
    push word [es:0x89b9]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0xa000
    push 0xe249
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89c3]
    push word [es:0x89c1]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push cs
    call L_18c6
    pop bp
    retf
L_1a4c:
    push bp
    TRR 0x8b, bp, sp
    push 0xc
    push ds
    push 0x6e08
    push 0x1410   ; [reloc]
    push 0x8960
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xc
    push ds
    push 0x6e14
    push 0x1410   ; [reloc]
    push 0x8954
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xc
    push ds
    push 0x6e20
    push 0x1410   ; [reloc]
    push 0x8948
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xc
    push ds
    push 0x6e2c
    push 0x1410   ; [reloc]
    push 0x893c
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    pop bp
    retf
L_1aa1:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x33, cx, cx
    jmp near L_1bd5
L_1aad:
    TRR 0x3b, cx, si
    jne short L_1ab4
    jmp near L_1bd4
L_1ab4:
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, ax
    mov al, byte [es:bx - 0x76a0]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1afc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76a0]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1ae6
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    TRR 0x8a, dl, cl
    mov es, ax
    mov byte [es:bx - 0x76a0], dl
    jmp short L_1afc
L_1ae6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76a0]
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, dx
    mov byte [es:bx - 0x76a0], al
L_1afc:
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, ax
    mov al, byte [es:bx - 0x76ac]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1b44
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76ac]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1b2e
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    TRR 0x8a, dl, cl
    mov es, ax
    mov byte [es:bx - 0x76ac], dl
    jmp short L_1b44
L_1b2e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76ac]
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, dx
    mov byte [es:bx - 0x76ac], al
L_1b44:
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, ax
    mov al, byte [es:bx - 0x76b8]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1b8c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76b8]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1b76
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    TRR 0x8a, dl, cl
    mov es, ax
    mov byte [es:bx - 0x76b8], dl
    jmp short L_1b8c
L_1b76:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76b8]
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, dx
    mov byte [es:bx - 0x76b8], al
L_1b8c:
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, ax
    mov al, byte [es:bx - 0x76c4]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1bd4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76c4]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1bbe
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    TRR 0x8a, dl, cl
    mov es, ax
    mov byte [es:bx - 0x76c4], dl
    jmp short L_1bd4
L_1bbe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x76c4]
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, cx
    mov es, dx
    mov byte [es:bx - 0x76c4], al
L_1bd4:
    inc cx
L_1bd5:
    cmp cx, 0xc
    jge short L_1bdd
    jmp near L_1aad
L_1bdd:
    pop si
    pop bp
    retf
L_1be0:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x78e1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1c0d
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov byte [bp - 1], 1
    jmp short L_1c11
L_1c0d:
    mov byte [bp - 1], 0
L_1c11:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1c51
    push 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f7e]
    mov ah, 0
    push ax
    call 0x12bb:0x0043   ; [reloc]
    add sp, 4
L_1c51:
    push 0xa000
    push si
    call 0x12bb:0x0048   ; [reloc]
    add sp, 4
    cmp byte [bp - 1], 0
    je short L_1c71
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_1c71:
    pop si
    leave
    retf
L_1c74:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x11a
    mov byte [bp - 1], 0
    les bx, [bp + 0xa]
    test word [es:bx + 0x2b], 0x80
    je short L_1c96
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    mov word [bp + 0xe], ax
L_1c96:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    cmp ax, word [bp + 0xe]
    jg short L_1ca7
    jmp near L_2013
L_1ca7:
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x23], 6
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x24], 1
    les bx, [bp + 0xa]
    mov word [es:bx + 6], 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1cde
    jmp near L_1d95
L_1cde:
    les bx, [bp + 0xa]
    test word [es:bx + 0x2b], 0x200
    je short L_1cec
    jmp near L_1d95
L_1cec:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x40
    jne short L_1cfe
    jmp near L_1d95
L_1cfe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11a]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xca]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6f63
    push ss
    lea ax, [bp - 0x7a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 3
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_0229
    add sp, 4
    les bx, [bp + 0xa]
    or word [es:bx + 0x2b], 0x200
    call 0x1315:0x0075   ; [reloc]
    mov al, byte [bp - 1]
    jmp near L_2082
L_1d95:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1da5
    jmp near L_1e75
L_1da5:
    les bx, [bp + 0xa]
    test word [es:bx + 0x2b], 0x800
    je short L_1db3
    jmp near L_1e75
L_1db3:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x100
    jne short L_1dc5
    jmp near L_1e75
L_1dc5:
    push 2
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1389:0x003e   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1dde
    jmp near L_1e75
L_1dde:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11a]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xca]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6f7a
    push ss
    lea ax, [bp - 0x7a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp + 0xa]
    or word [es:bx + 0x2b], 0x800
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_0229
    add sp, 4
    call 0x1315:0x0075   ; [reloc]
    mov al, byte [bp - 1]
    jmp near L_2082
L_1e75:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x21]
    sub al, byte [bp + 0xe]
    les bx, [bp + 0xa]
    mov byte [es:bx + 0x21], al
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x8000
    je short L_1ecd
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x8000
    je short L_1ecd
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x14
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1f91
L_1ecd:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x50], 0
    jne short L_1ede
    jmp near L_1f6b
L_1ede:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x50], 0x15
    jne short L_1f1b
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1f0b
    push 0
    push 0x15
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp near L_1f91
L_1f0b:
    push 0
    push 0x47
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp short L_1f91
    db 0xeb,0x76
L_1f1b:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x50], 3
    je short L_1f41
    push 0
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x50]
    push ax
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp short L_1f91
L_1f41:
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x14
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp short L_1f91
    db 0xeb,0x26
L_1f6b:
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x3d
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_1f91:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x20
    jne short L_1f9f
    jmp near L_207a
L_1f9f:
    les bx, [bp + 6]
    and word [es:bx + 0x2b], 0xffdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xca]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6f8e
    push ss
    lea ax, [bp - 0x7a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx]
    les bx, [bp + 6]
    mov byte [es:bx + 0x2f], al
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0246
    add sp, 4
    call 0x1315:0x0075   ; [reloc]
    jmp short L_207a
    db 0xeb,0x67
L_2013:
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x51], 0xff
    je short L_2048
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x51]
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp short L_2063
L_2048:
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 4
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_2063:
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_063f
    add sp, 8
    mov byte [bp - 1], 1
L_207a:
    call 0x1315:0x0075   ; [reloc]
    mov al, byte [bp - 1]
L_2082:
    leave
    retf
L_2084:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x132
    lea ax, [bp - 0x1a]
    push ss
    push ax
    push ds
    push 0x6e38
    mov cx, 0x10
    call 0x0000:0x094f   ; [reloc]
    mov ax, word [bp + 0xa]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 8], 0x726   ; [reloc]
    mov word [bp - 0xa], ax
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x820
    je short L_20bd
    jmp near L_22c1
L_20bd:
    les bx, [bp + 6]
    and word [es:bx + 0x2b], 0xfff7
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 8
    jae short L_20d9
    mov byte [bp - 1], 0
    jmp short L_2105
L_20d9:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xa
    jae short L_20ed
    mov byte [bp - 1], 1
    jmp short L_2105
L_20ed:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xc
    jae short L_2101
    mov byte [bp - 1], 2
    jmp short L_2105
L_2101:
    mov byte [bp - 1], 3
L_2105:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_2114
    jmp near L_21a4
L_2114:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xc3,0x22   ; jmp word ptr cs:[bx + 0x22c3]
    db 0x6a,0x06,0x6a,0x01,0x9a,0x57,0x00,0x56,0x13,0x83,0xc4,0x04,0xb4,0x00,0x40,0x89,0x46,0xfc,0xeb,0x75,0x6a,0x06,0x6a,0x02,0x9a,0x57,0x00,0x56,0x13,0x83,0xc4,0x04,0xb4,0x00,0x05,0x02,0x00,0x89,0x46,0xfc,0xeb,0x5f,0x6a,0x06,0x6a,0x03,0x9a,0x57,0x00,0x56,0x13,0x83,0xc4,0x04,0xb4,0x00,0x05,0x03,0x00,0x89,0x46,0xfc,0xeb,0x49,0xc4,0x5e,0xf6,0x26,0x8a,0x47,0x22,0xb4,0x00,0xc4,0x5e,0xf6,0x26,0x8a,0x57,0x21,0xb6,0x00,0x2b,0xc2,0x50,0x6a,0x06,0x6a,0x01,0x9a,0x57,0x00,0x56,0x13,0x83,0xc4,0x04,0xb4,0x00,0x5a,0x2b,0xd0,0x89,0x56,0xfc,0x83,0x7e,0xfc,0x06,0x7d,0x1a,0x6a,0x06,0x6a,0x03,0x9a,0x57,0x00,0x56,0x13,0x83,0xc4,0x04,0xb4,0x00,0x05,0x03,0x00,0x89,0x46,0xfc,0xc6,0x46,0xff,0x02,0xeb,0x00
L_21a4:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov byte [bp - 5], al
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    add al, byte [bp - 4]
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x21], al
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    les bx, [bp - 0xa]
    cmp al, byte [es:bx + 0x22]
    jbe short L_21dd
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x22]
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x21], al
L_21dd:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    cmp al, byte [bp - 5]
    jne short L_21ec
    jmp near L_22c1
L_21ec:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x3b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    push ax
    push cs
    call L_0000
    add sp, 2
    push dx
    push ax
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    push ax
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    mov dl, byte [bp - 5]
    mov dh, 0
    TRR 0x2b, ax, dx
    push ax
    push cs
    call L_0000
    add sp, 2
    push dx
    push ax
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    mov dl, byte [bp - 5]
    mov dh, 0
    TRR 0x2b, ax, dx
    push ax
    push ss
    lea ax, [bp - 0x132]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x1a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push ss
    lea ax, [bp - 0xe2]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6feb
    push ss
    lea ax, [bp - 0x92]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x20
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_22c1:
    leave
    retf
    db 0x1b,0x21,0x2f,0x21,0x45,0x21,0x5b,0x21
L_22cb:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x11e
    push si
    push di
    mov di, word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0b39
    add sp, 4
    TRR 0x0a, al, al
    je short L_22eb
    jmp near L_2979
L_22eb:
    TRR 0x0b, di, di
    jge short L_22f2
    jmp near L_2979
L_22f2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, di
    jg short L_2304
    jmp near L_2979
L_2304:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 4], 0x726   ; [reloc]
    mov word [bp - 6], ax
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2333
    les bx, [bp - 6]
    mov byte [es:bx + 4], 0
    les bx, [bp - 6]
    mov byte [es:bx + 5], 0
L_2333:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 8
    je short L_234f
    push di
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_2084
    add sp, 6
    jmp near L_2979
L_234f:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0
    je short L_236b
    push di
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x002a   ; [reloc]
    add sp, 6
    jmp near L_2979
L_236b:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xd], 4
    jne short L_23a7
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x200
    je short L_23a7
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    TRR 0x8b, si, ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x1389:0x004d   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_23ed
    sar si, 1
    jmp short L_23ed
    db 0xeb,0x46
L_23a7:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x39]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x38]
    push ax
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    mov ah, 0
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov dl, byte [es:bx + 0x3a]
    mov dh, 0
    TRR 0x03, ax, dx
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0043   ; [reloc]
    add sp, 4
    cbw
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
L_23ed:
    TRR 0x0b, si, si
    je short L_2421
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 8
    je short L_2421
    push 0
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x12ff:0x003e   ; [reloc]
    add sp, 4
    cbw
    TRR 0x03, si, ax
    cmp si, 1
    jge short L_2421
    mov si, 1
L_2421:
    les bx, [bp - 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 8
    je short L_24a5
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0043   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jg short L_24a5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x7031
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 4]
    push word [bp - 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x16
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_2979
L_24a5:
    les bx, [bp - 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x40
    je short L_2529
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0043   ; [reloc]
    add sp, 4
    cmp al, 1
    jg short L_2529
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x705e
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 4]
    push word [bp - 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x16
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_2979
L_2529:
    les bx, [bp - 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x10
    je short L_25a5
    les bx, [bp + 6]
    cmp byte [es:bx + 0xd], 2
    jne short L_25a5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x708c
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 4]
    push word [bp - 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x16
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_2979
L_25a5:
    push si
    push word [bp - 4]
    push word [bp - 6]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_1c74
    add sp, 0xa
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_25c8
    jmp near L_2690
L_25c8:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_25d8
    jmp near L_2690
L_25d8:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 2
    jne short L_25ea
    jmp near L_2690
L_25ea:
    push 0
    push word [bp - 4]
    push word [bp - 6]
    call 0x1389:0x003e   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2603
    jmp near L_2690
L_2603:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11e]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x70b5
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp + 8]
    push word [bp + 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x55
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    push word [bp - 4]
    push word [bp - 6]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_063f
    add sp, 8
    mov byte [bp - 1], 1
L_2690:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_269c
    jmp near L_275b
L_269c:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 4
    jne short L_26ae
    jmp near L_275b
L_26ae:
    push 0
    push word [bp - 4]
    push word [bp - 6]
    call 0x1389:0x003e   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_26c7
    jmp near L_275b
L_26c7:
    les bx, [bp - 6]
    les bx, [es:bx + 0x17]
    test word [es:bx + 0x14], 1
    je short L_26d9
    jmp near L_275b
L_26d9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11e]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x70c4
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 4]
    push word [bp - 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 5
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    les bx, [bp - 6]
    les bx, [es:bx + 0x17]
    or word [es:bx + 0x14], 1
L_275b:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2767
    jmp near L_286a
L_2767:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x400
    jne short L_2779
    jmp near L_286a
L_2779:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2798
    jmp near L_286a
L_2798:
    push 1
    push word [bp - 4]
    push word [bp - 6]
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0048   ; [reloc]
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_280f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11e]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x70ec
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp short L_286a
L_280f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11e]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x7107
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_286a:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2876
    jmp near L_2979
L_2876:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x800
    jne short L_2888
    jmp near L_2979
L_2888:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_28a7
    jmp near L_2979
L_28a7:
    push 2
    push word [bp - 4]
    push word [bp - 6]
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0048   ; [reloc]
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_291e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11e]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x7125
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp short L_2979
L_291e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x11e]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x7107
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_2979:
    pop di
    pop si
    leave
    retf
L_297d:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_22cb
    add sp, 6
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
    pop bp
    retf
L_29a0:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_29d8
L_29a8:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x2f,0x00,0x00   ; cmp byte ptr es:[bx + 0x2f], 0
    je short L_29d7
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push 0
    push 0
    push cs
    call L_063f
    add sp, 8
L_29d7:
    inc si
L_29d8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_29a8
    pop si
    pop bp
    retf
L_29ea:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2e
    lea ax, [bp - 0x2e]
    push ss
    push ax
    push ds
    push 0x6e48
    mov cx, 0x2c
    call 0x0000:0x094f   ; [reloc]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_2a3e
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x271e]
    TRR 0x33, dx, dx
    jmp short L_2a71
L_2a3e:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0x15
    ja short L_2a63
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x2e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx]
    TRR 0x33, dx, dx
    jmp short L_2a71
L_2a63:
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0xfa
    imul dx
    add ax, 0xf542
    cwd
L_2a71:
    leave
    retf
