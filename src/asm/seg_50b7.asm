; reconstructed from STRONG.EXE flat seg 50b7 (2787 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5de4]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_001e
    mov al, 0xa
    jmp short L_004c
L_001e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5de4]
    mov ah, 0
    push ax
    mov ax, 0x3c
    cwd
    pop bx
    idiv bx
    TRR 0x8b, cx, ax
    TRR 0x0b, cx, cx
    jg short L_0042
    mov cx, 1
L_0042:
    cmp cx, 0xa
    jl short L_004a
    mov cx, 0xa
L_004a:
    TRR 0x8a, al, cl
L_004c:
    pop bp
    retf
L_004e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x7a
    cmp byte [0x9210], 2
    jb short L_005e
    jmp near L_025b
L_005e:
    inc byte [0x9210]
    cmp byte [0x9210], 1
    je short L_006c
    jmp near L_017d
L_006c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5dcb]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5dcf]
    mov ah, 0
    inc ax
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x02, dl, al
    mov byte [bp - 1], dl
    jmp short L_00bc
L_00a3:
    push 0x19
    push 1
    push 1
    push 0
    nop
    push cs
    call L_025d
    add sp, 2
    push ax
    nop
    push cs
    call L_05a5
    add sp, 8
L_00bc:
    mov al, byte [bp - 1]
    dec byte [bp - 1]
    TRR 0x0a, al, al
    jne short L_00a3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5dd3]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5dcf]
    mov ah, 0
    inc ax
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x02, dl, al
    mov byte [bp - 1], dl
    jmp short L_0116
L_00fd:
    push 0x19
    push 1
    push 1
    push 1
    nop
    push cs
    call L_025d
    add sp, 2
    push ax
    nop
    push cs
    call L_05a5
    add sp, 8
L_0116:
    mov al, byte [bp - 1]
    dec byte [bp - 1]
    TRR 0x0a, al, al
    jne short L_00fd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5ddb]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5ddf]
    mov ah, 0
    inc ax
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x02, dl, al
    mov byte [bp - 1], dl
    jmp short L_0170
L_0157:
    push 0
    push 1
    push 1
    push 2
    nop
    push cs
    call L_025d
    add sp, 2
    push ax
    nop
    push cs
    call L_05a5
    add sp, 8
L_0170:
    mov al, byte [bp - 1]
    dec byte [bp - 1]
    TRR 0x0a, al, al
    jne short L_0157
    jmp near L_024c
L_017d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x5de3]
    mov byte [bp - 1], al
    jmp short L_01ac
L_0193:
    push 0
    push 1
    push 1
    push 3
    nop
    push cs
    call L_025d
    add sp, 2
    push ax
    nop
    push cs
    call L_05a5
    add sp, 8
L_01ac:
    mov al, byte [bp - 1]
    dec byte [bp - 1]
    TRR 0x0a, al, al
    jne short L_0193
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x909d], 1
    jbe short L_01dc
    push 0
    push 1
    push 1
    push 4
    nop
    push cs
    call L_025d
    add sp, 2
    push ax
    nop
    push cs
    call L_05a5
    add sp, 8
L_01dc:
    test byte [bp + 6], 1
    je short L_020c
    push 0xa000
    push ds
    push 0x5df8
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    shl ax, 1
    add ax, strict word 0x36
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
L_020c:
    push 0xa000
    mov al, byte [0x9210]
    mov ah, 0
    inc ax
    push ax
    push ds
    push 0x5e0f
    push ss
    lea ax, [bp - 0x7a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    shl ax, 1
    add ax, strict word 0x36
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
L_024c:
    mov al, byte [bp + 6]
    mov ah, 0
    test ax, 2
    jne short L_025b
    call 0x12ef:0x0034   ; [reloc]
L_025b:
    leave
    retf
L_025d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    mov ax, word [0x5dee]
    mov dx, word [0x5dec]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [0x5df2]
    mov dx, word [0x5df0]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    cmp byte [bp + 6], 4
    jne short L_0288
    mov al, 0x29
    jmp near L_031b
L_0288:
    mov al, byte [bp - 9]
    mov byte [bp - 0xa], al
L_028e:
    push 0x2a
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 9], al
    cmp byte [bp - 9], 0x29
    je short L_028e
    mov al, byte [bp - 9]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x26d6], 0
    je short L_028e
    mov al, byte [bp + 6]
    mov ah, 0
    lea dx, [bp - 4]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp - 9]
    mov dh, 0
    mov bx, 0x95
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx + 0x2729]
    ja short L_028e
    mov al, byte [bp + 6]
    mov ah, 0
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp - 9]
    mov dh, 0
    mov bx, 0x95
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx + 0x2729]
    jae short L_0313
    jmp near L_028e
