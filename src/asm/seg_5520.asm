; reconstructed from STRONG.EXE flat seg 5520 (5091 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov di, word [bp + 6]
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    mov word [bp - 4], ax
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 6], ax
    TRR 0x8b, ax, di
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
    mov si, word [es:bx + 0x12e]
    push word [bp - 6]
    push word [bp - 4]
    call 0x12ef:0x0061   ; [reloc]
    add sp, 4
    mov ah, 0
    cmp ax, strict word 3
    je short L_0086
    cmp ax, strict word 4
    je short L_0092
    jmp short L_0094
    db 0xeb,0x0e
L_0086:
    TRR 0x8b, ax, si
    TRR 0x03, ax, si
    TRR 0x03, ax, si
    sar ax, 1
    TRR 0x8b, si, ax
    jmp short L_0094
L_0092:
    shl si, 1
L_0094:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    je short L_00d2
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 8
    je short L_00d2
    add si, 5
L_00d2:
    TRR 0x8b, ax, si
    pop di
    pop si
    leave
    retf
L_00d8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    mov al, byte [0x648e]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_00ec
    jmp near L_03b9
L_00ec:
    mov byte [0x648e], 0
    push -9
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
    mov word [bp - 0xa], 0
    jmp near L_0240
L_011b:
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0155
    jmp near L_023d
L_0155:
    cmp word [bp - 4], 3
    jne short L_0162
    mov word [bp - 0x14], 0xf
    jmp short L_0174
L_0162:
    cmp word [bp - 4], 0xb
    jne short L_016f
    mov word [bp - 0x14], 8
    jmp short L_0174
L_016f:
    mov word [bp - 0x14], 5
L_0174:
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 8], ax
    mov ax, word [bp - 0x14]
    shl ax, 1
    mov dx, word [bp - 6]
    TRR 0x2b, dx, ax
    push dx
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    add ax, strict word 0xfffe
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0x14]
    shl ax, 1
    mov dx, word [bp - 6]
    TRR 0x03, dx, ax
    push dx
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    inc ax
    mov word [bp - 0xe], ax
    cmp word [bp - 0xc], 0
    jge short L_01e4
    mov word [bp - 0xc], 0
L_01e4:
    cmp word [bp - 0xe], 0x94
    jl short L_01f0
    mov word [bp - 0xe], 0x93
L_01f0:
    mov ax, word [bp - 8]
    sub ax, word [bp - 0x14]
    mov word [bp - 0x10], ax
    mov ax, word [bp - 8]
    add ax, word [bp - 0x14]
    mov word [bp - 0x12], ax
    cmp word [bp - 0x10], 0
    jge short L_020d
    mov word [bp - 0x10], 0
L_020d:
    cmp word [bp - 0x12], 0x3c
    jl short L_0218
    mov word [bp - 0x12], 0x3b
L_0218:
    push 8
    push word [bp - 0x12]
    push word [bp - 0xe]
    push word [bp - 0x10]
    push word [bp - 0xc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0b]
    push word [es:0x8a09]
    call 0x12a6:0x008e   ; [reloc]
    add sp, 0xe
L_023d:
    inc word [bp - 0xa]
L_0240:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 0xa]
    jbe short L_0251
    jmp near L_011b
L_0251:
    mov word [bp - 0xa], 0xf8
    jmp near L_03a8
L_0259:
    mov ax, word [bp - 0xa]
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
    cmp word [es:bx + 0x12e], 0
    jne short L_0289
    jmp near L_03a5
L_0289:
    mov ax, word [bp - 0xa]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_02ad
    jmp near L_03a5
L_02ad:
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
    je short L_02ce
    jmp near L_03a5
L_02ce:
    push word [bp - 0xa]
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 0x14], ax
    mov ax, word [bp - 0xa]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    mov word [bp - 6], ax
    mov ax, word [bp - 0xa]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 8], ax
    mov ax, word [bp - 0x14]
    shl ax, 1
    mov dx, word [bp - 6]
    TRR 0x2b, dx, ax
    push dx
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    add ax, strict word 0xfffe
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0x14]
    shl ax, 1
    mov dx, word [bp - 6]
    TRR 0x03, dx, ax
    push dx
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    inc ax
    mov word [bp - 0xe], ax
    cmp word [bp - 0xc], 0
    jge short L_034c
    mov word [bp - 0xc], 0
