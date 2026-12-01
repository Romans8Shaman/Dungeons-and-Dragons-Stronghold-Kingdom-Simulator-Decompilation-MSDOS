; reconstructed from STRONG.EXE flat seg 2f6d (11419 bytes)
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
    TRR 0x0b, si, si
    jl short L_0023
    TRR 0x0b, di, di
    jl short L_0023
    TRR 0x8b, ax, si
    inc ax
    cmp ax, 0x94
    jge short L_0023
    TRR 0x8b, ax, di
    inc ax
    cmp ax, strict word 0x3c
    jl short L_0027
L_0023:
    mov al, 0
    jmp short L_007a
L_0027:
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
    je short L_004b
    mov al, 0
    jmp short L_007a
L_004b:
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
    je short L_0078
    mov al, 0
    jmp short L_007a
L_0078:
    mov al, 1
L_007a:
    pop di
    pop si
    pop bp
    retf
L_007e:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x0b, si, si
    jl short L_00a1
    TRR 0x0b, di, di
    jl short L_00a1
    TRR 0x8b, ax, si
    inc ax
    cmp ax, 0x94
    jge short L_00a1
    TRR 0x8b, ax, di
    inc ax
    cmp ax, strict word 0x3c
    jl short L_00a5
L_00a1:
    mov al, 0
    jmp short L_00d4
L_00a5:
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
    je short L_00d2
    mov al, 0
    jmp short L_00d4
L_00d2:
    mov al, 1
L_00d4:
    pop di
    pop si
    pop bp
    retf
L_00d8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    cmp word [bp + 6], 0
    jl short L_00fe
    cmp word [bp + 8], 0
    jl short L_00fe
    mov ax, word [bp + 6]
    inc ax
    cmp ax, 0x94
    jge short L_00fe
    mov ax, word [bp + 8]
    inc ax
    cmp ax, strict word 0x3c
    jl short L_0103
L_00fe:
    mov al, 0
    jmp near L_01e8
L_0103:
    mov ax, word [bp + 8]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    add bx, word [bp + 6]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 8], ax
    mov ax, word [bp + 8]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    add bx, word [bp + 6]
    mov al, byte [es:bx + 1]
    cbw
    mov word [bp - 6], ax
    mov ax, word [bp + 8]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    add ax, word [bp + 6]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x94]
    cbw
    mov word [bp - 4], ax
    mov ax, word [bp + 8]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    add ax, word [bp + 6]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x95]
    cbw
    mov word [bp - 2], ax
    mov di, word [bp - 8]
    mov ax, word [bp - 8]
    TRR 0x8b, cx, ax
    mov si, 1
    jmp short L_01d4
L_019b:
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 8]
    TRR 0x03, bx, ax
    cmp word [ss:bx], di
    jge short L_01b5
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 8]
    TRR 0x03, bx, ax
    mov di, word [ss:bx]
L_01b5:
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    TRR 0x3b, ax, cx
    jle short L_01d3
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    TRR 0x8b, cx, ax
L_01d3:
    inc si
L_01d4:
    cmp si, 3
    jle short L_019b
    TRR 0x8b, ax, cx
    TRR 0x2b, ax, di
    cmp ax, strict word 0x3c
    jge short L_01e6
    mov al, 1
    jmp short L_01e8
L_01e6:
    mov al, 0
L_01e8:
    pop di
    pop si
    leave
    retf
L_01ec:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    push di
    push si
    push cs
    call L_007e
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_020d
    mov al, 0
    jmp short L_0279
L_020d:
    push di
    push si
    push cs
    call L_00d8
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0220
    mov al, 0
    jmp short L_0279
L_0220:
    TRR 0x8b, ax, si
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    and ax, strict word 3
    cmp ax, strict word 3
    jne short L_0277
    mov al, 0
    jmp short L_0279
L_0277:
    mov al, 1
L_0279:
    pop di
    pop si
    leave
    retf
L_027d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    cmp dx, 2
    jl short L_02f5
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    jl short L_02f5
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    cmp dx, 0x91
    jg short L_02f5
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    cmp dx, 0x39
    jle short L_02f9
L_02f5:
    mov al, 1
    jmp short L_035e
L_02f9:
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
    mov cl, byte [bp + 0xa]
    add cl, 4
    shr ax, cl
    and al, 1
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0331
    cmp byte [bp + 0xc], 0
    je short L_0336
L_0331:
    mov al, byte [bp - 1]
    jmp short L_035e
L_0336:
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
    mov cl, byte [bp + 0xa]
    add cl, 8
    shr ax, cl
    and al, 1
    xor al, 1
L_035e:
    pop di
    pop si
    leave
    retf
L_0362:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    cmp dx, 2
    jl short L_03da
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    jl short L_03da
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    cmp dx, 0x91
    jg short L_03da
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    cmp dx, 0x39
    jle short L_03de
L_03da:
    mov al, 1
    jmp short L_044d
L_03de:
    cmp byte [bp + 0xe], 0
    je short L_03e8
    mov al, 0
    jmp short L_044d
L_03e8:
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
    mov cl, byte [bp + 0xa]
    add cl, 4
    shr ax, cl
    and al, 1
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0420
    cmp byte [bp + 0xc], 0
    je short L_0425
L_0420:
    mov al, byte [bp - 1]
    jmp short L_044d
L_0425:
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
    mov cl, byte [bp + 0xa]
    add cl, 8
    shr ax, cl
    and al, 1
    xor al, 1
L_044d:
    pop di
    pop si
    leave
    retf
L_0451:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    TRR 0x33, di, di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    TRR 0x8a, cl, al
    cmp cl, 0xff
    jne short L_0475
    TRR 0x33, ax, ax
    jmp near L_053c
L_0475:
    TRR 0x33, si, si
    jmp near L_0521
L_047a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    TRR 0x3a, al, cl
    je short L_0498
    jmp near L_0520
L_0498:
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
    ja short L_0505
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
    jb short L_0505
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
    je short L_0520
L_0505:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 2
    jne short L_0520
    inc di
L_0520:
    inc si
L_0521:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0530
    jmp near L_047a
L_0530:
    cmp di, 0x50
    jle short L_053a
    mov ax, 0x50
    jmp short L_053c
L_053a:
    TRR 0x8b, ax, di
L_053c:
    pop di
    pop si
    pop bp
    retf
L_0540:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 8]
    push ax
    push cs
    call L_0451
    add sp, 2
    mov word [0x9014], ax
    push 0
    push 0x51
    mov ax, word [bp + 6]
    cwd
    push ax
    mov ax, word [0x9014]
    inc ax
    push dx
    TRR 0x33, dx, dx
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    leave
    retf
L_057a:
    push bp
    TRR 0x8b, bp, sp
    mov word [0x881], 0
    pop bp
    retf
L_0585:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    mov cx, word [bp + 8]
    TRR 0x33, si, si
    jmp short L_05d0
L_0594:
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x00,0x00   ; cmp word ptr es:[bx], di
    jne short L_05cf
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    TRR 0x3b, ax, cx
    jne short L_05cf
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    add ax, strict word 0
    jmp short L_05db
