; reconstructed from STRONG.EXE flat seg 3ce8 (13414 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_0014
L_0008:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:si - 0x6f22], 0xff
    inc si
L_0014:
    cmp si, 4
    jle short L_0008
    TRR 0x33, cx, cx
    jmp short L_006f
L_001d:
    TRR 0x8b, bx, cx
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_006e
    TRR 0x8b, bx, cx
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x89], 0xff
    je short L_006e
    TRR 0x8b, bx, cx
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x89]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8a, bl, cl
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx - 0x6f22], al
L_006e:
    inc cx
L_006f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, cx
    jg short L_001d
    pop si
    pop bp
    retf
L_0081:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x304
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9016], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x26a8], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9286]
    push word [es:0x9284]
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
    push 0xa000
    push 0xec
    push 0x96
    push 0xde
    push 7
    push 0xc
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push ss
    lea ax, [bp - 0x304]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8b87]
    push word [es:0x8b85]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x92a6]
    push word [es:0x92a4]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x92a2]
    push word [es:0x92a0]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    leave
    retf
L_0166:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x493b
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0xa]
    push ax
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8b87]
    push word [es:0x8b85]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    leave
    retf
L_01a3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 1], 0
    jmp short L_01c5
L_01af:
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, byte [bp - 1]
    inc al
    mov byte [bp - 1], al
L_01c5:
    mov al, byte [bp + 6]
    dec byte [bp + 6]
    TRR 0x0a, al, al
    jne short L_01af
    mov al, byte [bp - 1]
    leave
    retf
L_01d4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 1], 0
    jmp short L_022a
L_01e0:
    push 6
    push 3
    push cs
    call L_01a3
    add sp, 4
    push ax
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x02, dl, al
    mov al, byte [bp - 1]
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x29], dl
    mov al, byte [bp - 1]
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x29], 0x12
    jb short L_0227
    mov al, byte [bp - 1]
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x29], 0x12
L_0227:
    inc byte [bp - 1]
L_022a:
    cmp byte [bp - 1], 6
    jb short L_01e0
    les bx, [bp + 6]
    or byte [es:bx + 0x28], 0x20
    leave
    retf
L_023a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov bx, 0xa
    cwd
    idiv bx
    TRR 0x8b, di, dx
    cmp di, 1
    jne short L_0263
    cmp si, 0xb
    je short L_0263
    mov word [bp - 2], ds
    mov word [bp - 4], 0x4baa
    jmp short L_0293
L_0263:
    cmp di, 2
    jne short L_0277
    cmp si, 0xc
    je short L_0277
    mov word [bp - 2], ds
    mov word [bp - 4], 0x4bad
    jmp short L_0293
L_0277:
    cmp di, 3
    jne short L_028b
    cmp si, 0xd
    je short L_028b
    mov word [bp - 2], ds
    mov word [bp - 4], 0x4bb0
    jmp short L_0293
L_028b:
    mov word [bp - 2], ds
    mov word [bp - 4], 0x4bb3
L_0293:
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    pop di
    pop si
    leave
    retf
L_029d:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 4
    jne short L_02b8
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 0xc
    jbe short L_02b8
    mov al, 0xc
    jmp short L_02ef
L_02b8:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 5
    jne short L_02d0
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 0xa
    jbe short L_02d0
    mov al, 0xa
    jmp short L_02ef
L_02d0:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 6
    jne short L_02e8
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 8
    jbe short L_02e8
    mov al, 8
    jmp short L_02ef
L_02e8:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x30]
L_02ef:
    pop bp
    retf
L_02f1:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 4
    jne short L_030c
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 0xc
    jb short L_030c
    mov al, 1
    jmp short L_033e
L_030c:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 5
    jne short L_0324
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 0xa
    jb short L_0324
    mov al, 1
    jmp short L_033e
L_0324:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 6
    jne short L_033c
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 8
    jb short L_033c
    mov al, 1
    jmp short L_033e
L_033c:
    mov al, 0
L_033e:
    pop bp
    retf
L_0340:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 4
    jne short L_0362
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 0xc
    jb short L_0362
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x30]
    add al, 0x37
    jmp short L_03a2
L_0362:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 5
    jne short L_0381
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 0xa
    jb short L_0381
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x30]
    add al, 0x39
    jmp short L_03a2
L_0381:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 6
    jne short L_03a0
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 8
    jb short L_03a0
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x30]
    add al, 0x39
    jmp short L_03a2
L_03a0:
    mov al, 0x30
L_03a2:
    pop bp
    retf
L_03a4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x38
    lea ax, [bp - 0x38]
    push ss
    push ax
    push ds
    push 0x49a5
    mov cx, 0x38
    call 0x0000:0x094f   ; [reloc]
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 0xff
    jne short L_03cd
    mov dx, ds
    mov ax, 0x4b75
    jmp near L_044c
L_03cd:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x86], 0
    je short L_03ff
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    shl ax, 3
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0x34]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov dx, word [bx + 0x4957]
    mov ax, word [bx + 0x4955]
    jmp short L_044c
L_03ff:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 9
    jae short L_041d
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2f], 6
    jne short L_0447
    les bx, [bp + 6]
    cmp byte [es:bx + 0x30], 8
    jb short L_0447
L_041d:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    shl ax, 3
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0x34]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    lea dx, [bp - 0x38]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov dx, word [ss:bx + 2]
    mov ax, word [ss:bx]
    jmp short L_044c
L_0447:
    mov dx, ds
    mov ax, 0x4b75
L_044c:
    leave
    retf
L_044e:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    TRR 0x33, di, di
    mov cl, 0
    TRR 0x33, si, si
    jmp short L_04a5
L_045b:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_04a4
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04a4
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x84]
    mov ah, 0
    TRR 0x03, di, ax
    inc cl
L_04a4:
    inc si
L_04a5:
    mov al, byte [0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_045b
    TRR 0x0a, cl, cl
    je short L_04c0
    TRR 0x8a, al, cl
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    TRR 0x33, dx, dx
    pop bx
    div bx
    TRR 0x8b, di, ax
L_04c0:
    TRR 0x8b, ax, di
    pop di
    pop si
    pop bp
    retf
L_04c6:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov dx, word [bp + 0xa]
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    pop bp
    retf
L_0519:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov dx, word [bp + 0xa]
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    mov al, byte [bp + 0xc]
    push ax
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    pop bp
    retf
L_056e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xf4
    push si
    push di
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x28]
    mov byte [bp - 4], al
    test byte [bp - 4], 0x20
    je short L_0600
    mov di, 0x1b
    TRR 0x33, si, si
    jmp short L_05fb
L_058e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x15
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], di
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    TRR 0x8b, bx, si
    shl bx, 2
    push word [bx + 0x4947]
    push word [bx + 0x4945]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    les bx, [bp + 6]
    mov al, byte [es:bx + si + 0x29]
    mov ah, 0
    push ax
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push 0x31
    push ss
    lea ax, [bp - 0x7c]
    push ax
    push cs
    call L_04c6
    add sp, 6
    add di, 0xa
    inc si
L_05fb:
    cmp si, 6
    jl short L_058e
L_0600:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xc
    test byte [bp - 4], 2
    jne short L_0615
    jmp near L_06b6
L_0615:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x15
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_03a4
    add sp, 4
    push dx
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push 3
    mov ax, 0x7d
    sub ax, word [bp - 2]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_03a4
    add sp, 4
    push dx
    push ax
    push ds
    push 0x4cd4
    push ss
    lea ax, [bp - 0xf4]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_06b6:
    test byte [bp - 4], 4
    je short L_06fc
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x4929]
    push word [bx + 0x4927]
    push ds
    push 0x4cdb
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_06fc:
    test byte [bp - 4], 1
    je short L_0749
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0xed]
    push word [es:bx + 0xeb]
    push ds
    push 0x4cdf
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0749:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    test byte [bp - 4], 0x40
    jne short L_076a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_076a
    jmp near L_0d77
