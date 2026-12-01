; reconstructed from STRONG.EXE flat seg 4a95 (7145 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 8]
    push word [bp + 0xc]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp + 0xc], ax
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp near L_00e9
L_0026:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 6]
    je short L_0045
    jmp near L_00e8
L_0045:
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
    je short L_0066
    jmp near L_00e8
L_0066:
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
    TRR 0x3b, ax, di
    jne short L_00a4
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 0xa]
    je short L_00e4
L_00a4:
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
    cmp ax, word [bp + 0xc]
    jne short L_00e4
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 0xe]
    je short L_00e8
L_00e4:
    TRR 0x8b, ax, si
    jmp short L_00fb
L_00e8:
    inc si
L_00e9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_00f8
    jmp near L_0026
L_00f8:
    mov ax, 0xffff
L_00fb:
    pop di
    pop si
    pop bp
    retf
L_00ff:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 0xa]
    TRR 0x33, si, si
    jmp near L_01da
L_010f:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 6]
    je short L_012e
    jmp near L_01d9
L_012e:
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
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_0177
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 0xc]
    je short L_01c1
L_0177:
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
    push ax
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_01d9
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 0xc]
    jne short L_01d9
L_01c1:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or byte [es:bx + 0x33], 8
L_01d9:
    inc si
L_01da:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_01e9
    jmp near L_010f
L_01e9:
    cmp byte [bp + 8], 0
    jne short L_01f2
    jmp near L_0286
L_01f2:
    mov word [bp - 2], 0
    jmp near L_0279
L_01fa:
    push word [bp + 0xc]
    push di
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0000
    add sp, 0xa
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jl short L_0286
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
    mov word [es:bx + 8], di
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xc]
    mov word [es:bx + 0xa], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or byte [es:bx + 0x33], 8
    inc word [bp - 2]
L_0279:
    mov al, byte [bp + 8]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_0286
    jmp near L_01fa
L_0286:
    mov ax, 0xffff
    pop di
    pop si
    leave
    retf
L_028d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov word [bp - 2], 0xffff
    push word [bp + 0xe]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp + 0xe], ax
    TRR 0x33, si, si
    jmp near L_036e
L_02ad:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 0xc]
    je short L_02cc
    jmp near L_036d
L_02cc:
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
    TRR 0x8b, di, dx
    TRR 0x0b, di, di
    je short L_036d
    cmp di, word [bp - 2]
    jae short L_036d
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
    jne short L_036d
    cmp byte [bp + 0xa], 0
    jne short L_0364
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 8
    jne short L_036d
L_0364:
    mov word [bp - 2], di
    les bx, [bp + 6]
    mov word [es:bx], si
L_036d:
    inc si
L_036e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_037d
    jmp near L_02ad
L_037d:
    cmp word [bp - 2], -1
    je short L_0387
    mov al, 1
    jmp short L_0389
L_0387:
    mov al, 0
L_0389:
    pop di
    pop si
    leave
    retf
L_038d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 0xa]
    cmp byte [bp + 8], 0
    jne short L_03a1
    jmp near L_052c
L_03a1:
    TRR 0x33, si, si
    mov word [bp - 2], 0
    jmp near L_0485
L_03ab:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 6]
    je short L_03cb
    jmp near L_0482
L_03cb:
    mov ax, word [bp - 2]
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
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_0416
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 0xc]
    je short L_0462
L_0416:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_0482
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 0xc]
    jne short L_0482
L_0462:
    inc si
    cmp byte [bp + 0xe], 0
    je short L_0482
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or byte [es:bx + 0x33], 8
L_0482:
    inc word [bp - 2]
L_0485:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 2]
    jbe short L_0496
    jmp near L_03ab
L_0496:
    jmp short L_0504
L_0498:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], di
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xc]
    mov word [es:bx + 0xa], ax
    cmp byte [bp + 0xe], 0
    je short L_0503
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or byte [es:bx + 0x33], 8
L_0503:
    inc si
L_0504:
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_052c
    push word [bp + 0xc]
    push di
    mov al, byte [bp + 6]
    push ax
    mov al, byte [bp + 0xe]
    push ax
    push ss
    lea ax, [bp - 2]
    push ax
    push cs
    call L_028d
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_052c
    jmp near L_0498