L_05cf:
    inc si
L_05d0:
    cmp si, word [0x881]
    jb short L_0594
    mov dx, ds
    mov ax, 0x86e
L_05db:
    pop di
    pop si
    pop bp
    retf
L_05df:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_064a
L_05e7:
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899f]
    jne short L_0649
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_0649
    push 0x13
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    push 0x1410   ; [reloc]
    push 0x9074
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov word [0x883], si
    jmp short L_0682
L_0649:
    inc si
L_064a:
    cmp si, word [0x881]
    jb short L_05e7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov word [0x86e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov word [0x870], ax
    push 0x13
    push ds
    push 0x86e
    push 0x1410   ; [reloc]
    push 0x9074
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov ax, word [0x881]
    mov word [0x883], ax
L_0682:
    pop si
    pop bp
    retf
L_0685:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9096], 0
    jne short L_0699
    jmp near L_0728
L_0699:
    call 0x1322:0x0057   ; [reloc]
    TRR 0x0a, al, al
    je short L_06e4
    TRR 0x33, si, si
    jmp short L_06d3
L_06a6:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x21,0x00   ; mov al, byte ptr es:[bx + 0x21]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    pop ax
    mov byte [es:bx + 0x31], al
    inc si
L_06d3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_06a6
    jmp short L_0728
L_06e4:
    TRR 0x33, si, si
    jmp short L_0719
L_06e8:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x32]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    pop ax
    mov byte [es:bx + 0x31], al
    inc si
L_0719:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_06e8
L_0728:
    mov ax, word [0x883]
    cmp ax, word [0x881]
    jb short L_0786
    push 0x13
    push 0x1410   ; [reloc]
    push 0x9074
    push ds
    push 0x86e
    call 0x0000:0x25f6   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, ax
    jne short L_075a
    push 0x1410   ; [reloc]
    push 0x9074
    nop
    push cs
    call L_1db1
    add sp, 4
    jmp near L_082c
L_075a:
    cmp word [0x881], 0x12c
    jae short L_0765
    jmp near L_07f1
L_0765:
    push 0x1631
    push 0x7f8   ; [reloc]
    db 0x68,0x13,0x00   ; push 0x13
    push 0x7f8   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov word [0x881], 0x12b
    jmp short L_07f1
    db 0xeb,0x6b
L_0786:
    mov ax, word [0x883]
    inc ax
    cmp ax, word [0x881]
    jae short L_07c5
    mov ax, word [0x881]
    sub ax, word [0x883]
    dec ax
    mov dx, 0x13
    imul dx
    push ax
    mov ax, word [0x883]
    inc ax
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    mov ax, word [0x883]
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_07c5:
    dec word [0x881]
    push 0x13
    push 0x1410   ; [reloc]
    push 0x9074
    push ds
    push 0x86e
    call 0x0000:0x25f6   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, ax
    jne short L_07f1
    push 0x1410   ; [reloc]
    push 0x9074
    nop
    push cs
    call L_1db1
    add sp, 4
    jmp short L_082c
L_07f1:
    push 0x13
    push 0x1410   ; [reloc]
    push 0x9074
    mov ax, word [0x881]
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    inc word [0x881]
    mov ax, word [0x881]
    dec ax
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    nop
    push cs
    call L_1db1
    add sp, 4
L_082c:
    pop si
    pop bp
    retf
L_082f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    cmp ax, word [bp - 2]
    jb short L_0872
    ja short L_085e
    cmp dx, word [bp - 4]
    jbe short L_0872
L_085e:
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    add ax, 0xb0
    adc dx, 0x18
    sub ax, word [bp + 6]
    sbb dx, word [bp + 8]
    jmp short L_087e
L_0872:
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    sub ax, word [bp + 6]
    sbb dx, word [bp + 8]
L_087e:
    leave
    retf
L_0880:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp byte [es:bx], 0
    je short L_0892
    les bx, [bp + 6]
    dec byte [es:bx]
L_0892:
    pop bp
    retf
L_0894:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov byte [bp - 1], 0
    mov cl, 0
    jmp short L_08f4
L_08a7:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], si
    jne short L_08f2
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x25,0x00,0x02   ; cmp byte ptr es:[bx + 0x25], 2
    je short L_08f2
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    jne short L_08f2
    inc byte [bp - 1]
L_08f2:
    inc cl
L_08f4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    TRR 0x3a, al, cl
    ja short L_08a7
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    add ax, strict word 0xf
    mov bx, 0x10
    cwd
    idiv bx
    TRR 0x8b, di, ax
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x3b, ax, di
    jbe short L_0932
    TRR 0x33, ax, ax
    jmp short L_093d
L_0932:
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    pop dx
    TRR 0x2b, ax, dx
L_093d:
    pop di
    pop si
    leave
    retf
L_0941:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    cmp byte [bp + 0xa], 0xff
    jne short L_0952
    jmp near L_0ada
L_0952:
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 4], ax
    mov byte [bp - 1], 0
    jmp near L_0ad1
L_0967:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    cmp al, byte [bp + 0xa]
    je short L_0980
    jmp near L_0ace
L_0980:
    TRR 0x33, si, si
    jmp short L_09bd
L_0984:
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp - 4]
    jne short L_09bc
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    cmp ax, word [bp + 8]
    je short L_09c3
L_09bc:
    inc si
L_09bd:
    cmp si, word [0x881]
    jb short L_0984
L_09c3:
    cmp si, word [0x881]
    jb short L_09cc
    jmp near L_0ada
L_09cc:
    mov word [bp - 6], 0
    TRR 0x33, di, di
    jmp short L_0a35
L_09d5:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp - 4]
    jne short L_0a34
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 8]
    jne short L_0a34
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 0xa]
    jne short L_0a34
    inc word [bp - 6]
L_0a34:
    inc di
L_0a35:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], di
    ja short L_09d5
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0e,0x00   ; mov al, byte ptr es:[bx + 0xe]
    mov ah, 0
    cmp ax, word [bp - 6]
    je short L_0ace
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0x7f8   ; [reloc]
    mov bl, byte [bp - 6]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0e,0x00   ; mov byte ptr es:[bx + 0xe], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp - 4]
    jne short L_0ace
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    cmp ax, word [bp + 8]
    jne short L_0ace
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    je short L_0ac0
    mov al, byte [bp - 1]
    mov ah, 0
    les bx, [bp + 0xc]
    TRR 0x03, bx, ax
    mov byte [es:bx], 1
    jmp short L_0ace
L_0ac0:
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    call 0x13d5:0x002f   ; [reloc]
    add sp, 2
L_0ace:
    inc byte [bp - 1]
L_0ad1:
    cmp byte [bp - 1], 4
    ja short L_0ada
    jmp near L_0967
L_0ada:
    pop di
    pop si
    leave
    retf
L_0ade:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x2f], 0
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 8]
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx], di
    jne short L_0b8b
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 0xa]
    jne short L_0b8b
    TRR 0x33, di, di
    mov word [bp + 0xa], 0
