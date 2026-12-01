; reconstructed from STRONG.EXE flat seg 4c64 (2583 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x97e
    push si
    push di
    mov di, word [bp + 6]
    push 0x6541
    push 0
    push word [0x91ea]
    push word [0x91e8]
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, 0x50
    TRR 0x2b, ax, di
    mov word [bp - 2], ax
    mov ax, 0x50
    sub ax, word [bp + 8]
    mov word [bp - 4], ax
    mov word [bp - 8], 1
    lea ax, [bp - 0x276]
    mov word [bp - 0x16], ss
    mov word [bp - 0x18], ax
    lea ax, [bp - 0x4ce]
    mov word [bp - 0x1a], ss
    mov word [bp - 0x1c], ax
    lea ax, [bp - 0x726]
    mov word [bp - 0xa], ss
    mov word [bp - 0xc], ax
    lea ax, [bp - 0x97e]
    mov word [bp - 0xe], ss
    mov word [bp - 0x10], ax
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    add bx, word [bp + 8]
    add bx, word [bp - 4]
    mov byte [es:bx], 1
    les bx, [bp - 0x18]
    mov word [es:bx], di
    les bx, [bp - 0x1c]
    mov ax, word [bp + 8]
    mov word [es:bx], ax
    mov byte [bp - 0x1d], 2
    jmp near L_0312
L_008f:
    TRR 0x33, si, si
    mov word [bp - 6], 0
    jmp near L_02b5
L_0099:
    mov ax, word [bp - 6]
    shl ax, 1
    les bx, [bp - 0x18]
    TRR 0x03, bx, ax
    mov di, word [es:bx]
    mov ax, word [bp - 6]
    shl ax, 1
    les bx, [bp - 0x1c]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp + 8], ax
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    mov es, word [0x91ea]
    add ax, word [0x91e8]
    add ax, word [bp + 8]
    add ax, word [bp - 4]
    TRR 0x8b, bx, ax
    mov al, byte [es:bx - 0xa1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_013a
    mov al, byte [bp + 0xa]
    push ax
    push 3
    push word [bp + 8]
    push di
    call 0x1315:0x0084   ; [reloc]
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_013a
    cmp si, 0x12c
    jge short L_013a
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    mov es, word [0x91ea]
    add ax, word [0x91e8]
    add ax, word [bp + 8]
    add ax, word [bp - 4]
    mov dl, byte [bp - 0x1d]
    TRR 0x8b, bx, ax
    mov byte [es:bx - 0xa1], dl
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    dec ax
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    mov word [es:bx], ax
    inc si
L_013a:
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    mov es, word [0x91ea]
    add ax, word [0x91e8]
    add ax, word [bp + 8]
    add ax, word [bp - 4]
    TRR 0x8b, bx, ax
    mov al, byte [es:bx + 0xa1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_01be
    mov al, byte [bp + 0xa]
    push ax
    push 1
    push word [bp + 8]
    push di
    call 0x1315:0x0084   ; [reloc]
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_01be
    cmp si, 0x12c
    jge short L_01be
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    mov es, word [0x91ea]
    add ax, word [0x91e8]
    add ax, word [bp + 8]
    add ax, word [bp - 4]
    mov dl, byte [bp - 0x1d]
    TRR 0x8b, bx, ax
    mov byte [es:bx + 0xa1], dl
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    inc ax
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    mov word [es:bx], ax
    inc si
L_01be:
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    add bx, word [bp + 8]
    add bx, word [bp - 4]
    mov al, byte [es:bx - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0238
    mov al, byte [bp + 0xa]
    push ax
    push 0
    push word [bp + 8]
    push di
    call 0x1315:0x0084   ; [reloc]
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0238
    cmp si, 0x12c
    jge short L_0238
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    add ax, word [bp - 4]
    TRR 0x03, bx, ax
    mov al, byte [bp - 0x1d]
    mov byte [es:bx - 1], al
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov word [es:bx], di
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    dec ax
    mov word [es:bx], ax
    inc si
L_0238:
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    add bx, word [bp + 8]
    add bx, word [bp - 4]
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02b2
    mov al, byte [bp + 0xa]
    push ax
    push 2
    push word [bp + 8]
    push di
    call 0x1315:0x0084   ; [reloc]
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02b2
    cmp si, 0x12c
    jge short L_02b2
    TRR 0x8b, ax, di
    add ax, word [bp - 2]
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    add ax, word [bp - 4]
    TRR 0x03, bx, ax
    mov al, byte [bp - 0x1d]
    mov byte [es:bx + 1], al
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov word [es:bx], di
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    inc ax
    mov word [es:bx], ax
    inc si
L_02b2:
    inc word [bp - 6]
L_02b5:
    mov ax, word [bp - 6]
    cmp ax, word [bp - 8]
    jge short L_02c0
    jmp near L_0099
L_02c0:
    TRR 0x0b, si, si
    je short L_031b
    mov word [bp - 8], si
    mov ax, word [bp - 0xa]
    mov dx, word [bp - 0xc]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    mov ax, word [bp - 0x16]
    mov dx, word [bp - 0x18]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    mov ax, word [bp - 0x12]
    mov dx, word [bp - 0x14]
    mov word [bp - 0x16], ax
    mov word [bp - 0x18], dx
    mov ax, word [bp - 0xe]
    mov dx, word [bp - 0x10]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    mov ax, word [bp - 0x1a]
    mov dx, word [bp - 0x1c]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov ax, word [bp - 0x12]
    mov dx, word [bp - 0x14]
    mov word [bp - 0x1a], ax
    mov word [bp - 0x1c], dx
    inc byte [bp - 0x1d]
L_0312:
    cmp byte [bp - 0x1d], 0x50
    ja short L_031b
    jmp near L_008f
L_031b:
    pop di
    pop si
    leave
    retf
L_031f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x6c
    push si
    push di
    mov ax, word [bp + 6]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x9090]
    mov bx, word [es:0x908e]
    TRR 0x03, bx, ax
    mov word [bp - 6], dx
    mov word [bp - 8], bx
    les bx, [bp - 8]
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 0xf], al
    les bx, [bp - 8]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x9067]
    pop es
    sub ax, word [es:bx + 0x34]
    cmp ax, strict word 0x19
    jae short L_036c
    mov al, 0
    jmp near L_06ec