L_076a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4ce2
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0x7d
    les bx, [bp + 6]
    push word [es:bx + 0x4d]
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x82
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x51]
    push ax
    call 0x1363:0x002f   ; [reloc]
    add sp, 2
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4ced
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    push 0
    push word [es:bx + 0x4f]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x82
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4cf8
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    push word [es:bx + 0x62]
    push word [es:bx + 0x60]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d04
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0x7d
    les bx, [bp + 6]
    push word [es:bx + 0x5b]
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x82
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d0c
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    push word [es:bx + 0x80]
    push word [es:bx + 0x7e]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xf
    les bx, [bp + 6]
    cmp word [es:bx + 0xa0], 0
    jne short L_093e
    jmp near L_0a34
L_093e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    les bx, [bp + 6]
    cmp word [es:bx + 0xa2], 0
    jl short L_099c
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d19
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0x7d
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xa2]
    cwd
    push dx
    push ax
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    jmp short L_09e3
L_099c:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d25
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0x7d
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xa2]
    neg ax
    cwd
    push dx
    push ax
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_09e3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x82
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d2f
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    push 0
    push word [es:bx + 0xa0]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_0a34:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d3a
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x54]
    cwd
    push dx
    push ax
    push ss
    lea ax, [bp - 0x7c]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d41
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    push word [es:bx + 0x58]
    push word [es:bx + 0x56]
    push ss
    lea ax, [bp - 0x7c]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d46
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    push word [es:bx + 0x8c]
    push word [es:bx + 0x8a]
    push ss
    lea ax, [bp - 0x7c]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d54
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x51]
    push ax
    call 0x13f1:0x0034   ; [reloc]
    add sp, 2
    push dx
    push ax
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x37
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d60
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xdc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8993]
    push word [es:0x8991]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    nop
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    nop
    push cs
    call L_1b1d
    mov byte [bp - 3], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xf
    les bx, [bp + 6]
    cmp byte [es:bx + 0x86], 0
    jne short L_0c2f
    jmp near L_0d77
L_0c2f:
    cmp byte [bp - 3], 0xff
    jne short L_0c38
    jmp near L_0d77
L_0c38:
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 8
    jbe short L_0c57
    jmp near L_0d77
L_0c57:
    push 0xe0
    push 0x7d
    push ds
    push 0x4d6c
    push cs
    call L_0519
    add sp, 8
    push 0xe0
    push 0xdc
    push ds
    push 0x4d77
    push cs
    call L_0519
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d83
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0x7d
    push cs
    call L_044e
    push ax
    push ds
    push 0x4d8b
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    push 0xdc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x92ca]
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x4d90
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0x7d
    call 0x13c2:0x0039   ; [reloc]
    mov ah, 0
    push ax
    push ds
    push 0x4d8b
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    push 0xdc
    call 0x13c2:0x002a   ; [reloc]
    push ax
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_0d77:
    pop di
    pop si
    leave
    retf
L_0d7b:
    push bp
    TRR 0x8b, bp, sp
    mov cl, byte [bp + 6]
    TRR 0x8a, al, cl
    mov ah, 0
    les bx, [bp + 8]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x29], 0x12
    jb short L_0d95
    mov al, 0
    jmp short L_0dbc
L_0d95:
    mov dl, 0
    jmp short L_0db5
L_0d99:
    TRR 0x8a, al, dl
    mov ah, 0
    les bx, [bp + 8]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x29], 0xa
    jbe short L_0db3
    TRR 0x8a, al, cl
    TRR 0x3a, al, dl
    je short L_0db3
    mov al, 1
    jmp short L_0dbc
L_0db3:
    inc dl
L_0db5:
    cmp dl, 2
    jbe short L_0d99
    mov al, 0
L_0dbc:
    pop bp
    retf
L_0dbe:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x28
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x49dd
    mov cx, 7
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x10]
    push ss
    push ax
    push ds
    push 0x49e4
    mov cx, 7
    call 0x0000:0x094f   ; [reloc]
L_0de6:
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov word [bp - 0x26], ds
    mov word [bp - 0x28], 0x4d9b
    mov byte [bp - 0x17], 1
    push word [bp + 8]
    push word [bp + 6]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    push ax
    push cs
    call L_0d7b
    add sp, 6
    TRR 0x0a, al, al
    je short L_0e83
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp - 0x17]
    mov dh, 0
    lea bx, [bp - 0x15]
    TRR 0x03, dx, bx
    TRR 0x8b, bx, dx
    mov byte [ss:bx], al
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x4947]
    mov dx, word [bx + 0x4945]
    mov bl, byte [bp - 0x17]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x28]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 0x17]
L_0e83:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 0x10]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp byte [ss:bx], 0xff
    jne short L_0e9c
    jmp near L_0f1c
L_0e9c:
    push word [bp + 8]
    push word [bp + 6]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 0x10]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    push ax
    push cs
    call L_0d7b
    add sp, 6
    TRR 0x0a, al, al
    je short L_0f1c
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 0x10]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov dl, byte [bp - 0x17]
    mov dh, 0
    lea bx, [bp - 0x15]
    TRR 0x03, dx, bx
    TRR 0x8b, bx, dx
    mov byte [ss:bx], al
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 0x10]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x4947]
    mov dx, word [bx + 0x4945]
    mov bl, byte [bp - 0x17]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x28]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 0x17]
L_0f1c:
    cmp byte [bp - 0x17], 1
    jne short L_0f27
    mov al, 1
    jmp near L_1093
L_0f27:
    push ds
    push 0x4da2
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    mov al, byte [bp - 0x17]
    mov ah, 0
    push ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov byte [bp - 0x18], al
    mov al, byte [bp - 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0f5d
    mov al, 0
    jmp near L_1093
L_0f5d:
    cmp byte [bp - 0x18], 1
    jne short L_0f68
    mov al, 1
    jmp near L_1093
L_0f68:
    mov al, byte [bp - 0x18]
    mov ah, 0
    lea dx, [bp - 0x16]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0x15], al
    push ds
    push 0x4e08
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov word [bp - 0x26], ds
    mov word [bp - 0x28], 0x4e3a
    mov byte [bp - 0x17], 1
    mov byte [bp - 0x16], 0
    jmp short L_1000
L_0fa9:
    mov al, byte [bp - 0x16]
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x29], 0xa
    jbe short L_0ffd
    mov al, byte [bp - 0x15]
    cmp al, byte [bp - 0x16]
    je short L_0ffd
    mov al, byte [bp - 0x17]
    mov ah, 0
    lea dx, [bp - 0x15]
    TRR 0x03, ax, dx
    mov dl, byte [bp - 0x16]
    TRR 0x8b, bx, ax
    mov byte [ss:bx], dl
    mov al, byte [bp - 0x16]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x4947]
    mov dx, word [bx + 0x4945]
    mov bl, byte [bp - 0x17]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x28]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 0x17]
L_0ffd:
    inc byte [bp - 0x16]
L_1000:
    cmp byte [bp - 0x16], 2
    jbe short L_0fa9
    push 0
    push 0
    push 0
    mov al, byte [bp - 0x17]
    mov ah, 0
    push ax
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov byte [bp - 0x18], al
    mov al, byte [bp - 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_102f
    mov al, 0
    jmp short L_1093
L_102f:
    cmp byte [bp - 0x18], 1
    jne short L_1038
    jmp near L_0de6
L_1038:
    mov al, byte [bp - 0x15]
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    inc byte [es:bx + 0x29]
    mov al, byte [bp - 0x18]
    mov ah, 0
    lea dx, [bp - 0x16]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x29]
    add al, 0xfe
    mov dl, byte [bp - 0x18]
    mov dh, 0
    lea bx, [bp - 0x16]
    TRR 0x03, dx, bx
    TRR 0x8b, bx, dx
    mov dl, byte [ss:bx]
    mov dh, 0
    les bx, [bp + 6]
    TRR 0x03, bx, dx
    mov byte [es:bx + 0x29], al
    push cs
    call L_0081
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_056e
    add sp, 4
    jmp near L_0de6
    db 0xe9,0x53,0xfd
L_1093:
    leave
    retf
