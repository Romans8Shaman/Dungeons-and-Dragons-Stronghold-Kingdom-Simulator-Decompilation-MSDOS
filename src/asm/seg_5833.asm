; reconstructed from STRONG.EXE flat seg 5833 (2834 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    cmp byte [bp + 6], 0x22
    jb short L_002b
    push 0
    push 1
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    mov word [bp - 0xa], 0
    mov word [bp - 0xc], 1
    jmp near L_00bb
L_002b:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6c6e]
    push word [es:bx - 0x6c70]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 0xe], dx
    mov word [bp - 0x10], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx - 0x6c70]
    mov ax, word [es:bx + 7]
    mov dx, word [es:bx + 5]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    mov ax, word [bp - 0xe]
    mov dx, word [bp - 0x10]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp - 0xc]
    or ax, word [bp - 0xa]
    jne short L_0090
    add word [bp - 0xc], 1
    adc word [bp - 0xa], 0
L_0090:
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 0xc]
    push word [bp - 2]
    push word [bp - 4]
    push word [bp - 6]
    push word [bp - 8]
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
L_00bb:
    mov bx, word [bp - 0xc]
    mov es, word [bp - 6]
    add bx, word [bp - 8]
    mov byte [es:bx - 1], 0
    mov dx, word [bp - 6]
    mov ax, word [bp - 8]
    leave
    retf
L_00d1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    je short L_0103
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x34]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_010a
L_0103:
    mov dx, ds
    mov ax, 0x6b2f
    jmp short L_010f
L_010a:
    mov dx, ds
    mov ax, 0x6b34
L_010f:
    leave
    retf
L_0111:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov byte [bp - 2], 0
    jmp short L_0174
L_0125:
    push di
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x8b, dx, si
    TRR 0x2b, dx, ax
    push dx
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_0171
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    cmp al, byte [bp - 2]
    jbe short L_0171
    push di
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x8b, dx, si
    TRR 0x2b, dx, ax
    push dx
    call 0x13f1:0x0020   ; [reloc]
    add sp, 4
    jmp short L_017c
L_0171:
    inc byte [bp - 2]
L_0174:
    cmp byte [bp - 2], 4
    jb short L_0125
    TRR 0x33, ax, ax
L_017c:
    pop di
    pop si
    leave
    retf
L_0180:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2ca
    push si
    push di
    cmp byte [bp + 6], 0xff
    jne short L_0192
    jmp near L_0b0e
L_0192:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_01b0
    jmp near L_0b0e
L_01b0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 6], ax
    mov byte [bp - 9], 0
    jmp near L_04ad
L_01cc:
    mov di, 0xfffe
    jmp near L_04a2
L_01d2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, word [bp - 6]
    TRR 0x03, ax, di
    push ax
    call 0x136f:0x0039   ; [reloc]
    add sp, 4
    cmp ax, strict word 0xffff
    je short L_01f2
    jmp near L_04a1
L_01f2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, word [bp - 6]
    TRR 0x03, ax, di
    push ax
    push cs
    call L_0111
    add sp, 4
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 7], al
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 8], al
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_024a
    jmp near L_02fd
L_024a:
    mov al, byte [bp - 8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_026b
    jmp near L_02fd
L_026b:
    cmp si, 0xf8
    jge short L_0274
    jmp near L_02fd
L_0274:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 8
    jae short L_02fd
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x80
    je short L_02b9
    push 9
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_02c8
L_02b9:
    push 8
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
L_02c8:
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp near L_0b0e
L_02fd:
    cmp byte [bp - 9], 1
    jne short L_0367
    cmp si, 0xf8
    jge short L_0367
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 2
    je short L_0367
    push 0xa
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp near L_0b0e
L_0367:
    cmp byte [bp - 9], 2
    jne short L_03d1
    cmp si, 0xf8
    jge short L_03d1
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_03d1
    push 0xb
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp near L_0b0e
L_03d1:
    cmp byte [bp - 9], 3
    jne short L_0437
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, word [bp - 6]
    TRR 0x03, ax, di
    push ax
    call 0x13f1:0x006b   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_0437
    push 0xc
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp near L_0b0e
L_0437:
    cmp byte [bp - 9], 4
    jne short L_04a1
    cmp si, 0xf8
    jge short L_04a1
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x400
    je short L_04a1
    push 0xd
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp near L_0b0e
L_04a1:
    inc di
L_04a2:
    cmp di, 1
    jg short L_04aa
    jmp near L_01d2
L_04aa:
    inc byte [bp - 9]
L_04ad:
    cmp byte [bp - 9], 4
    jae short L_04b6
    jmp near L_01cc
L_04b6:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shl ax, 1
    add ax, word [es:bx + 0x4d]
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x4f], ax
    jb short L_04fb
    mov byte [bp - 0xa], 0
    jmp near L_05fb
L_04fb:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4f]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jb short L_0534
    mov byte [bp - 0xa], 1
    jmp near L_05fb
L_0534:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shl ax, 1
    add ax, word [es:bx + 0x4d]
    shr ax, 2
    pop bx
    pop es
    cmp word [es:bx + 0x4f], ax
    jb short L_057a
    mov byte [bp - 0xa], 2
    jmp near L_05fb