L_052c:
    pop di
    pop si
    leave
    retf
L_0530:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 0xa]
    cmp byte [bp + 8], 0
    jne short L_0544
    jmp near L_071e
L_0544:
    TRR 0x33, si, si
    mov word [bp - 2], 0
    jmp short L_05ba
L_054d:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 6]
    jne short L_05b7
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 8]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_05b7
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp + 0xc]
    jne short L_05b7
    inc si
L_05b7:
    inc word [bp - 2]
L_05ba:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 2]
    ja short L_054d
    jmp short L_0617
L_05ca:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], di
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xc]
    mov word [es:bx + 0xa], ax
    inc si
L_0617:
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_0689
    push word [bp + 0xc]
    push di
    mov al, byte [bp + 6]
    push ax
    push 2
    push ss
    lea ax, [bp - 2]
    push ax
    push cs
    call L_028d
    add sp, 0xc
    TRR 0x0a, al, al
    jne short L_05ca
    jmp short L_0689
L_063c:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], di
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xc]
    mov word [es:bx + 0xa], ax
    inc si
L_0689:
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_06fb
    push word [bp + 0xc]
    push di
    mov al, byte [bp + 6]
    push ax
    push 1
    push ss
    lea ax, [bp - 2]
    push ax
    push cs
    call L_028d
    add sp, 0xc
    TRR 0x0a, al, al
    jne short L_063c
    jmp short L_06fb
L_06ae:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x30], 0
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], di
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xc]
    mov word [es:bx + 0xa], ax
    inc si
L_06fb:
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_071e
    push word [bp + 0xc]
    push di
    mov al, byte [bp + 6]
    push ax
    push 0
    push ss
    lea ax, [bp - 2]
    push ax
    push cs
    call L_028d
    add sp, 0xc
    TRR 0x0a, al, al
    jne short L_06ae
L_071e:
    pop di
    pop si
    leave
    retf
L_0722:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov word [bp - 4], ax
    mov word [bp - 6], 0
    jmp near L_0800
L_0744:
    TRR 0x33, di, di
    jmp near L_07f5
L_0749:
    TRR 0x33, si, si
    jmp near L_07ec
L_074e:
    mov byte [bp - 7], 0xff
    jmp near L_07d5
L_0755:
    mov byte [bp - 8], 0xff
    jmp short L_07bd
L_075b:
    mov al, byte [bp - 8]
    cbw
    push ax
    TRR 0x8b, ax, si
    pop dx
    imul dx
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 8]
    cbw
    push ax
    TRR 0x8b, ax, di
    pop dx
    imul dx
    mov dx, word [bp - 2]
    TRR 0x03, dx, ax
    push dx
    call 0x1315:0x006b   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_07b5
    mov al, byte [bp - 8]
    cbw
    push ax
    TRR 0x8b, ax, di
    pop dx
    imul dx
    mov dx, word [bp - 2]
    TRR 0x03, dx, ax
    les bx, [bp + 6]
    mov word [es:bx], dx
    mov al, byte [bp - 8]
    cbw
    push ax
    TRR 0x8b, ax, si
    pop dx
    imul dx
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    les bx, [bp + 0xa]
    mov word [es:bx], dx
    mov al, 1
    jmp short L_080b
L_07b5:
    mov al, byte [bp - 8]
    add al, 2
    mov byte [bp - 8], al
L_07bd:
    cmp byte [bp - 8], 0xff
    jle short L_075b
    TRR 0x0b, si, si
    je short L_07cd
    cmp byte [bp - 8], 1
    jle short L_075b
L_07cd:
    mov al, byte [bp - 7]
    add al, 2
    mov byte [bp - 7], al
L_07d5:
    cmp byte [bp - 7], 0xff
    jg short L_07de
    jmp near L_0755
L_07de:
    TRR 0x0b, di, di
    je short L_07eb
    cmp byte [bp - 7], 1
    jg short L_07eb
    jmp near L_0755
L_07eb:
    inc si
