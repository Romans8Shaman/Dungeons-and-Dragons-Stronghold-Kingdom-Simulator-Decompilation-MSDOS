; reconstructed from STRONG.EXE flat seg 2d89 (7476 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    cmp byte [0x844], 0
    jne short L_0059
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x9008], ax
    mov word [0x9006], dx
    cmp byte [0x9000], 6
    jb short L_002e
    mov byte [0x9000], 0
L_002e:
    push 0xa000
    push 0xdb93
    mov al, byte [0x9000]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6fe3]
    push word [es:bx - 0x6fe5]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    inc byte [0x9000]
L_0059:
    pop bp
    retf
L_005b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1c
    lea ax, [bp - 0x1c]
    push ss
    push ax
    push ds
    push 0x846
    mov cx, 0x12
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x858
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    push word [0x9003]
    push word [0x9001]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0b, dx, dx
    jae short L_009a
    jmp near L_0126
L_009a:
    jne short L_00a4
    cmp ax, strict word 9
    jae short L_00a4
    jmp near L_0126
L_00a4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x9003], ax
    mov word [0x9001], dx
    mov al, byte [0x9005]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov byte [0x9005], al
    push 1
    push 0xef
    push ss
    mov al, byte [0x9005]
    mov ah, 0
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    lea ax, [bp - 0x1c]
    TRR 0x03, dx, ax
    push dx
    call 0x12a6:0x011a   ; [reloc]
    add sp, 8
    push 1
    push 0xee
    push ss
    mov al, byte [0x9005]
    mov ah, 0
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    lea ax, [bp - 0x16]
    TRR 0x03, dx, ax
    push dx
    call 0x12a6:0x011a   ; [reloc]
    add sp, 8
    push 1
    push 0xeb
    push ss
    mov al, byte [0x9005]
    mov ah, 0
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    lea ax, [bp - 0x10]
    TRR 0x03, dx, ax
    push dx
    call 0x12a6:0x011a   ; [reloc]
    add sp, 8
L_0126:
    mov al, byte [0x845]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0184
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x439]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0184
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9016], 1
    jne short L_0184
    push word [0x9008]
    push word [0x9006]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0b, dx, dx
    jb short L_0184
    jne short L_0166
    cmp ax, strict word 4
    jb short L_0184
L_0166:
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_0000
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_0184:
    leave
    retf
L_0186:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, word [bp + 8]
    mov dx, 0x140
    imul dx
    mov bx, word [bp + 6]
    TRR 0x03, bx, ax
    les si, [bp + 0xa]
    mov es, word [es:si + 8]
    mov al, byte [es:bx]
    pop si
    pop bp
    retf
L_01a4:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, ax, si
    add ax, word [0x9010]
    cmp ax, 0x94
    jge short L_01d3
    TRR 0x8b, ax, si
    add ax, word [0x9010]
    jl short L_01d3
    mov ax, word [0x900e]
    TRR 0x03, ax, di
    cmp ax, strict word 0x3c
    jge short L_01d3
    mov ax, word [0x900e]
    TRR 0x03, ax, di
    jge short L_01d7
L_01d3:
    TRR 0x33, ax, ax
    jmp short L_01f7
L_01d7:
    mov ax, word [0x900e]
    TRR 0x03, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    TRR 0x03, bx, si
    add bx, word [0x9010]
    mov al, byte [es:bx]
    cbw
L_01f7:
    pop di
    pop si
    pop bp
    retf
L_01fb:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, ax, si
    add ax, word [0x9010]
    cmp ax, 0x94
    jge short L_022a
    TRR 0x8b, ax, si
    add ax, word [0x9010]
    jl short L_022a
    mov ax, word [0x900e]
    TRR 0x03, ax, di
    cmp ax, strict word 0x3c
    jge short L_022a
    mov ax, word [0x900e]
    TRR 0x03, ax, di
    jge short L_022e
L_022a:
    TRR 0x33, ax, ax
    jmp short L_0251
L_022e:
    mov ax, word [0x900e]
    TRR 0x03, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    add ax, word [0x9010]
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
L_0251:
    pop di
    pop si
    pop bp
    retf
L_0255:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    TRR 0x33, si, si
    jmp near L_045f
L_0262:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    inc ax
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    jne short L_0305
    mov ax, word [bp - 0xa]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0305
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_0305
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp - 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx - 0x128], 8
    jne short L_0305
    jmp near L_045e
L_0305:
    push si
    nop
    push cs
    call L_1045
    add sp, 2
    TRR 0x0a, al, al
    jne short L_0315
    jmp near L_045e
L_0315:
    mov ax, word [bp - 6]
    cmp ax, word [0x900c]
    jge short L_0321
    jmp near L_045e
L_0321:
    mov ax, word [0x900c]
    add ax, strict word 0x22
    cmp ax, word [bp - 6]
    jge short L_032f
    jmp near L_045e
