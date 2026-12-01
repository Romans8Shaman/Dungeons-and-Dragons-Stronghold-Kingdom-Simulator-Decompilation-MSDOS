; reconstructed from STRONG.EXE flat seg 5703 (2919 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_0039
L_0008:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_0038
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_0038
    mov al, 0
    jmp short L_004a
L_0038:
    inc si
L_0039:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_0008
    mov al, 1
L_004a:
    pop si
    pop bp
    retf
L_004d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa6
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_0067
    mov al, 0
    jmp near L_0268
L_0067:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    les bx, [bp - 6]
    cmp byte [es:bx + 0x86], 9
    jb short L_0096
    mov al, 0
    jmp near L_0268
L_0096:
    les bx, [bp - 6]
    inc byte [es:bx + 0x86]
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    shl ax, 3
    les bx, [bp - 6]
    mov dl, byte [es:bx + 0x34]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4957]
    push word [es:bx + 0x4955]
    push ss
    lea ax, [bp - 0xa6]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0xa6]
    push ax
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    dec ax
    lea dx, [bp - 0xa6]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x6a88]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0105
    jmp near L_0195
L_0105:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9210], 2
    jb short L_0135
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x33], 2
    jne short L_0135
    push cs
    call L_0000
    TRR 0x0a, al, al
    jne short L_018f
L_0135:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 9
    jb short L_0195
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x33], 0
    je short L_018f
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x33], 1
    jne short L_0195
    push cs
    call L_0000
    TRR 0x0a, al, al
    je short L_0195
L_018f:
    mov byte [bp - 2], 1
    jmp short L_0199
L_0195:
    mov byte [bp - 2], 0
L_0199:
    cmp byte [bp - 2], 0
    je short L_01ca
    mov al, byte [bp + 6]
    push ax
    push ss
    lea ax, [bp - 0xa6]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push ss
    lea ax, [bp - 0x56]
    push ax
    call 0x1322:0x002a   ; [reloc]
    add sp, 8
    push dx
    push ax
    push 2
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
    jmp short L_01f3
L_01ca:
    mov al, byte [bp + 6]
    push ax
    push ss
    lea ax, [bp - 0xa6]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push ss
    lea ax, [bp - 0x56]
    push ax
    call 0x1322:0x002a   ; [reloc]
    add sp, 8
    push dx
    push ax
    push 0
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
L_01f3:
    cmp byte [bp - 2], 0
    je short L_0266
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x54
    push 0
    push 0x54
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    call 0x13c8:0x0020   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x13ac:0x0034   ; [reloc]
    push ds
    push 0x69db
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    call 0x13c8:0x0025   ; [reloc]
    call 0x1391:0x0057   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
L_0266:
    mov al, 1
L_0268:
    leave
    retf
L_026a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0292
    mov al, 0
    jmp short L_0308
L_0292:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2729]
    push ax
    call 0x139b:0x0025   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    cmp byte [bp - 1], 1
    ja short L_02ff
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6d33], 0
    je short L_02ed
    mov al, 0
    jmp short L_0308
L_02ed:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov byte [es:bx - 0x6d33], 1
L_02ff:
    push 0
    push cs
    call L_004d
    add sp, 2
L_0308:
    leave
    retf
L_030a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov word [0x92ca], 0
    mov word [bp - 4], 0xf8
    jmp near L_0416
L_0320:
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 1], al
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x60
    je short L_0372
    jmp near L_0413
L_0372:
    cmp byte [bp - 1], 0xff
    jne short L_037b
    jmp near L_0413
L_037b:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0413
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 6], ax
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 8], ax
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_0404
L_03dd:
    mov ax, word [bp - 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    TRR 0x03, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx - 4]
    and ax, 0x3000
    TRR 0x0b, di, ax
    inc si
L_0404:
    cmp si, 4
    jl short L_03dd
    cmp di, 0x1000
    jne short L_0413
    inc word [0x92ca]
L_0413:
    inc word [bp - 4]
L_0416:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    cmp ax, word [bp - 4]
    jbe short L_0427
    jmp near L_0320
L_0427:
    pop di
    pop si
    leave
    retf
L_042b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push cs
    call L_030a
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    je short L_048d
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 9
    jae short L_048d
    call 0x1356:0x003e   ; [reloc]
    push ax
    nop
    push cs
    call L_04e5
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    jb short L_048d
    nop
    push cs
    call L_048f
    cmp ax, word [0x92ca]
    ja short L_048d
    push 1
    push cs
    call L_004d
    add sp, 2
    TRR 0x0a, al, al
    je short L_048d
    inc byte [0x92cc]