L_07ec:
    cmp si, word [bp - 6]
    ja short L_07f4
    jmp near L_074e
L_07f4:
    inc di
L_07f5:
    cmp di, word [bp - 6]
    ja short L_07fd
    jmp near L_0749
L_07fd:
    inc word [bp - 6]
L_0800:
    cmp word [bp - 6], 0x64
    jae short L_0809
    jmp near L_0744
L_0809:
    mov al, 0
L_080b:
    pop di
    pop si
    leave
    retf
L_080f:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov cl, byte [bp + 6]
    TRR 0x33, si, si
    jmp short L_084e
L_081a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    TRR 0x3a, al, cl
    jne short L_084d
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and byte [es:bx + 0x33], 0xf7
L_084d:
    inc si
L_084e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_081a
    pop si
    pop bp
    retf
L_085d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x66
    push si
    push di
    mov word [bp - 8], 0
    jmp near L_0c3f
L_086d:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_0887
    jmp near L_0c3c
L_0887:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x47], 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x41], 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x43], 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x45], 0
    mov word [bp - 0xc], 0xffff
    mov di, 0xffff
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 0x10], ax
    mov word [bp - 0xa], 0
    jmp near L_0b21
L_090e:
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    cmp ax, word [bp - 8]
    je short L_0930
    jmp near L_0a45
L_0930:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub ax, word [es:bx]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov bx, 2
    cwd
    idiv bx
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub ax, word [es:bx + 2]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    inc word [es:bx + 0x45]
    cmp si, 0xa
    jb short L_09bd
    jmp near L_0b1e
L_09bd:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    inc word [es:bx + 0x41]
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx + 2]
    je short L_0a04
    jmp near L_0b1e
L_0a04:
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp - 0x10]
    je short L_0a2b
    jmp near L_0b1e
L_0a2b:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    inc word [es:bx + 0x47]
    jmp near L_0b1e
    db 0xe9,0xd9,0x00
L_0a45:
    mov ax, word [bp - 0xa]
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
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0x3f]
    jne short L_0a89
    jmp near L_0b1e
L_0a89:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub ax, word [es:bx]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov bx, 2
    cwd
    idiv bx
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub ax, word [es:bx + 2]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    cmp si, word [bp - 0xc]
    jae short L_0b05
    mov word [bp - 0xc], si
    mov di, word [bp - 0xa]
L_0b05:
    cmp si, 0xa
    jae short L_0b1e
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    inc word [es:bx + 0x43]
L_0b1e:
    inc word [bp - 0xa]
L_0b21:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 0xa]
    jbe short L_0b32
    jmp near L_090e
L_0b32:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x4b], di
    mov byte [bp - 0x14], 0xff
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x40], 0
    jne short L_0b64
    jmp near L_0c25
L_0b64:
    mov word [bp - 0xe], 0xffff
    mov word [bp - 0xa], 0
    jmp near L_0c12
L_0b71:
    mov bx, word [bp - 0xa]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0x3f]
    je short L_0c0f
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov bx, word [bp - 0xa]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x39]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov bx, 2
    cwd
    idiv bx
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    mov bx, word [bp - 0xa]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x3b]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    cmp word [bp - 0xe], si
    jbe short L_0c0f
    mov word [bp - 0xe], si
    mov al, byte [bp - 0xa]
    mov byte [bp - 0x14], al
L_0c0f:
    inc word [bp - 0xa]
L_0c12:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 0xa]
    jle short L_0c25
    jmp near L_0b71
L_0c25:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 0x14]
    mov byte [es:bx + 0x49], al
L_0c3c:
    inc word [bp - 8]
L_0c3f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 8]
    jle short L_0c52
    jmp near L_086d
L_0c52:
    mov word [bp - 8], 0
    jmp near L_1111
L_0c5a:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x40], 0
    jne short L_0c74
    jmp near L_110e
L_0c74:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_0c8e
    jmp near L_110e
L_0c8e:
    mov al, byte [bp - 8]
    push ax
    nop
    push cs
    call L_1929
    add sp, 2
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x4b], -1
    jne short L_0cb4
    jmp near L_0d3a