L_1095:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x4a03
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
L_10ac:
    push ds
    push 0x4f9c
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    push 3
    push ds
    push 0x4927
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov ah, 0
    mov word [bp - 0xa], ax
    cmp word [bp - 0xa], 0
    jne short L_10db
    mov al, 0
    jmp short L_1144
L_10db:
    les bx, [bp + 6]
    mov al, byte [bp - 0xa]
    add al, 0xff
    mov byte [es:bx + 0x33], al
    les bx, [bp + 6]
    or byte [es:bx + 0x28], 4
    cmp byte [0x90e5], 0
    je short L_10fa
    mov al, 1
    jmp short L_1144
L_10fa:
    mov bx, word [bp - 0xa]
    shl bx, 2
    push word [bx + 0x49e9]
    push word [bx + 0x49e7]
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    push 2
    push ss
    lea ax, [bp - 8]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov ah, 0
    mov word [bp - 0xa], ax
    cmp word [bp - 0xa], 0
    jne short L_1134
    mov al, 0
    jmp short L_1144
L_1134:
    cmp word [bp - 0xa], 1
    je short L_113d
    jmp near L_10ac
L_113d:
    mov al, 1
    jmp short L_1144
    db 0xe9,0x68,0xff
L_1144:
    leave
    retf
L_1146:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push ds
    push 0x4fb1
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    push 2
    push ds
    push 0x4933
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov ah, 0
    mov word [bp - 2], ax
    cmp word [bp - 2], 0
    jne short L_117b
    mov al, 0
    jmp short L_1189
L_117b:
    les bx, [bp + 6]
    mov al, byte [bp - 2]
    add al, 0xff
    mov byte [es:bx + 0x34], al
    mov al, 1
L_1189:
    leave
    retf
L_118b:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 6]
    cmp dl, 3
    ja short L_119a
    mov al, 0xfd
    jmp short L_11c9
L_119a:
    cmp dl, 5
    ja short L_11a3
    mov al, 0xfe
    jmp short L_11c9
L_11a3:
    cmp dl, 8
    ja short L_11ac
    mov al, 0xff
    jmp short L_11c9
L_11ac:
    cmp dl, 0xc
    ja short L_11b5
    mov al, 0
    jmp short L_11c9
L_11b5:
    cmp dl, 0xf
    ja short L_11be
    mov al, 1
    jmp short L_11c9
L_11be:
    cmp dl, 0x11
    ja short L_11c7
    mov al, 2
    jmp short L_11c9
L_11c7:
    mov al, 3
L_11c9:
    pop bp
    retf
L_11cb:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x4a0b
    mov cx, 7
    call 0x0000:0x094f   ; [reloc]
    mov word [bp - 2], 0
    TRR 0x33, di, di
    jmp short L_122f
L_11ed:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 0xa]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    push ax
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2d]
    push ax
    push cs
    call L_118b
    add sp, 2
    cbw
    pop dx
    TRR 0x03, dx, ax
    inc dx
    TRR 0x8b, si, dx
    TRR 0x0b, si, si
    jg short L_122b
    mov si, 1
L_122b:
    add word [bp - 2], si
    inc di
L_122f:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x30]
    mov ah, 0
    TRR 0x3b, ax, di
    jg short L_11ed
    les bx, [bp + 6]
    mov al, byte [bp - 2]
    mov byte [es:bx + 0x31], al
    les bx, [bp + 6]
    mov al, byte [bp - 2]
    mov byte [es:bx + 0x32], al
    les bx, [bp + 6]
    or byte [es:bx + 0x28], 0x10
    pop di
    pop si
    leave
    retf
L_125c:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 6]
    TRR 0x8a, al, dl
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 6
    ja short L_1284
    shl bx, 1
    db 0x2e,0xff,0xa7,0x88,0x12   ; jmp word ptr cs:[bx + 0x1288]
    db 0x8a,0xc2,0xeb,0x0e,0xb0,0x0a,0xeb,0x0a,0xb0,0x08,0xeb,0x06,0xb0,0x0b,0xeb,0x02
L_1284:
    mov al, 0
    pop bp
    retf
    db 0x74,0x12,0x74,0x12,0x74,0x12,0x74,0x12,0x78,0x12,0x7c,0x12,0x80,0x12
L_1296:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x9c
    push si
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x4a16
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    call 0x130c:0x0034   ; [reloc]
    push 0
    push 0xae
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0x12], dx
    mov word [bp - 0x14], ax
L_12d1:
    push 0xae
    push 0
    push word [bp - 0x12]
    push word [bp - 0x14]
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    les bx, [bp - 0x14]
    mov byte [es:bx + 0x51], 0xff
L_12ec:
    mov ax, word [0x4a12]
    or ax, word [0x4a14]
    jne short L_130d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x4a14], ax
    mov word [0x4a12], dx
L_130d:
    push word [0x4a14]
    push word [0x4a12]
    call 0x0000:0x0730   ; [reloc]
    add sp, 4
    push cs
    call L_0081
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_01d4
    add sp, 4
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_056e
    add sp, 4
    TRR 0x33, si, si
    mov byte [bp + si - 0x9c], 1
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x4fce
    inc si
    mov byte [bp + si - 0x9c], 0
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
    mov word [bp - 0x10], 0
    jmp short L_13ae
L_137a:
    mov al, byte [bp - 0x10]
    add al, 2
    mov byte [bp + si - 0x9c], al
    mov bx, word [bp - 0x10]
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xed]
    mov dx, word [es:bx + 0xeb]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x90]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
    inc word [bp - 0x10]
L_13ae:
    cmp word [bp - 0x10], 3
    jle short L_137a
    mov byte [bp + si - 0x9c], 6
    les bx, [bp - 0x14]
    cmp byte [es:bx + 0x2d], 9
    jb short L_13e6
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xfd]
    mov dx, word [es:0xfb]
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
    jmp short L_13fd
L_13e6:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
L_13fd:
    mov byte [bp + si - 0x9c], 7
    les bx, [bp - 0x14]
    cmp byte [es:bx + 0x2a], 9
    jb short L_142f
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x101]
    mov dx, word [es:0xff]
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
    jmp short L_1446
L_142f:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
L_1446:
    mov byte [bp + si - 0x9c], 8
    les bx, [bp - 0x14]
    cmp byte [es:bx + 0x2d], 9
    jb short L_1482
    les bx, [bp - 0x14]
    cmp byte [es:bx + 0x2c], 9
    jb short L_1482
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x105]
    mov dx, word [es:0x103]
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
    jmp short L_1499
L_1482:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x90]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
L_1499:
    push ds
    push 0x4fd5
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    push 9
    push ss
    lea ax, [bp - 0x90]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov ah, 0
    mov word [bp - 0xe], ax
    cmp word [bp - 0xe], 0
    je short L_14d6
    lea ax, [bp - 0x9d]
    mov bx, word [bp - 0xe]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    cbw
    mov word [bp - 0xe], ax
L_14d6:
    cmp word [bp - 0xe], 0
    jne short L_14df
    jmp near L_17b2
L_14df:
    cmp word [bp - 0xe], 1
    jne short L_14f1
    mov word [0x4a14], 0
    mov word [0x4a12], 0
L_14f1:
    cmp word [bp - 0xe], 1
    jne short L_14fa
    jmp near L_12ec
L_14fa:
    dec word [bp - 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x909d], 1
    ja short L_1514
    les bx, [bp - 0x14]
    or byte [es:bx + 0x5d], 4
    jmp short L_151c
L_1514:
    les bx, [bp - 0x14]
    or byte [es:bx + 0x5d], 6
L_151c:
    les bx, [bp - 0x14]
    mov al, byte [bp - 0xe]
    add al, 0xff
    mov byte [es:bx + 0x2f], al
    les bx, [bp - 0x14]
    mov al, byte [es:bx + 0x2f]
    push ax
    push cs
    call L_125c
    add sp, 2
    les bx, [bp - 0x14]
    mov byte [es:bx + 0x3e], al
    les bx, [bp - 0x14]
    mov byte [es:bx + 0x30], 6
    les bx, [bp - 0x14]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp - 0x14]
    mov dl, byte [es:bx + 0x30]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    les bx, [bp - 0x14]
    mov word [es:bx + 0x37], ax
    mov word [es:bx + 0x35], dx
    les bx, [bp - 0x14]
    or byte [es:bx + 0x28], 8
    les bx, [bp - 0x14]
    or byte [es:bx + 0x28], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    cmp ax, strict word 1
    je short L_15a5
    cmp ax, strict word 2
    je short L_15b6
    jmp short L_15c7