L_032f:
    mov ax, word [bp - 4]
    cmp ax, word [0x900a]
    jge short L_033b
    jmp near L_045e
L_033b:
    mov ax, word [0x900a]
    add ax, strict word 0xf
    cmp ax, word [bp - 4]
    jge short L_0349
    jmp near L_045e
L_0349:
    mov ax, word [bp - 4]
    sub ax, word [0x900a]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 7
    mov word [bp - 8], dx
    mov ax, word [bp - 6]
    sub ax, word [0x900c]
    shl ax, 1
    add ax, 0xef
    TRR 0x8b, di, ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 8]
    push di
    push cs
    call L_0186
    add sp, 8
    mov byte [bp - 1], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    je short L_039f
    mov byte [bp - 1], 0xef
    jmp near L_0429
L_039f:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 1
    je short L_03c0
    mov byte [bp - 1], 0xeb
    jmp short L_0429
L_03c0:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 1
    je short L_03e0
    mov byte [bp - 1], 0xee
    jmp short L_0429
L_03e0:
    cmp byte [bp - 1], 0xef
    je short L_0429
    cmp byte [bp - 1], 0xee
    je short L_0429
    cmp byte [bp - 1], 0xeb
    je short L_0429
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
    cmp byte [es:bx + 0x26d6], 0
    je short L_0425
    mov byte [bp - 1], 0xea
    jmp short L_0429
L_0425:
    mov byte [bp - 1], 0xff
L_0429:
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    push word [bp - 8]
    push di
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0xec
    push word [bp - 8]
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_045e:
    inc si
L_045f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_046e
    jmp near L_0262
L_046e:
    pop di
    pop si
    leave
    retf
L_0472:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4b6d], 0xff
    je short L_048e
    push cs
    call L_0255
    jmp near L_069e
L_048e:
    TRR 0x33, si, si
    jmp near L_068f
L_0493:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    inc ax
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov word [bp - 0xa], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    jne short L_0545
    mov ax, word [bp - 0xa]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0545
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp - 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx - 0x128], 8
    jne short L_0545
    jmp near L_068e
L_0545:
    mov ax, word [bp - 6]
    cmp ax, word [0x900c]
    jge short L_0551
    jmp near L_068e
L_0551:
    mov ax, word [0x900c]
    add ax, strict word 0x22
    cmp ax, word [bp - 6]
    jge short L_055f
    jmp near L_068e
L_055f:
    mov ax, word [bp - 4]
    cmp ax, word [0x900a]
    jge short L_056b
    jmp near L_068e
L_056b:
    mov ax, word [0x900a]
    add ax, strict word 0xf
    cmp ax, word [bp - 4]
    jge short L_0579
    jmp near L_068e
L_0579:
    mov ax, word [bp - 4]
    sub ax, word [0x900a]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 7
    mov word [bp - 8], dx
    mov ax, word [bp - 6]
    sub ax, word [0x900c]
    shl ax, 1
    add ax, 0xef
    TRR 0x8b, di, ax
    push 0x1410   ; [reloc]
    push 0x45e
    push word [bp - 8]
    push di
    push cs
    call L_0186
    add sp, 8
    mov byte [bp - 1], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    je short L_05cf
    mov byte [bp - 1], 0xef
    jmp near L_0659
L_05cf:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 1
    je short L_05f0
    mov byte [bp - 1], 0xeb
    jmp short L_0659
L_05f0:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 1
    je short L_0610
    mov byte [bp - 1], 0xee
    jmp short L_0659
L_0610:
    cmp byte [bp - 1], 0xef
    je short L_0659
    cmp byte [bp - 1], 0xee
    je short L_0659
    cmp byte [bp - 1], 0xeb
    je short L_0659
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
    cmp byte [es:bx + 0x26d6], 0
    je short L_0655
    mov byte [bp - 1], 0xea
    jmp short L_0659
L_0655:
    mov byte [bp - 1], 0xff
L_0659:
    push 0x1410   ; [reloc]
    push 0x45e
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    push word [bp - 8]
    push di
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0xec
    push word [bp - 8]
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_068e:
    inc si
L_068f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_069e
    jmp near L_0493
L_069e:
    pop di
    pop si
    leave
    retf
L_06a2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 7], al
    mov byte [bp - 1], 0
    jmp near L_086e
L_06b9:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_06d7
    jmp near L_086b
L_06d7:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov word [bp - 6], ax
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov word [bp - 4], ax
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
    je short L_075d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_075d
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 8
    jne short L_075d
    jmp near L_086b
L_075d:
    mov ax, word [bp - 6]
    cmp ax, word [0x900c]
    jge short L_0769
    jmp near L_086b
L_0769:
    mov ax, word [0x900c]
    add ax, strict word 0x22
    cmp ax, word [bp - 6]
    jge short L_0777
    jmp near L_086b