L_0cb4:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov di, word [es:bx + 0x4b]
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub ax, word [es:bx]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov bx, 2
    cwd
    idiv bx
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub ax, word [es:bx + 2]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 0x12], dx
    jmp short L_0d3f
L_0d3a:
    mov word [bp - 0x12], 0xffff
L_0d3f:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x43], 0
    ja short L_0d59
    jmp near L_0e0f
L_0d59:
    cmp word [bp - 0x12], 0xa
    jb short L_0d62
    jmp near L_0e0f
L_0d62:
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_080f
    add sp, 2
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x47], 0xa
    jb short L_0dc0
    push 1
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push 5
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_038d
    add sp, 0xa
L_0dc0:
    push 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x3b]
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push 0xa
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_038d
    add sp, 0xa
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x4a], 1
    jmp near L_110e
L_0e0f:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x49], 0xff
    jne short L_0e29
    jmp near L_0fd0
L_0e29:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 1
    jne short L_0e43
    jmp near L_0fd0
L_0e43:
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_080f
    add sp, 2
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x49]
    mov byte [bp - 0x13], al
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x47], 0xf
    jae short L_0e7f
    jmp near L_0f81
L_0e7f:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x3b]
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    mov al, byte [bp - 0x13]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x3b]
    mov al, byte [bp - 0x13]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push 0xa
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_00ff
    add sp, 0xc
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x4a], 2
    jne short L_0efe
    jmp near L_0f81
L_0efe:
    push 0xa000
    mov al, byte [bp - 0x13]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x3b]
    mov al, byte [bp - 0x13]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ds
    push 0x58c0
    push ss
    lea ax, [bp - 0x66]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0f81:
    push 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x3b]
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push 0xf
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_038d
    add sp, 0xa
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x4a], 2
    jmp near L_110e
L_0fd0:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x47], 0xa
    jae short L_1036
    push 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x3b]
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push 0xa
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_038d
    add sp, 0xa
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x4a], 0
    jmp near L_110e
L_1036:
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x4a], 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 0x15], al
    mov al, byte [bp - 0x15]
    push ax
    nop
    push cs
    call L_18cc
    add sp, 2
    mov word [bp - 2], ax
    mov al, byte [0x91e6]
    mov ah, 0
    cmp ax, word [bp - 2]
    jl short L_107e
    jmp near L_110e
L_107e:
    push 0x28
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov dx, word [es:bx + 0x39]
    sub dx, 0x14
    TRR 0x03, dx, ax
    mov word [bp - 4], dx
    cmp word [bp - 4], 4
    jge short L_10b1
    mov word [bp - 4], 4
L_10b1:
    cmp word [bp - 4], 0x8c
    jle short L_10bd
    mov word [bp - 4], 0x8b
L_10bd:
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov bx, word [bp - 8]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov dx, word [es:bx + 0x3b]
    sub dx, 0xa
    TRR 0x03, dx, ax
    mov word [bp - 6], dx
    cmp word [bp - 6], 1
    jge short L_10f0
    mov word [bp - 6], 1
L_10f0:
    cmp word [bp - 6], 0x3a
    jle short L_10fb
    mov word [bp - 6], 0x3a
L_10fb:
    push word [bp - 6]
    push word [bp - 4]
    push 1
    mov al, byte [bp - 8]
    push ax
    push cs
    call L_0530
    add sp, 8
L_110e:
    inc word [bp - 8]
L_1111:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 8]
    jle short L_1124
    jmp near L_0c5a
L_1124:
    nop
    push cs
    call L_12de
    pop di
    pop si
    leave
    retf
L_112d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x8b, ax, di
    add ax, strict word 3
    cmp ax, 0x94
    jge short L_115d
    TRR 0x0b, di, di
    jl short L_115d
    cmp word [bp + 8], 0x3c
    jge short L_115d
    cmp word [bp + 8], 0
    jge short L_1161
L_115d:
    mov al, 0
    jmp short L_11c7
L_1161:
    mov si, 0xfffe
    jmp short L_11c0
L_1166:
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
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
    cmp byte [bp - 1], 0xf8
    jae short L_11bf
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11a], 0
    je short L_11bf
    mov al, 1
    jmp short L_11c7
