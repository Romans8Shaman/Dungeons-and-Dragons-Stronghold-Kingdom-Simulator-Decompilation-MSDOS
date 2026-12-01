; reconstructed from STRONG.EXE flat seg 2ad5 (2859 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_0049
    nop
    push cs
    call L_034e
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0021
    jmp near L_026d
L_0021:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7144], 0
    push 0
    push 0x2e
    nop
    push cs
    call L_0633
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7144], 1
    jmp near L_026d
    db 0xe9,0x24,0x02
L_0049:
    cmp byte [0x7ac], 0
    je short L_0070
    cmp byte [0x7a6], 0xff
    je short L_0070
    nop
    push cs
    call L_034e
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0070
    push 0
    mov al, byte [0x7a6]
    push ax
    nop
    push cs
    call L_0633
    add sp, 4
L_0070:
    cmp byte [0x7ad], 0
    jne short L_007a
    jmp near L_026d
L_007a:
    cmp byte [0x7a7], 0xff
    jne short L_0084
    jmp near L_026d
L_0084:
    call 0x12a6:0x00bb   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0092
    jmp near L_026d
L_0092:
    mov al, byte [0x7a7]
    mov byte [bp - 1], al
    cmp byte [0x7a7], 0x80
    jne short L_00b1
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x80
    mov byte [bp - 1], al
    jmp near L_025f
L_00b1:
    cmp byte [0x7a7], 0x83
    jne short L_00ca
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x83
    mov byte [bp - 1], al
    jmp near L_025f
L_00ca:
    cmp byte [0x7a7], 0x76
    je short L_00d4
    jmp near L_0154
L_00d4:
    push word [0x7b0]
    push word [0x7ae]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0b, dx, dx
    ja short L_00f6
    jae short L_00ed
    jmp near L_026d
L_00ed:
    cmp ax, word [0x7b2]
    jae short L_00f6
    jmp near L_026d
L_00f6:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x76
    mov byte [bp - 1], al
    push 0
    push 0x8000
    call 0x0000:0x0ce1   ; [reloc]
    cwd
    shl ax, 1
    rcl dx, 1
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x0b, ax, ax
    jne short L_0127
    mov word [0x7b2], 0
    jmp short L_0139
L_0127:
    push 0x48
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, 0x80
    mov word [0x7b2], ax
L_0139:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x7b0], ax
    mov word [0x7ae], dx
    jmp near L_025f
L_0154:
    cmp byte [0x7a7], 0x70
    jne short L_016d
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x70
    mov byte [bp - 1], al
    jmp near L_025f
L_016d:
    cmp byte [0x7a7], 0x86
    jne short L_0186
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x86
    mov byte [bp - 1], al
    jmp near L_025f
L_0186:
    cmp byte [0x7a7], 0x7a
    jne short L_019f
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x7a
    mov byte [bp - 1], al
    jmp near L_025f
L_019f:
    cmp byte [0x7a7], 0x7d
    jne short L_01b8
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x7d
    mov byte [bp - 1], al
    jmp near L_025f
L_01b8:
    cmp byte [0x7a7], 0x6a
    jne short L_01d1
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x6a
    mov byte [bp - 1], al
    jmp near L_025f
L_01d1:
    cmp byte [0x7a7], 0x64
    jne short L_01e9
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x64
    mov byte [bp - 1], al
    jmp short L_025f
L_01e9:
    cmp byte [0x7a7], 0x67
    jne short L_0201
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x67
    mov byte [bp - 1], al
    jmp short L_025f
L_0201:
    cmp byte [0x7a7], 0x5e
    jne short L_0219
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x5e
    mov byte [bp - 1], al
    jmp short L_025f
L_0219:
    cmp byte [0x7a7], 0x61
    jne short L_0231
    push 6
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x5e
    mov byte [bp - 1], al
    jmp short L_025f
L_0231:
    cmp byte [0x7a7], 0x73
    jne short L_0249
    push 6
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x73
    mov byte [bp - 1], al
    jmp short L_025f