L_0777:
    mov ax, word [bp - 4]
    inc ax
    cmp ax, word [0x900a]
    jge short L_0784
    jmp near L_086b
L_0784:
    mov ax, word [0x900a]
    add ax, strict word 0xf
    cmp ax, word [bp - 4]
    jge short L_0792
    jmp near L_086b
L_0792:
    mov ax, word [bp - 4]
    sub ax, word [0x900a]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 9
    TRR 0x8b, di, dx
    mov ax, word [bp - 6]
    sub ax, word [0x900c]
    shl ax, 1
    add ax, 0xed
    TRR 0x8b, si, ax
    mov al, byte [bp - 7]
    cmp al, byte [bp - 1]
    jne short L_081b
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x75
    push di
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x75
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x75
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    jmp short L_086b
L_081b:
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x75
    push di
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x75
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0x75
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_086b:
    inc byte [bp - 1]
L_086e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    cmp al, byte [bp - 1]
    jbe short L_087f
    jmp near L_06b9
L_087f:
    pop di
    pop si
    leave
    retf
L_0883:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov cl, byte [bp + 0xa]
    mov ax, word [bp + 8]
    mov dx, 0x140
    imul dx
    mov dx, word [bp + 6]
    TRR 0x03, dx, ax
    mov ax, word [bp + 0xe]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    test cl, 1
    je short L_08b9
    les bx, [bp - 4]
    mov byte [es:bx + 0x140], 0xfd
    les bx, [bp - 4]
    mov byte [es:bx + 0x141], 0xfd
L_08b9:
    test cl, 2
    je short L_08ce
    les bx, [bp - 4]
    mov byte [es:bx], 0xfd
    les bx, [bp - 4]
    mov byte [es:bx + 0x140], 0xfd
L_08ce:
    test byte [bp + 0xc], 2
    je short L_08ec
    les bx, [bp - 4]
    mov byte [es:bx + 0x280], 0xfd
    test byte [bp + 0xc], 1
    je short L_08ec
    les bx, [bp - 4]
    mov byte [es:bx + 0x281], 0xfd
L_08ec:
    leave
    retf
L_08ee:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x26
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xffef
    mov word [0x900c], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    add ax, strict word 0xfff8
    mov word [0x900a], ax
    cmp word [0x900c], 0
    jge short L_0921
    mov word [0x900c], 0
L_0921:
    cmp word [0x900a], 0
    jge short L_092e
    mov word [0x900a], 0
L_092e:
    mov ax, word [0x900c]
    add ax, strict word 0x22
    cmp ax, 0x92
    jle short L_093f
    mov word [0x900c], 0x70
L_093f:
    mov ax, word [0x900a]
    add ax, strict word 0xf
    cmp ax, strict word 0x3a
    jle short L_0950
    mov word [0x900a], 0x2b
L_0950:
    mov word [bp - 6], 7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x466]
    mov word [bp - 2], ax
    mov word [bp - 4], 0
    jmp near L_0b55
L_0969:
    mov si, 0xef
    mov ax, word [0x900a]
    add ax, word [bp - 4]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    add ax, word [0x900c]
    add ax, 0x94
    mov word [bp - 0xc], dx
    mov word [bp - 0xe], ax
    mov ax, word [0x900a]
    add ax, word [bp - 4]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    mov bx, word [es:0x8a05]
    TRR 0x03, bx, ax
    add bx, word [0x900c]
    mov word [bp - 0x10], dx
    mov word [bp - 0x12], bx
    mov ax, word [0x900a]
    add ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    mov bx, word [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [0x900c]
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [bp - 0x14], dx
    mov word [bp - 0x16], bx
    mov ax, word [0x900a]
    add ax, word [bp - 4]
    jle short L_0a17
    mov ax, word [0x900a]
    add ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [0x900c]
    shl bx, 1
    TRR 0x03, ax, bx
    add ax, 0xfed8
    mov word [bp - 0x18], dx
    mov word [bp - 0x1a], ax
    jmp short L_0a23
L_0a17:
    mov ax, word [bp - 0x14]
    mov dx, word [bp - 0x16]
    mov word [bp - 0x18], ax
    mov word [bp - 0x1a], dx
L_0a23:
    les bx, [bp - 0xe]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x1e], ax
    inc word [bp - 0xe]
    les bx, [bp - 0x12]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x22], ax
    inc word [bp - 0x12]
    TRR 0x33, di, di
    jmp near L_0b46