L_11bf:
    inc si
L_11c0:
    cmp si, 2
    jl short L_1166
    mov al, 0
L_11c7:
    pop di
    pop si
    leave
    retf
L_11cb:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    mov word [bp - 2], 0
    les bx, [bp + 0xc]
    mov byte [es:bx], 0
    TRR 0x33, si, si
    jmp near L_12c8
L_11f2:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 2
    je short L_1252
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x3b, ax, di
    jne short L_1252
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    cmp ax, word [bp + 8]
    jne short L_1252
    les bx, [bp + 0xc]
    mov byte [es:bx], 1
L_1252:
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
    TRR 0x3b, ax, di
    jne short L_12c7
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 8]
    jne short L_12c7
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
    cmp al, byte [bp + 0xa]
    je short L_12c4
    mov ax, 0xff
    jmp short L_12da
L_12c4:
    inc word [bp - 2]
L_12c7:
    inc si
L_12c8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_12d7
    jmp near L_11f2
L_12d7:
    mov ax, word [bp - 2]
L_12da:
    pop di
    pop si
    leave
    retf
L_12de:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    mov word [bp - 4], 0
    jmp short L_1309
L_12ed:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x19], 0
    inc word [bp - 4]
L_1309:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 4]
    ja short L_12ed
    mov word [bp - 4], 0
    jmp near L_1726
L_131f:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x19]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1340
    jmp near L_1723
L_1340:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x19], 1
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0xc], al
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 0xb], al
    mov al, byte [bp - 0xb]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 0xd], al
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_13cf
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_13f9
L_13cf:
    cmp byte [bp - 0xd], 0
    jne short L_13d8
    jmp near L_1723
L_13d8:
    mov al, byte [bp - 0xc]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x4a]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_13f9
    jmp near L_1723
L_13f9:
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 6], ax
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 8], 0
    jne short L_1475
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 0xa], 0
    jne short L_1475
    mov ax, word [bp - 4]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 3
    jne short L_1475
    mov di, word [bp - 4]
    jmp short L_1478
L_1475:
    mov di, 0xffff
L_1478:
    mov word [bp - 0x10], 1
    mov ax, word [bp - 4]
    inc ax
    TRR 0x8b, si, ax
    jmp near L_15a1
L_1486:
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
    cmp ax, word [bp - 6]
    je short L_14ac
    jmp near L_15a0
L_14ac:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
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
    cmp ax, word [es:bx + 2]
    je short L_14e2
    jmp near L_15a0
L_14e2:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x19], 1
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 8], 0
    je short L_1517
    jmp near L_15a0
L_1517:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 0xa], 0
    jne short L_15a0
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
    jne short L_15a0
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
    cmp al, byte [bp - 0xd]
    jne short L_15a0
    inc word [bp - 0x10]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 3
    jne short L_15a0
    TRR 0x8b, di, si
L_15a0:
    inc si
L_15a1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_15b0
    jmp near L_1486
L_15b0:
    cmp di, -1
    jne short L_15b8
    jmp near L_1723
L_15b8:
    cmp word [bp - 0x10], 1
    ja short L_15c1
    jmp near L_1723
L_15c1:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 9], al
    mov al, byte [bp - 9]
    mov byte [bp - 0xa], al
L_15d4:
    mov al, byte [bp - 9]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    shl ax, 2
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    pop dx
    TRR 0x03, ax, dx
    push ax
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 6], ax
    mov al, byte [bp - 9]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    pop dx
    TRR 0x03, ax, dx
    mov word [bp - 8], ax
    push word [bp - 8]
    push word [bp - 6]
    call 0x1315:0x006b   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_1654
    jmp near L_170e
L_1654:
    push ss
    lea ax, [bp - 0xe]
    push ax
    mov al, byte [bp - 0xd]
    push ax
    push word [bp - 8]
    push word [bp - 6]
    push cs
    call L_11cb
    add sp, 0xa
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    cmp ax, word [bp - 0x10]
    jb short L_1678
    jmp near L_1723
