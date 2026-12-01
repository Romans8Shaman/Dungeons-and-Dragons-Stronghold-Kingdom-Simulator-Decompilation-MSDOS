; reconstructed from STRONG.EXE flat seg 566f (1534 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    mov cl, byte [bp + 6]
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2f], 0xff
    jne short L_0024
    mov al, 0
    jmp short L_003b
L_0024:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
L_003b:
    pop bp
    retf
L_003d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x134]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 1
    jne short L_0068
    mov al, 1
    jmp near L_01ad
L_0068:
    and byte [bp - 1], 0x7f
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x134], 0x80
    jne short L_0088
    jmp near L_015e
L_0088:
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0xff
    jne short L_009b
    mov al, 0
    jmp near L_01ad
L_009b:
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x86]
    cmp al, byte [bp - 1]
    jae short L_00be
    mov al, 0
    jmp near L_01ad
L_00be:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x12
    je short L_00dc
    mov al, 1
    jmp near L_01ad
L_00dc:
    mov al, byte [0x92c6]
    mov byte [bp - 4], al
    TRR 0x33, si, si
    jmp short L_0119
L_00e6:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x12
    jne short L_0118
    inc byte [bp - 4]
L_0118:
    inc si
L_0119:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x91df], si
    ja short L_00e6
    cmp byte [bp - 4], 5
    jb short L_012f
    mov al, 0
    jmp short L_01ad
L_012f:
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    mov dl, byte [bp - 4]
    mov dh, 0
    add dx, 4
    TRR 0x3b, ax, dx
    jl short L_015a
    mov al, 1
    jmp short L_01ad
L_015a:
    mov al, 0
    jmp short L_01ad
L_015e:
    TRR 0x33, si, si
    jmp short L_019f
L_0162:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 8]
    jne short L_019e
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp - 1]
    jb short L_019e
    mov al, 1
    jmp short L_01ad
L_019e:
    inc si
L_019f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_0162
    mov al, 0
L_01ad:
    pop si
    leave
    retf
L_01b0:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    TRR 0x33, si, si
    jmp near L_02e4
L_01bd:
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov word [bp - 0xc], ax
    TRR 0x8b, ax, si
    inc ax
    TRR 0x8b, di, ax
    jmp near L_02db
L_01f0:
    TRR 0x8b, ax, di
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    cmp ax, word [bp - 0xc]
    jb short L_0220
    jmp near L_02da
L_0220:
    TRR 0x8b, ax, di
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    TRR 0x8b, dx, di
    shl dx, 1
    les bx, [bp + 6]
    TRR 0x03, bx, dx
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    mov word [es:bx], ax
    TRR 0x8b, ax, di
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    TRR 0x8b, bx, di
    shl bx, 2
    mov es, word [bp + 0xc]
    push ax
    push dx
    push bx
    mov bx, word [bp + 0xa]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    pop dx
    mov word [es:bx + 2], dx
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    mov dx, word [bp - 6]
    mov word [es:bx + 2], ax
    mov word [es:bx], dx
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov word [bp - 0xc], ax
L_02da:
    inc di
L_02db:
    cmp di, word [bp + 0xe]
    jge short L_02e3
    jmp near L_01f0
L_02e3:
    inc si
L_02e4:
    mov ax, word [bp + 0xe]
    dec ax
    TRR 0x3b, ax, si
    jle short L_02ef
    jmp near L_01bd
L_02ef:
    TRR 0x33, si, si
    jmp near L_0387
L_02f4:
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov word [bp - 0xc], ax
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    TRR 0x33, ax, ax
    push ax
    mov al, byte [bp + 0x10]
    push ax
    call 0x13f1:0x002f   ; [reloc]
    add sp, 2
    pop bx
    TRR 0x3b, bx, dx
    jg short L_037f
    jne short L_0351
    cmp word [bp - 0xc], ax
    ja short L_037f
L_0351:
    mov al, byte [bp + 0x10]
    push ax
    TRR 0x8b, ax, si
    shl ax, 1
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    push ax
    push cs
    call L_003d
    add sp, 4
    TRR 0x0a, al, al
    je short L_037f
    les bx, [bp - 0xa]
    mov byte [es:bx], 0x40
    jmp short L_0386
L_037f:
    les bx, [bp - 0xa]
    mov byte [es:bx], 0x25
L_0386:
    inc si
L_0387:
    cmp si, word [bp + 0xe]
    jge short L_038f
    jmp near L_02f4
L_038f:
    pop di
    pop si
    leave
    retf
L_0393:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x17
    jne short L_03d9
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    cmp al, byte [bp + 8]
    jne short L_03d5
    mov al, 1
    jmp short L_03db
L_03d5:
    mov al, 0
    jmp short L_03db
L_03d9:
    mov al, 1
L_03db:
    leave
    retf
L_03dd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1f2
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov cl, byte [es:bx + 0x271c]
    mov al, 1
    shl al, cl
    mov byte [bp - 1], al
    TRR 0x33, si, si
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0000
    add sp, 2
    mov ah, 0
    TRR 0x8b, bx, si
    shl bx, 1
    lea dx, [bp - 0x1f2]
    TRR 0x03, bx, dx
    mov word [ss:bx], ax
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 0x1f2]
    TRR 0x03, bx, ax
    mov bx, word [ss:bx]
    shl bx, 2
    mov ax, word [bx + 0x66c7]
    mov dx, word [bx + 0x66c5]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x190]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
    mov word [bp - 4], 7
    jmp near L_04f6
L_0467:
    mov al, byte [bp - 4]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    mov bl, byte [bp - 1]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    test byte [es:bx + 0x11f], al
    je short L_04f3
    mov al, byte [bp - 4]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x12d]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04f3
    mov al, byte [bp + 6]
    push ax
    push word [bp - 4]
    push cs
    call L_0393
    add sp, 4
    TRR 0x0a, al, al
    je short L_04f3
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 0x1f2]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    mov word [ss:bx], ax
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x190]
    TRR 0x03, bx, ax
    mov di, word [bp - 4]
    shl di, 2
    mov ax, word [di + 0x66c7]
    mov dx, word [di + 0x66c5]
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
L_04f3:
    inc word [bp - 4]
L_04f6:
    cmp word [bp - 4], 0x31
    jge short L_04ff
    jmp near L_0467
L_04ff:
    mov al, byte [bp + 6]
    push ax
    push si
    push ss
    lea ax, [bp - 0x190]
    push ax
    push ss
    lea ax, [bp - 0x1f2]
    push ax
    push cs
    call L_01b0
    add sp, 0xc
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x85]
    push ax
    nop
    push cs
    call L_05ac
    add sp, 2
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    push ds
    push 0x690b
    push ss
    lea ax, [bp - 0xcc]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push si
    push ss
    lea ax, [bp - 0x190]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0
    je short L_05a8
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x1f4]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x85], al
L_05a8:
    pop di
    pop si
    leave
    retf
L_05ac:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    les bx, [bx + 0x6601]
    mov al, byte [es:bx + 1]
    pop bp
    retf
L_05c3:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    les bx, [bx + 0x6601]
    mov al, byte [es:bx]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    TRR 0x8b, bx, dx
    mov es, word [bx + 0x6603]
    add ax, word [bx + 0x6601]
    TRR 0x8b, bx, ax
    mov al, byte [es:bx + 1]
    pop bp
    retf