L_0a42:
    mov ax, word [bp - 0x1e]
    mov word [bp - 0x1c], ax
    mov ax, word [bp - 0x22]
    mov word [bp - 0x20], ax
    les bx, [bp - 0xe]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x1e], ax
    inc word [bp - 0xe]
    les bx, [bp - 0x12]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x22], ax
    inc word [bp - 0x12]
    les bx, [bp - 0x16]
    mov ax, word [es:bx]
    mov word [bp - 0x24], ax
    add word [bp - 0x16], 2
    les bx, [bp - 0x1a]
    mov ax, word [es:bx]
    mov word [bp - 0x26], ax
    add word [bp - 0x1a], 2
    test word [bp - 0x24], 4
    je short L_0ad1
    push word [bp - 2]
    push 2
    mov al, byte [bp - 0x24]
    push ax
    mov al, byte [bp - 0x22]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    push 1
    mov al, byte [bp - 0x24]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x22]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    mov al, byte [bp - 6]
    push ax
    push si
    call 0x12a6:0x00fc   ; [reloc]
    add sp, 0xa
    jmp short L_0b17
L_0ad1:
    push word [bp - 2]
    push 1
    mov al, byte [bp - 0x24]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    push 2
    mov al, byte [bp - 0x24]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x22]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    mov al, byte [bp - 6]
    push ax
    push si
    call 0x12a6:0x00f7   ; [reloc]
    add sp, 0xa
L_0b17:
    mov ax, word [bp - 0x24]
    or ax, word [bp - 0x26]
    test ax, 0xc000
    je short L_0b42
    push word [bp - 2]
    mov ax, word [bp - 0x24]
    shr ax, 0xe
    and al, 3
    push ax
    mov ax, word [bp - 0x26]
    shr ax, 0xe
    and al, 3
    push ax
    push word [bp - 6]
    push si
    push cs
    call L_0883
    add sp, 0xa
L_0b42:
    inc di
    add si, 2
L_0b46:
    cmp di, 0x23
    jge short L_0b4e
    jmp near L_0a42
L_0b4e:
    inc word [bp - 4]
    add word [bp - 6], 3
L_0b55:
    cmp word [bp - 4], 0x10
    jge short L_0b5e
    jmp near L_0969
L_0b5e:
    push cs
    call L_06a2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    sub ax, word [0x900c]
    shl ax, 1
    add ax, 0xea
    mov word [bp - 8], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    sub ax, word [0x900a]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 8
    mov word [bp - 0xa], dx
    push 0x1410   ; [reloc]
    push 0x45e
    push 0xe0
    push word [bp - 0xa]
    mov ax, word [bp - 8]
    add ax, strict word 9
    push ax
    push word [bp - 8]
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0xe0
    mov ax, word [bp - 0xa]
    add ax, strict word 4
    push ax
    mov ax, word [bp - 8]
    add ax, strict word 9
    push ax
    push word [bp - 8]
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x45e
    push 0xe0
    mov ax, word [bp - 0xa]
    add ax, strict word 4
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp - 8]
    call 0x12da:0x0025   ; [reloc]
    add sp, 0xe
    push 0x1410   ; [reloc]
    push 0x45e
    push 0xe0
    mov ax, word [bp - 0xa]
    add ax, strict word 4
    push ax
    mov ax, word [bp - 8]
    add ax, strict word 9
    push ax
    push word [bp - 0xa]
    mov ax, word [bp - 8]
    add ax, strict word 9
    push ax
    call 0x12da:0x0025   ; [reloc]
    add sp, 0xe
    push cs
    call L_0472
    pop di
    pop si
    leave
    retf
L_0c22:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov ax, word [bp + 8]
    shl ax, 1
    add ax, word [bp + 8]
    add ax, strict word 7
    TRR 0x8b, di, ax
    mov ax, word [bp + 6]
    shl ax, 1
    add ax, strict word 0xc
    TRR 0x8b, si, ax
    mov ax, word [bp + 8]
    inc ax
    push ax
    push word [bp + 6]
    push cs
    call L_01a4
    add sp, 4
    mov word [bp - 2], ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_01a4
    add sp, 4
    mov word [bp - 6], ax
    mov ax, word [bp + 8]
    inc ax
    push ax
    mov ax, word [bp + 6]
    inc ax
    push ax
    push cs
    call L_01a4
    add sp, 4
    mov word [bp - 4], ax
    push word [bp + 8]
    mov ax, word [bp + 6]
    inc ax
    push ax
    push cs
    call L_01a4
    add sp, 4
    mov word [bp - 8], ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_01fb
    add sp, 4
    mov byte [bp - 0xa], al
    test byte [bp - 0xa], 4
    jne short L_0ca2
    jmp near L_0d52
L_0ca2:
    push 1
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 2]
    push ax
    mov al, byte [bp - 8]
    push ax
    mov al, byte [bp - 6]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    mov byte [bp - 9], al
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 2
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 8]
    push ax
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 2]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    mov byte [bp - 9], al
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    jmp near L_0dff
L_0d52:
    push 2
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 8]
    push ax
    mov al, byte [bp - 6]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    mov byte [bp - 9], al
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 1
    mov al, byte [bp - 0xa]
    push ax
    mov al, byte [bp - 6]
    push ax
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 2]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    mov byte [bp - 9], al
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 9]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_0dff:
    pop di
    pop si
    leave
    retf