L_15a5:
    les bx, [bp - 0x14]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0x1f4
    jmp short L_15d6
L_15b6:
    les bx, [bp - 0x14]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0x12c
    jmp short L_15d6
L_15c7:
    les bx, [bp - 0x14]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0x64
L_15d6:
    les bx, [bp - 0x14]
    mov byte [es:bx + 0x85], 7
    les bx, [bp - 0x14]
    mov byte [es:bx + 0x89], 0xff
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_056e
    add sp, 4
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_0dbe
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_161e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91fc], 0
    jne short L_1618
    jmp near L_12d1
L_1618:
    jmp near L_17b2
    db 0xe9,0xb3,0xfc
L_161e:
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_11cb
    add sp, 4
L_162b:
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_056e
    add sp, 4
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_1095
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1661
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91fc], 0
    jne short L_165b
    jmp near L_12d1
L_165b:
    jmp near L_17b2
    db 0xe9,0x70,0xfc
L_1661:
    push cs
    call L_0081
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_056e
    add sp, 4
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_1146
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1697
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91fc], 0
    je short L_162b
    jmp near L_17b2
    db 0xeb,0x94
L_1697:
    push cs
    call L_0166
    push ds
    push 0x500d
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
L_16a7:
    push 0
    push 0
    push 6
    push 0
    push 0
    call 0x132e:0x002f   ; [reloc]
    add sp, 0xa
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0xc]
    or ax, word [bp - 0xa]
    jne short L_16f9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x909c], 0
    je short L_16e7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91fc], 0
    je short L_1661
    jmp near L_17b2
    db 0xe9,0x7a,0xff
L_16e7:
    push cs
    call L_0166
    push ds
    push 0x502a
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    jmp short L_16a7
L_16f9:
    push ds
    push 0x4b75
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0x27
    push word [bp - 0xa]
    push word [bp - 0xc]
    push word [bp - 0x12]
    push word [bp - 0x14]
    call 0x0000:0x2dba   ; [reloc]
    add sp, 0xa
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push word [bp - 0x12]
    push word [bp - 0x14]
    push ds
    push 0x505a
    push ss
    lea ax, [bp - 0x64]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    push 2
    push ss
    lea ax, [bp - 8]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov ah, 0
    mov word [bp - 0xe], ax
    cmp word [bp - 0xe], 0
    jne short L_177f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91fc], 0
    jne short L_177a
    jmp near L_1697
L_177a:
    jmp short L_17b2
    db 0xe9,0x18,0xff
L_177f:
    cmp word [bp - 0xe], 2
    je short L_17b2
    les bx, [bp - 0x14]
    or byte [es:bx + 0x28], 2
    push cs
    call L_0081
    push word [bp - 0x12]
    push word [bp - 0x14]
    push cs
    call L_056e
    add sp, 4
    mov word [0x4a14], 0
    mov word [0x4a12], 0
    mov dx, word [bp - 0x12]
    mov ax, word [bp - 0x14]
    jmp short L_17c4
L_17b2:
    push word [bp - 0x12]
    push word [bp - 0x14]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
L_17c4:
    pop si
    leave
    retf
L_17c7:
    push bp
    TRR 0x8b, bp, sp
    call 0x1315:0x0020   ; [reloc]
    call 0x12bb:0x0039   ; [reloc]
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8971], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896f]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8970], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_1bee
    add sp, 2
    mov al, byte [0x4926]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1833
    call 0x13ac:0x003e   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
L_1833:
    pop bp
    retf
L_1835:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    lea ax, [bp - 0xc]
    push ss
    push ax
    push ds
    push 0x4a1e
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x1315:0x0020   ; [reloc]
    call 0x12bb:0x0039   ; [reloc]
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8971], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896f]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8970], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov word [bp - 2], 0
    jmp near L_1964
L_18bb:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_18d5
    jmp near L_1961
L_18d5:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899f]
    jne short L_1961
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_1961
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x163], 0
    je short L_1948
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x56], 0x2710
    adc word [es:bx + 0x58], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x163], 0
L_1948:
    mov al, byte [bp - 2]
    push ax
    nop
    push cs
    call L_1bee
    add sp, 2
    call 0x13ac:0x003e   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
    jmp near L_1b1b
L_1961:
    inc word [bp - 2]
L_1964:
    mov al, byte [0x90e6]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_1971
    jmp near L_18bb
L_1971:
    call 0x13ac:0x0034   ; [reloc]
    mov al, byte [0x90e4]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1982
    jmp near L_1a78
L_1982:
    mov al, byte [0x90e5]
    cmp al, byte [0x90e3]
    jb short L_1993
    call 0x13d5:0x0089   ; [reloc]
    jmp near L_1b1b
L_1993:
    push cs
    call L_1296
    mov word [bp - 0xe], dx
    mov word [bp - 0x10], ax
    mov ax, word [bp - 0x10]
    or ax, word [bp - 0xe]
    jne short L_19b2
    call 0x13ac:0x003e   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
    jmp near L_1b1b
L_19b2:
    mov word [bp - 2], 0
    jmp short L_19bc
L_19b9:
    inc word [bp - 2]
L_19bc:
    mov al, byte [0x90e6]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_19dd
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x28], 0
    jne short L_19b9
