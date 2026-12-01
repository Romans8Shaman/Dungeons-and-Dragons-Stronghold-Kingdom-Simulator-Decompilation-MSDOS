; reconstructed from STRONG.EXE flat seg 39f8 (3947 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 0xc]
    TRR 0x0b, si, si
    jne short L_0012
    mov al, 1
    jmp short L_0032
L_0012:
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    cmp word [bp - 2], si
    je short L_0030
    mov al, 0
    jmp short L_0032
L_0030:
    mov al, 1
L_0032:
    pop si
    leave
    retf
L_0035:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x304
    push si
    push di
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_0078
L_0044:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xe], 0x64
    jbe short L_0077
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0xe], 0xf
    inc di
L_0077:
    inc si
L_0078:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_0044
    TRR 0x0b, di, di
    je short L_0092
    push 0x4d
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0092:
    mov si, 0xf8
    jmp near L_016e
L_0098:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 3
    jne short L_00c7
    jmp near L_016d
L_00c7:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x136f:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    dec ax
    push ax
    call 0x136f:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    inc ax
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x136f:0x0043   ; [reloc]
    add sp, 4
L_016d:
    inc si
L_016e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    jbe short L_017d
    jmp near L_0098
L_017d:
    call 0x1315:0x007f   ; [reloc]
    call 0x13c2:0x0034   ; [reloc]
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
    push ss
    lea ax, [bp - 0x304]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
    call 0x1356:0x004d   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x91e2], 0
    pop di
    pop si
    leave
    retf
L_01da:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x28
    push si
    push di
    mov si, word [bp + 6]
    call 0x12f8:0x002a   ; [reloc]
    push 0xa000
    push ds
    push 0x4784
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    TRR 0x0b, si, si
    jge short L_0200
    jmp near L_0800
L_0200:
    mov byte [0x4756], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    call 0x12e3:0x0034   ; [reloc]
    push 0x28
    push ss
    lea ax, [bp - 0x28]
    push ax
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_022d
    jmp near L_0800
L_022d:
    push word [0x475a]
    push word [0x4758]
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x0000:0x2d01   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    je short L_0249
    jmp near L_0800
L_0249:
    push 0x4560
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0f]
    push word [es:0x8a0d]
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_026c
    jmp near L_0800
L_026c:
    push 0x4560
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0b]
    push word [es:0x8a09]
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_028f
    jmp near L_0800
L_028f:
    push 0x22b0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a07]
    push word [es:0x8a05]
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02b2
    jmp near L_0800
L_02b2:
    push 2
    push 0x1410   ; [reloc]
    push 0x899f
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02cb
    jmp near L_0800
L_02cb:
    push 2
    push 0x1410   ; [reloc]
    push 0x899d
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02e4
    jmp near L_0800
L_02e4:
    push 2
    push 0x1410   ; [reloc]
    push 0x9097
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02fd
    jmp near L_0800
L_02fd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    mov dx, 0x37
    imul dx
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9090]
    push word [es:0x908e]
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_032c
    jmp near L_0800
L_032c:
    push 2
    push 0x1410   ; [reloc]
    push 0x881
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0345
    jmp near L_0800
L_0345:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x881]
    mov dx, 0x13
    imul dx
    push ax
    push 0x7f8   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_036b
    jmp near L_0800
L_036b:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e6
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0384
    jmp near L_0800
L_0384:
    TRR 0x33, di, di
    jmp short L_03d2
L_0388:
    push 0
    push 0xae
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, di
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0x89,0x97,0x02,0x00   ; mov word ptr es:[bx + 2], dx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    push 0xae
    TRR 0x8b, bx, di
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03d1
    jmp near L_0800
L_03d1:
    inc di
L_03d2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, di
    jg short L_0388
    push 4
    push 0x1410   ; [reloc]
    push 0x4a12
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03fa
    jmp near L_0800
L_03fa:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e5
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0413
    jmp near L_0800
L_0413:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e4
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_042c
    jmp near L_0800
L_042c:
    push 2
    push 0x1410   ; [reloc]
    push 0x91df
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0445
    jmp near L_0800
L_0445:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x91df]
    mov dx, 0x12
    imul dx
    push ax
    push 0x11f2   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_046b
    jmp near L_0800
L_046b:
    push 2
    push 0x1410   ; [reloc]
    push 0x8999
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0484
    jmp near L_0800