L_0e03:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4b6d], 0xff
    je short L_0e20
    nop
    push cs
    call L_113d
    jmp near L_1041
L_0e20:
    TRR 0x33, si, si
    jmp near L_1032
L_0e25:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    inc ax
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov word [bp - 0xa], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    jne short L_0ee4
    mov ax, word [bp - 0xa]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0ee4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_0ee4
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp - 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx - 0x128], 8
    jne short L_0ee4
    jmp near L_1031
L_0ee4:
    mov ax, word [bp - 6]
    cmp ax, word [0x9010]
    jge short L_0ef0
    jmp near L_1031
L_0ef0:
    mov ax, word [0x9010]
    add ax, strict word 0x6a
    dec ax
    cmp ax, word [bp - 6]
    jae short L_0eff
    jmp near L_1031
L_0eff:
    mov ax, word [bp - 4]
    cmp ax, word [0x900e]
    jge short L_0f0b
    jmp near L_1031
L_0f0b:
    mov ax, word [0x900e]
    add ax, strict word 0x30
    dec ax
    cmp ax, word [bp - 4]
    jae short L_0f1a
    jmp near L_1031
L_0f1a:
    mov ax, word [bp - 4]
    sub ax, word [0x900e]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 8
    dec dx
    mov word [bp - 8], dx
    mov ax, word [bp - 6]
    sub ax, word [0x9010]
    shl ax, 1
    add ax, strict word 0xd
    dec ax
    TRR 0x8b, di, ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 8]
    push di
    push cs
    call L_0186
    add sp, 8
    mov byte [bp - 1], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    je short L_0f72
    mov byte [bp - 1], 0xef
    jmp near L_0ffc
L_0f72:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 1
    je short L_0f93
    mov byte [bp - 1], 0xeb
    jmp short L_0ffc
L_0f93:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 1
    je short L_0fb3
    mov byte [bp - 1], 0xee
    jmp short L_0ffc
L_0fb3:
    cmp byte [bp - 1], 0xef
    je short L_0ffc
    cmp byte [bp - 1], 0xee
    je short L_0ffc
    cmp byte [bp - 1], 0xeb
    je short L_0ffc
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
    cmp byte [es:bx + 0x26d6], 0
    je short L_0ff8
    mov byte [bp - 1], 0xea
    jmp short L_0ffc
L_0ff8:
    mov byte [bp - 1], 0xff
L_0ffc:
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    push word [bp - 8]
    push di
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0xec
    push word [bp - 8]
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_1031:
    inc si
L_1032:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_1041
    jmp near L_0e25
L_1041:
    pop di
    pop si
    leave
    retf
L_1045:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4b6d], 0xfe
    je short L_10c4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x4b6d]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x4aee]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp al, byte [es:bx + 0xf]
    ja short L_10c0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x4b6d]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x4afa]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp al, byte [es:bx + 0xf]
    jae short L_10c4
L_10c0:
    mov al, 0
    jmp short L_113a
L_10c4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4b6e], 0xff
    jne short L_1111
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_110b
    mov al, 1
    jmp short L_113a
L_110b:
    mov al, 0
    jmp short L_113a
    db 0xeb,0x29
L_1111:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x4b6e]
    jne short L_1138
    mov al, 1
    jmp short L_113a
L_1138:
    mov al, 0
L_113a:
    pop si
    leave
    retf
L_113d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    TRR 0x33, si, si
    jmp near L_134a
L_114a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    inc ax
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    jne short L_11ed
    mov ax, word [bp - 0xa]
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_11ed
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_11ed
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp - 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx - 0x128], 8
    jne short L_11ed
    jmp near L_1349
L_11ed:
    push si
    push cs
    call L_1045
    add sp, 2
    TRR 0x0a, al, al
    jne short L_11fc
    jmp near L_1349
L_11fc:
    mov ax, word [bp - 6]
    cmp ax, word [0x9010]
    jge short L_1208
    jmp near L_1349
L_1208:
    mov ax, word [0x9010]
    add ax, strict word 0x6a
    dec ax
    cmp ax, word [bp - 6]
    jae short L_1217
    jmp near L_1349
L_1217:
    mov ax, word [bp - 4]
    cmp ax, word [0x900e]
    jge short L_1223
    jmp near L_1349
L_1223:
    mov ax, word [0x900e]
    add ax, strict word 0x30
    dec ax
    cmp ax, word [bp - 4]
    jae short L_1232
    jmp near L_1349
L_1232:
    mov ax, word [bp - 4]
    sub ax, word [0x900e]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 8
    dec dx
    mov word [bp - 8], dx
    mov ax, word [bp - 6]
    sub ax, word [0x9010]
    shl ax, 1
    add ax, strict word 0xd
    dec ax
    TRR 0x8b, di, ax
    push 0x1410   ; [reloc]
    push 0x440
    push word [bp - 8]
    push di
    push cs
    call L_0186
    add sp, 8
    mov byte [bp - 1], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    je short L_128a
    mov byte [bp - 1], 0xef
    jmp near L_1314