L_0b8b:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], di
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xa]
    mov word [es:bx + 0xa], ax
    cmp word [bp - 2], 0
    jne short L_0bc8
    cmp word [bp - 4], 0
    je short L_0bf3
L_0bc8:
    push word [bp + 0xe]
    push word [bp + 0xc]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp - 4]
    push word [bp - 2]
    push cs
    call L_0941
    add sp, 0xa
L_0bf3:
    TRR 0x0b, di, di
    jne short L_0bfd
    cmp word [bp + 0xa], 0
    je short L_0c26
L_0bfd:
    push word [bp + 0xe]
    push word [bp + 0xc]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0xa]
    push di
    push cs
    call L_0941
    add sp, 0xa
L_0c26:
    pop di
    pop si
    leave
    retf
L_0c2a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x5c
    push si
    push di
    push 0xcfff
    push 0x3b
    push 0x93
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0b]
    push word [es:0x8a09]
    call 0x12a6:0x0093   ; [reloc]
    add sp, 0xe
    TRR 0x33, si, si
    jmp near L_0ce3
L_0c5a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 8], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 0xa], ax
    mov ax, word [bp - 6]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov cl, byte [es:bx + 0x26d6]
    mov ax, 0x1000
    shl ax, cl
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 8]
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    or word [es:bx], ax
    inc si
L_0ce3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0cf2
    jmp near L_0c5a
L_0cf2:
    mov byte [bp - 0xb], 0
    mov byte [bp - 0xc], 0
    call 0x1322:0x0057   ; [reloc]
    mov byte [bp - 1], al
    TRR 0x33, si, si
    jmp near L_0fe2
L_0d07:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 8], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 0xa], ax
    mov word [bp - 4], 0
    TRR 0x33, di, di
    jmp short L_0d73
L_0d4b:
    mov ax, word [bp - 0xa]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx - 4]
    and ax, 0x3000
    or word [bp - 4], ax
    inc di
L_0d73:
    cmp di, 4
    jl short L_0d4b
    cmp word [bp - 4], 0x3000
    je short L_0d82
    jmp near L_0efc
L_0d82:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0da2
    jmp near L_0fe1
L_0da2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0db4
    jmp near L_0e6a
L_0db4:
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
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0de7
    jmp near L_0e6a
L_0de7:
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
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
    push 0x8a1
    push ss
    lea ax, [bp - 0x5c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0e6a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x18], 1
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0ebe
    jmp near L_0fe1
L_0ebe:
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
    cmp byte [es:bx + 0x26d6], 0
    je short L_0ef2
    mov byte [bp - 0xc], 1
    jmp near L_0fe1
L_0ef2:
    mov byte [bp - 0xb], 1
    jmp near L_0fe1
    db 0xe9,0xe5,0x00
L_0efc:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    jne short L_0f19
    jmp near L_0fe1
L_0f19:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_0f99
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
    cmp byte [es:bx + 0x26d6], 0
    je short L_0f8d
    push 0
    push 0x24
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp short L_0f99
L_0f8d:
    push 0
    push 0x26
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_0f99:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x18], 0
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x32]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x31], al
L_0fe1:
    inc si
L_0fe2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0ff1
    jmp near L_0d07
L_0ff1:
    cmp byte [bp - 0xc], 0
    jne short L_0ffd
    cmp byte [bp - 0xb], 0
    je short L_104a
L_0ffd:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1024
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0xff
    push 0
    push 0x5a
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp short L_104a
L_1024:
    cmp byte [bp - 0xb], 0
    je short L_1038
    push 0
    push 0x23
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp short L_104a
L_1038:
    cmp byte [bp - 0xc], 0
    je short L_104a
    push 0
    push 0x25
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_104a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1079
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8da
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1079:
    call 0x136f:0x004d   ; [reloc]
    pop di
    pop si
    leave
    retf
L_1082:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1c
    push si
    push di
    push cs
    call L_0685
    mov byte [bp - 0x15], 0
    push 5
    push 0
    push ss
    lea ax, [bp - 0xc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_10da
    push word [0x9063]
    push word [0x9065]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8df
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
L_10da:
    mov word [0x9065], 0
    mov word [0x9063], 0
    TRR 0x33, di, di
    jmp near L_1785
L_10eb:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x9090]
    mov bx, word [es:0x908e]
    TRR 0x03, bx, ax
    mov word [bp - 0x1a], dx
    mov word [bp - 0x1c], bx
    les bx, [bp - 0x1c]
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    les bx, [bp - 0x1c]
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_1157
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 0xa]
    les bx, [bp - 0x1c]
    cmp ax, word [es:bx + 2]
    jne short L_1157
    push ss
    lea ax, [bp - 0xc]
    push ax
    les bx, [bp - 0x1c]
    push word [es:bx + 0xa]
    les bx, [bp - 0x1c]
    push word [es:bx + 8]
    push di
    push cs
    call L_0ade
    add sp, 0xa
L_1157:
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 8]
    les bx, [bp - 0x1c]
    or ax, word [es:bx + 0xa]
    TRR 0x0b, ax, ax
    jne short L_116c
    jmp near L_1784
L_116c:
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_117c
    jmp near L_1784
L_117c:
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 0x4000
    je short L_11a0
    mov byte [bp - 1], 1
    jmp short L_11a4
L_11a0:
    mov byte [bp - 1], 0
L_11a4:
    les bx, [bp - 0x1c]
    mov ax, word [es:bx]
    mov word [bp - 4], ax
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 2]
    mov word [bp - 6], ax
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 0xd], al
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0x2f]
    les bx, [bp - 0x1c]
    cmp al, byte [es:bx + 0x30]
    jb short L_11e7
    jmp near L_128a
L_11e7:
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    sar ax, 2
    les bx, [bp - 0x1c]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    les bx, [bp - 0x1c]
    mov dl, byte [es:bx + 0x2f]
    and dl, 3
    shl dl, 1
    TRR 0x8a, cl, dl
    sar ax, cl
    and al, 3
    les bx, [bp - 0x1c]
    mov byte [es:bx + 0xc], al
    mov al, byte [bp - 0xd]
    push ax
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    push ax
    les bx, [bp - 0x1c]
    push word [es:bx + 2]
    les bx, [bp - 0x1c]
    push word [es:bx]
    push cs
    call L_027d
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1274
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x885]
    cbw
    les bx, [bp - 0x1c]
    add word [es:bx], ax
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x889]
    cbw
    les bx, [bp - 0x1c]
    add word [es:bx + 2], ax
    les bx, [bp - 0x1c]
    inc byte [es:bx + 0x2f]
    jmp near L_1477
L_1274:
    les bx, [bp - 0x1c]
    mov byte [es:bx + 0x2f], 0
    les bx, [bp - 0x1c]
    mov byte [es:bx + 0x30], 0
    jmp near L_1477
    db 0xe9,0xed,0x01