L_036c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x9065]
    mov al, byte [bp - 0xf]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    push ax
    les bx, [bp - 8]
    push word [es:bx + 2]
    les bx, [bp - 8]
    push word [es:bx]
    push cs
    call L_0000
    add sp, 6
    les bx, [bp - 8]
    mov ax, word [es:bx + 8]
    les bx, [bp - 8]
    mov dx, word [es:bx]
    sub dx, 0x50
    TRR 0x2b, ax, dx
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_03bb
    TRR 0x33, di, di
L_03bb:
    cmp di, 0xa1
    jl short L_03c4
    mov di, 0xa0
L_03c4:
    les bx, [bp - 8]
    mov ax, word [es:bx + 0xa]
    les bx, [bp - 8]
    mov dx, word [es:bx + 2]
    sub dx, 0x50
    TRR 0x2b, ax, dx
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_03df
    TRR 0x33, si, si
L_03df:
    cmp si, 0xa1
    jl short L_03e8
    mov si, 0xa0
L_03e8:
    TRR 0x8b, ax, di
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0401
    jmp near L_04cf
L_0401:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x9063]
    mov word [bp - 0xa], 0xffff
    les bx, [bp - 8]
    push es
    mov es, word [bp - 6]
    push bx
    mov bx, word [bp - 8]
    mov ax, word [es:bx]
    sub ax, strict word 0x50
    pop bx
    pop es
    sub ax, word [es:bx + 8]
    mov word [bp - 0x12], ax
    les bx, [bp - 8]
    mov ax, word [es:bx + 2]
    sub ax, strict word 0x50
    les bx, [bp - 8]
    sub ax, word [es:bx + 0xa]
    mov word [bp - 0x14], ax
    mov ax, word [0x91ea]
    mov dx, word [0x91e8]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    TRR 0x33, di, di
    jmp short L_0496