L_0249:
    cmp byte [0x7a7], 0x6f
    jne short L_025f
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x6d
    mov byte [bp - 1], al
L_025f:
    push 4
    mov al, byte [bp - 1]
    push ax
    nop
    push cs
    call L_0633
    add sp, 4
L_026d:
    leave
    retf
L_026f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 1], 0
    cmp byte [0x7ad], 0
    je short L_02d1
    mov ax, word [0x79e]
    or ax, word [0x7a0]
    je short L_02d1
    cmp byte [bp + 6], 0
    jne short L_029a
    call 0x12a6:0x00bb   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02d1
L_029a:
    mov al, byte [0x7a8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02d1
    call 0x12a6:0x00bb   ; [reloc]
    TRR 0x0a, al, al
    je short L_02b1
    call 0x12a6:0x00e3   ; [reloc]
L_02b1:
    push word [0x7a0]
    push word [0x79e]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov word [0x7a0], 0
    mov word [0x79e], 0
    mov byte [bp - 1], 1
L_02d1:
    cmp byte [0x7ac], 0
    je short L_0329
    mov ax, word [0x7a2]
    or ax, word [0x7a4]
    je short L_0329
    mov al, byte [0x7a9]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0329
    cmp byte [bp + 6], 0
    jne short L_02fa
    call 0x12a6:0x00b1   ; [reloc]
    cmp ax, strict word 1
    je short L_0329
L_02fa:
    call 0x12a6:0x00b1   ; [reloc]
    cmp ax, strict word 1
    jne short L_0309
    call 0x12a6:0x00de   ; [reloc]
L_0309:
    push word [0x7a4]
    push word [0x7a2]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov word [0x7a4], 0
    mov word [0x7a2], 0
    mov byte [bp - 1], 1
L_0329:
    mov al, byte [bp - 1]
    leave
    retf
L_032e:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    jne short L_034c
    push 1
    push cs
    call L_026f
    add sp, 2
    mov byte [0x7a7], 0xff
L_034c:
    pop bp
    retf
L_034e:
    push bp
    TRR 0x8b, bp, sp
    cmp byte [0x7ad], 0
    je short L_0365
    call 0x12a6:0x00bb   ; [reloc]
    TRR 0x0a, al, al
    je short L_0365
    mov al, 1
    jmp short L_037c
L_0365:
    cmp byte [0x7ac], 0
    je short L_037a
    call 0x12a6:0x00b1   ; [reloc]
    cmp ax, strict word 1
    jne short L_037a
    mov al, 1
    jmp short L_037c
L_037a:
    mov al, 0
L_037c:
    pop bp
    retf
L_037e:
    push bp
    TRR 0x8b, bp, sp
    cmp byte [0x7ac], 0
    je short L_0396
    call 0x12a6:0x00b1   ; [reloc]
    cmp ax, strict word 1
    jne short L_0396
    mov al, 1
    jmp short L_0398
L_0396:
    mov al, 0
L_0398:
    pop bp
    retf
L_039a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov si, word [bp + 8]
    mov di, word [bp + 0xa]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_03b8
    jmp near L_062f
L_03b8:
    cmp byte [bp + 6], 0xff
    jne short L_03c1
    jmp near L_062f
L_03c1:
    cmp byte [bp + 6], 0x8a
    jae short L_03e2
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x703   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    db 0x26,0x0b,0x87,0x02,0x00   ; or ax, word ptr es:[bx + 2]
    jne short L_03ec
L_03e2:
    push 0x22
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_03ec:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 1
    mov dx, 0x118e   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x114], 0
    jne short L_0412
    push si
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_0648
    add sp, 4
    jmp near L_062f
L_0412:
    mov al, byte [0x7aa]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_041e
    jmp near L_062f
L_041e:
    mov al, byte [0x7ad]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_042a
    jmp near L_062f
L_042a:
    mov al, byte [0x7b4]
    cmp al, byte [bp + 6]
    je short L_0443
    cmp si, 1
    jne short L_0443
    call 0x12a6:0x00bb   ; [reloc]
    TRR 0x0a, al, al
    je short L_0443
    jmp near L_062f