L_034c:
    cmp word [bp - 0xe], 0x94
    jl short L_0358
    mov word [bp - 0xe], 0x93
L_0358:
    mov ax, word [bp - 8]
    sub ax, word [bp - 0x14]
    mov word [bp - 0x10], ax
    mov ax, word [bp - 8]
    add ax, word [bp - 0x14]
    mov word [bp - 0x12], ax
    cmp word [bp - 0x10], 0
    jge short L_0375
    mov word [bp - 0x10], 0
L_0375:
    cmp word [bp - 0x12], 0x3c
    jl short L_0380
    mov word [bp - 0x12], 0x3b
L_0380:
    push 8
    push word [bp - 0x12]
    push word [bp - 0xe]
    push word [bp - 0x10]
    push word [bp - 0xc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0b]
    push word [es:0x8a09]
    call 0x12a6:0x008e   ; [reloc]
    add sp, 0xe
L_03a5:
    inc word [bp - 0xa]
L_03a8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    cmp ax, word [bp - 0xa]
    jbe short L_03b9
    jmp near L_0259
L_03b9:
    pop di
    pop si
    leave
    retf
L_03bd:
    push bp
    TRR 0x8b, bp, sp
    push si
    call 0x130c:0x004d   ; [reloc]
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_03d2
    jmp near L_0684
L_03d2:
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x8b, si, ax
    jmp short L_03e2
L_03db:
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x8b, si, ax
L_03e2:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_03db
    TRR 0x8b, ax, si
    cmp ax, 0x4900
    jne short L_03f5
    jmp near L_059d
L_03f5:
    ja short L_045b
    cmp ax, 0x2348
    jne short L_03ff
    jmp near L_066e
L_03ff:
    ja short L_0431
    cmp ax, 0x1655
    jne short L_0409
    jmp near L_0677
L_0409:
    ja short L_041e
    cmp ax, 0x1352
    jne short L_0413
    jmp near L_0665
L_0413:
    cmp ax, 0x1372
    jne short L_041b
    jmp near L_0665
L_041b:
    jmp near L_0680
L_041e:
    cmp ax, 0x1675
    jne short L_0426
    jmp near L_0677
L_0426:
    cmp ax, 0x1c0d
    jne short L_042e
    jmp near L_04c5
L_042e:
    jmp near L_0680
L_0431:
    cmp ax, 0x4737
    jne short L_0439
    jmp near L_05cf
L_0439:
    ja short L_044e
    cmp ax, 0x2368
    jne short L_0443
    jmp near L_066e
L_0443:
    cmp ax, 0x4700
    jne short L_044b
    jmp near L_05cf
L_044b:
    jmp near L_0680
L_044e:
    cmp ax, 0x4800
    je short L_04cf
    cmp ax, 0x4838
    je short L_04cf
    jmp near L_0680
L_045b:
    cmp ax, 0x4f00
    jne short L_0463
    jmp near L_0633
L_0463:
    ja short L_0495
    cmp ax, 0x4b34
    jne short L_046d
    jmp near L_0501
L_046d:
    ja short L_0482
    cmp ax, 0x4939
    jne short L_0477
    jmp near L_059d
L_0477:
    cmp ax, 0x4b00
    jne short L_047f
    jmp near L_0501
L_047f:
    jmp near L_0680
L_0482:
    cmp ax, 0x4d00
    jne short L_048a
    jmp near L_0568
L_048a:
    cmp ax, 0x4d36
    jne short L_0492
    jmp near L_0568
L_0492:
    jmp near L_0680
L_0495:
    cmp ax, 0x5032
    jne short L_049d
    jmp near L_052f
L_049d:
    ja short L_04b2
    cmp ax, 0x4f31
    jne short L_04a7
    jmp near L_0633
L_04a7:
    cmp ax, 0x5000
    jne short L_04af
    jmp near L_052f