L_128a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 1
    je short L_12ab
    mov byte [bp - 1], 0xeb
    jmp short L_1314
L_12ab:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 1
    je short L_12cb
    mov byte [bp - 1], 0xee
    jmp short L_1314
L_12cb:
    cmp byte [bp - 1], 0xef
    je short L_1314
    cmp byte [bp - 1], 0xee
    je short L_1314
    cmp byte [bp - 1], 0xeb
    je short L_1314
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
    cmp byte [es:bx + 0x26d6], 0
    je short L_1310
    mov byte [bp - 1], 0xea
    jmp short L_1314
L_1310:
    mov byte [bp - 1], 0xff
L_1314:
    push 0x1410   ; [reloc]
    push 0x440
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    push word [bp - 8]
    push di
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0xec
    push word [bp - 8]
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_1349:
    inc si
L_134a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_1359
    jmp near L_114a
L_1359:
    pop di
    pop si
    leave
    retf
L_135d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x862], 0xff
    je short L_1375
    jmp near L_1554
L_1375:
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 7], al
    mov byte [bp - 1], 0
    jmp near L_1543
L_1384:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_13a2
    jmp near L_1540
L_13a2:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov word [bp - 6], ax
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov word [bp - 4], ax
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
    je short L_1428
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_1428
    mov ax, word [bp - 4]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 8
    jne short L_1428
    jmp near L_1540
L_1428:
    mov ax, word [bp - 6]
    cmp ax, word [0x9010]
    jge short L_1434
    jmp near L_1540
L_1434:
    mov ax, word [0x9010]
    add ax, strict word 0x6a
    dec ax
    cmp ax, word [bp - 6]
    jae short L_1443
    jmp near L_1540
L_1443:
    mov ax, word [bp - 4]
    cmp ax, word [0x900e]
    jge short L_144f
    jmp near L_1540
L_144f:
    mov ax, word [0x900e]
    add ax, strict word 0x30
    dec ax
    cmp ax, word [bp - 4]
    jae short L_145e
    jmp near L_1540
L_145e:
    mov ax, word [bp - 4]
    sub ax, word [0x900e]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 8
    dec dx
    dec dx
    add dx, 3
    TRR 0x8b, di, dx
    mov ax, word [bp - 6]
    sub ax, word [0x9010]
    shl ax, 1
    add ax, strict word 0xd
    dec ax
    sub ax, strict word 2
    TRR 0x8b, si, ax
    mov al, byte [bp - 7]
    cmp al, byte [bp - 1]
    jne short L_14f0
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    push di
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    jmp short L_1540
L_14f0:
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    push di
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push si
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_1540:
    inc byte [bp - 1]
L_1543:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    cmp al, byte [bp - 1]
    jbe short L_1554
    jmp near L_1384
L_1554:
    pop di
    pop si
    leave
    retf
L_1558:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x78
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    sub ax, strict word 0x35
    mov word [0x9010], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    sub ax, strict word 0x18
    mov word [0x900e], ax
    cmp word [0x9010], 0
    jge short L_158b
    mov word [0x9010], 0
L_158b:
    cmp word [0x900e], 0
    jge short L_1598
    mov word [0x900e], 0
L_1598:
    mov ax, word [0x9010]
    add ax, strict word 0x6a
    dec ax
    cmp ax, 0x92
    jbe short L_15aa
    mov word [0x9010], 0x29
L_15aa:
    mov ax, word [0x900e]
    add ax, strict word 0x30
    dec ax
    cmp ax, strict word 0x3a
    jbe short L_15bc
    mov word [0x900e], 0xb
L_15bc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x448]
    mov word [bp - 0x20], ax
    mov word [bp - 0x16], 7
    mov word [bp - 0x14], 0
    jmp near L_17cd
L_15d5:
    mov si, 0xc
    mov ax, word [0x900e]
    add ax, word [bp - 0x14]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    add ax, word [0x9010]
    add ax, 0x94
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    mov ax, word [0x900e]
    add ax, word [bp - 0x14]
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    mov bx, word [es:0x8a05]
    TRR 0x03, bx, ax
    add bx, word [0x9010]
    mov word [bp - 8], dx
    mov word [bp - 0xa], bx
    mov ax, word [0x900e]
    add ax, word [bp - 0x14]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    mov bx, word [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [0x9010]
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [bp - 0xc], dx
    mov word [bp - 0xe], bx
    mov ax, word [0x900e]
    add ax, word [bp - 0x14]
    jle short L_1683
    mov ax, word [0x900e]
    add ax, word [bp - 0x14]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [0x9010]
    shl bx, 1
    TRR 0x03, ax, bx
    add ax, 0xfed8
    mov word [bp - 0x10], dx
    mov word [bp - 0x12], ax
    jmp short L_168f
L_1683:
    mov ax, word [bp - 0xc]
    mov dx, word [bp - 0xe]
    mov word [bp - 0x10], ax
    mov word [bp - 0x12], dx
L_168f:
    les bx, [bp - 6]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x1a], ax
    inc word [bp - 6]
    les bx, [bp - 0xa]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x1e], ax
    inc word [bp - 0xa]
    TRR 0x33, di, di
    jmp near L_17b2