L_048d:
    leave
    retf
L_048f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_04a7
    TRR 0x33, ax, ax
    jmp short L_04e3
L_04a7:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    les bx, [bp - 6]
    cmp byte [es:bx + 0x86], 9
    jb short L_04d6
    mov ax, word [0x92ca]
    jmp short L_04e3
L_04d6:
    mov al, byte [0x92cc]
    mov ah, 0
    mov dx, 0x32
    imul dx
    add ax, strict word 0x32
L_04e3:
    leave
    retf
L_04e5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_04fe
    mov al, 0x64
    jmp near L_058b
L_04fe:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    les bx, [bp - 6]
    cmp byte [es:bx + 0x86], 9
    jb short L_052c
    mov al, 0x64
    jmp short L_058b
L_052c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    cmp ax, strict word 1
    je short L_0543
    cmp ax, strict word 2
    je short L_0568
    jmp short L_0576
L_0543:
    les bx, [bp - 6]
    cmp byte [es:bx + 0x86], 4
    ja short L_055c
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x86]
    shl al, 1
    add al, 0x35
    jmp short L_058b
L_055c:
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x86]
    add al, 0x39
    jmp short L_058b
L_0568:
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x86]
    shl al, 1
    add al, 0x35
    jmp short L_058b
L_0576:
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dl, 0x34
    TRR 0x8b, ax, dx
L_058b:
    leave
    retf
L_058d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x9e
    lea ax, [bp - 0x9e]
    push ss
    push ax
    push ds
    push 0x693b
    mov cx, 0x87
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x69c2
    mov cx, 3
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0xc]
    push ss
    push ax
    push ds
    push 0x69c5
    mov cx, 3
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x10]
    push ss
    push ax
    push ds
    push 0x69c8
    mov cx, 3
    call 0x0000:0x094f   ; [reloc]
    push 0x300
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x744]
    mov ah, 0
    mov dl, byte [0x693a]
    mov dh, 0
    TRR 0x03, ax, dx
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x70da]
    mov dx, word [es:bx - 0x70dc]
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 0x90
    push word [bp - 2]
    push word [bp - 4]
    mov ax, word [bp + 0xa]
    add ax, 0x1e0
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 0x2d
    push ss
    mov al, byte [0x693a]
    mov ah, 0
    mov dx, 0x2d
    imul dx
    lea dx, [bp - 0x9e]
    TRR 0x03, ax, dx
    push ax
    mov ax, word [bp + 0xa]
    add ax, 0x2d0
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06fe
    push 3
    push ss
    lea ax, [bp - 8]
    push ax
    mov ax, word [bp + 0xa]
    add ax, 0x2ac
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 3
    push ss
    lea ax, [bp - 8]
    push ax
    mov ax, word [bp + 0xa]
    add ax, 0x2af
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 3
    push ss
    lea ax, [bp - 0xc]
    push ax
    mov ax, word [bp + 0xa]
    add ax, 0x2b2
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 3
    push ss
    lea ax, [bp - 0xc]
    push ax
    mov ax, word [bp + 0xa]
    add ax, 0x2b5
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 3
    push ss
    lea ax, [bp - 0x10]
    push ax
    mov ax, word [bp + 0xa]
    add ax, 0x2be
    push word [bp + 0xc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_06fe:
    mov byte [bp - 0x11], 0
    jmp short L_0730
L_0704:
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov es, word [bp + 0xc]
    add ax, word [bp + 0xa]
    TRR 0x8b, bx, ax
    mov al, byte [es:bx + 0x2d0]
    mov ah, 0
    sar ax, 2
    mov dl, byte [bp - 0x11]
    mov dh, 0
    mov es, word [bp + 0xc]
    add dx, word [bp + 0xa]
    TRR 0x8b, bx, dx
    mov byte [es:bx + 0x2d0], al
    inc byte [bp - 0x11]
L_0730:
    cmp byte [bp - 0x11], 0x2d
    jb short L_0704
    mov dx, word [bp - 0x14]
    mov ax, word [bp - 0x16]
    leave
    retf
L_073e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x364
    lea ax, [bp - 0x64]
    push ss
    push ax
    push ds
    push 0x69cb
    mov cx, 0xc
    call 0x0000:0x094f   ; [reloc]
    mov al, byte [0x693a]
    mov byte [bp - 7], al
    mov al, byte [0x693a]
    mov byte [bp - 1], al
    inc word [0x92c8]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x166], 0
    je short L_0794
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0794
    cmp word [0x92c8], 0xf
    jae short L_0794
    mov word [0x92c8], 0xf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x166], 0