L_04af:
    jmp near L_0680
L_04b2:
    cmp ax, 0x5100
    jne short L_04ba
    jmp near L_05fd
L_04ba:
    cmp ax, 0x5133
    jne short L_04c2
    jmp near L_05fd
L_04c2:
    jmp near L_0680
L_04c5:
    les bx, [bp + 0xe]
    mov byte [es:bx], 1
    jmp near L_0684
L_04cf:
    les bx, [bp + 0xa]
    cmp word [es:bx], 0xa
    jle short L_04e2
    les bx, [bp + 0xa]
    sub word [es:bx], 3
    jmp near L_0684
L_04e2:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    sub ax, strict word 7
    mov bx, 3
    TRR 0x33, dx, dx
    div bx
    add dx, 7
    les bx, [bp + 0xa]
    mov word [es:bx], dx
    jmp near L_0684
    db 0xe9,0x83,0x01
L_0501:
    les bx, [bp + 6]
    cmp word [es:bx], 0x14
    jle short L_0514
    les bx, [bp + 6]
    sub word [es:bx], 8
    jmp near L_0684
L_0514:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    sub ax, strict word 0xc
    and ax, strict word 7
    add ax, strict word 0xc
    les bx, [bp + 6]
    mov word [es:bx], ax
    jmp near L_0684
    db 0xe9,0x55,0x01
L_052f:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    add ax, strict word 3
    cmp ax, 0x96
    jge short L_0547
    les bx, [bp + 0xa]
    add word [es:bx], 3
    jmp near L_0684
L_0547:
    les bx, [bp + 0xa]
    mov ax, 0x96
    sub ax, word [es:bx]
    mov bx, 3
    TRR 0x33, dx, dx
    div bx
    mov ax, 0x96
    TRR 0x2b, ax, dx
    les bx, [bp + 0xa]
    mov word [es:bx], ax
    jmp near L_0684
    db 0xe9,0x1c,0x01
L_0568:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    add ax, strict word 8
    cmp ax, 0xde
    jge short L_0580
    les bx, [bp + 6]
    add word [es:bx], 8
    jmp near L_0684
L_0580:
    les bx, [bp + 6]
    mov ax, 0xde
    sub ax, word [es:bx]
    and ax, strict word 7
    mov dx, 0xde
    TRR 0x2b, dx, ax
    les bx, [bp + 6]
    mov word [es:bx], dx
    jmp near L_0684
    db 0xe9,0xe7,0x00
L_059d:
    les bx, [bp + 0xa]
    cmp word [es:bx], 0x1f
    jle short L_05b0
    les bx, [bp + 0xa]
    sub word [es:bx], 0x18
    jmp near L_0684
L_05b0:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    sub ax, strict word 7
    mov bx, 3
    TRR 0x33, dx, dx
    div bx
    add dx, 7
    les bx, [bp + 0xa]
    mov word [es:bx], dx
    jmp near L_0684
    db 0xe9,0xb5,0x00
L_05cf:
    les bx, [bp + 6]
    cmp word [es:bx], 0x2c
    jle short L_05e2
    les bx, [bp + 6]
    sub word [es:bx], 0x20
    jmp near L_0684
L_05e2:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    sub ax, strict word 0xc
    and ax, strict word 7
    add ax, strict word 0xc
    les bx, [bp + 6]
    mov word [es:bx], ax
    jmp near L_0684
    db 0xe9,0x87,0x00
L_05fd:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    add ax, strict word 0x18
    cmp ax, 0x96
    jge short L_0614
    les bx, [bp + 0xa]
    add word [es:bx], 0x18
    jmp short L_0684
L_0614:
    les bx, [bp + 0xa]
    mov ax, 0x96
    sub ax, word [es:bx]
    mov bx, 3
    TRR 0x33, dx, dx
    div bx
    mov ax, 0x96
    TRR 0x2b, ax, dx
    les bx, [bp + 0xa]
    mov word [es:bx], ax
    jmp short L_0684
    db 0xeb,0x51