L_0313:
    mov al, byte [bp - 9]
    jmp short L_031b
    db 0xe9,0x73,0xff
L_031b:
    leave
    retf
L_031d:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 6]
    cmp dl, 5
    jae short L_032c
    mov al, 0
    jmp short L_0337
L_032c:
    cmp dl, 9
    jae short L_0335
    mov al, 1
    jmp short L_0337
L_0335:
    mov al, 2
L_0337:
    pop bp
    retf
L_0339:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    mov word [bp - 6], 0
    jmp short L_0349
L_0346:
    inc word [bp - 6]
L_0349:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 6]
    jbe short L_0370
    mov bx, word [bp - 6]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x28], 0
    jne short L_0346
L_0370:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 6]
    jbe short L_039e
    mov bx, word [bp - 6]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp near L_041e
L_039e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e6], 0x50
    jb short L_03b5
    push 0x21
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_03b5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03ce
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
L_03ce:
    push 0
    push 0xae
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    mov word [bp - 6], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    mov bx, word [bp - 2]
    mov cx, word [bp - 4]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x02,0x00   ; mov word ptr es:[bx + 2], ax
    db 0x26,0x89,0x8f,0x00,0x00   ; mov word ptr es:[bx], cx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x90e6]
L_041e:
    push 0xae
    push 0
    push word [bp - 2]
    push word [bp - 4]
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push word [bp - 2]
    push word [bp - 4]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    les bx, [bp - 4]
    mov byte [es:bx + 0x3d], 1
    les bx, [bp - 4]
    mov ax, word [bp + 8]
    mov word [es:bx + 0x39], ax
    les bx, [bp - 4]
    mov ax, word [bp + 0xa]
    mov word [es:bx + 0x3b], ax
    les bx, [bp - 4]
    mov al, byte [bp + 6]
    mov byte [es:bx + 0x3e], al
    les bx, [bp - 4]
    mov byte [es:bx + 0x2f], 0xff
    les bx, [bp - 4]
    mov byte [es:bx + 0x30], 3
    push 1
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    les bx, [bp - 4]
    mov byte [es:bx + 0x34], al
    push word [bp - 2]
    push word [bp - 4]
    call 0x1356:0x0025   ; [reloc]
    add sp, 4
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x2729], 0xff
    je short L_04e5
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2729]
    les bx, [bp - 4]
    mov byte [es:bx + 0x2a], al
L_04e5:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x800
    je short L_0507
    les bx, [bp - 4]
    mov byte [es:bx + 0x2d], 0x12
L_0507:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    les bx, [bp - 4]
    mov byte [es:bx + 0x3f], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271b]
    les bx, [bp - 4]
    mov byte [es:bx + 0x33], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    les bx, [bp - 4]
    mov byte [es:bx + 0x31], al
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x31]
    les bx, [bp - 4]
    mov byte [es:bx + 0x32], al
    les bx, [bp - 4]
    or byte [es:bx + 0x28], 0x16
    les bx, [bp - 4]
    mov byte [es:bx + 0x40], 1
    les bx, [bp - 4]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0x64
    les bx, [bp - 4]
    mov byte [es:bx + 0x89], 0xff
    mov al, byte [bp - 6]
    push ax
    call 0x1363:0x002f   ; [reloc]
    add sp, 2
    mov al, byte [bp - 6]
    leave
    retf
L_05a5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x12
    push si
    push di
    mov word [bp - 4], 1
    mov byte [bp - 0xf], 0xff
    mov al, byte [bp + 6]
    push ax
    call 0x137f:0x0034   ; [reloc]
    add sp, 2
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0xc]
    shl ax, 1
    add ax, word [bp - 0xc]
    add ax, strict word 0xf
    mov word [bp - 0xe], ax
    cmp word [bp - 0xe], 0x32
    jge short L_05dc
    jmp near L_0a4e