L_19dd:
    mov al, byte [0x90e6]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_1a12
    mov al, byte [bp - 2]
    inc al
    mov byte [0x90e4], al
    mov al, byte [0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0xfe,0xff   ; push word ptr es:[bx - 2]
    db 0x26,0xff,0xb7,0xfc,0xff   ; push word ptr es:[bx - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp short L_1a2d
L_1a12:
    cmp byte [0x90e6], 0x50
    jb short L_1a23
    push 0x1d
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1a23:
    inc byte [0x90e6]
    mov al, byte [0x90e6]
    mov byte [0x90e4], al
L_1a2d:
    les bx, [bp - 0x10]
    or byte [es:bx + 0x28], 0x40
    les bx, [bp - 0x10]
    mov al, byte [0x90e4]
    add al, 0xff
    mov byte [es:bx + 0x51], al
    mov al, byte [0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    mov bx, word [bp - 0xe]
    mov cx, word [bp - 0x10]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0xfe,0xff   ; mov word ptr es:[bx - 2], ax
    db 0x26,0x89,0x8f,0xfc,0xff   ; mov word ptr es:[bx - 4], cx
    mov al, byte [0x90e5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1a72
    les bx, [bp - 0x10]
    mov byte [es:bx + 0x86], 1
L_1a72:
    inc byte [0x90e5]
    jmp short L_1aa8
L_1a78:
    push cs
    call L_0081
    mov al, byte [0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    push word [bp - 0xe]
    push word [bp - 0x10]
    push cs
    call L_056e
    add sp, 4
L_1aa8:
    push word [bp - 0xe]
    push word [bp - 0x10]
    push ds
    push 0x5072
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0
    push 2
    push ss
    lea ax, [bp - 0xc]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov ah, 0
    mov word [bp - 4], ax
    cmp word [bp - 4], 1
    je short L_1af0
    call 0x13ac:0x003e   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
    jmp short L_1b1b
L_1af0:
    mov al, byte [0x90e4]
    mov ah, 0
    dec ax
    mov word [bp - 2], ax
    cmp byte [0x90e5], 1
    je short L_1b0c
    push 1
    call 0x1342:0x0025   ; [reloc]
    add sp, 2
    jmp short L_1b16
L_1b0c:
    push 2
    call 0x1342:0x0025   ; [reloc]
    add sp, 2
L_1b16:
    call 0x13d5:0x0089   ; [reloc]
L_1b1b:
    leave
    retf
L_1b1d:
    push bp
    TRR 0x8b, bp, sp
    mov cl, 0
    jmp short L_1b45
L_1b24:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 0
    je short L_1b43
    TRR 0x8a, al, cl
    jmp short L_1b4f
L_1b43:
    inc cl
L_1b45:
    TRR 0x8a, al, cl
    cmp al, byte [0x90e6]
    jb short L_1b24
    mov al, 0xff
L_1b4f:
    pop bp
    retf
L_1b51:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push cs
    call L_1b1d
    mov byte [bp - 1], al
    mov al, byte [bp + 6]
    mov byte [bp - 2], al
L_1b64:
    mov al, byte [bp - 2]
    cmp al, byte [0x90e6]
    jae short L_1bcf
    mov al, byte [bp - 2]
    cmp al, byte [bp - 1]
    je short L_1bcf
    mov al, byte [bp - 2]
    cmp al, byte [bp + 6]
    je short L_1bcf
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_1bcf
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0x3f]
    jne short L_1bcf
    mov al, byte [bp - 2]
    jmp short L_1bec
L_1bcf:
    inc byte [bp - 2]
    mov al, byte [bp - 2]
    cmp al, byte [0x90e6]
    jb short L_1bdf
    mov byte [bp - 2], 0
L_1bdf:
    mov al, byte [bp - 2]
    cmp al, byte [bp + 6]
    je short L_1bea
    jmp near L_1b64
L_1bea:
    mov al, 0xff
L_1bec:
    leave
    retf
L_1bee:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x21c
    push si
    push di
    call 0x130c:0x0034   ; [reloc]
    push cs
    call L_044e
    TRR 0x8b, di, ax
    call 0x13ac:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov word [0x90da], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov word [0x90d8], ax
    mov byte [bp - 0x13], 0
    mov byte [0x4926], 0
    mov byte [bp - 2], 0
L_1c2c:
    push cs
    call L_0081
    mov al, byte [bp + 6]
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
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1c7e
    les bx, [bp - 6]
    mov ax, word [es:bx + 0x39]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x899f], ax
    les bx, [bp - 6]
    mov ax, word [es:bx + 0x3b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x899d], ax
    jmp short L_1c9a
L_1c7e:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90da]
    mov es, ax
    mov word [es:0x899f], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90d8]
    mov es, ax
    mov word [es:0x899d], dx
L_1c9a:
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 6]
    mov es, ax
    mov byte [es:0x4b6e], dl
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4b6d], 0xfe
    call 0x130c:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4b6e], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4b6d], 0xff
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_056e
    add sp, 4
    push cs
    call L_1b1d
    mov byte [bp - 1], al
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1ced
    jmp near L_1d75
L_1ced:
    mov al, byte [bp - 1]
    cmp al, byte [bp + 6]
    jne short L_1d70
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x6a88]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1d39
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x49ed]
    push word [bx + 0x49eb]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x91e4]
    inc ax
    push ax
    push ds
    push 0x5081
    push ss
    lea ax, [bp - 0x1f4]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    jmp short L_1d75
L_1d39:
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x49f9]
    push word [bx + 0x49f7]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x91e4]
    inc ax
    push ax
    push ds
    push 0x508d
    push ss
    lea ax, [bp - 0x1f4]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    jmp short L_1d75
    db 0xeb,0x05
L_1d70:
    mov byte [bp - 0x1f4], 0
L_1d75:
    TRR 0x33, si, si
    les bx, [bp - 6]
    cmp byte [es:bx + 0x3f], 0
    jne short L_1def
    cmp byte [bp - 1], 0xff
    je short L_1def
    mov al, byte [bp - 1]
    cmp al, byte [bp + 6]
    je short L_1def
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    shl ax, 3
    mov dl, byte [bp - 1]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov dl, byte [es:bx + 0x34]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x4957]
    mov dx, word [bx + 0x4955]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x21c]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    mov byte [bp + si - 0x10], 2
    inc si
    jmp short L_1e0a
L_1def:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    mov byte [bp + si - 0x10], 2
    inc si
L_1e0a:
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1e3c
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_1b51
    add sp, 2
    cmp al, 0xff
    je short L_1e3c
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50a5
    jmp short L_1e52
L_1e3c:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
L_1e52:
    mov byte [bp + si - 0x10], 3
    inc si
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1ed3
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x5d]
    mov ah, 0
    test ax, 2
    jne short L_1e88
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50b1
    jmp short L_1e9c
L_1e88:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50c1
L_1e9c:
    mov byte [bp + si - 0x10], 8
    inc si
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50cc
    mov byte [bp + si - 0x10], 4
    inc si
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50d3
    mov byte [bp + si - 0x10], 5
    inc si
L_1ed3:
    les bx, [bp - 6]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1f1a
    mov al, byte [bp - 1]
    cmp al, byte [bp + 6]
    jne short L_1f1a
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50dc
    mov byte [bp + si - 0x10], 6
    inc si
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50e9
    mov byte [bp + si - 0x10], 7
    inc si
L_1f1a:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50f6
    mov byte [bp + si - 0x10], 0xa
    inc si
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x21c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50fb
    mov byte [bp + si - 0x10], 1
    inc si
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
    jne short L_1fb7
    mov al, byte [bp - 0x13]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1fb7
    call 0x13c2:0x0039   ; [reloc]
    mov ah, 0
    TRR 0x3b, ax, di
    jg short L_1f8b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf1], 0x41
    jmp short L_1fa8
L_1f8b:
    cmp di, 0x1e
    jg short L_1f9d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf1], 0x5b
    jmp short L_1fa8
L_1f9d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf1], 0x3c
L_1fa8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0x3c
    mov byte [bp - 0x13], 1
L_1fb7:
    push 0
    push ss
    lea ax, [bp - 0x1f4]
    push ax
    push si
    push ss
    lea ax, [bp - 0x21c]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov byte [bp - 0x11], al
    cmp byte [bp - 0x11], 0
    je short L_1fe9
    mov al, byte [bp - 0x11]
    mov ah, 0
    lea dx, [bp - 0x11]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0x11], al
L_1fe9:
    mov byte [bp - 0x12], 0
    mov byte [bp - 2], 0
    mov al, byte [bp - 0x11]
    mov ah, 0
    sub ax, strict word 2
    TRR 0x8b, bx, ax
    cmp bx, 8
    jbe short L_2003
    jmp near L_212c
L_2003:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x68,0x21   ; jmp word ptr cs:[bx + 0x2168]
    db 0xe9,0x1f,0x01,0x8a,0x46,0xff,0x88,0x46,0x06,0xc6,0x46,0xee,0x01,0xe9,0x12,0x01,0x8a,0x46,0x06,0x50,0x0e,0xe8,0x2f,0xfb,0x83,0xc4,0x02,0x88,0x46,0x06,0xc6,0x46,0xee,0x01,0xe9,0xfd,0x00,0x8a,0x46,0x06,0x50,0x90,0x0e,0xe8,0x41,0x0d,0x83,0xc4,0x02,0xa0,0x26,0x49,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0xe5,0x00,0xc6,0x46,0xee,0x01,0xe9,0xde,0x00,0xe9,0xdb,0x00,0x8a,0x46,0x06,0x50,0x90,0x0e,0xe8,0x9c,0x06,0x83,0xc4,0x02,0xa0,0x26,0x49,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0xc3,0x00,0xc6,0x46,0xee,0x01,0xe9,0xbc,0x00,0xe9,0xb9,0x00,0x68,0xff,0x00,0x90,0x0e,0xe8,0xfe,0x0c,0x83,0xc4,0x02,0xa0,0x26,0x49,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0xa2,0x00,0xc6,0x46,0xee,0x01,0xe9,0x9b,0x00,0xe9,0x98,0x00,0x68,0xff,0x00,0x90,0x0e,0xe8,0x5a,0x06,0x83,0xc4,0x02,0xa0,0x26,0x49,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0x81,0x00,0xc6,0x46,0xee,0x01,0xeb,0x7b,0xeb,0x79,0xc4,0x5e,0xfa,0x26,0x80,0x77,0x5d,0x02,0xc4,0x5e,0xfa,0x26,0x8a,0x47,0x5d,0xb4,0x00,0xa9,0x02,0x00,0x75,0x29,0xff,0x76,0xfc,0xff,0x76,0xfa,0x16,0x8d,0x46,0x9c,0x50,0x9a,0x2a,0x00,0x22,0x13,0x83,0xc4,0x08,0x52,0x50,0x1e,0x68,0x00,0x51,0x16,0x8d,0x86,0x0c,0xfe,0x50,0x9a,0x7a,0x00,0x37,0x13,0x83,0xc4,0x0c,0xeb,0x27,0xff,0x76,0xfc,0xff,0x76,0xfa,0x16,0x8d,0x46,0x9c,0x50,0x9a,0x2a,0x00,0x22,0x13,0x83,0xc4,0x08,0x52,0x50,0x1e,0x68,0x27,0x51,0x16,0x8d,0x86,0x0c,0xfe,0x50,0x9a,0x7a,0x00,0x37,0x13,0x83,0xc4,0x0c,0xc6,0x46,0xfe,0x01,0xc6,0x46,0xee,0x01,0xeb,0x09,0x9a,0x20,0x00,0x0d,0x14,0xc6,0x46,0xee,0x01