L_0633:
    les bx, [bp + 6]
    mov ax, word [es:bx]
    add ax, strict word 0x20
    cmp ax, 0xde
    jge short L_064a
    les bx, [bp + 6]
    add word [es:bx], 0x20
    jmp short L_0684
L_064a:
    les bx, [bp + 6]
    mov ax, 0xde
    sub ax, word [es:bx]
    and ax, strict word 7
    mov dx, 0xde
    TRR 0x2b, dx, ax
    les bx, [bp + 6]
    mov word [es:bx], dx
    jmp short L_0684
    db 0xeb,0x1f
L_0665:
    les bx, [bp + 0xe]
    mov byte [es:bx], 3
    jmp short L_0684
L_066e:
    les bx, [bp + 0xe]
    mov byte [es:bx], 4
    jmp short L_0684
L_0677:
    les bx, [bp + 0xe]
    mov byte [es:bx], 2
    jmp short L_0684
L_0680:
    mov al, 1
    jmp short L_0686
L_0684:
    mov al, 0
L_0686:
    pop si
    pop bp
    retf
L_0689:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1a8
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06a4
    jmp near L_10d1
L_06a4:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    mov byte [bp - 0x3a], al
    cmp byte [bp - 0x3a], 0xff
    jne short L_06cf
    jmp near L_10d1
L_06cf:
    mov al, byte [bp - 0x3a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 0x3b], al
    cmp byte [bp - 0x3b], 0xff
    jne short L_06f3
    jmp near L_10d1
L_06f3:
    mov al, byte [bp - 0x3a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    mov al, byte [bp - 0x3b]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x109]
    push word [es:bx + 0x107]
    push ds
    push 0x648f
    push ss
    lea ax, [bp - 0x130]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_0741:
    push ss
    lea ax, [bp - 0x2e]
    push ax
    push ss
    lea ax, [bp - 0x2c]
    push ax
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    jne short L_0741
    jmp short L_075e
L_0759:
    call 0x12bb:0x007a   ; [reloc]
L_075e:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0759
    push 0xa
    push 0x1410   ; [reloc]
    push 0x440
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov word [bp - 0xc], 0xa000
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 0x96
    push 0xde
    push 7
    push 0xc
    push 0xa000
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov word [bp - 0x16], dx
    mov word [bp - 0x18], ax
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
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
    mov ax, word [bp - 0x2c]
    mov word [bp - 0x28], ax
    mov ax, word [bp - 0x2e]
    mov word [bp - 0x2a], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x9010]
    shl ax, 1
    add ax, strict word 0xc
    sub ax, strict word 5
    mov word [bp - 0x34], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x900e]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 7
    dec dx
    add dx, 2
    mov word [bp - 0x36], dx
    mov word [bp - 0x30], 0xffff
    mov word [bp - 0x32], 0xffff
    mov byte [bp - 0x39], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8baf], 0
L_0842:
    push ss
    lea ax, [bp - 0x39]
    push ax
    push ss
    lea ax, [bp - 0x36]
    push ax
    push ss
    lea ax, [bp - 0x34]
    push ax
    push cs
    call L_03bd
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_085f
    jmp near L_1054
L_085f:
    mov ax, word [bp - 0x34]
    cmp ax, word [bp - 0x30]
    jne short L_086f
    mov ax, word [bp - 0x36]
    cmp ax, word [bp - 0x32]
    je short L_08ec
L_086f:
    mov ax, word [bp - 0x34]
    mov word [bp - 0x30], ax
    mov ax, word [bp - 0x34]
    mov word [bp - 0x1a], ax
    mov ax, word [bp - 0x36]
    mov word [bp - 0x32], ax
    mov ax, word [bp - 0x36]
    mov word [bp - 0x1c], ax
    mov ax, word [bp - 6]
    mov word [bp - 0xc], ax
    push word [bp - 6]
    push 0x8cc
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0
    push ss
    lea ax, [bp - 0x14]
    push ax
    mov ax, word [bp - 0x36]
    add ax, strict word 0xfffb
    push ax
    mov ax, word [bp - 0x34]
    add ax, strict word 0xfffa
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8bac]
    push word [es:0x8baa]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
