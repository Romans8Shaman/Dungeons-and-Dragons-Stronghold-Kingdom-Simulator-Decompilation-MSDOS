; reconstructed from STRONG.EXE flat seg 20bf (2799 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 0xe]
    mov di, word [bp + 0x10]
    jmp short L_002a
L_000d:
    push si
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    add word [bp + 0xa], si
    add word [bp + 6], 0x140
L_002a:
    TRR 0x8b, ax, di
    dec di
    TRR 0x0b, ax, ax
    jne short L_000d
    pop di
    pop si
    pop bp
    retf
L_0035:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1ee
    push si
    push di
    mov si, 0x140
    mov word [bp - 0xa], 0
    jmp short L_0060
L_0048:
    cmp word [bp - 0xa], 0xc8
    jne short L_0059
    push 1
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0059:
    inc word [bp - 0xa]
    add si, 0x140
L_0060:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xff
    jne short L_0048
    cmp word [bp - 0xa], 0
    jne short L_0079
    push 1
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0079:
    TRR 0x33, si, si
    mov word [bp - 0xc], 0
    mov word [bp - 0xe], 0
    TRR 0x33, di, di
    mov word [bp - 6], 0
    jmp near L_014c
L_008f:
    cmp di, 0x140
    jb short L_00cf
    TRR 0x33, di, di
    mov ax, word [bp - 0xa]
    mov dx, 0x140
    imul dx
    add ax, word [bp - 0xe]
    add ax, 0x280
    TRR 0x8b, si, ax
    jmp short L_00bd
L_00a9:
    cmp si, 0xfa00
    jbe short L_00b9
    push 2
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_00b9:
    add si, 0x140
L_00bd:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xff
    jne short L_00a9
    mov word [bp - 0xe], si
    jmp short L_00cf
    db 0xeb,0x02
L_00cd:
    inc di
    inc si
L_00cf:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xff
    je short L_00de
    cmp di, 0x140
    jb short L_00cd
L_00de:
    cmp di, 0x140
    jae short L_008f
    mov bx, word [bp - 6]
    shl bx, 1
    lea ax, [bp - 0xce]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    add ax, 0x140
    mov word [ss:bx], ax
    mov bx, word [bp - 6]
    shl bx, 1
    lea ax, [bp - 0x18e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 0xc]
    mov word [ss:bx], ax
    inc di
    inc si
    mov word [bp - 8], 2
    jmp short L_0116
L_0111:
    inc di
    inc si
    inc word [bp - 8]
L_0116:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xff
    jne short L_0111
    cmp di, 0x140
    jb short L_012f
    push 3
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_012f:
    lea ax, [bp - 0x1ee]
    mov bx, word [bp - 6]
    TRR 0x03, bx, ax
    mov al, byte [bp - 8]
    mov byte [ss:bx], al
    mov ax, word [bp - 8]
    imul word [bp - 0xa]
    add word [bp - 0xc], ax
    inc di
    inc si
    inc word [bp - 6]
L_014c:
    cmp word [bp - 6], 0x60
    jae short L_0155
    jmp near L_008f
L_0155:
    mov ax, word [bp - 0xc]
    add ax, 0x122
    dec ax
    mov word [0x8984], 0
    mov word [0x8982], ax
    push word [0x8984]
    push word [0x8982]
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    les bx, [bp - 4]
    mov al, byte [bp - 0xa]
    mov byte [es:bx], al
    mov word [bp - 6], 0
    jmp short L_0207