L_0484:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    mov dx, 9
    imul dx
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8997]
    push word [es:0x8995]
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04b3
    jmp near L_0800
L_04b3:
    push 1
    push 0x1410   ; [reloc]
    push 0x2f3
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04cc
    jmp near L_0800
L_04cc:
    push 1
    push 0x1410   ; [reloc]
    push 0x909e
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04e5
    jmp near L_0800
L_04e5:
    push 1
    push 0x1410   ; [reloc]
    push 0x906f
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04fe
    jmp near L_0800
L_04fe:
    push 1
    push 0x1410   ; [reloc]
    push 0x906e
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0517
    jmp near L_0800
L_0517:
    push 4
    push 0x1410   ; [reloc]
    push 0x9069
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0530
    jmp near L_0800
L_0530:
    push 1
    push 0x1410   ; [reloc]
    push 0x9210
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0549
    jmp near L_0800
L_0549:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e3
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0562
    jmp near L_0800
L_0562:
    push 1
    push 0x1410   ; [reloc]
    push 0x906d
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_057b
    jmp near L_0800
L_057b:
    push 1
    push 0x1410   ; [reloc]
    push 0x2f4
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0594
    jmp near L_0800
L_0594:
    push 2
    push 0x1410   ; [reloc]
    push 0x9067
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_05ad
    jmp near L_0800
L_05ad:
    push 1
    push 0x1410   ; [reloc]
    push 0x909d
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_05c6
    jmp near L_0800
L_05c6:
    push 1
    push 0x1410   ; [reloc]
    push 0x5dcf
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_05df
    jmp near L_0800
L_05df:
    push 1
    push 0x1410   ; [reloc]
    push 0x5dd7
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_05f8
    jmp near L_0800
L_05f8:
    push 1
    push 0x1410   ; [reloc]
    push 0x5ddf
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0611
    jmp near L_0800
L_0611:
    push 1
    push 0x1410   ; [reloc]
    push 0x5de7
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_062a
    jmp near L_0800
L_062a:
    push 2
    push 0x1410   ; [reloc]
    push 0x92cd
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0643
    jmp near L_0800
L_0643:
    push 1
    push 0x1410   ; [reloc]
    push 0x92cc
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_065c
    jmp near L_0800
L_065c:
    push 2
    push 0x1410   ; [reloc]
    push 0x6a86
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0675
    jmp near L_0800
L_0675:
    push 1
    push 0x1410   ; [reloc]
    push 0x6a88
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_068e
    jmp near L_0800
L_068e:
    push 1
    push 0x1410   ; [reloc]
    push 0x439
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06a7
    jmp near L_0800
L_06a7:
    push 4
    push 0x1410   ; [reloc]
    push 0x8991
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06c0
    jmp near L_0800
L_06c0:
    push 1
    push 0x1410   ; [reloc]
    push 0x8990
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06d9
    jmp near L_0800
L_06d9:
    push 1
    push 0x1410   ; [reloc]
    push 0x693a
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06f2
    jmp near L_0800
L_06f2:
    push 2
    push 0x1410   ; [reloc]
    push 0x92c8
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_070b
    jmp near L_0800
L_070b:
    push 1
    push 0x1410   ; [reloc]
    push 0x744
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0724
    jmp near L_0800
L_0724:
    push 1
    push 0x1410   ; [reloc]
    push 0x909b
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_073d
    jmp near L_0800
L_073d:
    push 1
    push 0x1410   ; [reloc]
    push 0x91e6
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0756
    jmp near L_0800
L_0756:
    push 2
    push 0x1410   ; [reloc]
    push 0x91e4
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_076f
    jmp near L_0800
L_076f:
    push 4
    push 0x1410   ; [reloc]
    push 0x26df
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0800
    push 1
    push 0x1410   ; [reloc]
    push 0x92c6
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0800
    push 0xa
    push 0x1410   ; [reloc]
    push 0x92bc
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0800
    push 0x28
    push ss
    lea ax, [bp - 0x28]
    push ax
    push si
    push cs
    call L_0000
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0800
    push word [0x475a]
    push word [0x4758]
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x0000:0x2d01   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    jne short L_0800
    push 0xa000
    push ds
    push 0x478f
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov byte [0x4756], 1
    call 0x1379:0x0020   ; [reloc]
    push cs
    call L_0035
    mov al, 1
    jmp short L_081a