L_08ec:
    mov al, byte [bp - 0x39]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_090a
    push ss
    lea ax, [bp - 0x2e]
    push ax
    push ss
    lea ax, [bp - 0x2c]
    push ax
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    mov byte [bp - 0x39], al
L_090a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_091a
    jmp near L_1054
L_091a:
    mov ax, word [bp - 0x2c]
    cmp ax, word [bp - 0x28]
    jne short L_092a
    mov ax, word [bp - 0x2e]
    cmp ax, word [bp - 0x2a]
    je short L_0942
L_092a:
    mov ax, word [bp - 0x2c]
    mov word [bp - 0x28], ax
    mov ax, word [bp - 0x2c]
    mov word [bp - 0x1a], ax
    mov ax, word [bp - 0x2e]
    mov word [bp - 0x2a], ax
    mov ax, word [bp - 0x2e]
    mov word [bp - 0x1c], ax
L_0942:
    mov al, byte [bp - 0x39]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_094e
    jmp near L_0842
L_094e:
    cmp word [bp - 0x1a], 0xc
    jge short L_0957
    jmp near L_1054
L_0957:
    cmp word [bp - 0x1a], 0xde
    jle short L_0961
    jmp near L_1054
L_0961:
    cmp word [bp - 0x1c], 7
    jge short L_096a
    jmp near L_1054
L_096a:
    cmp word [bp - 0x1c], 0x96
    jle short L_0974
    jmp near L_1054
L_0974:
    push ss
    lea ax, [bp - 0x2e]
    push ax
    push ss
    lea ax, [bp - 0x2c]
    push ax
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    jne short L_0974
    mov word [bp - 0x24], 0xffff
    mov word [bp - 0x26], 0xffff
    mov di, word [bp - 0x1a]
    mov ax, word [bp - 0x1c]
    mov word [bp - 0x1e], ax
    mov byte [bp - 0x39], 0
L_09a1:
    push ss
    lea ax, [bp - 0x39]
    push ax
    push ss
    lea ax, [bp - 0x36]
    push ax
    push ss
    lea ax, [bp - 0x34]
    push ax
    push cs
    call L_03bd
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_09be
    jmp near L_1054
L_09be:
    mov ax, word [bp - 0x34]
    cmp ax, word [bp - 0x30]
    jne short L_09ce
    mov ax, word [bp - 0x36]
    cmp ax, word [bp - 0x32]
    je short L_09e3
L_09ce:
    mov ax, word [bp - 0x34]
    mov word [bp - 0x30], ax
    mov di, word [bp - 0x34]
    mov ax, word [bp - 0x36]
    mov word [bp - 0x32], ax
    mov ax, word [bp - 0x36]
    mov word [bp - 0x1e], ax
L_09e3:
    cmp di, 0xc
    jge short L_09eb
    mov di, 0xc
L_09eb:
    cmp di, 0xde
    jle short L_09f4
    mov di, 0xde
L_09f4:
    cmp word [bp - 0x1e], 7
    jge short L_09ff
    mov word [bp - 0x1e], 7
L_09ff:
    cmp word [bp - 0x1e], 0x96
    jle short L_0a0b
    mov word [bp - 0x1e], 0x96
L_0a0b:
    cmp word [bp - 0x24], di
    jne short L_0a1b
    mov ax, word [bp - 0x26]
    cmp ax, word [bp - 0x1e]
    jne short L_0a1b
    jmp near L_0c83