L_212c:
    cmp byte [bp - 0x12], 0
    je short L_2135
    jmp near L_1c2c
L_2135:
    mov al, byte [0x4926]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2164
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90da]
    mov es, ax
    mov word [es:0x899f], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90d8]
    mov es, ax
    mov word [es:0x899d], dx
    call 0x130c:0x0034   ; [reloc]
    call 0x12f8:0x002a   ; [reloc]
L_2164:
    pop di
    pop si
    leave
    retf
    db 0x0d,0x20,0x1a,0x20,0x2f,0x20,0x51,0x20,0x73,0x20,0x94,0x20,0xb3,0x20,0x2c,0x21,0x23,0x21
L_217a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    cmp word [bp + 0xc], 0
    jg short L_21a7
    jl short L_218e
    cmp word [bp + 0xa], 0
    jae short L_21a7
L_218e:
    mov byte [bp - 1], 1
    mov ax, word [bp + 0xc]
    mov dx, word [bp + 0xa]
    neg ax
    neg dx
    sbb ax, strict word 0
    mov word [bp + 0xc], ax
    mov word [bp + 0xa], dx
    jmp short L_21ab
L_21a7:
    mov byte [bp - 1], 0
L_21ab:
    push 0
    push 0xa
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x09d3   ; [reloc]
    add al, 0x30
    les bx, [bp + 6]
    mov byte [es:bx], al
    les bx, [bp + 6]
    mov byte [es:bx + 1], 0
    jmp near L_2262
L_21cd:
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    and ax, strict word 3
    cmp ax, strict word 3
    jne short L_2210
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    inc ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    mov ax, word [bp + 6]
    inc ax
    push word [bp + 8]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    les bx, [bp + 6]
    mov byte [es:bx], 0x2c
L_2210:
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    inc ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    mov ax, word [bp + 6]
    inc ax
    push word [bp + 8]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 0
    push 0xa
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp + 0xc], dx
    mov word [bp + 0xa], ax
    push 0
    push 0xa
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x09d3   ; [reloc]
    add al, 0x30
    les bx, [bp + 6]
    mov byte [es:bx], al
L_2262:
    push 0
    push 0xa
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x0b, ax, dx
    je short L_2278
    jmp near L_21cd
L_2278:
    cmp byte [bp - 1], 0
    je short L_22ab
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    inc ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    mov ax, word [bp + 6]
    inc ax
    push word [bp + 8]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    les bx, [bp + 6]
    mov byte [es:bx], 0x2d
L_22ab:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    leave
    retf
L_22b3:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov cl, byte [bp + 6]
    les bx, [bp + 0xc]
    mov word [es:bx], 0
    les bx, [bp + 0x10]
    mov word [es:bx], 0
    TRR 0x33, si, si
    jmp near L_23ea
L_22cf:
    cmp cl, 0xff
    je short L_22d7
    jmp near L_2371
L_22d7:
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
    je short L_230a
    jmp near L_23e9
L_230a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp + 8]
    jae short L_2329
    jmp near L_23e9
L_2329:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp + 0xa]
    jbe short L_2348
    jmp near L_23e9
L_2348:
    les bx, [bp + 0xc]
    inc word [es:bx]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    les bx, [bp + 0x10]
    add word [es:bx], ax
    jmp short L_23e9
    db 0xeb,0x78
L_2371:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    TRR 0x3a, al, cl
    jne short L_23e9
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp + 8]
    jb short L_23e9
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp + 0xa]
    ja short L_23e9
    les bx, [bp + 0xc]
    inc word [es:bx]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    les bx, [bp + 0x10]
    add word [es:bx], ax
L_23e9:
    inc si
L_23ea:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_23f9
    jmp near L_22cf
L_23f9:
    pop si
    pop bp
    retf
L_23fc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov word [bp - 2], 0
    les bx, [bp + 0xa]
    mov word [es:bx], 0
    les bx, [bp + 0xe]
    mov word [es:bx], 0
    les bx, [bp + 0x12]
    mov word [es:bx], 0
    les bx, [bp + 0x16]
    mov word [es:bx], 0
    les bx, [bp + 0x1a]
    mov word [es:bx], 0
    les bx, [bp + 0x1e]
    mov word [es:bx], 0
    les bx, [bp + 0x22]
    mov word [es:bx], 0
    mov si, 0xf8
    jmp near L_25f6
L_2447:
    cmp byte [bp + 6], 0xff
    je short L_2450
    jmp near L_2543
L_2450:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    jne short L_246d
    jmp near L_25f5
L_246d:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_24a2
    jmp near L_25f5
L_24a2:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    TRR 0x8a, cl, al
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x133]
    cmp al, byte [bp + 8]
    je short L_24d7
    jmp near L_25f5
L_24d7:
    inc word [bp - 2]
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    jne short L_24fb
    les bx, [bp + 0xa]
    inc word [es:bx]
    jmp near L_25f5
L_24fb:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 2
    jne short L_251c
    les bx, [bp + 0xe]
    inc word [es:bx]
    jmp near L_25f5
L_251c:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 3
    je short L_2537
    jmp near L_25f5
L_2537:
    les bx, [bp + 0x12]
    inc word [es:bx]
    jmp near L_25f5
    db 0xe9,0xb2,0x00
L_2543:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp + 6]
    je short L_2562
    jmp near L_25f5
L_2562:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    TRR 0x8a, cl, al
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x133]
    cmp al, byte [bp + 8]
    jne short L_25f5
    inc word [bp - 2]
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    jne short L_25b7
    les bx, [bp + 0xa]
    inc word [es:bx]
    jmp short L_25f5
L_25b7:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 2
    jne short L_25d7
    les bx, [bp + 0xe]
    inc word [es:bx]
    jmp short L_25f5
L_25d7:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 3
    jne short L_25f5
    les bx, [bp + 0x12]
    inc word [es:bx]
L_25f5:
    inc si
L_25f6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    jbe short L_2605
    jmp near L_2447
L_2605:
    TRR 0x33, di, di
    jmp near L_26b9
L_260a:
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    cmp al, byte [bp + 6]
    je short L_2625
    jmp near L_26b8
L_2625:
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    TRR 0x8a, cl, al
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x133]
    cmp al, byte [bp + 8]
    jne short L_26b8
    les bx, [bp + 0x16]
    inc word [es:bx]
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    jne short L_267a
    les bx, [bp + 0x1a]
    inc word [es:bx]
    jmp short L_26b8
L_267a:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 2
    jne short L_269a
    les bx, [bp + 0x1e]
    inc word [es:bx]
    jmp short L_26b8
L_269a:
    TRR 0x8a, al, cl
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 3
    jne short L_26b8
    les bx, [bp + 0x22]
    inc word [es:bx]
L_26b8:
    inc di