L_16ae:
    mov ax, word [bp - 0x1a]
    mov word [bp - 0x18], ax
    mov ax, word [bp - 0x1e]
    mov word [bp - 0x1c], ax
    les bx, [bp - 6]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x1a], ax
    inc word [bp - 6]
    les bx, [bp - 0xa]
    mov al, byte [es:bx]
    cbw
    mov word [bp - 0x1e], ax
    inc word [bp - 0xa]
    les bx, [bp - 0xe]
    mov ax, word [es:bx]
    mov word [bp - 0x26], ax
    add word [bp - 0xe], 2
    les bx, [bp - 0x12]
    mov ax, word [es:bx]
    mov word [bp - 0x28], ax
L_16ea:
    add word [bp - 0x12], 2
    test word [bp - 0x26], 4
    je short L_173d
    push word [bp - 0x20]
    push 2
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    mov al, byte [bp - 0x18]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    push 1
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x18]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    mov al, byte [bp - 0x16]
    push ax
    push si
    call 0x12a6:0x00fc   ; [reloc]
    add sp, 0xa
    jmp short L_1783
L_173d:
    push word [bp - 0x20]
    push 1
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    mov al, byte [bp - 0x18]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    push 2
    mov al, byte [bp - 0x26]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    mov al, byte [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x1c]
    push ax
    call 0x12ef:0x0057   ; [reloc]
    add sp, 0xa
    push ax
    mov al, byte [bp - 0x16]
    push ax
    push si
    call 0x12a6:0x00f7   ; [reloc]
    add sp, 0xa
L_1783:
    mov ax, word [bp - 0x26]
    or ax, word [bp - 0x28]
    test ax, 0xc000
    je short L_17ae
    push word [bp - 0x20]
    mov ax, word [bp - 0x26]
    shr ax, 0xe
    and al, 3
    push ax
    mov ax, word [bp - 0x28]
    shr ax, 0xe
    and al, 3
    push ax
    push word [bp - 0x16]
    push si
    push cs
    call L_0883
    add sp, 0xa
L_17ae:
    inc di
    add si, 2
L_17b2:
    cmp di, 0x69
    jge short L_17ba
    jmp near L_16ae
L_17ba:
    push word [bp - 0x14]
    push 0x69
    push cs
    call L_0c22
    add sp, 4
    inc word [bp - 0x14]
    add word [bp - 0x16], 3
L_17cd:
    cmp word [bp - 0x14], 0x30
    jge short L_17d6
    jmp near L_15d5
L_17d6:
    push cs
    call L_135d
    nop
    push cs
    call L_1b3b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    sub ax, word [0x9010]
    shl ax, 1
    add ax, strict word 0xc
    sub ax, strict word 5
    mov word [bp - 0x22], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    sub ax, word [0x900e]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 7
    dec dx
    add dx, 2
    mov word [bp - 0x24], dx
    push 0x1410   ; [reloc]
    push 0x440
    push 0xe0
    push word [bp - 0x24]
    mov ax, word [bp - 0x22]
    add ax, strict word 9
    push ax
    push word [bp - 0x22]
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0xe0
    mov ax, word [bp - 0x24]
    add ax, strict word 4
    push ax
    mov ax, word [bp - 0x22]
    add ax, strict word 9
    push ax
    push word [bp - 0x22]
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0xe0
    mov ax, word [bp - 0x24]
    add ax, strict word 4
    push ax
    push word [bp - 0x22]
    push word [bp - 0x24]
    push word [bp - 0x22]
    call 0x12da:0x0025   ; [reloc]
    add sp, 0xe
    push 0x1410   ; [reloc]
    push 0x440
    push 0xe0
    mov ax, word [bp - 0x24]
    add ax, strict word 4
    push ax
    mov ax, word [bp - 0x22]
    add ax, strict word 9
    push ax
    push word [bp - 0x24]
    mov ax, word [bp - 0x22]
    add ax, strict word 9
    push ax
    call 0x12da:0x0025   ; [reloc]
    add sp, 0xe
    push cs
    call L_0e03
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x430]
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x448]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x430], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xb6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1934
    push 0xe0
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push ds
    push 0x864
    push ss
    lea ax, [bp - 0x78]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_1934:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov es, ax
    mov word [es:0x430], dx
    pop di
    pop si
    leave
    retf