L_128a:
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 8]
    les bx, [bp - 0x1c]
    sub ax, word [es:bx]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0x10], ax
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 0xa]
    les bx, [bp - 0x1c]
    sub ax, word [es:bx + 2]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0x12], ax
    cmp word [bp - 0x10], 0
    je short L_130a
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_130a
    mov al, byte [bp - 1]
    push ax
    mov al, byte [bp - 0xd]
    push ax
    mov al, 2
    sub al, byte [bp - 0x10]
    push ax
    push word [bp - 6]
    push word [bp - 4]
    push cs
    call L_0362
    add sp, 0xa
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_130a
    les bx, [bp - 0x1c]
    mov ax, word [bp - 0x10]
    add word [es:bx], ax
    les bx, [bp - 0x1c]
    mov al, 2
    sub al, byte [bp - 0x10]
    mov byte [es:bx + 0xc], al
    jmp near L_1477
L_130a:
    cmp word [bp - 0x12], 0
    je short L_134a
    mov al, byte [bp - 1]
    push ax
    mov al, byte [bp - 0xd]
    push ax
    mov al, byte [bp - 0x12]
    inc al
    push ax
    push word [bp - 6]
    push word [bp - 4]
    push cs
    call L_0362
    add sp, 0xa
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_134a
    les bx, [bp - 0x1c]
    mov ax, word [bp - 0x12]
    add word [es:bx + 2], ax
    les bx, [bp - 0x1c]
    mov al, byte [bp - 0x12]
    inc al
    mov byte [es:bx + 0xc], al
    jmp near L_1477
L_134a:
    cmp word [bp - 0x10], 0
    je short L_1389
    mov al, byte [bp - 1]
    push ax
    mov al, byte [bp - 0xd]
    push ax
    mov al, 2
    sub al, byte [bp - 0x10]
    push ax
    push word [bp - 6]
    push word [bp - 4]
    push cs
    call L_0362
    add sp, 0xa
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1389
    les bx, [bp - 0x1c]
    mov ax, word [bp - 0x10]
    add word [es:bx], ax
    les bx, [bp - 0x1c]
    mov al, 2
    sub al, byte [bp - 0x10]
    mov byte [es:bx + 0xc], al
    jmp near L_1477
L_1389:
    push di
    call 0x1386:0x0020   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    jne short L_1399
    jmp near L_1423
L_1399:
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    sar ax, 2
    les bx, [bp - 0x1c]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    les bx, [bp - 0x1c]
    mov dl, byte [es:bx + 0x2f]
    and dl, 3
    shl dl, 1
    TRR 0x8a, cl, dl
    sar ax, cl
    and al, 3
    les bx, [bp - 0x1c]
    mov byte [es:bx + 0xc], al
    mov al, byte [bp - 0xd]
    push ax
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    push ax
    push word [bp - 6]
    push word [bp - 4]
    push cs
    call L_027d
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_13eb
    jmp near L_1477
L_13eb:
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x885]
    cbw
    les bx, [bp - 0x1c]
    add word [es:bx], ax
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x889]
    cbw
    les bx, [bp - 0x1c]
    add word [es:bx + 2], ax
    les bx, [bp - 0x1c]
    inc byte [es:bx + 0x2f]
    jmp short L_1477
    db 0xeb,0x54
L_1423:
    push ss
    lea ax, [bp - 0xc]
    push ax
    push ss
    lea ax, [bp - 0x15]
    push ax
    push di
    call 0x1386:0x0025   ; [reloc]
    add sp, 0xa
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1477
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1477
    push ss
    lea ax, [bp - 0xc]
    push ax
    les bx, [bp - 0x1c]
    push word [es:bx + 6]
    les bx, [bp - 0x1c]
    push word [es:bx + 4]
    push di
    push cs
    call L_0ade
    add sp, 0xa
L_1477:
    mov byte [bp - 0x15], 1
    les bx, [bp - 0x1c]
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    les bx, [bp - 0x1c]
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_14a1
    jmp near L_15e3
L_14a1:
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 0xa]
    les bx, [bp - 0x1c]
    cmp ax, word [es:bx + 2]
    je short L_14b4
    jmp near L_15e3
L_14b4:
    les bx, [bp - 0x1c]
    mov word [es:bx + 8], 0
    les bx, [bp - 0x1c]
    mov word [es:bx + 0xa], 0
    les bx, [bp - 0x1c]
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_14d6
    mov byte [bp - 2], 0xff
    jmp short L_14f6
L_14d6:
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x89]
    mov byte [bp - 2], al
L_14f6:
    cmp byte [bp - 2], 0xff
    jne short L_14ff
    jmp near L_15e3
L_14ff:
    TRR 0x33, si, si
    jmp near L_15da
L_1504:
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    les bx, [bp - 0x1c]
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_1536
    jmp near L_15d9
L_1536:
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    les bx, [bp - 0x1c]
    cmp ax, word [es:bx + 2]
    je short L_1555
    jmp near L_15d9
L_1555:
    mov al, byte [bp - 2]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    pop dx
    TRR 0x03, ax, dx
    add ax, strict word 0xe
    push 0x7f8   ; [reloc]
    push ax
    push cs
    call L_0880
    add sp, 4
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_15e3
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_15e3
    mov al, byte [bp - 2]
    mov ah, 0
    lea dx, [bp - 0xc]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 1
    jmp short L_15e3
    db 0xeb,0x0a
L_15d9:
    inc si
L_15da:
    cmp si, word [0x881]
    jae short L_15e3
    jmp near L_1504
L_15e3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9096], 0
    jne short L_15f3
    jmp near L_1784
L_15f3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    les bx, [bp - 0x1c]
    cmp ax, word [es:bx]
    ja short L_1631
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    les bx, [bp - 0x1c]
    cmp ax, word [es:bx]
    jb short L_1631
    les bx, [bp - 0x1c]
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_1631
    mov ax, 1
    jmp short L_1633
L_1631:
    TRR 0x33, ax, ax
L_1633:
    mov byte [bp - 0x17], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    cmp ax, word [bp - 4]
    ja short L_1669
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    cmp ax, word [bp - 4]
    jb short L_1669
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    cmp ax, word [bp - 6]
    jne short L_1669
    mov ax, 1
    jmp short L_166b
L_1669:
    TRR 0x33, ax, ax
L_166b:
    mov byte [bp - 0x16], al
    mov al, byte [bp - 0x16]
    or al, byte [bp - 0x17]
    TRR 0x0a, al, al
    jne short L_167b
    jmp near L_1784
L_167b:
    mov al, byte [bp - 0x16]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_16e1
    call 0x1322:0x0043   ; [reloc]
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    add ax, strict word 0xf
    mov bx, 0x10
    cwd
    idiv bx
    mov byte [bp - 0x18], al
    les bx, [bp - 0x1c]
    test byte [es:bx + 0xc], 1
    je short L_16b9
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    add ax, strict word 0xfffe
    mov word [bp - 0x14], ax
    jmp short L_16d4
L_16b9:
    mov word [bp - 0x14], 0
    jmp short L_16d4
    db 0xeb,0x12