L_0800:
    mov al, byte [0x4757]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0818
    push 0xa000
    push ds
    push 0x479e
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
L_0818:
    mov al, 0
L_081a:
    pop di
    pop si
    leave
    retf
L_081e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x47a9
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    push si
    push cs
    call L_01da
    add sp, 2
    mov byte [bp - 1], al
    push si
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    mov al, byte [bp - 1]
    pop si
    leave
    retf
L_0863:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    cmp word [es:0x2420], 0
    jl short L_0883
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov si, word [es:0x2420]
    jmp short L_089c
L_0883:
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:2]
    push word [es:0]
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
L_089c:
    push 0
    les bx, [0x90b0]
    push word [es:bx + 3]
    push word [es:bx + 1]
    push si
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
    push si
    push cs
    call L_01da
    add sp, 2
    mov byte [bp - 1], al
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    cmp word [es:0x2420], 0
    jge short L_08d4
    push si
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_08d4:
    mov al, byte [bp - 1]
    pop si
    leave
    retf
L_08da:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 0xc]
    TRR 0x0b, si, si
    jne short L_08ec
    mov al, 1
    jmp short L_090c
L_08ec:
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    cmp word [bp - 2], si
    je short L_090a
    mov al, 0
    jmp short L_090c
L_090a:
    mov al, 1
L_090c:
    pop si
    leave
    retf
L_090f:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push 0xa000
    push ds
    push 0x47b5
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    call 0x12f8:0x002a   ; [reloc]
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x47a9
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x1337:0x0061   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_0953
    jmp near L_0f11
L_0953:
    push 0x28
    push word [0x475a]
    push word [0x4758]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_096e
    jmp near L_0ee6
L_096e:
    push 0x4560
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0f]
    push word [es:0x8a0d]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0991
    jmp near L_0ee6
L_0991:
    push 0x4560
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0b]
    push word [es:0x8a09]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09b4
    jmp near L_0ee6
L_09b4:
    push 0x22b0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a07]
    push word [es:0x8a05]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09d7
    jmp near L_0ee6
L_09d7:
    push 2
    push 0x1410   ; [reloc]
    push 0x899f
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09f0
    jmp near L_0ee6
L_09f0:
    push 2
    push 0x1410   ; [reloc]
    push 0x899d
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a09
    jmp near L_0ee6
L_0a09:
    push 2
    push 0x1410   ; [reloc]
    push 0x9097
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a22
    jmp near L_0ee6
L_0a22:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    mov dx, 0x37
    imul dx
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9090]
    push word [es:0x908e]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a51
    jmp near L_0ee6
L_0a51:
    push 2
    push 0x1410   ; [reloc]
    push 0x881
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a6a
    jmp near L_0ee6
L_0a6a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x881]
    mov dx, 0x13
    imul dx
    push ax
    push 0x7f8   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a90
    jmp near L_0ee6
L_0a90:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e6
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0aa9
    jmp near L_0ee6
L_0aa9:
    TRR 0x33, di, di
    jmp short L_0ad6
L_0aad:
    push 0xae
    TRR 0x8b, bx, di
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ad5
    jmp near L_0ee6
L_0ad5:
    inc di
L_0ad6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, di
    jg short L_0aad
    push 4
    push 0x1410   ; [reloc]
    push 0x4a12
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0afe
    jmp near L_0ee6
L_0afe:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e5
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b17
    jmp near L_0ee6
L_0b17:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e4
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b30
    jmp near L_0ee6
L_0b30:
    push 2
    push 0x1410   ; [reloc]
    push 0x91df
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b49
    jmp near L_0ee6
L_0b49:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x91df]
    mov dx, 0x12
    imul dx
    push ax
    push 0x11f2   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b6f
    jmp near L_0ee6
L_0b6f:
    push 2
    push 0x1410   ; [reloc]
    push 0x8999
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b88
    jmp near L_0ee6
L_0b88:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    mov dx, 9
    imul dx
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8997]
    push word [es:0x8995]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0bb7
    jmp near L_0ee6
L_0bb7:
    push 1
    push 0x1410   ; [reloc]
    push 0x2f3
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0bd0
    jmp near L_0ee6
L_0bd0:
    push 1
    push 0x1410   ; [reloc]
    push 0x909e
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0be9
    jmp near L_0ee6
L_0be9:
    push 1
    push 0x1410   ; [reloc]
    push 0x906f
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c02
    jmp near L_0ee6