L_1678:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    mov word [es:bx + 8], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 8]
    mov word [es:bx + 0xa], ax
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1723
    mov al, byte [bp - 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1723
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    mov word [es:bx + 4], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 8]
    mov word [es:bx + 6], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x33], 2
    jmp short L_1723
    db 0xeb,0x15
L_170e:
    mov al, byte [bp - 9]
    inc al
    and al, 3
    mov byte [bp - 9], al
    mov al, byte [bp - 9]
    cmp al, byte [bp - 0xa]
    je short L_1723
    jmp near L_15d4
L_1723:
    inc word [bp - 4]
L_1726:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 4]
    jbe short L_1737
    jmp near L_131f
L_1737:
    pop di
    pop si
    leave
    retf
L_173b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x52
    push si
    cmp byte [bp + 6], 0xff
    jne short L_174b
    jmp near L_18c9
L_174b:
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
    jne short L_176c
    jmp near L_18c9
L_176c:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x5e], 0
    je short L_178a
    jmp near L_18c9
L_178a:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2719]
    mov ah, 0
    mov dl, byte [bp - 1]
    mov dh, 0
    mov bx, 0x95
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2718]
    mov ah, 0
    pop dx
    TRR 0x03, dx, ax
    mov al, byte [bp - 1]
    mov ah, 0
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271a]
    mov ah, 0
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    mov al, byte [0x91e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_1805
    jmp near L_18c9
L_1805:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x5d]
    mov ah, 0
    test ax, 1
    je short L_1827
    jmp near L_18c9
L_1827:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov dl, byte [0x91e6]
    mov dh, 0
    TRR 0x2b, dx, si
    TRR 0x3b, ax, dx
    jl short L_1842
    jmp near L_18c9
L_1842:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x5e], 0x19
    push 0
    push 0x52
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x58f5
    push ss
    lea ax, [bp - 0x52]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    or byte [es:bx + 0x5d], 1
L_18c9:
    pop si
    leave
    retf
L_18cc:
    push bp
    TRR 0x8b, bp, sp
    mov cl, byte [bp + 6]
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2719]
    mov ah, 0
    TRR 0x8a, dl, cl
    mov dh, 0
    mov bx, 0x95
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2718]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    TRR 0x03, ax, dx
    TRR 0x8a, dl, cl
    mov dh, 0
    mov bx, 0x95
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271a]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    TRR 0x03, ax, dx
    pop bp
    retf
L_1929:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x54
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    push ax
    push cs
    call L_18cc
    add sp, 2
    mov word [bp - 2], ax
    mov al, byte [0x91e6]
    mov ah, 0
    cmp ax, word [bp - 2]
    jg short L_195f
    jmp near L_1b46
L_195f:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x5e], 0
    je short L_197d
    jmp near L_1b46
L_197d:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x40]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_199e
    jmp near L_1b46
L_199e:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 1
    je short L_19bc
    jmp near L_1b46
L_19bc:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0xa
    jae short L_19da
    jmp near L_1b46
L_19da:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x49], 0xff
    jne short L_19f8
    jmp near L_1b46
L_19f8:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x49]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x50
    jb short L_1a3f
    push 0x28
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_1a3f
    jmp near L_1b46
L_1a3f:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2a], 9
    jae short L_1a5d
    jmp near L_1b46
L_1a5d:
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x28
    jb short L_1a8b
    push 0x50
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_1abf
    jmp near L_1b46
    db 0xeb,0x34
L_1a8b:
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x14
    jae short L_1aa9
    jmp near L_1b46
L_1aa9:
    push 0x78
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_1abf
    jmp near L_1b46
    db 0xeb,0x03,0xe9,0x87,0x00
L_1abf:
    push 0
    push 0x52
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x5e], 0x19
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5906
    push ss
    lea ax, [bp - 0x54]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    or byte [es:bx + 0x5d], 1
L_1b46:
    leave
    retf
L_1b48:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1be6
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x5e], 0
    je short L_1be6
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    dec word [es:bx + 0x5e]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 1
    je short L_1be6
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x5e], 0
    jne short L_1be6
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x5e], 0xa
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    and byte [es:bx + 0x5d], 0xfe
L_1be6:
    pop si
    pop bp
    retf