L_1945:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    mov si, word [bp + 8]
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    mov bx, 3
    cwd
    idiv bx
    TRR 0x8b, si, ax
    mov ax, word [0x9010]
    TRR 0x03, ax, di
    add ax, strict word 2
    and ax, strict word 0xfffc
    TRR 0x8b, di, ax
    add si, word [0x900e]
    TRR 0x0b, si, si
    jge short L_1974
    TRR 0x33, si, si
L_1974:
    cmp di, 4
    jge short L_197c
    mov di, 4
L_197c:
    TRR 0x8b, ax, di
    add ax, strict word 3
    cmp ax, 0x94
    jl short L_1989
    mov di, 0x90
L_1989:
    cmp si, 0x39
    jle short L_1991
    mov si, 0x39
L_1991:
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_19b2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x899f], di
    jne short L_19b2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x899d], si
    je short L_19fd
L_19b2:
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x1315:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899f], di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899d], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 1
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
L_19fd:
    pop di
    pop si
    pop bp
    retf
L_1a01:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    mov si, word [bp + 8]
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    mov bx, 3
    cwd
    idiv bx
    TRR 0x8b, si, ax
    mov ax, word [0x900c]
    TRR 0x03, ax, di
    add ax, strict word 2
    and ax, strict word 0xfffc
    TRR 0x8b, di, ax
    add si, word [0x900a]
    TRR 0x0b, si, si
    jge short L_1a30
    TRR 0x33, si, si
L_1a30:
    cmp di, 4
    jge short L_1a38
    mov di, 4
L_1a38:
    TRR 0x8b, ax, di
    add ax, strict word 3
    cmp ax, 0x94
    jl short L_1a45
    mov di, 0x90
L_1a45:
    cmp si, 0x39
    jle short L_1a4d
    mov si, 0x39
L_1a4d:
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1a6e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x899f], di
    jne short L_1a6e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x899d], si
    je short L_1ab9
L_1a6e:
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x1315:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899f], di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899d], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 1
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
L_1ab9:
    pop di
    pop si
    pop bp
    retf
L_1abd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8ff7]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x466], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x78e1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1af8
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov byte [bp - 1], 1
    jmp short L_1afc
L_1af8:
    mov byte [bp - 1], 0
L_1afc:
    push cs
    call L_08ee
    cmp byte [bp - 1], 0
    je short L_1b14
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
L_1b14:
    push 0x1410   ; [reloc]
    push 0x45e
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    cmp byte [bp - 1], 0
    je short L_1b2d
    call 0x12de:0x0043   ; [reloc]
L_1b2d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x466], 0xa000
    leave
    retf
L_1b3b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    cmp byte [0x862], 0xff
    jne short L_1b4d
    jmp near L_1d30
L_1b4d:
    mov si, 0xf8
    jmp near L_1d21
L_1b53:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_1b76
    jmp near L_1d20
L_1b76:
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
    je short L_1b97
    jmp near L_1d20
L_1b97:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [0x863]
    je short L_1bbe
    cmp byte [0x863], 0xff
    je short L_1bbe
    jmp near L_1d20
L_1bbe:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 2], al
    cmp byte [0x862], 0xfe
    jne short L_1c2c
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 8
    jb short L_1c4b
L_1c2c:
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x133]
    cmp al, byte [0x862]
    je short L_1c4b
    jmp near L_1d20
L_1c4b:
    mov ax, word [bp - 6]
    cmp ax, word [0x9010]
    jge short L_1c57
    jmp near L_1d20
L_1c57:
    mov ax, word [0x9010]
    add ax, strict word 0x6a
    dec ax
    cmp ax, word [bp - 6]
    jae short L_1c66
    jmp near L_1d20
L_1c66:
    mov ax, word [bp - 4]
    cmp ax, word [0x900e]
    jge short L_1c72
    jmp near L_1d20
L_1c72:
    mov ax, word [0x900e]
    add ax, strict word 0x30
    dec ax
    cmp ax, word [bp - 4]
    jae short L_1c81
    jmp near L_1d20
L_1c81:
    mov ax, word [bp - 4]
    sub ax, word [0x900e]
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add dx, 8
    dec dx
    dec dx
    add dx, 3
    mov word [bp - 8], dx
    mov ax, word [bp - 6]
    sub ax, word [0x9010]
    shl ax, 1
    add ax, strict word 0xd
    dec ax
    sub ax, strict word 2
    add ax, strict word 2
    TRR 0x8b, di, ax
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    mov ah, 0
    shl ax, 1
    dec ax
    mov word [bp - 0xa], ax
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    push word [bp - 8]
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    push ax
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    mov ax, word [bp - 8]
    inc ax
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    push ax
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x440
    push 0x75
    mov ax, word [bp - 8]
    add ax, strict word 2
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    push ax
    push di
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_1d20:
    inc si
L_1d21:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    jbe short L_1d30
    jmp near L_1b53
L_1d30:
    pop di
    pop si
    leave
    retf