L_0a1b:
    mov ax, word [bp - 6]
    mov word [bp - 0xc], ax
    push word [bp - 6]
    push 0x8cc
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push word [bp - 6]
    push 0xff
    push word [bp - 0x1c]
    push di
    push word [bp - 0x1c]
    push word [bp - 0x1a]
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    push word [bp - 6]
    push 0xff
    push word [bp - 0x1e]
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    push word [bp - 0x1a]
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    push word [bp - 6]
    push 0xff
    push word [bp - 0x1e]
    push di
    push word [bp - 0x1c]
    push di
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    push word [bp - 6]
    push 0xff
    push word [bp - 0x1e]
    push di
    push word [bp - 0x1e]
    push word [bp - 0x1a]
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
    mov ax, word [bp - 0x1e]
    add ax, strict word 0xfff7
    mov bx, 3
    cwd
    idiv bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x900e]
    mov word [bp - 0x26], ax
    TRR 0x8b, ax, di
    sub ax, strict word 0xc
    shr ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x9010]
    TRR 0x03, dx, ax
    add dx, 2
    and dx, 0xfffc
    mov word [bp - 0x24], dx
    mov ax, word [bp - 0x1c]
    add ax, strict word 0xfff7
    mov bx, 3
    cwd
    idiv bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x900e]
    mov word [bp - 0x22], ax
    mov ax, word [bp - 0x1a]
    sub ax, strict word 0xc
    shr ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x9010]
    TRR 0x03, dx, ax
    add dx, 2
    and dx, 0xfffc
    mov word [bp - 0x20], dx
    mov ax, word [bp - 0x24]
    cmp ax, word [bp - 0x20]
    jge short L_0b39
    mov ax, word [bp - 0x24]
    mov word [bp - 0xa], ax
    mov ax, word [bp - 0x20]
    mov word [bp - 0x24], ax
    mov ax, word [bp - 0xa]
    mov word [bp - 0x20], ax
L_0b39:
    mov ax, word [bp - 0x26]
    cmp ax, word [bp - 0x22]
    jge short L_0b53
    mov ax, word [bp - 0x26]
    mov word [bp - 0xa], ax
    mov ax, word [bp - 0x22]
    mov word [bp - 0x26], ax
    mov ax, word [bp - 0xa]
    mov word [bp - 0x22], ax
L_0b53:
    mov word [bp - 8], 0
    TRR 0x33, si, si
    jmp near L_0beb
L_0b5d:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp - 0x3a]
    jne short L_0bea
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    cmp ax, word [bp - 0x20]
    jb short L_0bea
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    cmp ax, word [bp - 0x24]
    ja short L_0bea
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 0x22]
    jb short L_0bea
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 0x26]
    ja short L_0bea
    inc word [bp - 8]
L_0bea:
    inc si
L_0beb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0bfa
    jmp near L_0b5d
L_0bfa:
    call 0x12c4:0x0048   ; [reloc]
    push 0xa000
    push 3
    push 0x43
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0x3a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x1a8]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push word [bp - 8]
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x3b]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x141]
    push word [es:bx + 0x13f]
    push word [bp - 8]
    push ds
    push 0x64b8
    push ss
    lea ax, [bp - 0x130]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x16
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0c83:
    mov word [bp - 0x24], di
    mov ax, word [bp - 0x1e]
    mov word [bp - 0x26], ax
    mov al, byte [bp - 0x39]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0caa
    push ss
    lea ax, [bp - 0x2e]
    push ax
    push ss
    lea ax, [bp - 0x2c]
    push ax
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    mov byte [bp - 0x39], al
L_0caa:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_0cba
    jmp near L_1054
L_0cba:
    mov ax, word [bp - 0x2c]
    cmp ax, word [bp - 0x28]
    jne short L_0cca
    mov ax, word [bp - 0x2e]
    cmp ax, word [bp - 0x2a]
    je short L_0cdf
L_0cca:
    mov ax, word [bp - 0x2c]
    mov word [bp - 0x28], ax
    mov di, word [bp - 0x2c]
    mov ax, word [bp - 0x2e]
    mov word [bp - 0x2a], ax
    mov ax, word [bp - 0x2e]
    mov word [bp - 0x1e], ax
L_0cdf:
    mov al, byte [bp - 0x39]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ceb
    jmp near L_09a1
L_0ceb:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    cmp di, 0xc
    jge short L_0d01
    jmp near L_1054
L_0d01:
    cmp di, 0xde
    jle short L_0d0a
    jmp near L_1054
L_0d0a:
    cmp word [bp - 0x1e], 7
    jge short L_0d13
    jmp near L_1054
L_0d13:
    cmp word [bp - 0x1e], 0x96
    jle short L_0d1d
    jmp near L_1054