L_16c2:
    push 0
    push word [bp - 0x14]
    push di
    call 0x1322:0x003e   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
L_16d4:
    mov al, byte [bp - 0x18]
    dec byte [bp - 0x18]
    TRR 0x0a, al, al
    jne short L_16c2
    jmp near L_1784
L_16e1:
    mov al, byte [bp - 0x17]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_172e
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    add ax, strict word 0xf
    mov bx, 0x10
    cwd
    idiv bx
    mov byte [bp - 0x18], al
    jmp short L_1722
L_1701:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x12ff:0x002a   ; [reloc]
    add sp, 4
L_1722:
    mov al, byte [bp - 0x18]
    dec byte [bp - 0x18]
    TRR 0x0a, al, al
    jne short L_1701
    jmp short L_1784
L_172e:
    cmp byte [bp - 0x16], 0
    je short L_1784
    cmp byte [bp - 0x17], 0
    je short L_1784
    push di
    push cs
    call L_0894
    add sp, 2
    mov byte [bp - 0x18], al
    jmp short L_177e
L_1747:
    les bx, [bp - 0x1c]
    test byte [es:bx + 0xc], 1
    je short L_1762
    les bx, [bp - 0x1c]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    add ax, strict word 0xfffe
    mov word [bp - 0x14], ax
    jmp short L_1767
L_1762:
    mov word [bp - 0x14], 0
L_1767:
    push 0
    push word [bp - 0x14]
    push di
    call 0x1322:0x003e   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1784
    dec byte [bp - 0x18]
L_177e:
    cmp byte [bp - 0x18], 0
    jne short L_1747
L_1784:
    inc di
L_1785:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], di
    jbe short L_1794
    jmp near L_10eb
L_1794:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_17cb
    push word [0x9065]
    push word [0x9063]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8ea
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
L_17cb:
    push cs
    call L_0c2a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1806
    push word [0x9065]
    push word [0x9063]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8ea
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
L_1806:
    call 0x136f:0x004d   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1842
    push word [0x9065]
    push word [0x9063]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8ea
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
L_1842:
    push ss
    lea ax, [bp - 0x15]
    push ax
    call 0x1379:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x1f
    cmp byte [bp - 0x15], 0
    je short L_1872
    call 0x12ef:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x13
L_1872:
    push cs
    call L_05df
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x1d
    TRR 0x33, si, si
    jmp short L_1896
L_1886:
    cmp byte [bp + si - 0xc], 0
    je short L_1895
    push si
    call 0x13d5:0x002f   ; [reloc]
    add sp, 2
L_1895:
    inc si
L_1896:
    cmp si, 4
    jle short L_1886
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x1e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_18de
    push word [0x9065]
    push word [0x9063]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8ea
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
L_18de:
    call 0x1379:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0xe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x648e], 1
    pop di
    pop si
    leave
    retf
L_18fe:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x54
    cmp word [bp + 6], 4
    jle short L_190d
    jmp near L_1a2d
L_190d:
    mov bx, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:bx - 0x6f7e]
    mov ah, 0
    mov word [bp - 4], ax
    cmp word [bp + 8], 0
    jne short L_1930
    mov ax, word [0x9012]
    cmp ax, word [bp - 4]
    jne short L_1930
    jmp near L_1a2d
L_1930:
    mov ax, word [bp - 4]
    mov word [0x9012], ax
    call 0x12c4:0x0048   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp + 6]
    mov es, ax
    mov al, byte [es:bx - 0x6f22]
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0xff
    jne short L_1954
    jmp near L_1a2d
L_1954:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x136f:0x0061   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    jge short L_1994
    push 0xa000
    push ds
    push 0x8f6
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov bx, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:bx - 0x6f7e], 0
    jmp near L_1a2d
L_1994:
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0451
    add sp, 2
    mov word [0x9014], ax
    mov ax, word [bp - 4]
    cmp ax, word [0x9014]
    jbe short L_19c1
    mov ax, word [0x9014]
    mov word [bp - 4], ax
    mov bx, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 4]
    mov es, ax
    mov byte [es:bx - 0x6f7e], dl
L_19c1:
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    je short L_1a2d
    push 0xa000
    push word [bp - 4]
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x141]
    push word [es:bx + 0x13f]
    push word [0x9014]
    push word [bp - 4]
    push ds
    push 0x921
    push ss
    lea ax, [bp - 0x54]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
L_1a2d:
    leave
    retf
L_1a2f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov di, word [bp + 0xa]
    mov word [bp - 2], 0xffff
    push word [bp + 0xe]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp + 0xe], ax
    TRR 0x33, si, si
    jmp near L_1bdd
L_1a52:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 0xc]
    je short L_1a71
    jmp near L_1bdc
L_1a71:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    sub ax, word [bp + 0xe]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    sub ax, word [bp + 0x10]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    shl ax, 1
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 4], dx
    cmp word [bp - 4], 0
    jne short L_1ac8
    jmp near L_1bdc
L_1ac8:
    mov ax, word [bp - 4]
    cmp ax, word [bp - 2]
    jb short L_1ad3
    jmp near L_1bdc
L_1ad3:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp + 0xe]
    jne short L_1b16
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 0x10]
    jne short L_1b16
    jmp near L_1bdc
L_1b16:
    TRR 0x0b, di, di
    jne short L_1b3b
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 2
    jne short L_1b3b
    jmp near L_1bd0
L_1b3b:
    cmp di, 1
    jne short L_1b92
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 8], 0
    jne short L_1b92
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 0xa], 0
    jne short L_1b92
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 2
    je short L_1bd0
L_1b92:
    cmp di, 2
    jne short L_1bb1
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 1
    jne short L_1bd0
L_1bb1:
    cmp di, 3
    jne short L_1bdc
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 4
    je short L_1bdc
L_1bd0:
    mov ax, word [bp - 4]
    mov word [bp - 2], ax
    les bx, [bp + 6]
    mov word [es:bx], si
L_1bdc:
    inc si
L_1bdd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_1bec
    jmp near L_1a52
L_1bec:
    cmp word [bp - 2], -1
    je short L_1bf6
    mov al, 1
    jmp short L_1bf8
L_1bf6:
    mov al, 0
L_1bf8:
    pop di
    pop si
    leave
    retf
L_1bfc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov di, word [bp + 0xc]
    mov word [bp - 2], 0
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp near L_1cdc
L_1c1c:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 0xa]
    je short L_1c3b
    jmp near L_1cdb
L_1c3b:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x2b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    sub ax, word [bp + 0xe]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    shl ax, 1
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 4], dx
    mov ax, word [bp - 4]
    cmp ax, word [bp - 2]
    jbe short L_1cdb
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x3b, ax, di
    jne short L_1cdb
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 0xe]
    jne short L_1cdb
    mov ax, word [bp - 4]
    mov word [bp - 2], ax
    les bx, [bp + 6]
    mov word [es:bx], si
L_1cdb:
    inc si
L_1cdc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_1ceb
    jmp near L_1c1c