L_0443:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x31
    je short L_046a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x34
    je short L_046a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x39
    jne short L_047a
L_046a:
    cmp si, 3
    jne short L_0472
    jmp near L_062f
L_0472:
    cmp si, 4
    jne short L_047a
    jmp near L_062f
L_047a:
    cmp si, 2
    jne short L_0488
    call 0x12a6:0x00bb   ; [reloc]
    TRR 0x0a, al, al
    jne short L_047a
L_0488:
    call 0x12a6:0x00bb   ; [reloc]
    TRR 0x0a, al, al
    je short L_0496
    call 0x12a6:0x00e3   ; [reloc]
L_0496:
    mov byte [0x7a8], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2a4e], 1
    mov ax, word [0x79e]
    or ax, word [0x7a0]
    je short L_04bf
    push word [0x7a0]
    push word [0x79e]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_04bf:
    mov word [0x7a0], 0
    mov word [0x79e], 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x703   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1337:0x007f   ; [reloc]
    add sp, 4
    mov word [0x7a0], dx
    mov word [0x79e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2a4e], 0
    mov ax, word [0x79e]
    or ax, word [0x7a0]
    jne short L_050a
    jmp near L_062f
L_050a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x31
    je short L_0531
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x34
    je short L_0531
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x39
    jne short L_055e
L_0531:
    les bx, [0x79e]
    mov ax, word [es:bx + 5]
    mov word [bp - 6], 0
    mov word [bp - 8], ax
    cmp word [bp - 6], 0
    jb short L_056e
    ja short L_0550
    cmp word [bp - 8], 0x7530
    jbe short L_056e
L_0550:
    mov word [bp - 6], 0
    mov word [bp - 8], 0x7530
    jmp short L_056e
    db 0xeb,0x10
L_055e:
    les bx, [0x79e]
    mov ax, word [es:bx + 5]
    mov word [bp - 6], 0
    mov word [bp - 8], ax
L_056e:
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    add dx, 0xe
    adc ax, strict word 0
    sub dx, 1
    sbb ax, strict word 0
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    push word [bp - 2]
    push word [bp - 4]
    push word [0x7a0]
    push word [0x79e]
    call 0x1337:0x0048   ; [reloc]
    add sp, 8
    mov word [0x7a0], dx
    mov word [0x79e], ax
    mov byte [0x7a8], 0
    mov ax, word [0x7a0]
    mov dx, word [0x79e]
    add dx, 0xd
    les bx, [0x79e]
    mov word [es:bx + 3], ax
    mov word [es:bx + 1], dx
    les bx, [0x79e]
    mov word [es:bx + 9], ds
    mov word [es:bx + 7], 0x8f92
    les bx, [0x79e]
    mov ax, word [bp - 8]
    mov word [es:bx + 5], ax
    mov ax, word [0x79e]
    inc ax
    push word [0x7a0]
    push ax
    call 0x12a6:0x00d4   ; [reloc]
    add sp, 4
    mov ax, word [0x79e]
    inc ax
    push word [0x7a0]
    push ax
    call 0x12a6:0x00d9   ; [reloc]
    add sp, 4
    cmp di, 0x3d
    jb short L_0608
    cmp di, 0x3f
    ja short L_0608
    mov di, 0x3c
    jmp short L_0615
L_0608:
    cmp di, 0x40
    jb short L_0615
    cmp di, 0x42
    ja short L_0615
    mov di, 0x43
L_0615:
    push di
    call 0x12a6:0x00ed   ; [reloc]
    add sp, 2
    cmp si, 3
    jne short L_0629
    mov al, byte [bp + 6]
    mov byte [0x7a7], al
L_0629:
    mov al, byte [bp + 6]
    mov byte [0x7b4], al
L_062f:
    pop di
    pop si
    leave
    retf
L_0633:
    push bp
    TRR 0x8b, bp, sp
    push 0x40
    push word [bp + 8]
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_039a
    add sp, 6
    pop bp
    retf