L_0d1d:
    mov ax, word [bp - 0x1e]
    add ax, strict word 0xfff7
    mov bx, 3
    cwd
    idiv bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x900e]
    mov word [bp - 0x26], ax
    TRR 0x8b, ax, di
    sub ax, strict word 0xc
    shr ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x9010]
    TRR 0x03, dx, ax
    add dx, 2
    and dx, 0xfffc
    mov word [bp - 0x24], dx
    mov ax, word [bp - 0x1c]
    add ax, strict word 0xfff7
    mov bx, 3
    cwd
    idiv bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x900e]
    mov word [bp - 0x22], ax
    mov ax, word [bp - 0x1a]
    sub ax, strict word 0xc
    shr ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x9010]
    TRR 0x03, dx, ax
    add dx, 2
    and dx, 0xfffc
    mov word [bp - 0x20], dx
    mov ax, word [bp - 0x20]
    cmp ax, word [bp - 0x24]
    jle short L_0da2
    mov ax, word [bp - 0x20]
    mov word [bp - 0xa], ax
    mov ax, word [bp - 0x24]
    mov word [bp - 0x20], ax
    mov ax, word [bp - 0xa]
    mov word [bp - 0x24], ax
L_0da2:
    mov ax, word [bp - 0x22]
    cmp ax, word [bp - 0x26]
    jle short L_0dbc
    mov ax, word [bp - 0x22]
    mov word [bp - 0xa], ax
    mov ax, word [bp - 0x26]
    mov word [bp - 0x22], ax
    mov ax, word [bp - 0xa]
    mov word [bp - 0x26], ax
L_0dbc:
    push 5
    push 0
    push ss
    lea ax, [bp - 0x40]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 8], 0
    TRR 0x33, si, si
    jmp near L_0ec1
L_0dd7:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp - 0x3a]
    je short L_0df6
    jmp near L_0ec0
L_0df6:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    cmp ax, word [bp - 0x20]
    jae short L_0e14
    jmp near L_0ec0
L_0e14:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    cmp ax, word [bp - 0x24]
    jbe short L_0e32
    jmp near L_0ec0
L_0e32:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 0x22]
    jb short L_0ec0
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 0x26]
    ja short L_0ec0
    cmp byte [bp - 0x39], 2
    jb short L_0e84
    push ss
    lea ax, [bp - 0x40]
    push ax
    push si
    mov al, byte [bp - 0x39]
    push ax
    nop
    push cs
    call L_12ce
    add sp, 8
    jmp short L_0ebd
L_0e84:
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
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_10d5
    add sp, 6
L_0ebd:
    inc word [bp - 8]
L_0ec0:
    inc si
L_0ec1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0ed0
    jmp near L_0dd7
L_0ed0:
    mov word [bp - 0x38], 0
    jmp short L_0ef3
L_0ed7:
    lea ax, [bp - 0x40]
    mov bx, word [bp - 0x38]
    TRR 0x03, bx, ax
    cmp byte [ss:bx], 0
    je short L_0ef0
    push word [bp - 0x38]
    call 0x13d5:0x002f   ; [reloc]
    add sp, 2
L_0ef0:
    inc word [bp - 0x38]
L_0ef3:
    cmp word [bp - 0x38], 4
    jle short L_0ed7
    call 0x12ef:0x0039   ; [reloc]
    call 0x12c4:0x0048   ; [reloc]
    cmp byte [bp - 0x39], 1
    jne short L_0f51
    push word [bp - 8]
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x3b]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x141]
    push word [es:bx + 0x13f]
    push word [bp - 8]
    push ds
    push 0x6522
    push ss
    lea ax, [bp - 0x130]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp near L_1037
L_0f51:
    cmp byte [bp - 0x39], 2
    jne short L_0f9f
    push word [bp - 8]
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x3b]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x141]
    push word [es:bx + 0x13f]
    push word [bp - 8]
    push ds
    push 0x6543
    push ss
    lea ax, [bp - 0x130]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp near L_1037