L_044f:
    TRR 0x33, si, si
    jmp short L_048f
L_0453:
    les bx, [bp - 4]
    inc word [bp - 4]
    cmp byte [es:bx], 0
    je short L_048e
    mov ax, word [bp - 0x12]
    TRR 0x03, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    mov ax, word [bp - 0x14]
    TRR 0x03, ax, si
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 0xc], dx
    mov ax, word [bp - 0xc]
    cmp ax, word [bp - 0xa]
    jae short L_048e
    mov ax, word [bp - 0xc]
    mov word [bp - 0xa], ax
    mov word [bp - 0x16], di
    mov word [bp - 0x18], si
L_048e:
    inc si
L_048f:
    cmp si, 0xa1
    jl short L_0453
    inc di
L_0496:
    cmp di, 0xa1
    jl short L_044f
    cmp word [bp - 0xa], -1
    jne short L_04c9
    les bx, [bp - 8]
    mov byte [es:bx + 0x2f], 0
    les bx, [bp - 8]
    mov byte [es:bx + 0x30], 0
    les bx, [bp - 8]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x9067]
    pop es
    mov word [es:bx + 0x34], ax
    mov al, 0
    jmp near L_06ec
L_04c9:
    mov di, word [bp - 0x16]
    mov si, word [bp - 0x18]
L_04cf:
    cmp di, 0x50
    jne short L_0500
    cmp si, 0x50
    jne short L_0500
    les bx, [bp - 8]
    mov byte [es:bx + 0x2f], 0
    les bx, [bp - 8]
    mov byte [es:bx + 0x30], 0
    les bx, [bp - 8]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x9067]
    pop es
    mov word [es:bx + 0x34], ax
    mov al, 0
    jmp near L_06ec
L_0500:
    mov byte [bp - 0xd], 0
    jmp near L_063b
L_0507:
    mov byte [bp - 0xe], 0
    jmp near L_05da
L_050e:
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    jge short L_0529
    jmp near L_05d7
L_0529:
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    cmp dx, 0xa1
    jl short L_0548
    jmp near L_05d7
L_0548:
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    jl short L_05d7
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    cmp dx, 0xa1
    jge short L_05d7
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    push ax
    TRR 0x8b, ax, di
    pop dx
    TRR 0x03, ax, dx
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    TRR 0x03, bx, si
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    pop bx
    TRR 0x03, bx, ax
    pop es
    mov al, byte [es:bx]
    mov ah, 0
    inc ax
    push ax
    TRR 0x8b, ax, di
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    je short L_05e3
L_05d7:
    inc byte [bp - 0xe]
L_05da:
    cmp byte [bp - 0xe], 4
    jae short L_05e3
    jmp near L_050e
L_05e3:
    cmp byte [bp - 0xe], 4
    jb short L_05f3
    push 0x19
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_05f3:
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x6c]
    TRR 0x03, ax, dx
    mov dl, byte [bp - 0xe]
    xor dl, 2
    TRR 0x8b, bx, ax
    mov byte [ss:bx], dl
    inc byte [bp - 0xd]
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    mov al, byte [bp - 0xe]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
L_063b:
    TRR 0x8b, ax, di
    mov dx, 0xa1
    imul dx
    les bx, [0x91e8]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si], 1
    je short L_0651
    jmp near L_0507
L_0651:
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0680
    les bx, [bp - 8]
    mov byte [es:bx + 0x2f], 0
    les bx, [bp - 8]
    mov byte [es:bx + 0x30], 0
    les bx, [bp - 8]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x9067]
    pop es
    mov word [es:bx + 0x34], ax
    mov al, 0
    jmp short L_06ec