L_1ceb:
    cmp word [bp - 2], 0
    jbe short L_1cf5
    mov al, 1
    jmp short L_1cf7
L_1cf5:
    mov al, 0
L_1cf7:
    pop di
    pop si
    leave
    retf
L_1cfb:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov word [bp - 2], 0
    push word [bp + 0xc]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp + 0xc], ax
    TRR 0x33, si, si
    jmp short L_1d92
L_1d1a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 0xa]
    jne short L_1d91
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    sub ax, word [bp + 0xc]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    sub ax, word [bp + 0xe]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    shl ax, 1
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    cmp di, word [bp - 2]
    jbe short L_1d91
    mov word [bp - 2], di
    les bx, [bp + 6]
    mov word [es:bx], si
L_1d91:
    inc si
L_1d92:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_1da1
    jmp near L_1d1a
L_1da1:
    cmp word [bp - 2], 0
    jbe short L_1dab
    mov al, 1
    jmp short L_1dad
L_1dab:
    mov al, 0
L_1dad:
    pop di
    pop si
    leave
    retf
L_1db1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    les bx, [bp + 6]
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 8], ax
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    les bx, [bp + 6]
    push word [es:bx + 2]
    push word [bp - 6]
    push cs
    call L_01ec
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1e22
    mov word [bp - 4], 0xfffe
    jmp short L_1e0d
L_1df1:
    les bx, [bp + 6]
    push word [es:bx + 2]
    mov ax, word [bp - 6]
    add ax, word [bp - 4]
    push ax
    push cs
    call L_01ec
    add sp, 4
    TRR 0x0a, al, al
    jne short L_1e13
    inc word [bp - 4]
L_1e0d:
    cmp word [bp - 4], 1
    jle short L_1df1
L_1e13:
    cmp word [bp - 4], 1
    jg short L_1e22
    mov ax, word [bp - 6]
    add ax, word [bp - 4]
    mov word [bp - 6], ax
L_1e22:
    TRR 0x33, di, di
    jmp near L_21e3
L_1e27:
    TRR 0x33, si, si
    mov word [bp - 4], 0
    jmp near L_1ebb
L_1e31:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    je short L_1eb8
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x89]
    mov ah, 0
    TRR 0x3b, ax, di
    jne short L_1eb8
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp - 8]
    jne short L_1eb8
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    les bx, [bp + 6]
    cmp ax, word [es:bx + 2]
    jne short L_1eb8
    inc si
L_1eb8:
    inc word [bp - 4]
L_1ebb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 4]
    jbe short L_1ecc
    jmp near L_1e31
L_1ecc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:di - 0x6f22]
    mov byte [bp - 1], al
    les bx, [bp + 6]
    mov al, byte [es:bx + di + 0xe]
    mov ah, 0
    TRR 0x3b, ax, si
    jne short L_1ee9
    jmp near L_21e2
L_1ee9:
    jmp short L_1f5a
L_1eeb:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    mov word [es:bx + 8], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0xa], ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and byte [es:bx + 0x33], 0xfb
    inc si
L_1f5a:
    les bx, [bp + 6]
    mov al, byte [es:bx + di + 0xe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_1fe5
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    mov al, byte [bp - 1]
    push ax
    push 3
    push ss
    lea ax, [bp - 4]
    push ax
    push cs
    call L_1a2f
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_1f8d
    jmp near L_1eeb
L_1f8d:
    jmp short L_1fe5
L_1f8f:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    mov word [es:bx + 8], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0xa], ax
    inc si
L_1fe5:
    les bx, [bp + 6]
    mov al, byte [es:bx + di + 0xe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_2070
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    mov al, byte [bp - 1]
    push ax
    push 2
    push ss
    lea ax, [bp - 4]
    push ax
    push cs
    call L_1a2f
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_2018
    jmp near L_1f8f
L_2018:
    jmp short L_2070
L_201a:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    mov word [es:bx + 8], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0xa], ax
    inc si
L_2070:
    les bx, [bp + 6]
    mov al, byte [es:bx + di + 0xe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_20fb
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    mov al, byte [bp - 1]
    push ax
    push 1
    push ss
    lea ax, [bp - 4]
    push ax
    push cs
    call L_1a2f
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_20a3
    jmp near L_201a
L_20a3:
    jmp short L_20fb
L_20a5:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    mov word [es:bx + 8], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0xa], ax
    inc si
L_20fb:
    les bx, [bp + 6]
    mov al, byte [es:bx + di + 0xe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_210b
    jmp near L_21b1
L_210b:
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    mov al, byte [bp - 1]
    push ax
    push 0
    push ss
    lea ax, [bp - 4]
    push ax
    push cs
    call L_1a2f
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_2131
    jmp near L_20a5
L_2131:
    jmp short L_21b1
L_2133:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 8], ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0xa], ax
    dec si
L_21b1:
    les bx, [bp + 6]
    mov al, byte [es:bx + di + 0xe]
    mov ah, 0
    TRR 0x3b, ax, si
    jge short L_21e2
    les bx, [bp + 6]
    push word [es:bx + 2]
    les bx, [bp + 6]
    push word [es:bx]
    mov al, byte [bp - 1]
    push ax
    push ss
    lea ax, [bp - 4]
    push ax
    push cs
    call L_1bfc
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_21e2
    jmp near L_2133
L_21e2:
    inc di
L_21e3:
    cmp di, 4
    jg short L_21eb
    jmp near L_1e27
L_21eb:
    pop di
    pop si
    leave
    retf
L_21ef:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0451
    add sp, 2
    mov word [0x9014], ax
    cmp word [0x9014], 0
    je short L_223d
    push 0
    push word [0x9014]
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f7e]
    mov ah, 0
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    push ax
    mov ax, 0x50
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp - 2], ax
    jmp short L_2242
L_223d:
    mov word [bp - 2], 0
L_2242:
    cmp word [bp - 2], 0x50
    jbe short L_224d
    mov word [bp - 2], 0x50
L_224d:
    mov al, byte [bp - 2]
    leave
    retf
L_2252:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov cl, byte [bp + 6]
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    cbw
    push ax
    mov ax, 0x1c
    pop dx
    TRR 0x2b, ax, dx
    mov dx, 0x64
    imul dx
    mov bx, 0x1c
    cwd
    idiv bx
    les bx, [bp + 8]
    mov byte [es:bx], al
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    cbw
    shl ax, 1
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jne short L_22ae
    les bx, [bp + 0x10]
    mov byte [es:bx], 0
    les bx, [bp + 0xc]
    mov byte [es:bx], 0
    jmp short L_2300
L_22ae:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f88]
    cbw
    push ax
    TRR 0x8b, ax, si
    mov bx, 2
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    add dx, -0x1c
    mov word [bp - 2], dx
    les bx, [bp + 8]
    mov al, byte [es:bx]
    mov ah, 0
    push ax
    mov ax, 0x64
    pop dx
    TRR 0x2b, ax, dx
    imul word [bp - 2]
    cwd
    idiv si
    les bx, [bp + 0x10]
    mov byte [es:bx], al
    les bx, [bp + 8]
    mov al, 0x64
    sub al, byte [es:bx]
    les bx, [bp + 0x10]
    sub al, byte [es:bx]
    les bx, [bp + 0xc]
    mov byte [es:bx], al