L_0f9f:
    cmp byte [bp - 0x39], 3
    jne short L_0fec
    push word [bp - 8]
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x3b]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x141]
    push word [es:bx + 0x13f]
    push word [bp - 8]
    push ds
    push 0x6557
    push ss
    lea ax, [bp - 0x130]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_1037
L_0fec:
    cmp byte [bp - 0x39], 4
    jne short L_1037
    push word [bp - 8]
    call 0x13d5:0x0039   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x3b]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x141]
    push word [es:bx + 0x13f]
    push word [bp - 8]
    push ds
    push 0x6568
    push ss
    lea ax, [bp - 0x130]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_1037:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    shl ax, 1
    add ax, strict word 0x24
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    jmp short L_106e
L_1054:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ds
    push 0x6577
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_106e:
    mov ax, word [bp - 6]
    mov word [bp - 0xc], ax
    push word [bp - 6]
    push 0x8cc
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_10d1:
    pop di
    pop si
    leave
    retf
L_10d5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    mov di, word [bp + 8]
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp short L_1146
L_10ef:
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x3b, ax, di
    jne short L_1145
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    cmp ax, word [bp + 0xa]
    jne short L_1145
    push 0x13
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    jmp short L_1152
L_1145:
    inc si
L_1146:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x881], si
    ja short L_10ef
L_1152:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x881], si
    ja short L_1173
    push 0x13
    push 0x1410   ; [reloc]
    push 0x86e
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
L_1173:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov word [bp - 0x14], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov word [bp - 0x12], ax
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f88]
    mov dl, byte [bp + 6]
    mov dh, 0
    lea bx, [bp - 0x10]
    TRR 0x03, dx, bx
    TRR 0x8b, bx, dx
    mov byte [ss:bx], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    mov dl, byte [bp + 6]
    mov dh, 0
    lea bx, [bp - 0xb]
    TRR 0x03, dx, bx
    TRR 0x8b, bx, dx
    mov byte [ss:bx], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x881], si
    ja short L_122b
    push 0x13
    push ss
    lea ax, [bp - 0x14]
    push ax
    push 0x1410   ; [reloc]
    push 0x86e
    call 0x0000:0x25f6   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, ax
    jne short L_11f3
    jmp near L_12ca
L_11f3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x881], 0x12c
    jae short L_1204
    jmp near L_1293
L_1204:
    push 0x1631
    push 0x7f8   ; [reloc]
    db 0x68,0x13,0x00   ; push 0x13
    push 0x7f8   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x881], 0x12b
    jmp short L_1293
    db 0xeb,0x68
L_122b:
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x881]
    jae short L_1270
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x881]
    TRR 0x2b, ax, si
    dec ax
    mov dx, 0x13
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    add ax, strict word 0x13
    push 0x7f8   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_1270:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec word [es:0x881]
    push 0x13
    push ss
    lea ax, [bp - 0x14]
    push ax
    push 0x1410   ; [reloc]
    push 0x86e
    call 0x0000:0x25f6   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, ax
    je short L_12ca
L_1293:
    mov word [bp - 0x14], di
    mov ax, word [bp + 0xa]
    mov word [bp - 0x12], ax
    push 0x13
    push ss
    lea ax, [bp - 0x14]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x881]
    mov dx, 0x13
    imul dx
    add ax, strict word 0
    push 0x7f8   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x881]
L_12ca:
    pop di
    pop si
    leave
    retf
L_12ce:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and byte [es:bx + 0x33], 0xf8
    cmp byte [bp + 6], 2
    jne short L_12f9
    jmp near L_13e0
L_12f9:
    cmp byte [bp + 6], 3
    jne short L_132d
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or byte [es:bx + 0x33], 1
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0
    push 0
    push si
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
    jmp near L_13e0
L_132d:
    cmp byte [bp + 6], 4
    je short L_1336
    jmp near L_13e0
L_1336:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or byte [es:bx + 0x33], 2
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    mov word [es:bx + 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    mov word [es:bx + 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and byte [es:bx + 0x33], 0xfa
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0
    push 0
    push si
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
L_13e0:
    pop si
    leave
    retf