L_0648:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 8]
    mov al, byte [0x7ac]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_065e
    jmp near L_075e
L_065e:
    mov al, byte [0x7ab]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_066a
    jmp near L_075e
L_066a:
    mov al, byte [0x7b5]
    cmp al, byte [bp + 6]
    je short L_0684
    cmp si, 1
    jne short L_0684
    call 0x12a6:0x00b1   ; [reloc]
    cmp ax, strict word 1
    jne short L_0684
    jmp near L_075e
L_0684:
    cmp si, 2
    jne short L_0693
    call 0x12a6:0x00b1   ; [reloc]
    cmp ax, strict word 1
    je short L_0684
L_0693:
    call 0x12a6:0x00de   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2a4e], 1
    mov byte [0x7a9], 1
    mov ax, word [0x7a2]
    or ax, word [0x7a4]
    je short L_06c1
    push word [0x7a4]
    push word [0x7a2]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_06c1:
    mov word [0x7a4], 0
    mov word [0x7a2], 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x703   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1337:0x007f   ; [reloc]
    add sp, 4
    mov word [0x7a4], dx
    mov word [0x7a2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2a4e], 0
    mov ax, word [0x7a2]
    or ax, word [0x7a4]
    je short L_075e
    mov byte [0x7a9], 0
    les bx, [0x7a2]
    push 0
    push word [es:bx + 5]
    mov ax, word [0x7a2]
    add ax, strict word 0xd
    push word [0x7a4]
    push ax
    call 0x12a6:0x00a7   ; [reloc]
    add sp, 8
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_074c
    push 0
    push 0x64
    call 0x12a6:0x00ac   ; [reloc]
    add sp, 4
    push 0
    call 0x12a6:0x00c5   ; [reloc]
    add sp, 2
    jmp short L_0758
L_074c:
    push ds
    push 0x7d6
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
L_0758:
    mov al, byte [bp + 6]
    mov byte [0x7b5], al
L_075e:
    pop si
    leave
    retf
L_0761:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    mov si, word [bp + 6]
    test si, 0xf
    jne short L_0781
    push word [bp + 8]
    push word [bp + 6]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    jmp short L_07bf
L_0781:
    mov ax, word [bp + 8]
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    inc ax
    TRR 0x8b, dx, si
    and dx, 0xfff0
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    mov ax, word [bp + 0xa]
    add ax, strict word 0xfff1
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push word [bp - 4]
    push word [bp - 6]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
L_07bf:
    pop si
    leave
    retf
L_07c2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov cl, byte [bp + 0xa]
    cmp cl, 0x30
    je short L_081c
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp - 4]
    cmp byte [es:bx + 0x108], 0xff
    je short L_081c
    TRR 0x8a, al, cl
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx - 0x7ae7], 2
    je short L_0807
    les bx, [bp - 4]
    TRR 0x8a, al, cl
    add al, 0xd0
    mov byte [es:bx + 0x108], al
    jmp short L_0813
L_0807:
    les bx, [bp - 4]
    TRR 0x8a, al, cl
    add al, 0xc9
    mov byte [es:bx + 0x108], al
L_0813:
    les bx, [bp - 4]
    mov byte [es:bx + 0x109], 0
L_081c:
    leave
    retf
L_081e:
    push bp
    TRR 0x8b, bp, sp
    push si
    call 0x12a6:0x00cf   ; [reloc]
    TRR 0x0a, al, al
    je short L_0833
    mov byte [0x7ad], 1
    jmp near L_0953
L_0833:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x31
    jl short L_085e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x39
    jg short L_085e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8c27]
    cbw
    add ax, strict word 0xffcf
    TRR 0x8b, si, ax
    jmp short L_0887
L_085e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x41
    jl short L_0887
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c27], 0x46
    jg short L_0887
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8c27]
    cbw
    add ax, strict word 0xffc8
    TRR 0x8b, si, ax
L_0887:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7038]
    or ax, word [es:bx - 0x7036]
    jne short L_08a0
    jmp near L_0953