L_0c02:
    push 1
    push 0x1410   ; [reloc]
    push 0x906e
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c1b
    jmp near L_0ee6
L_0c1b:
    push 4
    push 0x1410   ; [reloc]
    push 0x9069
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c34
    jmp near L_0ee6
L_0c34:
    push 1
    push 0x1410   ; [reloc]
    push 0x9210
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c4d
    jmp near L_0ee6
L_0c4d:
    push 1
    push 0x1410   ; [reloc]
    push 0x90e3
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c66
    jmp near L_0ee6
L_0c66:
    push 1
    push 0x1410   ; [reloc]
    push 0x906d
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c7f
    jmp near L_0ee6
L_0c7f:
    push 1
    push 0x1410   ; [reloc]
    push 0x2f4
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c98
    jmp near L_0ee6
L_0c98:
    push 2
    push 0x1410   ; [reloc]
    push 0x9067
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0cb1
    jmp near L_0ee6
L_0cb1:
    push 1
    push 0x1410   ; [reloc]
    push 0x909d
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0cca
    jmp near L_0ee6
L_0cca:
    push 1
    push 0x1410   ; [reloc]
    push 0x5dcf
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ce3
    jmp near L_0ee6
L_0ce3:
    push 1
    push 0x1410   ; [reloc]
    push 0x5dd7
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0cfc
    jmp near L_0ee6
L_0cfc:
    push 1
    push 0x1410   ; [reloc]
    push 0x5ddf
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d15
    jmp near L_0ee6
L_0d15:
    push 1
    push 0x1410   ; [reloc]
    push 0x5de7
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d2e
    jmp near L_0ee6
L_0d2e:
    push 2
    push 0x1410   ; [reloc]
    push 0x92cd
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d47
    jmp near L_0ee6
L_0d47:
    push 1
    push 0x1410   ; [reloc]
    push 0x92cc
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d60
    jmp near L_0ee6
L_0d60:
    push 2
    push 0x1410   ; [reloc]
    push 0x6a86
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d79
    jmp near L_0ee6
L_0d79:
    push 1
    push 0x1410   ; [reloc]
    push 0x6a88
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d92
    jmp near L_0ee6
L_0d92:
    push 1
    push 0x1410   ; [reloc]
    push 0x439
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0dab
    jmp near L_0ee6
L_0dab:
    push 4
    push 0x1410   ; [reloc]
    push 0x8991
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0dc4
    jmp near L_0ee6
L_0dc4:
    push 1
    push 0x1410   ; [reloc]
    push 0x8990
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ddd
    jmp near L_0ee6
L_0ddd:
    push 1
    push 0x1410   ; [reloc]
    push 0x693a
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0df6
    jmp near L_0ee6
L_0df6:
    push 2
    push 0x1410   ; [reloc]
    push 0x92c8
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e0f
    jmp near L_0ee6
L_0e0f:
    push 1
    push 0x1410   ; [reloc]
    push 0x744
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e28
    jmp near L_0ee6
L_0e28:
    push 1
    push 0x1410   ; [reloc]
    push 0x909b
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e41
    jmp near L_0ee6
L_0e41:
    push 1
    push 0x1410   ; [reloc]
    push 0x91e6
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e5a
    jmp near L_0ee6
L_0e5a:
    push 2
    push 0x1410   ; [reloc]
    push 0x91e4
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0ee6
    push 4
    push 0x1410   ; [reloc]
    push 0x26df
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0ee6
    push 1
    push 0x1410   ; [reloc]
    push 0x92c6
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0ee6
    push 0xa
    push 0x1410   ; [reloc]
    push 0x92bc
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0ee6
    push 0x28
    push word [0x475a]
    push word [0x4758]
    push si
    push cs
    call L_08da
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0ee6
    push si
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    push 0xa000
    push ds
    push 0x47bf
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov al, 1
    jmp short L_0f22
L_0ee6:
    push si
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x47a9
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x0000:0x0e5c   ; [reloc]
    add sp, 4
L_0f11:
    push 0xa000
    push ds
    push 0x47ce
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov al, 0
L_0f22:
    pop di
    pop si
    pop bp
    retf
L_0f26:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    push ds
    push 0x47d9
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x47a9
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x0000:0x0e5c   ; [reloc]
    add sp, 4
    push 0xa000
    push ds
    push 0x47e5
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    pop bp
    retf