L_018b:
    push word [bp - 0xa]
    lea ax, [bp - 0x1ee]
    mov bx, word [bp - 6]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    push ax
    mov bx, word [bp - 6]
    shl bx, 1
    lea ax, [bp - 0x18e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    add ax, word [ss:bx]
    add ax, 0x121
    push word [bp - 2]
    push ax
    mov bx, word [bp - 6]
    shl bx, 1
    lea ax, [bp - 0xce]
    TRR 0x03, bx, ax
    mov ax, word [bp + 6]
    add ax, word [ss:bx]
    push word [bp + 8]
    push ax
    push cs
    call L_0000
    add sp, 0xc
    mov bx, word [bp - 6]
    shl bx, 1
    lea ax, [bp - 0x18e]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    mov dx, word [bp - 6]
    shl dx, 1
    les bx, [bp - 4]
    TRR 0x03, bx, dx
    mov word [es:bx + 1], ax
    lea ax, [bp - 0x1ee]
    mov bx, word [bp - 6]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    les bx, [bp - 4]
    add bx, word [bp - 6]
    mov byte [es:bx + 0xc1], al
    inc word [bp - 6]
L_0207:
    cmp word [bp - 6], 0x60
    jae short L_0210
    jmp near L_018b
L_0210:
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    pop di
    pop si
    leave
    retf
L_021a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push 0
    push 0
    push word [bp + 6]
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    mov ax, word [bp - 8]
    or ax, word [bp - 6]
    jne short L_0247
    push 6
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0247:
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    push cs
    call L_0035
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    les bx, [bp - 8]
    push word [es:bx + 0x306]
    push word [es:bx + 0x304]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push word [bp - 6]
    push word [bp - 8]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_028c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    cmp byte [bp + 6], 0xd
    jne short L_029d
    jmp near L_04e7
L_029d:
    cmp byte [bp + 6], 0xa
    jne short L_02a6
    jmp near L_04e7
L_02a6:
    cmp byte [bp + 6], 0x1a
    jne short L_02af
    jmp near L_04e7
L_02af:
    cmp byte [bp + 6], 0x7f
    jne short L_02f5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42e]
    mov dx, 0x140
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x42c]
    add ax, 0x140
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x926a]
    push word [es:0x9268]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    jmp near L_04e7
L_02f5:
    mov al, byte [bp + 6]
    add al, 0xe0
    mov byte [bp + 6], al
    cmp byte [bp + 6], 0x60
    jbe short L_031d
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push ds
    push 0x2f5
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12a6:0x0057   ; [reloc]
    jmp near L_04e7
L_031d:
    les bx, [bp + 8]
    mov al, byte [es:bx]
    mov ah, 0
    mov word [bp - 0xa], ax
    mov al, byte [bp + 6]
    mov ah, 0
    les bx, [bp + 8]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xc1]
    mov ah, 0
    TRR 0x8b, di, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42e]
    mov dx, 0x140
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x42c]
    TRR 0x03, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x430]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 1
    les bx, [bp + 8]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 8]
    add dx, word [es:bx + 1]
    add dx, 0x121
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    cmp byte [0x2f2], 2
    jne short L_03e7
    mov word [bp - 0xc], 0
    jmp short L_03dc
L_0392:
    TRR 0x33, si, si
    jmp short L_03cd
L_0396:
    les bx, [bp - 8]
    cmp byte [es:bx], 0x9f
    je short L_03a8
    les bx, [bp - 8]
    cmp byte [es:bx], 0x9b
    jne short L_03b1
L_03a8:
    les bx, [bp - 4]
    mov byte [es:bx], 0x92
    jmp short L_03c6
L_03b1:
    les bx, [bp - 8]
    cmp byte [es:bx], 0
    je short L_03c6
    les bx, [bp - 8]
    mov al, byte [es:bx]
    les bx, [bp - 4]
    mov byte [es:bx], al
L_03c6:
    inc word [bp - 4]
    inc word [bp - 8]
    inc si
L_03cd:
    TRR 0x3b, si, di
    jl short L_0396
    mov ax, 0x140
    TRR 0x2b, ax, di
    add word [bp - 4], ax
    inc word [bp - 0xc]
L_03dc:
    mov ax, word [bp - 0xc]
    cmp ax, word [bp - 0xa]
    jb short L_0392
    jmp near L_04dd