L_08a0:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7036]
    push word [es:bx - 0x7038]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [0x7b8], dx
    mov word [0x7b6], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:bx - 0x7038]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push word [0x7b8]
    push word [0x7b6]
    push cs
    call L_0761
    add sp, 8
    mov word [0x7bc], dx
    mov word [0x7ba], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8c25]
    push ax
    push word [0x7bc]
    push word [0x7ba]
    push cs
    call L_07c2
    add sp, 6
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7036]
    push word [es:bx - 0x7038]
    call 0x134c:0x002a   ; [reloc]
    add sp, 4
    push word [0x7bc]
    call 0x0000:0x026c   ; [reloc]
    add sp, 2
    TRR 0x0b, ax, ax
    je short L_093c
    mov byte [0x7ad], 1
    jmp short L_0953
L_093c:
    mov word [0x7bc], 0
    mov word [0x7ba], 0
    push 0x81
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0953:
    pop si
    pop bp
    retf
L_0956:
    push bp
    TRR 0x8b, bp, sp
    push si
    call 0x12a6:0x00b6   ; [reloc]
    TRR 0x0b, ax, ax
    je short L_096b
    mov byte [0x7ac], 1
    jmp near L_0afa
L_096b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c26], 0x31
    jl short L_0996
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c26], 0x39
    jg short L_0996
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8c26]
    cbw
    add ax, strict word 0xffcf
    TRR 0x8b, si, ax
    jmp short L_09bf
L_0996:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c26], 0x41
    jl short L_09bf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8c26], 0x46
    jg short L_09bf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8c26]
    cbw
    add ax, strict word 0xffc8
    TRR 0x8b, si, ax
L_09bf:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7064]
    or ax, word [es:bx - 0x7062]
    jne short L_09d8
    jmp near L_0afa
L_09d8:
    push word [0x8f96]
    push word [0x8f94]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [0x7c0], dx
    mov word [0x7be], ax
    les bx, [0x8f94]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push word [0x7c0]
    push word [0x7be]
    push cs
    call L_0761
    add sp, 8
    mov word [0x7c4], dx
    mov word [0x7c2], ax
    push word [0x8f96]
    push word [0x8f94]
    call 0x134c:0x002a   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7062]
    push word [es:bx - 0x7064]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [0x7c8], dx
    mov word [0x7c6], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:bx - 0x7064]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push word [0x7c8]
    push word [0x7c6]
    push cs
    call L_0761
    add sp, 8
    mov word [0x7cc], dx
    mov word [0x7ca], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7062]
    push word [es:bx - 0x7064]
    call 0x134c:0x002a   ; [reloc]
    add sp, 4
    push word [0x8f9a]
    push word [0x8f98]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [0x7d0], dx
    mov word [0x7ce], ax
    push word [0x8f9a]
    push word [0x8f98]
    call 0x134c:0x002a   ; [reloc]
    add sp, 4
    push word [0x7c4]
    call 0x0000:0x026c   ; [reloc]
    add sp, 2
    TRR 0x0b, ax, ax
    jne short L_0add
    mov word [0x7c4], 0
    mov word [0x7c2], 0
    push 0x82
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
    jmp short L_0afa
L_0add:
    push word [0x7d0]
    push word [0x7ce]
    push word [0x7cc]
    push word [0x7ca]
    call 0x12a6:0x00ca   ; [reloc]
    add sp, 8
    mov byte [0x7ac], 1
L_0afa:
    pop si
    pop bp
    retf
L_0afd:
    push bp
    TRR 0x8b, bp, sp
    push si
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov dx, 0x7f
    imul dx
    mov bx, 0xd2
    TRR 0x33, dx, dx
    div bx
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_0b1b
    TRR 0x33, si, si
L_0b1b:
    cmp si, 0x7f
    jle short L_0b23
    mov si, 0x7f
L_0b23:
    mov ax, 0x7f
    TRR 0x2b, ax, si
    pop si
    pop bp
    retf