L_05dc:
    mov word [bp - 0xe], 0x32
    jmp near L_0a4e
    db 0xe9,0x67,0x04
L_05e7:
    cmp byte [bp + 0xa], 2
    jne short L_05fe
    mov di, word [0x5df4]
    mov ax, word [0x5df6]
    mov word [bp - 0xa], ax
    mov byte [bp + 0xa], 1
    jmp near L_07f1
L_05fe:
    cmp byte [bp + 0xa], 0
    jne short L_0607
    jmp near L_0756
L_0607:
    mov byte [bp - 0x11], 0
L_060b:
    mov byte [bp - 0x10], 0
    push 0x8c
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 4
    and ax, strict word 0xfffc
    TRR 0x8b, di, ax
    push 0x3a
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 0xa], ax
    TRR 0x33, si, si
    jmp near L_072f
L_0638:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_06b2
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_06b2
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    TRR 0x2b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov bx, 2
    cwd
    idiv bx
    TRR 0x8b, bx, si
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    sub ax, word [bp - 0xa]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    cmp dx, 0xa
    jge short L_06b2
    mov byte [bp - 0x10], 1
    inc byte [bp - 0x11]
    jmp near L_0741
L_06b2:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_072e
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_072e
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    TRR 0x2b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov bx, 2
    cwd
    idiv bx
    TRR 0x8b, bx, si
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    sub ax, word [bp - 0xa]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    cmp dx, word [bp - 0xe]
    jge short L_072e
    mov byte [bp - 0x10], 1
    inc byte [bp - 0x11]
    jmp short L_0741
L_072e:
    inc si
L_072f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_0741
    jmp near L_0638
L_0741:
    cmp byte [bp - 0x10], 0
    jne short L_074a
    jmp near L_07f1
L_074a:
    cmp byte [bp - 0x11], 0x64
    jae short L_0753
    jmp near L_060b
L_0753:
    jmp near L_07f1
L_0756:
    mov ax, word [bp - 4]
    shl ax, 3
    mov dx, word [0x5df4]
    TRR 0x2b, dx, ax
    mov word [bp - 6], dx
    mov ax, word [bp - 4]
    shl ax, 3
    mov dx, word [0x5df4]
    TRR 0x03, dx, ax
    mov word [bp - 8], dx
    cmp word [bp - 6], 8
    jge short L_077f
    mov word [bp - 6], 8
L_077f:
    cmp word [bp - 8], 0x8c
    jle short L_078b
    mov word [bp - 8], 0x8c
L_078b:
    mov ax, word [bp - 8]
    sub ax, word [bp - 6]
    inc ax
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, word [bp - 6]
    and ax, strict word 0xfffc
    TRR 0x8b, di, ax
    mov ax, word [bp - 4]
    shl ax, 2
    mov dx, word [0x5df6]
    TRR 0x2b, dx, ax
    mov word [bp - 6], dx
    mov ax, word [bp - 4]
    shl ax, 2
    mov dx, word [0x5df6]
    TRR 0x03, dx, ax
    mov word [bp - 8], dx
    cmp word [bp - 6], 8
    jge short L_07ce
    mov word [bp - 6], 8
L_07ce:
    cmp word [bp - 8], 0x34
    jle short L_07d9
    mov word [bp - 8], 0x34
L_07d9:
    mov ax, word [bp - 8]
    sub ax, word [bp - 6]
    inc ax
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, word [bp - 6]
    mov word [bp - 0xa], ax
L_07f1:
    push word [bp - 0xa]
    TRR 0x8b, ax, di
    dec ax
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0807
    jmp near L_0a3f
L_0807:
    push word [bp - 0xa]
    push di
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_081a
    jmp near L_0a3f
L_081a:
    push word [bp - 0xa]
    push di
    call 0x1342:0x002f   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_082f
    jmp near L_0a3f