L_03e7:
    cmp byte [0x2f2], 0
    jne short L_03f1
    jmp near L_0479
L_03f1:
    mov word [bp - 0xc], 0
    jmp short L_046f
L_03f8:
    TRR 0x33, si, si
    jmp short L_0460
L_03fc:
    les bx, [bp - 8]
    cmp byte [es:bx], 1
    jne short L_040e
    les bx, [bp - 4]
    mov byte [es:bx], 0xec
    jmp short L_0459
L_040e:
    les bx, [bp - 8]
    cmp byte [es:bx], 0xe
    jne short L_0422
    les bx, [bp - 4]
    mov al, byte [bp + 0xc]
    mov byte [es:bx], al
    jmp short L_0459
L_0422:
    les bx, [bp - 8]
    cmp byte [es:bx], 0xe4
    jb short L_0444
    les bx, [bp - 8]
    cmp byte [es:bx], 0xe7
    ja short L_0444
    les bx, [bp - 8]
    mov al, byte [es:bx]
    or al, 0x10
    les bx, [bp - 4]
    mov byte [es:bx], al
    jmp short L_0459
L_0444:
    les bx, [bp - 8]
    cmp byte [es:bx], 0
    je short L_0459
    les bx, [bp - 8]
    mov al, byte [es:bx]
    les bx, [bp - 4]
    mov byte [es:bx], al
L_0459:
    inc word [bp - 4]
    inc word [bp - 8]
    inc si
L_0460:
    TRR 0x3b, si, di
    jl short L_03fc
    mov ax, 0x140
    TRR 0x2b, ax, di
    add word [bp - 4], ax
    inc word [bp - 0xc]
L_046f:
    mov ax, word [bp - 0xc]
    cmp ax, word [bp - 0xa]
    jb short L_03f8
    jmp short L_04dd
L_0479:
    mov word [bp - 0xc], 0
    jmp short L_04d5
L_0480:
    TRR 0x33, si, si
    jmp short L_04c6
L_0484:
    les bx, [bp - 8]
    cmp byte [es:bx], 1
    jne short L_0496
    les bx, [bp - 4]
    mov byte [es:bx], 0xec
    jmp short L_04bf
L_0496:
    les bx, [bp - 8]
    cmp byte [es:bx], 0xe
    jne short L_04aa
    les bx, [bp - 4]
    mov al, byte [bp + 0xc]
    mov byte [es:bx], al
    jmp short L_04bf
L_04aa:
    les bx, [bp - 8]
    cmp byte [es:bx], 0
    je short L_04bf
    les bx, [bp - 8]
    mov al, byte [es:bx]
    les bx, [bp - 4]
    mov byte [es:bx], al
L_04bf:
    inc word [bp - 4]
    inc word [bp - 8]
    inc si
L_04c6:
    TRR 0x3b, si, di
    jl short L_0484
    mov ax, 0x140
    TRR 0x2b, ax, di
    add word [bp - 4], ax
    inc word [bp - 0xc]
L_04d5:
    mov ax, word [bp - 0xc]
    cmp ax, word [bp - 0xa]
    jb short L_0480
L_04dd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42c], di
L_04e7:
    pop di
    pop si
    leave
    retf
L_04eb:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 0xa]
    cmp dl, 0x20
    jb short L_0506
    TRR 0x8a, al, dl
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa1]
    jmp short L_0508
L_0506:
    mov al, 0
L_0508:
    pop bp
    retf
L_050a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0523
    TRR 0x33, ax, ax
    jmp near L_0630
L_0523:
    TRR 0x33, di, di
    mov word [bp - 2], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42c]
    mov word [bp - 4], ax
    TRR 0x33, si, si
    jmp short L_056c
L_053a:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0x20
    jne short L_0548
    TRR 0x8b, ax, si
    inc ax
    TRR 0x8b, di, ax
L_0548:
    TRR 0x8b, ax, si
    inc ax
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    inc si
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_04eb
    add sp, 6
    mov ah, 0
    add word [bp - 4], ax