L_2300:
    pop si
    leave
    retf
L_2303:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov cl, byte [bp + 0xa]
    TRR 0x8a, al, cl
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 9]
    cbw
    push ax
    mov ax, 0x1c
    pop dx
    TRR 0x2b, ax, dx
    mov dx, 0x64
    imul dx
    mov bx, 0x1c
    cwd
    idiv bx
    les bx, [bp + 0xc]
    mov byte [es:bx], al
    TRR 0x8a, al, cl
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 9]
    cbw
    shl ax, 1
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jne short L_2359
    les bx, [bp + 0x14]
    mov byte [es:bx], 0
    les bx, [bp + 0x10]
    mov byte [es:bx], 0
    jmp short L_23a8
L_2359:
    TRR 0x8a, al, cl
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 4]
    cbw
    push ax
    TRR 0x8b, ax, si
    mov bx, 2
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    add dx, -0x1c
    mov word [bp - 2], dx
    les bx, [bp + 0xc]
    mov al, byte [es:bx]
    mov ah, 0
    push ax
    mov ax, 0x64
    pop dx
    TRR 0x2b, ax, dx
    imul word [bp - 2]
    cwd
    idiv si
    les bx, [bp + 0x14]
    mov byte [es:bx], al
    les bx, [bp + 0xc]
    mov al, 0x64
    sub al, byte [es:bx]
    les bx, [bp + 0x14]
    sub al, byte [es:bx]
    les bx, [bp + 0x10]
    mov byte [es:bx], al
L_23a8:
    pop si
    leave
    retf
L_23ab:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 0xa]
    mov al, byte [bp + 0xc]
    mov ah, 0
    test ax, 1
    jne short L_23d5
    mov al, byte [bp + 0xe]
    push ax
    mov al, byte [bp + 0xc]
    push ax
    push di
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_027d
    add sp, 8
    jmp short L_242c
L_23d5:
    les bx, [bp + 6]
    mov si, word [es:bx]
L_23db:
    mov al, byte [bp + 0xe]
    push ax
    mov al, byte [bp + 0xc]
    push ax
    push di
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_027d
    add sp, 8
    TRR 0x0a, al, al
    je short L_23f9
    mov al, 1
    jmp short L_242c
L_23f9:
    mov al, byte [bp + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x885]
    cbw
    TRR 0x03, si, ax
    les bx, [bp + 6]
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push si
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_23db
    les bx, [bp + 6]
    mov word [es:bx], si
    mov al, 0
L_242c:
    pop di
    pop si
    pop bp
    retf
L_2430:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 8], al
    cmp byte [bp + 0xa], 0xff
    jne short L_24ae
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp + 0xa], al
    mov al, byte [bp + 0xa]
    mov byte [bp - 7], al
L_246c:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    mov al, byte [bp - 8]
    push ax
    mov al, byte [bp + 0xa]
    push ax
    les bx, [bp + 6]
    push word [es:bx + 2]
    push ss
    lea ax, [bp - 6]
    push ax
    push cs
    call L_23ab
    add sp, 0xa
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_24bf
    mov al, byte [bp + 0xa]
    inc al
    and al, 3
    mov byte [bp + 0xa], al
    mov al, byte [bp + 0xa]
    cmp al, byte [bp - 7]
    jne short L_246c
    jmp short L_251b
    db 0xeb,0xc0,0xeb,0x11
L_24ae:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    mov al, byte [bp + 0xa]
    xor al, 2
    mov byte [bp + 0xa], al
L_24bf:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    mov word [bp - 4], ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x889]
    cbw
    les bx, [bp + 6]
    add word [es:bx + 2], ax
    les bx, [bp + 6]
    push word [es:bx + 2]
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x885]
    cbw
    mov dx, word [bp - 6]
    TRR 0x03, dx, ax
    push dx
    call 0x136f:0x0066   ; [reloc]
    add sp, 4
    les bx, [bp + 6]
    mov word [es:bx], ax
    push cs
    call L_0c2a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ffd], 1
L_251b:
    leave
    retf
L_251d:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x909b], 1
    inc word [0x9067]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_255e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8da
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_255e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x161], 0
    push cs
    call L_1082
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8990], 0
    je short L_257d
    jmp near L_26bb
L_257d:
    inc byte [0x906f]
    cmp byte [0x906f], 0xa
    jb short L_25c1
    mov byte [0x906f], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_25bc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8da
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_25bc:
    call 0x137f:0x0025   ; [reloc]
L_25c1:
    inc byte [0x906e]
    cmp byte [0x906e], 0xf
    jb short L_2614
    mov byte [0x906e], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2600
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8da
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_2600:
    call 0x1363:0x0020   ; [reloc]
    call 0x13c2:0x0048   ; [reloc]
    call 0x13b6:0x0020   ; [reloc]
    call 0x13c2:0x004d   ; [reloc]
L_2614:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x166], 0
    je short L_2626
    call 0x13c2:0x004d   ; [reloc]
L_2626:
    inc byte [0x906d]
    cmp byte [0x906d], 5
    jb short L_2699
    mov byte [0x906d], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x20
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2665
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8da
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_2665:
    call 0x1363:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2699
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x8da
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_2699:
    add word [0x9069], 1
    adc word [0x906b], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x9072], ax
    mov word [0x9070], dx
L_26bb:
    pop bp
    retf
L_26bd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    TRR 0x33, si, si
    jmp near L_2768
L_26ca:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_2767
    push si
    push cs
    call L_0894
    add sp, 2
    TRR 0x8b, di, ax
    jmp short L_2763
L_270f:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0xc], 1
    je short L_2747
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xc]
    add al, 0xfe
    mov byte [bp - 1], al
    jmp short L_274b
L_2747:
    mov byte [bp - 1], 0
L_274b:
    push 0
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    push si
    call 0x1322:0x003e   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2767
    dec di
L_2763:
    TRR 0x0b, di, di
    jne short L_270f
L_2767:
    inc si
L_2768:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_2777
    jmp near L_26ca
L_2777:
    pop di
    pop si
    leave
    retf
L_277b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    les bx, [bp + 0xa]
    mov word [es:bx + 2], 0
    mov word [es:bx], 0
    les bx, [bp + 6]
    mov word [es:bx + 2], 0
    mov word [es:bx], 0
    TRR 0x33, si, si
    jmp near L_28d9
L_27a3:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_27df
    jmp near L_28d8
L_27df:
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
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_2876
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    imul dx
    cwd
    les bx, [bp + 0xa]
    add word [es:bx], ax
    adc word [es:bx + 2], dx
    jmp short L_28d8
L_2876:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    imul dx
    cwd
    les bx, [bp + 6]
    add word [es:bx], ax
    adc word [es:bx + 2], dx
L_28d8:
    inc si
L_28d9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_28e8
    jmp near L_27a3