L_26b9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x91df], di
    jbe short L_26c8
    jmp near L_260a
L_26c8:
    les bx, [bp + 0x1e]
    mov ax, word [es:bx]
    les bx, [bp + 0x22]
    add ax, word [es:bx]
    sub word [bp - 2], ax
    les bx, [bp + 0x1e]
    mov ax, word [es:bx]
    les bx, [bp + 0xa]
    sub word [es:bx], ax
    les bx, [bp + 0x22]
    mov ax, word [es:bx]
    les bx, [bp + 0xe]
    sub word [es:bx], ax
    mov ax, word [bp - 2]
    pop di
    pop si
    leave
    retf
L_26f6:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x156
    push si
    push di
    lea ax, [bp - 0x156]
    push ss
    push ax
    push ds
    push 0x4ada
    mov cx, 0x14
    call 0x0000:0x094f   ; [reloc]
    TRR 0x33, si, si
    jmp short L_273a
L_2715:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x156]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx + 2]
    mov dx, word [ss:bx]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x142]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
L_273a:
    cmp si, 5
    jl short L_2715
    TRR 0x33, si, si
    jmp short L_2769
L_2743:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x12e]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    mov dx, 6
    imul dx
    push bx
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x4a2a]
    mov dx, word [bx + 0x4a28]
    pop bx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
L_2769:
    cmp si, 0x1e
    jl short L_2743
    mov byte [bp - 0x15], 2
    push cs
    call L_0081
    mov byte [bp - 0x16], 0
L_277a:
    cmp byte [bp - 0x15], 2
    je short L_278f
    cmp byte [bp - 0x15], 3
    je short L_278f
    cmp byte [bp - 0x15], 4
    je short L_278f
    jmp near L_2b09
L_278f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x26a8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_27a4
    push cs
    call L_0081
    jmp short L_27c9
L_27a4:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8b87]
    push word [es:0x8b85]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_27c9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    cmp byte [bp + 6], 0xff
    jne short L_280a
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x5293
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp near L_2890
L_280a:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push 3
    push 0x69
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp - 2]
    push word [bp - 4]
    push ss
    lea ax, [bp - 0x66]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_03a4
    add sp, 4
    push dx
    push ax
    push ds
    push 0x52a1
    push ss
    lea ax, [bp - 0xb6]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_2890:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x52bd
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push 0xe0
    push 0x64
    push ds
    push 0x52c7
    push cs
    call L_0519
    add sp, 8
    push 0xe0
    push 0x8c
    push ds
    push 0x52cd
    push cs
    call L_0519
    add sp, 8
    push 0xe0
    push 0xb4
    push ds
    push 0x52d5
    push cs
    call L_0519
    add sp, 8
    push 0xe0
    push 0xdc
    push ds
    push 0x52dd
    push cs
    call L_0519
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xc
    cmp byte [bp - 0x15], 4
    jne short L_2921
    mov di, 0x1a
    jmp short L_292e
L_2921:
    cmp byte [bp - 0x15], 3
    jne short L_292c
    mov di, 0xd
    jmp short L_292e
L_292c:
    TRR 0x33, di, di
L_292e:
    TRR 0x33, si, si
    jmp near L_2aff
L_2933:
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, strict word 0x1e
    jl short L_293f
    jmp near L_2afe
L_293f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    push word [bx + 0x4a2a]
    push word [bx + 0x4a28]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push ss
    lea ax, [bp - 0x12]
    push ax
    push ss
    lea ax, [bp - 0x10]
    push ax
    push ss
    lea ax, [bp - 0xe]
    push ax
    push ss
    lea ax, [bp - 0xc]
    push ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push ss
    lea ax, [bp - 8]
    push ax
    push ss
    lea ax, [bp - 6]
    push ax
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x4a26]
    push ax
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_23fc
    add sp, 0x20
    mov word [bp - 0x14], ax
    cmp word [bp - 0xc], 0
    jne short L_29e0
    push 0x64
    push 0
    push word [bp - 0x14]
    push ss
    lea ax, [bp - 0x66]
    push ax
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    jmp short L_2a03
L_29e0:
    push 0x64
    push word [bp - 0xc]
    push word [bp - 0x14]
    push ds
    push 0x52e5
    push ss
    lea ax, [bp - 0xb6]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_2a03:
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    cmp byte [bx + 0x4a27], 0
    jne short L_2a18
    jmp near L_2af3
L_2a18:
    cmp word [bp - 0xe], 0
    jne short L_2a3d
    push 0x8c
    push 0
    push word [bp - 6]
    push ss
    lea ax, [bp - 0x66]
    push ax
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    jmp short L_2a61
L_2a3d:
    push 0x8c
    push word [bp - 0xe]
    push word [bp - 6]
    push ds
    push 0x52e5
    push ss
    lea ax, [bp - 0xb6]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_2a61:
    cmp word [bp - 0x10], 0
    jne short L_2a86
    push 0xb4
    push 0
    push word [bp - 8]
    push ss
    lea ax, [bp - 0x66]
    push ax
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
    jmp short L_2aaa
L_2a86:
    push 0xb4
    push word [bp - 0x10]
    push word [bp - 8]
    push ds
    push 0x52e5
    push ss
    lea ax, [bp - 0xb6]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_2aaa:
    cmp word [bp - 0x12], 0
    jne short L_2acf
    push 0xdc
    push 0
    push word [bp - 0xa]
    push ss
    lea ax, [bp - 0x66]
    push ax
    push cs
    call L_217a
    add sp, 8
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_2acd:
    jmp short L_2af3
L_2acf:
    push 0xdc
    push word [bp - 0x12]
    push word [bp - 0xa]
    push ds
    push 0x52e5
    push ss
    lea ax, [bp - 0xb6]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push cs
    call L_04c6
    add sp, 6
L_2af3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xc
L_2afe:
    inc si
L_2aff:
    cmp si, 0xd
    jge short L_2b07
    jmp near L_2933
L_2b07:
    jmp short L_2b55
L_2b09:
    cmp byte [bp - 0x15], 5
    jne short L_2b2b
    push 0xfe
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_2bc4
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf0], 1
    jmp short L_2b55
L_2b2b:
    mov al, byte [bp - 0x15]
    mov ah, 0
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x4a02]
    mov ah, 0
    push ax
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_2bc4
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf0], 1
L_2b55:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0x3c
    push ss
    lea ax, [bp - 0x16]
    push ax
    push 0
    push 0
    push 0x23
    push ss
    lea ax, [bp - 0x142]
    push ax
    call 0x1391:0x003e   ; [reloc]
    add sp, 0xe
    mov byte [bp - 0x15], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf0], 0
    cmp byte [bp - 0x15], 0
    je short L_2b9c
    cmp byte [bp - 0x15], 1
    je short L_2b9c
    cmp byte [bp - 0x15], 0xfe
    je short L_2b9c
    jmp near L_277a
L_2b9c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x26a8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2bb5
    cmp byte [bp - 0x15], 0xfe
    je short L_2bb5
    push cs
L_2bb2:
    call L_0081
L_2bb5:
    cmp byte [bp - 0x15], 0xfe
    jne short L_2bc0
    mov byte [0x4926], 1
L_2bc0:
    pop di
    pop si
    leave
    retf
L_2bc4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x104
    push si
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 8]
    mov es, ax
    mov byte [es:0x862], dl
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 6]
    mov es, ax
    mov byte [es:0x863], dl
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x26a8], 0
    je short L_2bf8
    call 0x13ac:0x003e   ; [reloc]
L_2bf8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90da]
    mov es, ax
    mov word [es:0x899f], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90d8]
    mov es, ax
    mov word [es:0x899d], dx
    call 0x130c:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov es, ax
    mov word [es:0x899f], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 4]
    mov es, ax
    mov word [es:0x899d], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x862], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x863], 0xff
    cmp word [bp + 8], 0xfe
    jne short L_2c6b
    jmp near L_2d1f
L_2c6b:
    TRR 0x33, si, si
    jmp short L_2c84