L_0680:
    push 0x14
    push 0
    mov ax, word [bp - 8]
L_0687:
    add ax, strict word 0x1b
    push word [bp - 6]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    les bx, [bp - 8]
    mov al, byte [bp - 0xd]
    mov byte [es:bx + 0x30], al
    mov word [bp - 0x1a], 0
    mov al, byte [bp - 0xd]
    mov ah, 0
    dec ax
    mov word [bp - 0x1c], ax
    jmp short L_06dc
L_06b0:
    lea ax, [bp - 0x6c]
    mov bx, word [bp - 0x1c]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp - 0x1a]
    and dl, 3
    shl dl, 1
    TRR 0x8a, cl, dl
    shl al, cl
    mov dx, word [bp - 0x1a]
    sar dx, 2
    les bx, [bp - 8]
    TRR 0x03, bx, dx
    or byte [es:bx + 0x1b], al
    dec word [bp - 0x1c]
    inc word [bp - 0x1a]
L_06dc:
    cmp word [bp - 0x1c], 0
    jge short L_06b0
    les bx, [bp - 8]
    mov byte [es:bx + 0x2f], 0
    mov al, 1
L_06ec:
    pop di
    pop si
    leave
    retf
L_06f0:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push si
    push di
    mov si, word [bp + 6]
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
    jne short L_0730
    mov al, 0
    jmp near L_0a13
L_0730:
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
    test word [es:bx + 0x2712], 0x80
    je short L_0763
    mov al, 0
    jmp near L_0a13
L_0763:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    je short L_0782
    mov al, 0
    jmp near L_0a13
L_0782:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 0xc], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 0xe], ax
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
    mov ax, word [es:bx + 8]
    sub ax, word [bp - 0xc]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    sub ax, word [bp - 0xe]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0xa], ax
    TRR 0x0b, di, di
    je short L_0867
    mov ax, word [bp - 0xe]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp - 0xc]
    TRR 0x03, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    jne short L_0867
    TRR 0x33, di, di
L_0867:
    cmp word [bp - 0xa], 0
    je short L_08a0
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0xa]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp - 0xc]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    jne short L_08a0
    mov word [bp - 0xa], 0
L_08a0:
    TRR 0x0b, di, di
    jne short L_08af
    cmp word [bp - 0xa], 0
    jne short L_08af
    mov al, 0
    jmp near L_0a13
L_08af:
    TRR 0x0b, di, di
    je short L_08d0
    TRR 0x0b, di, di
    je short L_08d0
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08cb
    TRR 0x33, di, di
    jmp short L_08d0
L_08cb:
    mov word [bp - 0xa], 0
L_08d0:
    TRR 0x0b, di, di
    je short L_08da
    mov byte [bp - 5], 0xa0
    jmp short L_08de
L_08da:
    mov byte [bp - 5], 0xa1
L_08de:
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0xa]
    push ax
    mov ax, word [bp - 0xc]
    TRR 0x03, ax, di
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 6], al
    mov byte [bp - 7], 0
    mov al, byte [bp - 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    test ax, 0xc
    jne short L_0952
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
    push word [bp + 8]
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0xa]
    push ax
    mov ax, word [bp - 0xc]
    TRR 0x03, ax, di
    push ax
    mov al, byte [bp - 5]
    push ax
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    mov byte [bp - 7], 1
L_0952:
    mov al, byte [bp - 7]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0960
    mov al, 0
    jmp near L_0a13
L_0960:
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0xa]
    push ax
    mov ax, word [bp - 0xc]
    TRR 0x03, ax, di
    push ax
    push si
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
    mov ax, word [bp - 0xc]
    TRR 0x03, ax, di
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 4], ax
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0xa]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 6], ax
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
    and byte [es:bx + 0x33], 0xfa
    push word [bp - 4]
    push word [bp - 2]
    push 1
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x137f:0x0020   ; [reloc]
    add sp, 8
    mov al, 1
L_0a13:
    pop di
    pop si
    leave
    retf