L_0794:
    mov al, byte [0x693a]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07be
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x166], 0
    jne short L_07b1
    cmp word [0x92c8], 0x1e
    jb short L_07db
L_07b1:
    inc byte [bp - 1]
    mov word [0x92c8], 0
    jmp short L_07db
    db 0xeb,0x1d
L_07be:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x166], 0
    jne short L_07d2
    cmp word [0x92c8], 0xf
    jb short L_07db
L_07d2:
    inc byte [bp - 1]
    mov word [0x92c8], 0
L_07db:
    cmp byte [bp - 1], 3
    jb short L_07e5
    mov byte [bp - 1], 0
L_07e5:
    mov al, byte [bp - 7]
    cmp al, byte [bp - 1]
    jne short L_0803
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07f9
    jmp near L_09b7
L_07f9:
    cmp word [0x92c8], 0xf
    je short L_0803
    jmp near L_09b7
L_0803:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_081d
    cmp word [0x92c8], 0
    jne short L_081d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x91e4]
L_081d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    push ss
    lea ax, [bp - 0x364]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_058d
    add sp, 8
    push ss
    lea ax, [bp - 0x364]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov al, byte [bp - 1]
    mov byte [0x693a], al
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08a8
    cmp word [0x92c8], 0xf
    jne short L_08a8
    push 0xa000
    push ds
    push 0x6a2e
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp short L_08dc
L_08a8:
    push 0xa000
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x64]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push ds
    push 0x6a50
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_08dc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    push ss
    lea ax, [bp - 0x364]
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_058d
    add sp, 8
    push ss
    lea ax, [bp - 0x364]
    push ax
    call 0x13d0:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x166], 0
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_093b
    cmp word [0x92c8], 0xf
    jne short L_093b
    mov byte [bp - 2], 1
    jmp short L_0952
L_093b:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_094a
    mov byte [bp - 2], 0
    jmp short L_0952
L_094a:
    mov al, byte [bp - 1]
    inc al
    mov byte [bp - 2], al
L_0952:
    mov al, byte [bp - 2]
    push ax
    nop
    push cs
    call L_0a5c
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91e6], 0x64
    jae short L_09b7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    cmp ax, strict word 1
    je short L_0982
    cmp ax, strict word 3
    je short L_09ad
    jmp short L_0999
L_0982:
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09b7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x91e6]
    jmp short L_09b7
    db 0xeb,0x1e
L_0999:
    test byte [bp - 2], 1
    je short L_09b7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x91e6]
    jmp short L_09b7
    db 0xeb,0x0a
L_09ad:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x91e6]
L_09b7:
    leave
    retf
L_09b9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov ax, word [bp + 6]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 2], ax
    mov ax, word [bp + 6]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 4], ax
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_0a2c
L_0a05:
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    TRR 0x03, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx - 4]
    and ax, 0x3000
    TRR 0x0b, di, ax
    inc si
L_0a2c:
    cmp si, 4
    jl short L_0a05
    mov al, byte [bp + 8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cl, byte [es:bx + 0x3f]
    mov ax, 0x1000
    shl ax, cl
    TRR 0x3b, ax, di
    jne short L_0a56
    mov al, 1
    jmp short L_0a58
L_0a56:
    mov al, 0
L_0a58:
    pop di
    pop si
    leave
    retf
L_0a5c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x7e
    push si
    push di
    mov ax, word [0x69d9]
    mov dx, word [0x69d7]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    TRR 0x33, di, di
    mov byte [bp - 5], 0
    jmp near L_0b18
L_0a7a:
    mov al, byte [bp + 6]
    mov ah, 0
    lea dx, [bp - 4]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp - 5]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0xa5]
    ja short L_0b15
    mov si, 0xf8
    jmp short L_0b09
L_0aa9:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp - 5]
    jne short L_0b08
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 8
    jae short L_0b08
    mov al, byte [bp - 5]
    push ax
    push si
    push cs
    call L_09b9
    add sp, 4
    TRR 0x0a, al, al
    je short L_0b08
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 1], 8
    inc di
L_0b08:
    inc si
L_0b09:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    ja short L_0aa9
L_0b15:
    inc byte [bp - 5]
L_0b18:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    cmp al, byte [bp - 5]
    jbe short L_0b29
    jmp near L_0a7a
L_0b29:
    TRR 0x0b, di, di
    jbe short L_0b63
    push 0
    push 0x24
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    push 0xa000
    push di
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    push di
    push ds
    push 0x6a6e
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0b63:
    pop di
    pop si
    leave
    retf