L_28e8:
    pop si
    leave
    retf
L_28eb:
    push bp
    TRR 0x8b, bp, sp
    push si
    les bx, [bp + 0xa]
    mov word [es:bx + 2], 0
    mov word [es:bx], 0
    les bx, [bp + 6]
    mov word [es:bx + 2], 0
    mov word [es:bx], 0
    TRR 0x33, si, si
    jmp short L_2982
L_290f:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    jne short L_2981
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2f,0x00   ; mov al, byte ptr es:[bx + 0x2f]
    TRR 0x8a, cl, al
    TRR 0x0a, cl, cl
    je short L_2961
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x21,0x00   ; mov al, byte ptr es:[bx + 0x21]
    mov ah, 0
    les bx, [bp + 0xa]
    add word [es:bx], ax
    adc word [es:bx + 2], 0
    jmp short L_2981
L_2961:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x21,0x00   ; mov al, byte ptr es:[bx + 0x21]
    mov ah, 0
    les bx, [bp + 6]
    add word [es:bx], ax
    adc word [es:bx + 2], 0
L_2981:
    inc si
L_2982:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_2994
    jmp near L_290f
L_2994:
    pop si
    pop bp
    retf
L_2997:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov byte [0x9016], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x92c8], 0xf
    jb short L_29bd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x92c8]
    sub ax, strict word 0xf
    TRR 0x8b, si, ax
    jmp short L_29c7
L_29bd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov si, word [es:0x92c8]
L_29c7:
    cmp si, 0xf
    jb short L_29cf
    mov si, 0xe
L_29cf:
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov bx, 0xf
    TRR 0x33, dx, dx
    div bx
    TRR 0x8b, si, ax
    push 0xa000
    push 0xc510
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x6fcb]
    push word [es:bx - 0x6fcd]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x130c:0x0039   ; [reloc]
    pop si
    pop bp
    retf
L_2a09:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1e
    push si
    push di
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x88d
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x14]
    push ss
    push ax
    push ds
    push 0x897
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_2a43
    jmp near L_2c97
L_2a43:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x78e1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2a58
    mov byte [bp - 0x15], 1
    jmp short L_2a5c
L_2a58:
    mov byte [bp - 0x15], 0
L_2a5c:
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2a9a
    cmp byte [bp - 0x15], 0
    je short L_2a7a
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_2a7a:
    push cs
    call L_2997
    cmp byte [bp - 0x15], 0
    jne short L_2a87
    jmp near L_2c97
L_2a87:
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    jmp near L_2c97
    db 0xe9,0xfd,0x01
L_2a9a:
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push ss
    lea ax, [bp - 0x1a]
    push ax
    push cs
    call L_277b
    add sp, 8
    mov ax, word [bp - 0x1a]
    or ax, word [bp - 0x18]
    je short L_2abb
    mov ax, word [bp - 0x1e]
    or ax, word [bp - 0x1c]
    jne short L_2aee
L_2abb:
    cmp byte [bp - 0x15], 0
    je short L_2ace
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_2ace:
    push cs
    call L_2997
    cmp byte [bp - 0x15], 0
    jne short L_2adb
    jmp near L_2c97
L_2adb:
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    jmp near L_2c97
    db 0xe9,0xa9,0x01
L_2aee:
    cmp byte [0x9016], 0
    je short L_2b4e
    cmp byte [bp - 0x15], 0
    je short L_2b08
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_2b08:
    push 0xa000
    push 0xc510
    push word [0x9019]
    push word [0x9017]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0xa000
    push 0xc51d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89f3]
    push word [es:0x89f1]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    cmp byte [bp - 0x15], 0
    je short L_2b4e
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_2b4e:
    cmp byte [bp - 0x15], 0
    je short L_2b61
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_2b61:
    mov byte [0x9016], 0
    mov ax, word [bp - 0x1a]
    or ax, word [bp - 0x18]
    jne short L_2b7a
    mov ax, word [bp - 0x1e]
    or ax, word [bp - 0x1c]
    je short L_2b7a
    TRR 0x33, si, si
    jmp short L_2bb7
L_2b7a:
    mov ax, word [bp - 0x1a]
    or ax, word [bp - 0x18]
    je short L_2b8f
    mov ax, word [bp - 0x1e]
    or ax, word [bp - 0x1c]
    jne short L_2b8f
    mov si, 0x26
    jmp short L_2bb7
L_2b8f:
    mov ax, word [bp - 0x1c]
    mov dx, word [bp - 0x1e]
    add dx, word [bp - 0x1a]
    adc ax, word [bp - 0x18]
    push ax
    push dx
    mov cx, word [bp - 0x18]
    mov bx, word [bp - 0x1a]
    TRR 0x33, dx, dx
    mov ax, 0x24
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    inc ax
    TRR 0x8b, si, ax
L_2bb7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9096], 0
    je short L_2c3e
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push ss
    lea ax, [bp - 0x1a]
    push ax
    push cs
    call L_28eb
    add sp, 8
    mov ax, word [bp - 0x1a]
    or ax, word [bp - 0x18]
    jne short L_2be5
    mov ax, word [bp - 0x1e]
    or ax, word [bp - 0x1c]
    je short L_2c3e
L_2be5:
    mov ax, word [bp - 0x1a]
    or ax, word [bp - 0x18]
    jne short L_2bf9
    mov ax, word [bp - 0x1e]
    or ax, word [bp - 0x1c]
    je short L_2bf9
    TRR 0x33, di, di
    jmp short L_2c36
L_2bf9:
    mov ax, word [bp - 0x1a]
    or ax, word [bp - 0x18]
    je short L_2c0e
    mov ax, word [bp - 0x1e]
    or ax, word [bp - 0x1c]
    jne short L_2c0e
    mov di, 0x26
    jmp short L_2c36
L_2c0e:
    mov ax, word [bp - 0x1c]
    mov dx, word [bp - 0x1e]
    add dx, word [bp - 0x1a]
    adc ax, word [bp - 0x18]
    push ax
    push dx
    mov cx, word [bp - 0x18]
    mov bx, word [bp - 0x1a]
    TRR 0x33, dx, dx
    mov ax, 0x24
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    inc ax
    TRR 0x8b, di, ax
L_2c36:
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    shr ax, 1
    TRR 0x8b, si, ax
L_2c3e:
    mov ax, 0xc4
    TRR 0x2b, ax, si
    cmp ax, 0x9f
    jb short L_2c64
    push 0xa000
    push 0x24
    mov ax, 0xc4
    TRR 0x2b, ax, si
    push ax
    push 0xe2
    push 0x9f
    push 0xdf
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_2c64:
    TRR 0x0b, si, si
    je short L_2c84
    push 0xa000
    push 7
    push 0xc4
    push 0xe2
    mov ax, 0xc5
    TRR 0x2b, ax, si
    push ax
    push 0xdf
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_2c84:
    cmp byte [bp - 0x15], 0
    je short L_2c97
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_2c97:
    pop di
    pop si
    leave
    retf