L_056c:
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_05ad
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xa
    je short L_05ad
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0x1a
    je short L_05ad
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_04eb
    add sp, 6
    mov ah, 0
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    mov ax, word [bp + 0xe]
    inc ax
    TRR 0x3b, dx, ax
    jbe short L_053a
L_05ad:
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_05d4
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xa
    je short L_05d4
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0x20
    je short L_05d4
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0x1a
    jne short L_05d6
L_05d4:
    TRR 0x8b, di, si
L_05d6:
    TRR 0x0b, di, di
    jne short L_05dd
    mov di, word [bp - 2]
L_05dd:
    TRR 0x33, si, si
    jmp short L_05fa
L_05e1:
    mov al, byte [bp + 0x10]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    push ax
    push cs
    call L_028c
    add sp, 8
    inc si
L_05fa:
    TRR 0x3b, si, di
    jb short L_05e1
    jmp short L_0601
L_0600:
    inc di
L_0601:
    les bx, [bp + 6]
    cmp byte [es:bx + di], 0xd
    je short L_0600
    les bx, [bp + 6]
    cmp byte [es:bx + di], 0xa
    jne short L_0619
    inc di
    jmp short L_0625
    db 0xeb,0x01
L_0618:
    inc di
L_0619:
    les bx, [bp + 6]
    cmp byte [es:bx + di], 0x20
    je short L_0618
    jmp short L_0625
L_0624:
    inc di
L_0625:
    les bx, [bp + 6]
    cmp byte [es:bx + di], 0x1a
    je short L_0624
    TRR 0x8b, ax, di
L_0630:
    pop di
    pop si
    leave
    retf
L_0634:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_064d
    TRR 0x33, ax, ax
    jmp near L_06e6
L_064d:
    mov word [bp - 2], 0
    mov word [bp - 4], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:0x42c]
    TRR 0x33, si, si
    jmp short L_0686
L_0665:
    TRR 0x8b, ax, si
    inc ax
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    inc si
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa1]
    mov ah, 0
    TRR 0x03, di, ax
L_0686:
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_06bb
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0xa
    je short L_06bb
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    mov ah, 0
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa1]
    mov ah, 0
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    mov ax, word [bp + 0xe]
    inc ax
    TRR 0x3b, dx, ax
    jbe short L_0665
L_06bb:
    mov ax, word [bp - 4]
    mov word [bp - 2], ax
    TRR 0x33, si, si
    jmp short L_06de
L_06c5:
    mov al, byte [bp + 0x10]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    push ax
    push cs
    call L_028c
    add sp, 8
    inc si
L_06de:
    cmp si, word [bp - 2]
    jb short L_06c5
    mov ax, word [bp - 2]
L_06e6:
    pop di
    pop si
    leave
    retf
L_06ea:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_06fb
    TRR 0x33, ax, ax
    jmp short L_0727
L_06fb:
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_071c
L_0701:
    TRR 0x8b, ax, si
    inc si
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa1]
    mov ah, 0
    TRR 0x03, di, ax
L_071c:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0
    jne short L_0701
    TRR 0x8b, ax, di
L_0727:
    pop di
    pop si
    pop bp
    retf
L_072b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8baf], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e1], 0
    je short L_075d
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], 1
    jmp short L_0761
L_075d:
    mov byte [bp - 2], 0
L_0761:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x43a]
    mov byte [bp - 1], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x43a], 0
L_0778:
    call 0x12bb:0x0034   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0778
L_0781:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [0x8988]
    jne short L_079e
    cmp dx, word [0x8986]
    je short L_07bb
L_079e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x8988], ax
    mov word [0x8986], dx
    call 0x12bb:0x0020   ; [reloc]
L_07bb:
    call 0x12bb:0x0034   ; [reloc]
    mov byte [bp - 3], al
    cmp byte [bp - 3], 0
    jne short L_07e5
    push word [0x898c]
    push word [0x898a]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    cmp dx, word [bp + 8]
    jb short L_0781
    jne short L_07e5
    cmp ax, word [bp + 6]
    jb short L_0781