L_2c6f:
    TRR 0x8b, ax, si
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x4a26]
    mov ah, 0
    cmp ax, word [bp + 8]
    je short L_2c89
    inc si
L_2c84:
    cmp si, 0x1e
    jl short L_2c6f
L_2c89:
    cmp si, 0x1e
    jne short L_2c91
    jmp near L_2d76
L_2c91:
    cmp byte [bp + 6], 0xff
    je short L_2cee
    mov al, byte [bp + 6]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    TRR 0x8b, ax, si
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    push word [bx + 0x4a2a]
    push word [bx + 0x4a28]
    push ds
    push 0x52ed
    push ss
    lea ax, [bp - 0x104]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp near L_2d76
L_2cee:
    TRR 0x8b, ax, si
    mov dx, 6
    imul dx
    TRR 0x8b, bx, ax
    push word [bx + 0x4a2a]
    push word [bx + 0x4a28]
    push ds
    push 0x5323
    push ss
    lea ax, [bp - 0x104]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_2d76
    db 0xeb,0x57
L_2d1f:
    cmp byte [bp + 6], 0xff
    je short L_2d6a
    mov al, byte [bp + 6]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ds
    push 0x535b
    push ss
    lea ax, [bp - 0x104]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_2d76
L_2d6a:
    push ds
    push 0x53a1
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_2d76:
    pop si
    leave
    retf
L_2d79:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1b4
    push si
    push di
    lea ax, [bp - 0x94]
    push ss
    push ax
    push ds
    push 0x4b06
    mov cx, 0x30
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0xc4]
    push ss
    push ax
    push ds
    push 0x4b36
    mov cx, 0x30
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x4b66
    mov cx, 7
    call 0x0000:0x094f   ; [reloc]
    mov byte [bp - 0xa], 0
    cmp byte [bp + 6], 0xff
    jne short L_2dc7
    mov byte [bp - 9], 0xc
    jmp short L_2e2e
L_2dc7:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2f], 0xff
    jne short L_2de8
    mov byte [bp - 9], 0xc
    jmp short L_2e2e
L_2de8:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 9], al
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2f], 4
    jb short L_2e2e
    mov byte [bp - 0xa], 1
L_2e2e:
    db 0x33
L_2e2f:
    db 0xff,0x8b,0xdf,0xc1,0xe3,0x02,0x8d,0x46
L_2e37:
    db 0x9c
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x50fb
    inc di
    TRR 0x8b, bx, di
    shl bx, 2
    lea ax, [bp - 0x64]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x54e5
    inc di
    TRR 0x8b, bx, di
    shl bx, 2
    lea ax, [bp - 0x64]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x54ed
    inc di
    TRR 0x33, si, si
    jmp short L_2ee8
L_2e70:
    cmp si, 5
    jl short L_2ec3
    cmp byte [bp - 0xa], 0
    je short L_2ec3
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    shl ax, 4
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    lea dx, [bp - 0x104]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx - 0x12]
    mov dx, word [ss:bx - 0x14]
    TRR 0x8b, bx, di
    shl bx, 2
    lea cx, [bp - 0x64]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc di
    jmp short L_2ee7
L_2ec3:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x94]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx + 2]
    mov dx, word [ss:bx]
L_2ed5:
    TRR 0x8b, bx, di
    shl bx, 2
    lea cx, [bp - 0x64]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc di
L_2ee7:
    inc si
L_2ee8:
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_2ef4
    jmp near L_2e70
L_2ef4:
    mov byte [bp - 0xb], 2
    push cs
    call L_0081
    mov byte [bp - 0xc], 0
L_2f00:
    cmp byte [bp - 0xb], 2
    je short L_2f09
    jmp near L_324a
L_2f09:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x26a8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2f1c
    push cs
    call L_0081
L_2f1c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    cmp byte [bp + 6], 0xff
    jne short L_2f5d
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x54f8
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp near L_3001
L_2f5d:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push 3
    push 0x4b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp - 0xe]
    push word [bp - 0x10]
    push ss
    lea ax, [bp - 0x1b4]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push word [bp - 0xe]
    push word [bp - 0x10]
    push cs
    call L_03a4
    add sp, 4
    push dx
    push ax
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0xed]
    push word [es:bx + 0xeb]
    push ds
    push 0x550a
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_3001:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x5527
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov dx, 0x89
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x5527
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x552d
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov dx, 0xd4
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x552d
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xc
    TRR 0x33, si, si
    jmp near L_323c
L_30b2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11
    cmp si, 5
    jl short L_311c
    cmp byte [bp - 0xa], 0
    je short L_311c
    push 0xe0
    push 0x13f
    db 0xb8
L_30d0:
    db 0x10,0x14
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    shl ax, 4
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    lea dx, [bp - 0x104]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx - 0x12]
    push word [ss:bx - 0x14]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_314b
L_311c:
    push 0xe0
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x94]
    TRR 0x03, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_314b:
    push ss
    lea ax, [bp - 0x14]
    push ax
    push ss
    lea ax, [bp - 0x12]
    push ax
    mov al, byte [si + 0x4afa]
    push ax
    mov al, byte [si + 0x4aee]
    push ax
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_22b3
    add sp, 0xe
    push word [bp - 0x12]
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov dx, 0x89
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    push word [bp - 0x14]
    push ds
    push 0x4cd1
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov dx, 0xd4
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    push 0x50
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ss
    lea ax, [bp - 0x13c]
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xc
    inc si
L_323c:
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_3248
    jmp near L_30b2
L_3248:
    jmp short L_32b8
L_324a:
    cmp byte [bp - 0xb], 3
    jne short L_3282
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf0], 1
    mov al, byte [bp - 0xb]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x68]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push 0xfe
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_330c
    add sp, 8
    jmp short L_32b8
L_3282:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf0], 1
    mov al, byte [bp - 0xb]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x68]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    mov al, byte [bp - 0xb]
    mov ah, 0
    add ax, strict word 0xfffc
    push ax
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_330c
    add sp, 8
L_32b8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0x3c
    push ss
    lea ax, [bp - 0xc]
    push ax
    push 0
    push 0
    push di
    push ss
    lea ax, [bp - 0x64]
    push ax
    call 0x1391:0x003e   ; [reloc]
    add sp, 0xe
    mov byte [bp - 0xb], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cf0], 0
    cmp byte [bp - 0xb], 0
    je short L_32fd
    cmp byte [bp - 0xb], 1
    je short L_32fd
    cmp byte [bp - 0xb], 0xfe
    je short L_32fd
    jmp near L_2f00
L_32fd:
    cmp byte [bp - 0xb], 0xfe
    jne short L_3308
    mov byte [0x4926], 1
L_3308:
    pop di
    pop si
    leave
    retf
L_330c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x104
    mov al, byte [bp + 8]
    mov byte [0x4b6d], al
    mov al, byte [bp + 6]
    mov byte [0x4b6e], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x26a8], 0
    je short L_3331
    call 0x13ac:0x003e   ; [reloc]
L_3331:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90da]
    mov es, ax
    mov word [es:0x899f], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [0x90d8]
    mov es, ax
    mov word [es:0x899d], dx
    call 0x130c:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov es, ax
    mov word [es:0x899f], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 4]
    mov es, ax
    mov word [es:0x899d], dx
    mov byte [0x4b6d], 0xff
    mov byte [0x4b6e], 0xff
    cmp word [bp + 8], 0xfe
    jne short L_33f1
    cmp byte [bp + 6], 0xff
    je short L_33e1
    mov al, byte [bp + 6]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ds
    push 0x5538
    push ss
    lea ax, [bp - 0x104]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp near L_3464
L_33e1:
    push ds
    push 0x5564
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_3464
    db 0xeb,0x73
L_33f1:
    cmp byte [bp + 6], 0xff
    je short L_3442
    mov al, byte [bp + 6]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push ds
    push 0x557d
    push ss
    lea ax, [bp - 0x104]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_3464
L_3442:
    push word [bp + 0xc]
    push word [bp + 0xa]
    push ds
    push 0x55b0
    push ss
    lea ax, [bp - 0x104]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_3464:
    leave
    retf