L_082f:
    push word [bp - 0xa]
    push di
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0339
    add sp, 6
    mov byte [bp - 0xf], al
    cmp byte [0x9210], 2
    jb short L_0861
    mov al, byte [bp - 0xf]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    or byte [es:bx + 0x5d], 0x10
L_0861:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x800
    je short L_08c0
    mov al, byte [bp - 0xf]
    push ax
    push 1
    mov al, byte [bp + 6]
    push ax
    push word [bp - 0xa]
    push di
    push word [bp - 0xa]
    push di
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    mov word [bp - 2], 0
    jmp short L_08b1
L_089c:
    push 2
    push word [bp - 0xa]
    push di
    mov al, byte [bp - 0xf]
    push ax
    call 0x1342:0x002a   ; [reloc]
    add sp, 8
    inc word [bp - 2]
L_08b1:
    push cs
    call L_0000
    mov ah, 0
    shl ax, 1
    cmp ax, word [bp - 2]
    jg short L_089c
    jmp short L_092a
L_08c0:
    cmp byte [0x9210], 1
    ja short L_08fb
    mov al, byte [bp - 0xf]
    push ax
    mov al, byte [bp - 0xf]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa4]
    push ax
    mov al, byte [bp + 6]
    push ax
    push word [bp - 0xa]
    push di
    push word [bp - 0xa]
    push di
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp short L_092a
L_08fb:
    mov word [bp - 2], 0
    jmp short L_091f
L_0902:
    mov al, byte [bp - 0xf]
    push ax
    push 0xa
    mov al, byte [bp + 6]
    push ax
    push word [bp - 0xa]
    push di
    push word [bp - 0xa]
    push di
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    inc word [bp - 2]
L_091f:
    push cs
    call L_0000
    mov ah, 0
    cmp ax, word [bp - 2]
    jg short L_0902
L_092a:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x1000
    je short L_0950
    push word [bp - 0xa]
    push di
    nop
    push cs
    call L_0a5e
    add sp, 4
L_0950:
    mov al, byte [bp - 0xf]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x5a], 0
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2723]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, word [bp - 0xa]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx - 0x78], ax
    mov al, byte [bp - 0xf]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, word [bp - 0xa]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x78]
    push ax
    push word [bp - 0xa]
    TRR 0x8b, ax, di
    dec ax
    push ax
    call 0x136f:0x0052   ; [reloc]
    add sp, 8
    mov al, byte [bp - 0xf]
    push ax
    push 0
    push word [bp - 0xa]
    push di
    call 0x136f:0x0052   ; [reloc]
    add sp, 8
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp - 0xa]
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [es:bx], 0
    dec word [bp + 8]
    mov word [0x5df4], di
    mov ax, word [bp - 0xa]
    mov word [0x5df6], ax
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    cmp al, byte [bp + 0xc]
    jae short L_0a34
    mov byte [bp + 0xa], 1
    jmp short L_0a38
L_0a34:
    mov byte [bp + 0xa], 0
L_0a38:
    mov word [bp - 4], 0
    jmp short L_0a4e
L_0a3f:
    inc word [bp - 4]
    cmp word [bp - 4], 0x1f4
    jle short L_0a4e
    mov al, byte [bp - 0xf]
    jmp short L_0a5a
L_0a4e:
    cmp word [bp + 8], 0
    je short L_0a57
    jmp near L_05e7
L_0a57:
    mov al, byte [bp - 0xf]
L_0a5a:
    pop di
    pop si
    leave
    retf
L_0a5e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov word [bp - 4], 0xfff4
    jmp short L_0ad9
L_0a6d:
    mov si, 0xfff8
    jmp short L_0ad1
L_0a72:
    mov ax, word [bp + 6]
    add ax, word [bp - 4]
    TRR 0x8b, di, ax
    mov ax, word [bp + 8]
    TRR 0x03, ax, si
    mov word [bp - 2], ax
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ad0
    push word [bp - 2]
    push di
    call 0x13f1:0x006b   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_0ad0
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, 0xef
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx], ax
L_0ad0:
    inc si
L_0ad1:
    cmp si, 8
    jle short L_0a72
    inc word [bp - 4]
L_0ad9:
    cmp word [bp - 4], 0xc
    jle short L_0a6d
    pop di
    pop si
    leave
    retf