L_07e5:
    cmp byte [bp - 2], 0
    je short L_07f9
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_07f9:
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x43a], dl
    mov al, byte [bp - 3]
    leave
    retf
L_080b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8baf], 0
    call 0x12f8:0x0043   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0853
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x898c], ax
    mov word [0x898a], dx
    mov al, byte [bp + 6]
    mov ah, 0
    cwd
    push dx
    push ax
    push cs
    call L_072b
    add sp, 4
    mov al, 0
    jmp near L_08ed
L_0853:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e1], 0
    je short L_0874
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], 1
    jmp short L_087a
L_0874:
    mov byte [bp - 2], 0
    jmp short L_087a
L_087a:
    call 0x12bb:0x0034   ; [reloc]
    TRR 0x0a, al, al
    jne short L_087a
    jmp short L_08cd
L_0885:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [0x8988]
    jne short L_08a2
    cmp dx, word [0x8986]
    je short L_08bf
L_08a2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x8988], ax
    mov word [0x8986], dx
    call 0x12bb:0x0020   ; [reloc]
L_08bf:
    call 0x12bb:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    jne short L_08d6
L_08cd:
    call 0x12f8:0x0043   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0885
L_08d6:
    cmp byte [bp - 2], 0
    je short L_08ea
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_08ea:
    mov al, byte [bp - 1]
L_08ed:
    leave
    retf
L_08ef:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 0xa]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_0927
    cmp di, 0xa000
    jne short L_090d
    jmp near L_09f1
L_090d:
    push di
    push 0xa000
    push 0xc7
    push 0xcf
    push 0x9c
    push 0x1d
    call 0x12a6:0x0043   ; [reloc]
    add sp, 0xc
    jmp near L_09f1
L_0927:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0xd9], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x898c], ax
    mov word [0x898a], dx
    push di
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x1d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x9c
    jmp short L_09e0
L_0989:
    push 0xed
    push 0xcf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_050a
    add sp, 0xc
    TRR 0x8b, si, ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x3b, ax, si
    ja short L_09c6
    call 0x1337:0x006b   ; [reloc]
    jmp short L_09f1
L_09c6:
    add word [bp + 6], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x1d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xb
L_09e0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42e]
    add ax, strict word 9
    cmp ax, 0xc7
    jbe short L_0989
L_09f1:
    pop di
    pop si
    pop bp
    retf
L_09f5:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [0x2f3]
    mov ah, 0
    shl ax, 1
    cwd
    push dx
    push ax
    push cs
    call L_072b
    add sp, 4
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_08ef
    add sp, 6
    pop bp
    retf
L_0a1b:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_09f5
    add sp, 6
    pop bp
    retf
L_0a30:
    push bp
    TRR 0x8b, bp, sp
    mov word [0x898c], 0
    mov word [0x898a], 0
    pop bp
    retf
L_0a41:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 0xa]
    mov al, byte [0x2f3]
    mov ah, 0
    shl ax, 1
    cwd
    push dx
    push ax
    push cs
    call L_072b
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x898c], ax
    mov word [0x898a], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x470], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x78e1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0aa1
    mov byte [bp - 1], 1
    push 0x1410   ; [reloc]
    push 0x468
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    jmp short L_0aa5
L_0aa1:
    mov byte [bp - 1], 0
L_0aa5:
    push si
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_08ef
    add sp, 6
    cmp byte [bp - 1], 0
    je short L_0ac7
    push 0x1410   ; [reloc]
    push 0x468
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_0ac7:
    cmp si, 0xa000
    je short L_0ae0
    push 0x1410   ; [reloc]
    push 0x468
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    call 0x12de:0x0043   ; [reloc]
L_0ae0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x470], 0xa000
    pop si
    leave
    retf