L_057a:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x4f], ax
    jb short L_05b8
    mov byte [bp - 0xa], 3
    jmp short L_05fb
L_05b8:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shr ax, 2
    pop bx
    pop es
    cmp word [es:bx + 0x4f], ax
    jb short L_05f7
    mov byte [bp - 0xa], 4
    jmp short L_05fb
L_05f7:
    mov byte [bp - 0xa], 5
L_05fb:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov dx, 0x28
    imul dx
    pop bx
    pop es
    cmp word [es:bx + 0x62], 0
    jl short L_0646
    jne short L_063f
    cmp word [es:bx + 0x60], ax
    jb short L_0646
L_063f:
    mov byte [bp - 0xd], 0
    jmp near L_077c
L_0646:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov dx, 0x14
    imul dx
    pop bx
    pop es
    cmp word [es:bx + 0x62], 0
    jl short L_0691
    jne short L_068a
    cmp word [es:bx + 0x60], ax
    jb short L_0691
L_068a:
    mov byte [bp - 0xd], 1
    jmp near L_077c
L_0691:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov dx, 0x3c
    imul dx
    shr ax, 2
    pop bx
    pop es
    cmp word [es:bx + 0x62], 0
    jl short L_06df
    jne short L_06d8
    cmp word [es:bx + 0x60], ax
    jb short L_06df
L_06d8:
    mov byte [bp - 0xd], 2
    jmp near L_077c
L_06df:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov dx, 0x14
    imul dx
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x62], 0
    jl short L_072b
    jne short L_0725
    cmp word [es:bx + 0x60], ax
    jb short L_072b
L_0725:
    mov byte [bp - 0xd], 3
    jmp short L_077c
L_072b:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov dx, 0x14
    imul dx
    shr ax, 2
    pop bx
    pop es
    cmp word [es:bx + 0x62], 0
    jl short L_0778
    jne short L_0772
    cmp word [es:bx + 0x60], ax
    jb short L_0778
L_0772:
    mov byte [bp - 0xd], 4
    jmp short L_077c
L_0778:
    mov byte [bp - 0xd], 5
L_077c:
    mov al, byte [bp - 0xd]
    cmp al, byte [bp - 0xa]
    jae short L_078a
    mov al, byte [bp - 0xd]
    mov byte [bp - 0xa], al
L_078a:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shl ax, 1
    add ax, word [es:bx + 0x4d]
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x5b], ax
    jb short L_07cf
    mov byte [bp - 0xc], 0
    jmp near L_08cf
L_07cf:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x5b]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jb short L_0808
    mov byte [bp - 0xc], 1
    jmp near L_08cf
L_0808:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shl ax, 1
    add ax, word [es:bx + 0x4d]
    shr ax, 2
    pop bx
    pop es
    cmp word [es:bx + 0x5b], ax
    jb short L_084e
    mov byte [bp - 0xc], 2
    jmp near L_08cf
L_084e:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x5b], ax
    jb short L_088c
    mov byte [bp - 0xc], 3
    jmp short L_08cf
L_088c:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shr ax, 2
    pop bx
    pop es
    cmp word [es:bx + 0x5b], ax
    jb short L_08cb
    mov byte [bp - 0xc], 4
    jmp short L_08cf
L_08cb:
    mov byte [bp - 0xc], 5
L_08cf:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shl ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x54], ax
    jb short L_090e
    mov byte [bp - 0xb], 0
    jmp near L_09e8
L_090e:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x54]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jb short L_0947
    mov byte [bp - 0xb], 1
    jmp near L_09e8
L_0947:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x54], ax
    jb short L_0985
    mov byte [bp - 0xb], 2
    jmp short L_09e8
L_0985:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x54], 0
    jl short L_09a6
    mov byte [bp - 0xb], 3
    jmp short L_09e8
L_09a6:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    neg ax
    pop bx
    pop es
    cmp word [es:bx + 0x54], ax
    jb short L_09e4
    mov byte [bp - 0xb], 4
    jmp short L_09e8
L_09e4:
    mov byte [bp - 0xb], 5
L_09e8:
    cmp byte [bp - 0xa], 0
    jbe short L_0a46
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 0xc]
    jb short L_0a46
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 0xb]
    jb short L_0a46
    mov al, byte [bp - 0xa]
    add al, 0x12
    push ax
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp near L_0b0e
L_0a46:
    cmp byte [bp - 0xc], 0
    jbe short L_0a9b
    mov al, byte [bp - 0xc]
    cmp al, byte [bp - 0xb]
    jb short L_0a9b
    mov al, byte [bp - 0xc]
    add al, 0xd
    push ax
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp short L_0b0e
L_0a9b:
    cmp byte [bp - 0xb], 0
    jbe short L_0ae8
    mov al, byte [bp - 0xb]
    add al, 0x17
    push ax
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push cs
    call L_00d1
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp short L_0b0e
L_0ae8:
    push cs
    call L_00d1
    push dx
    push ax
    push word [0x6ac6]
    push word [0x6ac4]
    push ss
    lea ax, [bp - 0x2ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
L_0b0e:
    pop di
    pop si
    leave
    retf
