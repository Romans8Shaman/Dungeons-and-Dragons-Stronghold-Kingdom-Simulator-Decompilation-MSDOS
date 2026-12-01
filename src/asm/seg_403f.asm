; reconstructed from STRONG.EXE flat seg 403f (20957 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x0b, si, si
    jl short L_0026
    TRR 0x0b, di, di
    jl short L_0026
    TRR 0x8b, ax, si
    inc ax
    cmp ax, 0x94
    jge short L_0026
    TRR 0x8b, ax, di
    inc ax
    cmp ax, strict word 0x3c
    jl short L_0036
L_0026:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8f90], 2
    mov al, 0
    jmp near L_0115
L_0036:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 3
    jne short L_007f
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    je short L_008f
L_007f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8f90], 1
    mov al, 0
    jmp near L_0115
L_008f:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x94]
    cbw
    mov word [bp - 0xa], ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x95]
    cbw
    mov word [bp - 8], ax
    mov ax, word [bp - 0xa]
    TRR 0x8b, cx, ax
    mov ax, word [bp - 0xa]
    mov word [bp - 2], ax
    mov ax, word [bp - 8]
    TRR 0x3b, ax, cx
    jge short L_00ec
    mov ax, word [bp - 8]
    TRR 0x8b, cx, ax
L_00ec:
    mov ax, word [bp - 8]
    cmp ax, word [bp - 2]
    jle short L_00fa
    mov ax, word [bp - 8]
    mov word [bp - 2], ax
L_00fa:
    mov ax, word [bp - 2]
    TRR 0x2b, ax, cx
    cmp ax, strict word 9
    jge short L_0113
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8f90], 3
    mov al, 1
    jmp short L_0115
L_0113:
    mov al, 0
L_0115:
    pop di
    pop si
    leave
    retf
L_0119:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    TRR 0x8a, cl, al
    cmp cl, 7
    jb short L_0142
    mov dx, ds
    mov ax, 0x55d8
    jmp short L_015a
L_0142:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov dx, word [es:bx + 0x125]
    mov ax, word [es:bx + 0x123]
L_015a:
    pop bp
    retf
L_015c:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 8]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    cmp ax, strict word 4
    je short L_0184
    jmp short L_018a
L_0184:
    TRR 0x8b, ax, si
    shr ax, 1
    jmp short L_018c
L_018a:
    TRR 0x8b, ax, si
L_018c:
    pop si
    pop bp
    retf
L_018f:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov cl, byte [bp + 6]
    mov si, word [bp + 8]
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x87], 0xa
    jb short L_01bc
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x8b, si, ax
    jmp short L_01ff
L_01bc:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x87], 0
    je short L_01ff
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov dx, word [es:bx + 0x87]
    add dx, 0xa
    TRR 0x8b, ax, si
    imul dx
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    TRR 0x8b, si, ax
L_01ff:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    cmp ax, strict word 6
    je short L_021f
    jmp short L_022f
L_021f:
    TRR 0x8b, ax, si
    mov dx, 0x96
    imul dx
    mov bx, 0x64
    TRR 0x33, dx, dx
    div bx
    jmp short L_0231
L_022f:
    TRR 0x8b, ax, si
L_0231:
    pop si
    pop bp
    retf
L_0234:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x16
    jne short L_0256
    TRR 0x33, ax, ax
    jmp near L_0406
L_0256:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x128]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0277
    TRR 0x33, ax, ax
    jmp near L_0406
L_0277:
    TRR 0x33, si, si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_02bb
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x128]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    push ax
    push cs
    call L_015c
    add sp, 4
    TRR 0x03, si, ax
    jmp short L_0317
L_02bb:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x80
    je short L_02fd
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x128]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    push ax
    push cs
    call L_018f
    add sp, 4
    TRR 0x03, si, ax
    jmp short L_0317
L_02fd:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x128]
    mov ah, 0
    TRR 0x03, si, ax
L_0317:
    TRR 0x0b, si, si
    jne short L_0320
    TRR 0x33, ax, ax
    jmp near L_0406
L_0320:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x19
    jne short L_0375
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x693a]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_034f
    cmp ax, strict word 2
    je short L_0369
    jmp short L_0370
L_034f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x92c8], 0xf
    jae short L_0361
    shr si, 2
    jmp short L_0370
L_0361:
    shr si, 1
    jmp short L_0370
    db 0xeb,0x09,0xeb,0x07
L_0369:
    TRR 0x8b, ax, si
    shr ax, 2
    TRR 0x03, si, ax
L_0370:
    TRR 0x8b, ax, si
    jmp near L_0406
L_0375:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x80
    je short L_03da
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ef:0x0061   ; [reloc]
    add sp, 4
    mov ah, 0
    dec ax
    TRR 0x8b, bx, ax
    cmp bx, 3
    ja short L_03da
    shl bx, 1
    db 0x2e,0xff,0xa7,0x09,0x04   ; jmp word ptr cs:[bx + 0x409]
    db 0x8b,0xc6,0xd1,0xe0,0x8b,0xf0,0xeb,0x24,0x8b,0xc6,0xd1,0xe0,0x03,0xc6,0xd1,0xe8,0x8b,0xf0,0xeb,0x18,0x8b,0xc6,0xd1,0xe0,0x03,0xc6,0xc1,0xe8,0x02,0x8b,0xf0,0xeb,0x0b,0x8b,0xc6,0xd1,0xe0,0x03,0xc6,0xc1,0xe8,0x03,0x8b,0xf0
L_03da:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x693a], 1
    jne short L_03f0
    TRR 0x8b, ax, si
    shr ax, 2
    TRR 0x03, si, ax
    jmp short L_0404
L_03f0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x693a], 2
    jne short L_0404
    shr si, 2
    TRR 0x8b, ax, si
    TRR 0x8b, si, ax
L_0404:
    TRR 0x8b, ax, si
L_0406:
    pop si
    pop bp
    retf
    db 0xae,0x03,0xb6,0x03,0xc2,0x03,0xcf,0x03
L_0411:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x123], 0
    jne short L_0434
    TRR 0x33, ax, ax
    jmp near L_056a
L_0434:
    TRR 0x33, si, si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x19
    jne short L_04a7
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    add si, word [es:bx + 0x123]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x693a]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_047c
    cmp ax, strict word 2
    je short L_049a
    jmp near L_0568
L_047c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x92c8], 0xf
    jae short L_048f
    shr si, 2
    jmp near L_0568
L_048f:
    shr si, 1
    jmp near L_0568
    db 0xe9,0xd1,0x00,0xe9,0xce,0x00
L_049a:
    TRR 0x8b, ax, si
    shr ax, 2
    TRR 0x03, si, ax
    jmp near L_0568
    db 0xe9,0xc1,0x00
L_04a7:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_04e7
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x123]
    mov al, byte [bp + 8]
    push ax
    push cs
    call L_015c
    add sp, 4
    TRR 0x03, si, ax
    jmp near L_0568
L_04e7:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x80
    je short L_0552
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x123]
    mov al, byte [bp + 8]
    push ax
    push cs
    call L_018f
    add sp, 4
    TRR 0x8b, di, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x693a], 1
    jne short L_053a
    TRR 0x8b, ax, di
    sar ax, 2
    TRR 0x03, di, ax
    jmp short L_054e
L_053a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x693a], 2
    jne short L_054e
    sar di, 2
    TRR 0x8b, ax, di
    TRR 0x8b, di, ax
L_054e:
    TRR 0x03, si, di
    jmp short L_0568
L_0552:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    add si, word [es:bx + 0x123]
L_0568:
    TRR 0x8b, ax, si
L_056a:
    pop di
    pop si
    pop bp
    retf
L_056e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x46
    push si
    push di
    cmp byte [bp + 6], 0xff
    jne short L_057f
    jmp near L_1440
L_057f:
    mov word [bp - 0x1c], 0
    mov word [bp - 0x1e], 0
    mov word [bp - 0x44], 0
    mov word [bp - 0x20], 0
    mov word [bp - 0x22], 0
    mov word [bp - 0x1e], 0xa
    push 6
    push 0
    push ss
    lea ax, [bp - 0x28]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 6
    push 0
    push ss
    lea ax, [bp - 0x2e]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 3
    push 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, 0x9a
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 6
    push 0
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 0x38], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x909d]
    mov ah, 0
    cmp ax, strict word 1
    je short L_0615
    cmp ax, strict word 2
    je short L_0621
    jmp short L_062d
L_0615:
    mov word [bp - 0x34], 0
    mov word [bp - 0x36], 0xfa0
    jmp short L_0637
L_0621:
    mov word [bp - 0x34], 0
    mov word [bp - 0x36], 0xbb8
    jmp short L_0637
L_062d:
    mov word [bp - 0x34], 0
    mov word [bp - 0x36], 0x7d0
L_0637:
    mov word [bp - 0x30], 0
    mov word [bp - 0x32], 0
    mov word [bp - 0x3a], 0
    push 8
    push 0
    push ss
    lea ax, [bp - 0x42]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 0x12], 0xf8
    jmp short L_067a
L_065e:
    mov ax, word [bp - 0x12]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    and byte [es:bx + 3], 0xfd
    inc word [bp - 0x12]
L_067a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    cmp ax, word [bp - 0x12]
    ja short L_065e
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cl, byte [es:bx + 0x3f]
    mov ax, 0x1000
    shl ax, cl
    mov word [bp - 0xc], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xad], 0
    push 3
    push 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, 0xaa
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_0721
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    and byte [es:bx + 0x5d], 0xf9
    jmp short L_073a
L_0721:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    or byte [es:bx + 0x5d], 4
L_073a:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    and byte [es:bx + 0x5d], 0xf7
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0xa0], 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xa6], 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xa5], 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xa9], 0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 1
    jne short L_07f6
    mov byte [bp - 2], 1
    jmp short L_07fa
L_07f6:
    mov byte [bp - 2], 0
L_07fa:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0
    je short L_082c
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 5
    jne short L_0832
L_082c:
    mov byte [bp - 1], 1
    jmp short L_0836
L_0832:
    mov byte [bp - 1], 0
L_0836:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xa8], 0
    mov byte [0x90e8], 0
    mov si, 0xf8
    jmp near L_0fba
L_085b:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp + 6]
    je short L_087a
    jmp near L_0fb9
L_087a:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 0x17], al
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 0x14], ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 0x16], ax
    mov word [bp - 0xe], 0
    mov byte [bp - 0x18], 0
    jmp short L_090b
L_08da:
    mov al, byte [bp - 0x18]
    mov ah, 0
    mov dx, word [bp - 0x14]
    TRR 0x03, dx, ax
    shl dx, 1
    mov ax, word [bp - 0x16]
    mov bx, 0x128
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    pop ax
    TRR 0x03, bx, ax
    mov ax, word [es:bx - 4]
    and ax, 0x3000
    or word [bp - 0xe], ax
    inc byte [bp - 0x18]
L_090b:
    cmp byte [bp - 0x18], 4
    jb short L_08da
    mov word [bp - 0x10], 0
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    and ax, strict word 3
    cmp ax, strict word 1
    jne short L_097b
    mov byte [bp - 0x18], 0
    jmp short L_0975
L_093c:
    mov al, byte [bp - 0x18]
    mov ah, 0
    mov dx, word [bp - 0x14]
    TRR 0x03, dx, ax
    shl dx, 1
    mov ax, word [bp - 0x16]
    mov bx, 0x128
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    pop bx
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x124]
    and ax, 0x3000
    or word [bp - 0x10], ax
    inc byte [bp - 0x18]
L_0975:
    cmp byte [bp - 0x18], 4
    jb short L_093c
L_097b:
    mov ax, word [bp - 0xe]
    test word [bp - 0xc], ax
    jne short L_098e
    mov ax, word [bp - 0x10]
    test word [bp - 0xc], ax
    jne short L_098e
    jmp near L_0fb9
L_098e:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    or byte [es:bx + 3], 3
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x133]
    mov ah, 0
    sub ax, strict word 7
    TRR 0x8b, bx, ax
    cmp bx, 0x15
    jbe short L_09cb
    jmp near L_0c40
L_09cb:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x44,0x14   ; jmp word ptr cs:[bx + 0x1444]
    db 0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0x8a,0x47,0x3f,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0x4d,0x02,0xc6,0x06,0xe8,0x90,0x01,0xe9,0x45,0x02,0xe9,0x42,0x02,0x8a,0x46,0xe9,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x8a,0x87,0x28,0x01,0xb4,0x00,0x8a,0x56,0x06,0xb6,0x00,0xc1,0xe2,0x02,0xbb,0x7a,0x11,0x8e,0xc3,0x8b,0xda,0x26,0xc4,0x9f,0x00,0x00,0x26,0x01,0x87,0xa0,0x00,0xe9,0x0e,0x02,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0xfe,0x87,0xa8,0x00,0xe9,0xf2,0x01,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0x8a,0x87,0xa9,0x00,0x8a,0x56,0xe9,0xb6,0x00,0xbb,0x27,0x00,0x50,0x8b,0xc2,0xf7,0xeb,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x8a,0x87,0x31,0x01,0xb4,0x00,0x8b,0xd0,0xd1,0xe2,0x03,0xd0,0x58,0x02,0xc2,0x8a,0x56,0x06,0xb6,0x00,0xc1,0xe2,0x02,0xbb,0x7a,0x11,0x8e,0xc3,0x8b,0xda,0x26,0xc4,0x9f,0x00,0x00,0x26,0x88,0x87,0xa9,0x00,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0x80,0xbf,0xa9,0x00,0x64,0x77,0x03,0xe9,0x7d,0x01,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0xc6,0x87,0xa9,0x00,0x64,0xe9,0x60,0x01,0xe9,0x5d,0x01,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0xfe,0x87,0xa5,0x00,0xe9,0x41,0x01,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0xfe,0x87,0xa6,0x00,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0x80,0x4f,0x5d,0x08,0xe9,0x0c,0x01,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0x80,0x67,0x5d,0xfb,0xe9,0xf0,0x00,0x8a,0x46,0xe9,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x8a,0x87,0x31,0x01,0xb4,0x00,0xd1,0xe0,0x8d,0x56,0xf4,0x03,0xc2,0x8b,0xd8,0x36,0x83,0x07,0x05,0xe9,0xc8,0x00,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x8a,0x46,0xe9,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x06,0x53,0x8b,0xd8,0x8e,0xc2,0x26,0x8a,0x87,0x31,0x01,0xb4,0x00,0x5b,0x03,0xd8,0x07,0x26,0x8a,0x87,0x99,0x00,0x04,0x03,0x8a,0x56,0x06,0xb6,0x00,0xc1,0xe2,0x02,0xbb,0x7a,0x11,0x8e,0xc3,0x8b,0xda,0x26,0xc4,0x9f,0x00,0x00,0x8a,0x56,0xe9,0xb6,0x00,0xb9,0x27,0x00,0x50,0x8b,0xc2,0xf7,0xe9,0xba,0x5d,0x09,0x06,0x53,0x8b,0xd8,0x8e,0xc2,0x26,0x8a,0x87,0x31,0x01,0xb4,0x00,0x5b,0x03,0xd8,0x07,0x58,0x26,0x88,0x87,0x99,0x00,0xeb,0x52,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0xfe,0x87,0xad,0x00,0xeb,0x37,0x8a,0x46,0x06,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x8a,0x46,0xe9,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x06,0x53,0x8b,0xd8,0x8e,0xc2,0x26,0x8a,0x87,0x31,0x01,0xb4,0x00,0x5b,0x03,0xd8,0x07,0x26,0xfe,0x87,0xa9,0x00
L_0c40:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x13
    jne short L_0c78
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x12a]
    add word [bp - 0x36], ax
    adc word [bp - 0x34], 0
    jmp short L_0c95
L_0c78:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x12a]
    add word [bp - 0x32], ax
    adc word [bp - 0x30], 0
L_0c95:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x1d
    jne short L_0d00
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0cba
    jmp near L_0e2a
L_0cba:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x129]
    mov ah, 0
    mov dl, byte [bp - 0x17]
    mov dh, 0
    mov bx, 0x27
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x30]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    pop ax
    add word [ss:bx], ax
    jmp near L_0e2a
    db 0xe9,0x2a,0x01
L_0d00:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x10
    jne short L_0d68
    cmp byte [bp - 2], 0
    jne short L_0d22
    jmp near L_0e2a
L_0d22:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x129]
    mov ah, 0
    mov dl, byte [bp - 0x17]
    mov dh, 0
    mov bx, 0x27
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x30]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    pop ax
    add word [ss:bx], ax
    jmp near L_0e2a
    db 0xe9,0xc2,0x00
L_0d68:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x129], 0
    jne short L_0d84
    jmp near L_0e2a
L_0d84:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0xd
    jne short L_0dea
    cmp byte [bp - 1], 0
    jne short L_0da6
    jmp near L_0e2a
L_0da6:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x129]
    mov ah, 0
    mov dl, byte [bp - 0x17]
    mov dh, 0
    mov bx, 0x27
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x2a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    pop ax
    add word [ss:bx], ax
    jmp short L_0e2a
    db 0xeb,0x40
L_0dea:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x129]
    mov ah, 0
    mov dl, byte [bp - 0x17]
    mov dh, 0
    mov bx, 0x27
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x2a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    pop ax
    add word [ss:bx], ax
L_0e2a:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x127]
    mov ah, 0
    add word [bp - 0x20], ax
    cmp si, 0xf8
    jl short L_0e8b
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    mov al, byte [bp + 6]
    push ax
    mov al, byte [bp - 0x17]
    push ax
    push cs
    call L_0234
    add sp, 8
    add word [bp - 0x1e], ax
L_0e8b:
    cmp si, 0xf8
    jl short L_0ed6
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    mov al, byte [bp + 6]
    push ax
    mov al, byte [bp - 0x17]
    push ax
    push cs
    call L_0411
    add sp, 8
    mov dx, word [bp - 0x44]
    TRR 0x03, dx, ax
    mov word [bp - 0x44], dx
L_0ed6:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 1
    jne short L_0ef3
    jmp near L_0f84
L_0ef3:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2f], 0xff
    je short L_0f47
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11f]
    mov ah, 0
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cl, byte [es:bx + 0x2f]
    mov dx, 1
    shl dx, cl
    test dx, ax
    je short L_0f84
L_0f47:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 3
    ja short L_0f84
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x42]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    inc word [ss:bx]
L_0f84:
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x200
    je short L_0fb9
    mov al, byte [bp - 0x17]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    add word [bp - 0x3a], ax
L_0fb9:
    inc si
L_0fba:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    jbe short L_0fc9
    jmp near L_085b
L_0fc9:
    mov word [bp - 0x12], 0
    jmp short L_100d
L_0fd0:
    mov ax, word [bp - 0x12]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 6]
    jne short L_100a
    mov ax, word [bp - 0x12]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    add word [bp - 0x1c], ax
L_100a:
    inc word [bp - 0x12]
L_100d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 0x12]
    ja short L_0fd0
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xad]
    mov byte [bp - 0x19], al
    mov di, 2
    jmp short L_1099
L_103c:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + di + 0xaa]
    cmp al, byte [bp - 0x19]
    jbe short L_107c
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 0x19]
    mov byte [es:bx + di + 0xaa], al
    mov byte [bp - 0x19], 0
    jmp short L_1098
L_107c:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + di + 0xaa]
    sub byte [bp - 0x19], al
L_1098:
    dec di
L_1099:
    TRR 0x0b, di, di
    jge short L_103c
    mov word [bp - 0x46], 0
    TRR 0x33, di, di
    jmp short L_10d0
L_10a6:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + di + 0xaa]
    mov ah, 0
    TRR 0x8b, dx, di
    inc dx
    imul dx
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    add word [bp - 0x46], dx
    inc di
L_10d0:
    cmp di, 2
    jle short L_10a6
    cmp word [bp - 0x46], 0x32
    jl short L_10f7
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xaa], 0x32
    jmp short L_1113
L_10f7:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 0x46]
    mov byte [es:bx + 0xaa], al
L_1113:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0xa]
    mov word [es:bx + 0x94], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 8]
    mov word [es:bx + 0x96], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 6]
    mov word [es:bx + 0x98], ax
    cmp word [bp - 0x40], 5
    jbe short L_1174
    mov word [bp - 0x22], 5
    jmp short L_117a
L_1174:
    mov ax, word [bp - 0x40]
    mov word [bp - 0x22], ax
L_117a:
    mov ax, word [bp - 0x3e]
    add ax, word [bp - 0x22]
    cmp ax, strict word 0xa
    jbe short L_118c
    mov word [bp - 0x22], 0xa
    jmp short L_1192
L_118c:
    mov ax, word [bp - 0x3e]
    add word [bp - 0x22], ax
L_1192:
    mov ax, word [bp - 0x3c]
    add word [bp - 0x22], ax
    cmp word [bp - 0x3c], 0
    jbe short L_11b9
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x53], 0xff
    jmp short L_1214
L_11b9:
    cmp word [bp - 0x3e], 0
    jbe short L_11da
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x53], 0xc
    jmp short L_1214
L_11da:
    cmp word [bp - 0x40], 0
    jbe short L_11fb
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x53], 8
    jmp short L_1214
L_11fb:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x53], 4
L_1214:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x38]
    mov word [es:bx + 0x82], ax
    cmp word [bp - 0x30], 0
    jl short L_1261
    jg short L_123e
    cmp word [bp - 0x32], -1
    jbe short L_1261
L_123e:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x80], 0
    mov word [es:bx + 0x7e], 0xffff
    jmp short L_1284
L_1261:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x30]
    mov dx, word [bp - 0x32]
    mov word [es:bx + 0x80], ax
    mov word [es:bx + 0x7e], dx
L_1284:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x20]
    mov word [es:bx + 0x5b], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x1c]
    mov word [es:bx + 0x4d], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x1e]
    mov word [es:bx + 0x4f], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x44]
    mov word [es:bx + 0x54], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x34]
    mov dx, word [bp - 0x36]
    mov word [es:bx + 0x8c], ax
    mov word [es:bx + 0x8a], dx
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x28]
    mov word [es:bx + 0x64], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x26]
    mov word [es:bx + 0x66], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x24]
    mov word [es:bx + 0x68], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x2e]
    mov word [es:bx + 0x70], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x2c]
    mov word [es:bx + 0x72], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x2a]
    mov word [es:bx + 0x74], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x3a]
    mov word [es:bx + 0x87], ax
    cmp word [bp - 0x22], 0xff
    ja short L_13f6
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 0x22]
    mov byte [es:bx + 0x52], al
    jmp short L_140f
L_13f6:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x52], 0xff
L_140f:
    mov al, byte [bp + 6]
    push ax
    call 0x13bf:0x0020   ; [reloc]
    add sp, 2
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x84], al
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_1470
    add sp, 2
L_1440:
    pop di
    pop si
    leave
    retf
    db 0xee,0x0b,0x40,0x0c,0x40,0x0c,0x40,0x0c,0x40,0x0c,0x40,0x0c,0x40,0x0c,0x50,0x0b,0x78,0x0b,0x40,0x0c,0xff,0x0a,0x32,0x0a,0x40,0x0c,0x34,0x0b,0xe3,0x0a,0xfe,0x09,0xd2,0x09,0x40,0x0c,0x40,0x0c,0x09,0x0c,0x40,0x0c,0x4e,0x0a
L_1470:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_14a6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x91e6]
    mov ah, 0
    mov bx, 2
    cwd
    idiv bx
    inc al
    TRR 0x8a, cl, al
    jmp short L_150b
L_14a6:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x45]
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    add al, 2
    TRR 0x8a, cl, al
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
    TRR 0x8b, si, ax
    push es
    mov es, dx
    db 0x26,0xc4,0xb4,0x00,0x00   ; les si, ptr es:[si]
    mov ax, word [es:si + 0x4d]
    shl ax, 1
    add ax, word [es:si + 0x4d]
    shr ax, 1
    pop es
    cmp word [es:bx + 0x4f], ax
    jb short L_150b
    TRR 0x8a, al, cl
    add al, 2
    TRR 0x8a, cl, al
L_150b:
    cmp cl, 0xa
    jbe short L_1512
    mov cl, 0xa
L_1512:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    TRR 0x8a, al, cl
    mov byte [es:bx + 0xa4], al
    TRR 0x8a, al, cl
    pop si
    pop bp
    retf
L_1532:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_1561
    mov al, 0
    jmp near L_1671
L_1561:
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
    test word [es:bx + 0x2716], 0x800
    je short L_1594
    mov al, 0
    jmp near L_1671
L_1594:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa4]
    mov byte [bp - 2], al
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
    jne short L_1604
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x5b]
    mov dl, byte [bp - 1]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jae short L_1604
    mov al, 0
    jmp short L_1671
L_1604:
    mov cl, 3
    jmp short L_162e
L_1608:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 1
    TRR 0x03, bx, ax
    cmp word [es:bx + 0x8c], 0
    jne short L_1633
    dec cl
L_162e:
    cmp cl, 1
    jae short L_1608
L_1633:
    TRR 0x8a, al, cl
    add byte [bp - 2], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    cmp al, byte [bp - 2]
    jae short L_166f
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    inc byte [es:bx + 0xe]
    mov al, 1
    jmp short L_1671
L_166f:
    mov al, 0
L_1671:
    pop si
    leave
    retf
L_1674:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    TRR 0x33, di, di
    jmp short L_16e3
L_1683:
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx + 4]
    jne short L_16e2
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx + 6]
    jne short L_16e2
    jmp near L_18b2
L_16e2:
    inc di
L_16e3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x91df], di
    ja short L_1683
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    je short L_1725
    jmp near L_18b2
L_1725:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 6]
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 4]
    push ax
    nop
    push cs
    call L_503d
    add sp, 4
    TRR 0x0a, al, al
    je short L_1768
    les bx, [bp + 8]
    mov byte [es:bx], 1
L_1768:
    mov al, byte [bp + 0xc]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    jae short L_17c6
    jmp near L_18b2
L_17c6:
    mov al, byte [bp + 0xc]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    inc ax
    push ax
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 4
    jae short L_1826
    jmp near L_18b2
L_1826:
    mov al, byte [bp + 0xc]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    add ax, strict word 2
    push ax
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    mov al, byte [bp + 0xc]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    add ax, strict word 3
    push ax
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
L_18b2:
    pop di
    pop si
    leave
    retf
L_18b6:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    TRR 0x8b, di, ax
    TRR 0x8b, bx, di
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x52]
    mov ah, 0
    inc ax
    TRR 0x8b, si, ax
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x3b, ax, si
    jae short L_18f9
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x8b, si, ax
L_18f9:
    cmp si, 0x25
    jb short L_1901
    mov si, 0x24
L_1901:
    TRR 0x8b, bx, di
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_1926
    mov byte [bp - 1], 0
    jmp short L_1926
    db 0xeb,0x01
L_1925:
    dec si
L_1926:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x94
    imul dx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    db 0x26,0x0b,0x87,0x02,0x00   ; or ax, word ptr es:[bx + 2]
    jne short L_194e
    TRR 0x0b, si, si
    ja short L_1925
L_194e:
    push 0
    push 0x1e
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x94
    imul dx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x0000:0x09cb   ; [reloc]
    pop di
    pop si
    leave
    retf
L_197d:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 6]
    TRR 0x0a, dl, dl
    jge short L_198d
    TRR 0x8a, al, dl
    add al, 6
    jmp short L_198f
L_198d:
    TRR 0x8a, al, dl
L_198f:
    pop bp
    retf
L_1991:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_19b8
    jmp near L_1abe
L_19b8:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x12ff:0x0048   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 1], al
    mov byte [bp - 3], 0
    jmp near L_1ab5
L_19fd:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 3]
    cbw
    shl ax, 1
    TRR 0x03, bx, ax
    cmp word [es:bx + 0x6a], 0
    jne short L_1a23
    jmp near L_1ab2
L_1a23:
    mov al, byte [bp - 3]
    cmp al, byte [bp - 2]
    jg short L_1a2e
    jmp near L_1ab2
L_1a2e:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 3]
    cbw
    shl ax, 1
    TRR 0x03, bx, ax
    dec word [es:bx + 0x6a]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x36]
    mov ah, 0
    mov bx, 6
    cwd
    idiv bx
    TRR 0x8b, ax, si
    mov bx, 0x37
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x36]
    pop dx
    TRR 0x2a, al, dl
    push ax
    mov al, byte [bp - 3]
    push ax
    push cs
    call L_197d
    add sp, 2
    pop dx
    TRR 0x02, dl, al
    TRR 0x8b, ax, si
    mov bx, 0x37
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x36], al
    jmp short L_1abe
L_1ab2:
    inc byte [bp - 3]
L_1ab5:
    cmp byte [bp - 3], 2
    jg short L_1abe
    jmp near L_19fd
L_1abe:
    pop si
    leave
    retf
L_1ac1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_1ae8
    jmp near L_1ca1
L_1ae8:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x12ff:0x0057   ; [reloc]
    add sp, 4
    mov byte [bp - 3], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 1], al
    mov byte [bp - 4], 0
    jmp near L_1c98
L_1b2d:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 4]
    cbw
    shl ax, 1
    TRR 0x03, bx, ax
    cmp word [es:bx + 0x76], 0
    jne short L_1b53
    jmp near L_1c95
L_1b53:
    mov al, byte [bp - 4]
    cbw
    inc ax
    push ax
    mov al, byte [bp - 3]
    cbw
    pop dx
    TRR 0x3b, dx, ax
    jg short L_1b65
    jmp near L_1c95
L_1b65:
    mov al, byte [bp - 4]
    mov byte [bp - 5], al
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp - 4]
    cbw
    shl ax, 1
    TRR 0x03, bx, ax
    dec word [es:bx + 0x76]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x36]
    mov ah, 0
    mov bx, 6
    cwd
    idiv bx
    mov bx, 6
    cwd
    idiv bx
    mov bx, 6
    TRR 0x8b, ax, dx
    imul bx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x36]
    pop dx
    TRR 0x2a, al, dl
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x36], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 3
    jne short L_1c28
    cmp byte [bp - 5], 2
    jl short L_1c28
    mov byte [bp - 5], 1
L_1c28:
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 1
    jne short L_1c4b
    cmp byte [bp - 5], 3
    jl short L_1c4b
    mov byte [bp - 5], 2
L_1c4b:
    mov al, byte [bp - 5]
    inc al
    push ax
    push cs
    call L_197d
    add sp, 2
    mov ah, 0
    mov dx, 6
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x36]
    pop dx
    TRR 0x02, al, dl
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x36], al
    jmp short L_1ca1
L_1c95:
    inc byte [bp - 4]
L_1c98:
    cmp byte [bp - 4], 3
    jg short L_1ca1
    jmp near L_1b2d
L_1ca1:
    pop si
    leave
    retf
L_1ca4:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_1cc8
    jmp near L_1d47
L_1cc8:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 2
    jne short L_1d47
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    TRR 0x8a, cl, al
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0xa7], 0
    je short L_1d47
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    dec byte [es:bx + 0xa7]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or word [es:bx + 0x14], 2
L_1d47:
    pop si
    pop bp
    retf
L_1d4a:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 0xa]
    TRR 0x0b, si, si
    jne short L_1d5d
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp short L_1d7a
L_1d5d:
    push 0
    push 0x64
    TRR 0x8b, bx, si
    add bx, 0x64
    TRR 0x33, cx, cx
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09cb   ; [reloc]
L_1d7a:
    pop si
    pop bp
    retf
L_1d7d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2c
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_1d95
    jmp near L_3a67
L_1d95:
    mov byte [bp - 0x1b], 0
    mov byte [bp - 0x1a], 0
    mov word [bp - 0x14], 0xf8
    jmp short L_1dc0
L_1da4:
    mov ax, word [bp - 0x14]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    and byte [es:bx + 3], 0xfc
    inc word [bp - 0x14]
L_1dc0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    cmp ax, word [bp - 0x14]
    ja short L_1da4
    mov word [bp - 0x14], 0
    jmp short L_1dfa
L_1dd5:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_1df7
    mov al, byte [bp - 0x14]
    push ax
    push cs
    call L_056e
    add sp, 2
L_1df7:
    inc word [bp - 0x14]
L_1dfa:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 0x14]
    jg short L_1dd5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1e39
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x55e0
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1e39:
    mov di, 0xf8
    jmp near L_202c
L_1e3f:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 3]
    mov ah, 0
    test ax, 3
    je short L_1e60
    jmp near L_202b
L_1e60:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 0x22], al
    cmp byte [bp - 0x22], 0xff
    je short L_1e9e
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1ea5
L_1e9e:
    mov word [bp - 6], 0x96
    jmp short L_1eaa
L_1ea5:
    mov word [bp - 6], 0x5dc
L_1eaa:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 0
    jne short L_1ec7
    jmp near L_202b
L_1ec7:
    push word [bp - 6]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    push ax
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
    mov al, byte [es:bx + 0x130]
    mov ah, 0
    mov dx, 0x64
    TRR 0x2b, dx, ax
    pop ax
    TRR 0x3b, ax, dx
    jl short L_1f0d
    jmp near L_202b
L_1f0d:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 0x1e], al
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    dec byte [es:bx + 1]
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    jne short L_1fb5
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1f8e
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x200
    je short L_1fb5
L_1f8e:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    push ss
    lea ax, [bp - 0x1a]
    push ax
    push di
    push cs
    call L_1674
    add sp, 8
    jmp short L_202b
L_1fb5:
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4234]
    or ax, word [es:bx + 0x4236]
    jne short L_1feb
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 0x10
    jne short L_202b
L_1feb:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 6]
    push ax
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 4]
    push ax
    nop
    push cs
    call L_510e
    add sp, 4
    TRR 0x0a, al, al
    je short L_202b
    mov byte [bp - 0x1a], 1
L_202b:
    inc di
L_202c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], di
    jbe short L_203b
    jmp near L_1e3f
L_203b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x43
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_206a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x55e0
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_206a:
    mov word [bp - 0x14], 0
    jmp near L_3067
L_2072:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_208c
    jmp near L_3064
L_208c:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0xa2], 0
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov byte [bp - 0x20], al
    mov al, byte [bp - 0x20]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_20f9
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push es
    push bx
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    shr ax, 1
    pop bx
    pop es
    cmp word [es:bx + 0x4f], ax
    jae short L_20f9
    mov byte [bp - 0x21], 1
    jmp short L_20fd
L_20f9:
    mov byte [bp - 0x21], 0
L_20fd:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x54]
    cwd
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cx, word [es:bx + 0x58]
    mov bx, word [es:bx + 0x56]
    TRR 0x03, bx, ax
    TRR 0x13, cx, dx
    TRR 0x0b, cx, cx
    jle short L_2135
    jmp near L_23ae
L_2135:
    jl short L_213e
    TRR 0x0b, bx, bx
    jb short L_213e
    jmp near L_23ae
L_213e:
    mov di, 0xf8
    jmp near L_2380
L_2144:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 0x1e], al
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov ah, 0
    cmp ax, word [bp - 0x14]
    je short L_217e
    jmp near L_237f
L_217e:
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x123], 0
    jl short L_219a
    jmp near L_237f
L_219a:
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x123]
    cwd
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cx, word [es:bx + 0x58]
    mov bx, word [es:bx + 0x56]
    TRR 0x03, bx, ax
    TRR 0x13, cx, dx
    TRR 0x0b, cx, cx
    jle short L_21d4
    jmp near L_2350
L_21d4:
    jl short L_21dd
    TRR 0x0b, bx, bx
    jb short L_21dd
    jmp near L_2350
L_21dd:
    mov al, byte [bp - 0x20]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_21e9
    jmp near L_237f
L_21e9:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 0
    jne short L_2206
    jmp near L_237f
L_2206:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    push ax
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
    pop ax
    cmp al, byte [es:bx + 0x130]
    jae short L_2240
    jmp near L_237f
L_2240:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 0
    je short L_2271
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    dec byte [es:bx + 1]
L_2271:
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    jne short L_22d6
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_22c2
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x200
    je short L_22d6
L_22c2:
    mov al, byte [bp - 0x14]
    push ax
    push ss
    lea ax, [bp - 0x1a]
    push ax
    push di
    push cs
    call L_1674
    add sp, 8
    jmp near L_237f
L_22d6:
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4234]
    or ax, word [es:bx + 0x4236]
    jne short L_230c
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 0x10
    jne short L_237f
L_230c:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 6]
    push ax
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 4]
    push ax
    nop
    push cs
    call L_510e
    add sp, 4
    TRR 0x0a, al, al
    je short L_237f
    mov byte [bp - 0x1a], 1
    jmp short L_237f
    db 0xeb,0x2f
L_2350:
    mov al, byte [bp - 0x1e]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x123]
    cwd
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x56], ax
    adc word [es:bx + 0x58], dx
L_237f:
    inc di
L_2380:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], di
    jbe short L_238f
    jmp near L_2144
L_238f:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0
    jmp near L_2435
L_23ae:
    mov al, byte [bp - 0x20]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_23ed
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x54], 0
    jle short L_23ed
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x54]
    mov bx, 0xa
    cwd
    idiv bx
    mov word [bp - 0xe], ax
    jmp short L_23f2
L_23ed:
    mov word [bp - 0xe], 0
L_23f2:
    mov ax, word [bp - 0xe]
    cwd
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    add word [es:0x8991], ax
    adc word [es:0x8993], dx
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x54]
    sub ax, word [bp - 0xe]
    cwd
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x56], ax
    adc word [es:bx + 0x58], dx
L_2435:
    mov bx, word [bp - 0x14]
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
    test word [es:bx + 0x2712], 0x100
    je short L_2463
    jmp near L_27f7
L_2463:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4f]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jb short L_2490
    jmp near L_27b6
L_2490:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x4f]
    mov word [bp - 0x10], ax
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x62], 0
    jl short L_253f
    jg short L_24db
    cmp word [es:bx + 0x60], 0
    jbe short L_253f
L_24db:
    mov ax, word [bp - 0x10]
    TRR 0x33, dx, dx
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp dx, word [es:bx + 0x62]
    jg short L_2506
    jl short L_24fe
    cmp ax, word [es:bx + 0x60]
    jae short L_2506
L_24fe:
    mov ax, word [bp - 0x10]
    mov word [bp - 0x12], ax
    jmp short L_251d
L_2506:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x60]
    mov word [bp - 0x12], ax
L_251d:
    mov ax, word [bp - 0x12]
    sub word [bp - 0x10], ax
    mov ax, word [bp - 0x12]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub word [es:bx + 0x60], ax
    sbb word [es:bx + 0x62], 0
L_253f:
    cmp word [bp - 0x10], 0
    jne short L_2548
    jmp near L_25f4
L_2548:
    mov ax, word [bp - 0x10]
    mov word [bp - 8], ax
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0xa0]
    cmp ax, word [bp - 8]
    jae short L_2580
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0xa0]
    mov word [bp - 8], ax
L_2580:
    mov ax, word [bp - 8]
    TRR 0x33, dx, dx
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp dx, word [es:bx + 0x58]
    jl short L_25ba
    jg short L_25a3
    cmp ax, word [es:bx + 0x56]
    jbe short L_25ba
L_25a3:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    mov word [bp - 8], ax
L_25ba:
    mov ax, word [bp - 8]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub word [es:bx + 0x56], ax
    sbb word [es:bx + 0x58], 0
    mov ax, word [bp - 8]
    sub word [bp - 0x10], ax
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 8]
    mov word [es:bx + 0xa2], ax
L_25f4:
    mov al, byte [bp - 0x20]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2600
    jmp near L_26ca
L_2600:
    TRR 0x33, si, si
    jmp near L_26b2
L_2605:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_261e
    jmp near L_26b1
L_261e:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_26b1
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x60]
    or ax, word [es:bx + 0x62]
    je short L_26b1
    mov ax, word [bp - 0x10]
    TRR 0x33, dx, dx
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp dx, word [es:bx + 0x62]
    jg short L_267a
    jl short L_2672
    cmp ax, word [es:bx + 0x60]
    jae short L_267a
L_2672:
    mov ax, word [bp - 0x10]
    mov word [bp - 0x12], ax
    jmp short L_2690
L_267a:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x60]
    mov word [bp - 0x12], ax
L_2690:
    mov ax, word [bp - 0x12]
    sub word [bp - 0x10], ax
    mov ax, word [bp - 0x12]
    TRR 0x8b, bx, si
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub word [es:bx + 0x60], ax
    sbb word [es:bx + 0x62], 0
L_26b1:
    inc si
L_26b2:
    cmp word [bp - 0x10], 0
    je short L_26ca
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_26ca
    jmp near L_2605
L_26ca:
    TRR 0x33, si, si
    jmp near L_279f
L_26cf:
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
    je short L_26ef
    jmp near L_279e
L_26ef:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    cmp ax, word [bp - 0x14]
    je short L_2710
    jmp near L_279e
L_2710:
    cmp byte [bp - 0x21], 0
    jne short L_2730
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xe], 1
    jbe short L_279e
L_2730:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xe], 0
    je short L_279b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2763
    push ds
    push 0x55e5
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
L_2763:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    dec byte [es:bx + 0xe]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_279b
    mov byte [bp - 0x1b], 1
L_279b:
    dec word [bp - 0x10]
L_279e:
    inc si
L_279f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_27f7
    cmp word [bp - 0x10], 0
    je short L_27b4
    jmp near L_26cf
L_27b4:
    jmp short L_27f7
L_27b6:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4f]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x4d]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x60], ax
    adc word [es:bx + 0x62], 0
L_27f7:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x62]
    mov dx, word [es:bx + 0x60]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x80]
    jge short L_2829
    jmp near L_292e
L_2829:
    jg short L_2834
    cmp dx, word [es:bx + 0x7e]
    ja short L_2834
    jmp near L_292e
L_2834:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x62]
    mov dx, word [es:bx + 0x60]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub dx, word [es:bx + 0x7e]
    sbb ax, word [es:bx + 0x80]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    TRR 0x0b, ax, ax
    jl short L_289c
    jg short L_2882
    cmp dx, word [es:bx + 0xa0]
    jbe short L_289c
L_2882:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0xa0]
    mov word [bp - 8], ax
    jmp short L_28c7
L_289c:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x60]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x7e]
    mov word [bp - 8], ax
L_28c7:
    mov ax, word [bp - 8]
    neg ax
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0xa2], ax
    mov ax, word [bp - 8]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x56], ax
    adc word [es:bx + 0x58], 0
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x80]
    mov dx, word [es:bx + 0x7e]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x62], ax
    mov word [es:bx + 0x60], dx
L_292e:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x5b]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jb short L_295b
    jmp near L_2a91
L_295b:
    mov bx, word [bp - 0x14]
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
    test word [es:bx + 0x2712], 0x80
    je short L_2989
    jmp near L_2a91
L_2989:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x4d]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x5b]
    mov word [bp - 0x10], ax
    TRR 0x33, si, si
    jmp near L_2a7c
L_29b9:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    cmp ax, word [bp - 0x14]
    je short L_29da
    jmp near L_2a7b
L_29da:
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
    je short L_29fa
    jmp near L_2a7b
L_29fa:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 8], 0
    jne short L_2a7b
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 0xa], 0
    jne short L_2a7b
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xe], 3
    jbe short L_2a7b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2a61
    push ds
    push 0x55ed
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
L_2a61:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    dec byte [es:bx + 0xe]
    dec word [bp - 0x10]
L_2a7b:
    inc si
L_2a7c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_2a91
    cmp word [bp - 0x10], 0
    je short L_2a91
    jmp near L_29b9
L_2a91:
    push word [bp - 0x14]
    call 0x137f:0x002f   ; [reloc]
    add sp, 2
    push 6
    push 0
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, strict word 0x6a
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 6
    push 0
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, strict word 0x76
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0xa9]
    jb short L_2b31
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x64]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x6a], ax
    jmp short L_2b59
L_2b31:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x64]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x6c], ax
L_2b59:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0xa9]
    jb short L_2ba4
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x66]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x6c], ax
    jmp short L_2bcc
L_2ba4:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x66]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x6e], ax
L_2bcc:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x68]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x6e], ax
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0xa9]
    jb short L_2c3f
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x70]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x76], ax
    jmp short L_2c67
L_2c3f:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x70]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x78], ax
L_2c67:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0xa9]
    jb short L_2cb2
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x72]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x78], ax
    jmp short L_2cda
L_2cb2:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x72]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x7a], ax
L_2cda:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0xa9]
    jb short L_2d25
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x74]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x7a], ax
    jmp short L_2d4d
L_2d25:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x74]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x7c], ax
L_2d4d:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa6]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0xa7], al
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_2dca
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x58], 0
    jg short L_2dca
    jne short L_2dae
    cmp word [es:bx + 0x56], 0
    ja short L_2dca
L_2dae:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0x32
L_2dca:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0xaa], 0
    ja short L_2de5
    jmp near L_2fbe
L_2de5:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xaa]
    mov ah, 0
    mov word [bp - 2], ax
    TRR 0x33, si, si
    jmp near L_2f71
L_2e04:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_2e1d
    jmp near L_2f70
L_2e1d:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x54], 0
    jg short L_2e36
    jmp near L_2f70
L_2e36:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2e52
    jmp near L_2f70
L_2e52:
    cmp si, word [bp - 0x14]
    jne short L_2e5a
    jmp near L_2f70
L_2e5a:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x54]
    imul word [bp - 2]
    mov bx, 0x64
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 0x2a], 0
    mov word [bp - 0x2c], ax
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x8c]
    mov dx, word [es:bx + 0x8a]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub dx, word [es:bx + 0x56]
    sbb ax, word [es:bx + 0x58]
    cmp ax, word [bp - 0x2a]
    jg short L_2ef5
    jl short L_2ebd
    cmp dx, word [bp - 0x2c]
    jae short L_2ef5
L_2ebd:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x8c]
    mov dx, word [es:bx + 0x8a]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub dx, word [es:bx + 0x56]
    sbb ax, word [es:bx + 0x58]
    mov word [bp - 0x2a], ax
    mov word [bp - 0x2c], dx
L_2ef5:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    cmp ax, word [bp - 0x2a]
    jg short L_2f35
    jl short L_2f18
    cmp dx, word [bp - 0x2c]
    jae short L_2f35
L_2f18:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov word [bp - 0x2a], ax
    mov word [bp - 0x2c], dx
L_2f35:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x2a]
    mov dx, word [bp - 0x2c]
    add word [es:bx + 0x56], dx
    adc word [es:bx + 0x58], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 0x2a]
    mov dx, word [bp - 0x2c]
    sub word [es:bx + 0x56], dx
    sbb word [es:bx + 0x58], ax
L_2f70:
    inc si
L_2f71:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_2fbe
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x8c]
    jge short L_2fb2
    jmp near L_2e04
L_2fb2:
    jne short L_2fbe
    cmp dx, word [es:bx + 0x8a]
    jae short L_2fbe
    jmp near L_2e04
L_2fbe:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x58], 0
    jg short L_2ffa
    jl short L_2fde
    cmp word [es:bx + 0x56], 0
    jae short L_2ffa
L_2fde:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0
L_2ffa:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x8c]
    jl short L_3064
    jg short L_3032
    cmp dx, word [es:bx + 0x8a]
    jbe short L_3064
L_3032:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x8c]
    mov dx, word [es:bx + 0x8a]
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], ax
    mov word [es:bx + 0x56], dx
L_3064:
    inc word [bp - 0x14]
L_3067:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 0x14]
    jle short L_307a
    jmp near L_2072
L_307a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x40
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_30a9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x55e0
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_30a9:
    mov di, 0xf8
    jmp near L_31fc
L_30af:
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
    test word [es:bx + 0x121], 0x40
    jne short L_30df
    jmp near L_31fb
L_30df:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 8], 0
    je short L_3110
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    dec byte [es:bx + 8]
L_3110:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 8]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_3130
    jmp near L_31fb
L_3130:
    TRR 0x8b, ax, di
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
    jne short L_31d6
    push 0
    push 0x51
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push ds
    push 0x55f6
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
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
L_31d6:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    push ss
    lea ax, [bp - 0x1a]
    push ax
    push di
    push cs
    call L_1674
    add sp, 8
L_31fb:
    inc di
L_31fc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], di
    jbe short L_320b
    jmp near L_30af
L_320b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x42
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_323a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x55e0
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_323a:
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
    mov word [bp - 0x14], 0
    jmp short L_32ab
L_3263:
    mov ax, word [bp - 0x14]
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 0x14]
    mov dx, 0x13
    imul dx
    mov dx, 0x7f8   ; [reloc]
    push es
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    shl ax, 1
    pop bx
    TRR 0x03, bx, ax
    pop es
    or word [es:bx], 8
    inc word [bp - 0x14]
L_32ab:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x881]
    cmp ax, word [bp - 0x14]
    ja short L_3263
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [0x55d6]
    ja short L_333b
    mov word [0x55d6], 0
    mov word [bp - 0x14], 0
    jmp short L_332b
L_32d5:
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_3328
    push 3
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, 0x94
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    mov bx, word [bp - 0x14]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, 0x8e
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
L_3328:
    inc word [bp - 0x14]
L_332b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 0x14]
    jg short L_32d5
L_333b:
    mov word [bp - 0xc], 0
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 3], al
    cmp byte [bp - 3], 0xff
    je short L_33a0
    cmp byte [0x90e8], 0
    je short L_33a0
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 5
    jb short L_3397
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    shl ax, 2
    add ax, strict word 0x14
    mov word [bp - 0xa], ax
    jmp short L_33a5
L_3397:
    mov word [bp - 0xa], 0x28
    jmp short L_33a5
    db 0xeb,0x05
L_33a0:
    mov word [bp - 0xa], 0
L_33a5:
    mov ax, word [0x55d6]
    mov word [bp - 0x14], ax
    jmp near L_3900
L_33ae:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_33cf
    jmp near L_38fd
L_33cf:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 8], 0
    je short L_33ed
    jmp near L_38fd
L_33ed:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 0xa], 0
    je short L_340b
    jmp near L_38fd
L_340b:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 4], al
    mov al, byte [bp - 4]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 0x20], al
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0x22], al
    mov byte [bp - 0x23], 0
    mov byte [bp - 0x24], 0
    mov byte [bp - 0x25], 0
    mov al, byte [bp - 4]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_3486
    mov byte [bp - 0x23], 1
    jmp near L_358a
L_3486:
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x89]
    mov byte [bp - 0x19], al
    cmp byte [bp - 0x19], 4
    jbe short L_34ab
    jmp near L_3547
L_34ab:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 0x18], ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 0x16], ax
    mov ax, word [bp - 0x18]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 0x16]
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 8
    je short L_3537
    push ss
    lea ax, [bp - 0x1c]
    push ax
    push ss
    lea ax, [bp - 0x1d]
    push ax
    push ss
    lea ax, [bp - 0x1e]
    push ax
    mov al, byte [bp - 0x19]
    push ax
    push word [bp - 0x18]
    push word [bp - 0x16]
    call 0x1315:0x005c   ; [reloc]
    add sp, 4
    push dx
    push ax
    call 0x1315:0x0052   ; [reloc]
    add sp, 0x12
    jmp short L_3553
L_3537:
    mov byte [bp - 0x1c], 0x22
    mov byte [bp - 0x1d], 0x21
    mov byte [bp - 0x1e], 0x22
    jmp short L_3553
    db 0xeb,0x0c
L_3547:
    mov byte [bp - 0x1c], 0x22
    mov byte [bp - 0x1d], 0x21
    mov byte [bp - 0x1e], 0x22
L_3553:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 0x1f], al
    mov al, byte [bp - 0x1f]
    cmp al, byte [bp - 0x1c]
    jae short L_356d
    inc byte [bp - 0x23]
    jmp short L_358a
L_356d:
    mov al, byte [bp - 0x1d]
    mov ah, 0
    mov dl, byte [bp - 0x1c]
    mov dh, 0
    TRR 0x03, ax, dx
    mov dl, byte [bp - 0x1f]
    mov dh, 0
    TRR 0x3b, ax, dx
    jle short L_3587
    inc byte [bp - 0x24]
    jmp short L_358a
L_3587:
    inc byte [bp - 0x25]
L_358a:
    cmp byte [bp - 0x25], 0
    jne short L_3593
    jmp near L_3628
L_3593:
    mov al, byte [bp - 0x20]
    push ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x005c   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3628
    mov al, byte [bp - 0x1d]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3604
    mov al, byte [bp - 0x1c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3604
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_35fc
    mov byte [bp - 0x23], 1
    jmp short L_3628
L_35fc:
    mov byte [bp - 0x24], 1
    jmp short L_3628
    db 0xeb,0x24
L_3604:
    mov al, byte [bp - 0x1d]
    mov ah, 0
    mov dl, byte [bp - 0x1c]
    mov dh, 0
    TRR 0x03, ax, dx
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    cmp al, byte [bp - 0x1c]
    jae short L_3624
    mov byte [bp - 0x23], 1
    jmp short L_3628
L_3624:
    mov byte [bp - 0x24], 1
L_3628:
    cmp byte [bp - 0x23], 0
    je short L_3642
    push word [bp - 0x14]
    push cs
    call L_1532
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3642
    mov byte [bp - 0x24], 1
L_3642:
    cmp byte [bp - 0x24], 0
    jne short L_364b
    jmp near L_37a9
L_364b:
    mov al, byte [bp - 4]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_3667
    jmp near L_378b
L_3667:
    cmp byte [bp - 0x22], 0xff
    jne short L_3670
    jmp near L_378b
L_3670:
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    jne short L_36c2
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x53]
    push ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp al, byte [es:bx + 0xf]
    ja short L_36c2
    jmp near L_378b
L_36c2:
    push word [bp - 0xa]
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    push cs
    call L_18b6
    add sp, 4
    push ax
    push dx
    TRR 0x33, dx, dx
    mov ax, 3
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    sar dx, 1
    rcr ax, 1
    push dx
    push ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x1322:0x0052   ; [reloc]
    add sp, 8
    push dx
    push ax
    push cs
    call L_1d4a
    add sp, 6
    push ax
    mov ax, word [bp - 0x14]
    mov bx, 0x37
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x12]
    mov dx, word [es:bx + 0x10]
    pop bx
    pop cx
    TRR 0x03, dx, cx
    TRR 0x13, ax, bx
    push dx
    push ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0x12], ax
    pop ax
    mov word [es:bx + 0x10], ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x13d5:0x0034   ; [reloc]
    add sp, 4
L_378b:
    push word [bp - 0x14]
    push cs
    call L_1991
    add sp, 2
    push word [bp - 0x14]
    push cs
    call L_1ac1
    add sp, 2
    push word [bp - 0x14]
    push cs
    call L_1ca4
    add sp, 2
L_37a9:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    mov dl, byte [bp - 0x22]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov dl, byte [es:bx + 0xa4]
    mov dh, 0
    TRR 0x2b, ax, dx
    mov word [bp - 0x28], ax
    cmp word [bp - 0x28], 0
    jg short L_37ec
    jmp near L_38f3
L_37ec:
    cmp word [bp - 0x28], 3
    jle short L_37f7
    mov word [bp - 0x28], 3
L_37f7:
    cmp word [bp - 0x28], 3
    jne short L_3839
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x92], 0
    jne short L_3820
    mov word [bp - 0x28], 2
    jmp short L_3839
L_3820:
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    dec word [es:bx + 0x92]
L_3839:
    cmp word [bp - 0x28], 2
    jne short L_387b
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x90], 0
    jne short L_3862
    mov word [bp - 0x28], 1
    jmp short L_387b
L_3862:
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    dec word [es:bx + 0x90]
L_387b:
    cmp word [bp - 0x28], 1
    jne short L_38bd
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x8e], 0
    jne short L_38a4
    mov word [bp - 0x28], 0
    jmp short L_38bd
L_38a4:
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    dec word [es:bx + 0x8e]
L_38bd:
    mov al, byte [bp - 0x22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa4]
    add al, byte [bp - 0x28]
    push ax
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0xe], al
L_38f3:
    inc word [bp - 0xc]
    cmp word [bp - 0xc], 0xc8
    jge short L_3911
L_38fd:
    inc word [bp - 0x14]
L_3900:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    cmp ax, word [bp - 0x14]
    jbe short L_3911
    jmp near L_33ae
L_3911:
    mov ax, word [bp - 0x14]
    mov word [0x55d6], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x648e], 1
    call 0x13b6:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x44
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_3956
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x55e0
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_3956:
    cmp byte [bp - 0x1b], 0
    jne short L_395f
    jmp near L_3a5c
L_395f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    dec ax
    mov word [bp - 0x14], ax
    jmp near L_3a53
L_396f:
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_3990
    jmp near L_3a50
L_3990:
    mov ax, word [bp - 0x14]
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
    je short L_39c4
    jmp near L_3a45
L_39c4:
    push 0xa000
    mov ax, word [bp - 0x14]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    mov ax, word [bp - 0x14]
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
    mov ax, word [bp - 0x14]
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
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ds
    push 0x5612
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_3a45:
    push word [bp - 0x14]
    call 0x1322:0x0034   ; [reloc]
    add sp, 2
L_3a50:
    dec word [bp - 0x14]
L_3a53:
    cmp word [bp - 0x14], 0
    jl short L_3a5c
    jmp near L_396f
L_3a5c:
    cmp byte [bp - 0x1a], 0
    je short L_3a67
    call 0x12ef:0x0039   ; [reloc]
L_3a67:
    pop di
    pop si
    leave
    retf
L_3a6b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    push word [bp + 8]
    push di
    push cs
    call L_0000
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3a8c
    mov al, 0
    jmp near L_3c8f
L_3a8c:
    TRR 0x8b, ax, di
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
    cmp byte [bp - 1], 0
    je short L_3ae5
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x1000
    jne short L_3ae5
    mov al, 0
    jmp near L_3c8f
L_3ae5:
    cmp di, 4
    jge short L_3aef
    mov al, 0
    jmp near L_3c8f
L_3aef:
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, word [bp + 8]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x78]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    jb short L_3b49
    mov al, 0
    jmp near L_3c8f
L_3b49:
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, word [bp + 8]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0xf0]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 3
    jb short L_3ba4
    mov al, 0
    jmp near L_3c8f
L_3ba4:
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, word [bp + 8]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x168]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 4
    jb short L_3bff
    mov al, 0
    jmp near L_3c8f
L_3bff:
    TRR 0x33, si, si
    jmp short L_3c7e
L_3c03:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    mov byte [bp - 1], al
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    cmp ax, word [bp + 8]
    jne short L_3c7d
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x02,0x00   ; cmp word ptr es:[bx + 2], di
    ja short L_3c7d
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    pop dx
    TRR 0x03, ax, dx
    TRR 0x3b, ax, di
    jbe short L_3c7d
    mov al, 0
    jmp short L_3c8f
L_3c7d:
    inc si
L_3c7e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x91df], si
    jbe short L_3c8d
    jmp near L_3c03
L_3c8d:
    mov al, 1
L_3c8f:
    pop di
    pop si
    leave
    retf
L_3c93:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov ax, word [bp + 6]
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
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp + 0xa]
    jne short L_3d1f
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 4], ax
    TRR 0x33, di, di
    mov si, 0xfffe
    jmp short L_3d11
L_3cee:
    mov ax, word [bp - 4]
    TRR 0x03, ax, si
    shl ax, 1
    push ax
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    pop ax
    TRR 0x03, bx, ax
    or di, word [es:bx]
    inc si
L_3d11:
    cmp si, 1
    jle short L_3cee
    test word [bp + 0xc], di
    jne short L_3d1f
    mov al, 1
    jmp short L_3d21
L_3d1f:
    mov al, 0
L_3d21:
    pop di
    pop si
    leave
    retf
L_3d25:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    TRR 0x8b, ax, di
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
    mov word [bp - 2], ax
    cmp word [bp - 2], 0xf8
    jb short L_3d5b
    TRR 0x33, ax, ax
    jmp short L_3dc3
L_3d5b:
    push word [bp + 8]
    push di
    call 0x136f:0x0039   ; [reloc]
    add sp, 4
    cmp ax, strict word 0xffff
    je short L_3d70
    TRR 0x33, ax, ax
    jmp short L_3dc3
L_3d70:
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 2
    je short L_3da6
    TRR 0x8b, ax, si
    jmp short L_3dc3
L_3da6:
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_3dc1
    TRR 0x8b, ax, si
    jmp short L_3dc3
L_3dc1:
    TRR 0x33, ax, ax
L_3dc3:
    pop di
    pop si
    leave
    retf
L_3dc7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 4
    je short L_3df2
    TRR 0x33, ax, ax
    jmp near L_3ead
L_3df2:
    TRR 0x8b, ax, di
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
    mov word [bp - 2], ax
    cmp word [bp - 2], 0xf8
    jb short L_3e1e
    TRR 0x33, ax, ax
    jmp near L_3ead
L_3e1e:
    push word [bp + 8]
    push di
    call 0x136f:0x0039   ; [reloc]
    add sp, 4
    cmp ax, strict word 0xffff
    je short L_3e33
    TRR 0x33, ax, ax
    jmp short L_3ead
L_3e33:
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_3eab
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 0
    je short L_3e7f
    TRR 0x8b, ax, si
    jmp short L_3ead
L_3e7f:
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2f], 5
    jne short L_3ea4
    TRR 0x8b, ax, si
    add ax, strict word 0x55
    sub ax, strict word 0x3d
    jmp short L_3ead
L_3ea4:
    TRR 0x8b, ax, si
    add ax, strict word 6
    jmp short L_3ead
L_3eab:
    TRR 0x33, ax, ax
L_3ead:
    pop di
    pop si
    leave
    retf
L_3eb1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, ax, si
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    cmp word [bp - 2], 0xf8
    jb short L_3ee9
    TRR 0x33, ax, ax
    jmp short L_3f37
L_3ee9:
    push di
    push si
    call 0x136f:0x0039   ; [reloc]
    add sp, 4
    cmp ax, strict word 0xffff
    je short L_3efc
    TRR 0x33, ax, ax
    jmp short L_3f37
L_3efc:
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_3f35
    mov ax, word [bp - 4]
    jmp short L_3f37
L_3f35:
    TRR 0x33, ax, ax
L_3f37:
    pop di
    pop si
    leave
    retf
L_3f3b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    push di
    push si
    push cs
    call L_0000
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3f5c
    mov al, 0
    jmp short L_3f89
L_3f5c:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    mov ax, word [bp + 0xa]
    test word [bp - 2], ax
    jne short L_3f87
    mov al, 1
    jmp short L_3f89
L_3f87:
    mov al, 0
L_3f89:
    pop di
    pop si
    leave
    retf
L_3f8d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov si, word [bp + 8]
    mov di, word [bp + 0xa]
    cmp byte [bp + 6], 0
    je short L_3fa6
    mov al, 1
    jmp near L_40a9
L_3fa6:
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, si
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 4], ax
    mov ax, word [bp + 0xe]
    TRR 0x2b, ax, di
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 6], ax
    cmp word [bp - 4], 0
    jne short L_3fd9
    cmp word [bp - 6], 0
    jne short L_3fd9
    mov al, 1
    jmp near L_40a9
L_3fd9:
    mov byte [bp - 1], 0
L_3fdd:
    mov ax, word [bp - 4]
    mov word [bp - 8], ax
    mov ax, word [bp - 6]
    mov word [bp - 0xa], ax
    cmp word [bp - 4], 0
    je short L_4019
    TRR 0x8b, ax, si
    add ax, word [bp - 4]
    shl ax, 1
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    pop ax
    TRR 0x03, bx, ax
    test word [es:bx], 3
    je short L_4019
    mov word [bp - 8], 0
L_4019:
    cmp word [bp - 6], 0
    je short L_4047
    TRR 0x8b, ax, di
    add ax, word [bp - 6]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 3
    je short L_4047
    mov word [bp - 0xa], 0
L_4047:
    cmp word [bp - 8], 0
    jne short L_4057
    cmp word [bp - 0xa], 0
    jne short L_4057
    mov al, 0
    jmp short L_40a9
L_4057:
    cmp word [bp - 0xa], 0
    je short L_4069
    cmp word [bp - 8], 0
    je short L_4083
    cmp byte [bp - 1], 0
    je short L_4083
L_4069:
    add si, word [bp - 8]
    cmp si, word [bp + 0xc]
    jne short L_4099
    cmp di, word [bp + 0xe]
    jne short L_407a
    mov al, 1
    jmp short L_40a9
L_407a:
    mov word [bp - 4], 0
    jmp short L_4099
    db 0xeb,0x16
L_4083:
    add di, word [bp - 0xa]
    cmp di, word [bp + 0xe]
    jne short L_4099
    cmp si, word [bp + 0xc]
    jne short L_4094
    mov al, 1
    jmp short L_40a9
L_4094:
    mov word [bp - 6], 0
L_4099:
    mov al, byte [bp - 1]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov byte [bp - 1], al
    jmp near L_3fdd
L_40a9:
    pop di
    pop si
    leave
    retf
L_40ad:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov word [bp - 2], 0
    jmp near L_4157
L_40bd:
    mov ax, word [bp - 2]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    cmp al, byte [bp + 0xe]
    jne short L_4154
    mov ax, word [bp - 2]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 4], ax
    mov ax, word [bp - 2]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    mov word [bp - 6], ax
    TRR 0x33, di, di
    mov si, 0xfffe
    jmp short L_4134
L_4113:
    mov ax, word [bp - 6]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    TRR 0x03, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    or di, word [es:bx]
    inc si
L_4134:
    cmp si, 1
    jle short L_4113
    test word [bp + 0x10], di
    jne short L_4154
    les bx, [bp + 6]
    mov ax, word [bp - 4]
    mov word [es:bx], ax
    les bx, [bp + 0xa]
    mov ax, word [bp - 6]
    mov word [es:bx], ax
    mov al, 1
    jmp short L_416a
L_4154:
    inc word [bp - 2]
L_4157:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x91df]
    cmp ax, word [bp - 2]
    jbe short L_4168
    jmp near L_40bd
L_4168:
    mov al, 0
L_416a:
    pop di
    pop si
    leave
    retf
L_416e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    les bx, [bp + 6]
    mov si, word [es:bx]
    les bx, [bp + 0xa]
    mov di, word [es:bx]
    mov al, byte [bp + 0xe]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov byte [bp - 7], al
    mov ax, 0x1000
    mov cl, byte [bp - 7]
    shl ax, cl
    mov word [bp - 0xa], ax
    push word [bp - 0xa]
    mov al, byte [bp + 0xe]
    push ax
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3c93
    add sp, 8
    TRR 0x0a, al, al
    je short L_41cb
    mov al, 0
    jmp near L_4572
L_41cb:
    push word [bp - 0xa]
    mov al, byte [bp + 0xe]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_40ad
    add sp, 0xc
    TRR 0x0a, al, al
    je short L_41ee
    mov al, 0
    jmp near L_4572
L_41ee:
    mov word [bp - 2], 1
    jmp near L_4537
L_41f6:
    mov word [bp - 4], 0
    jmp near L_4529
L_41fe:
    mov byte [bp - 5], 0xff
    jmp near L_451d
L_4205:
    mov byte [bp - 6], 0xff
    jmp near L_450c
L_420c:
    mov al, byte [bp - 5]
    cbw
    imul word [bp - 4]
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    les bx, [bp + 6]
    mov word [es:bx], dx
    cmp byte [bp - 5], 0
    jge short L_4229
    les bx, [bp + 6]
    dec word [es:bx]
L_4229:
    mov al, byte [bp - 6]
    cbw
    imul word [bp - 2]
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    les bx, [bp + 0xa]
    mov word [es:bx], dx
    les bx, [bp + 6]
    cmp word [es:bx], 4
    jae short L_4246
    jmp near L_4385
L_4246:
    les bx, [bp + 6]
    cmp word [es:bx], 0x90
    jb short L_4253
    jmp near L_4385
L_4253:
    les bx, [bp + 0xa]
    cmp word [es:bx], 0
    ja short L_425f
    jmp near L_4385
L_425f:
    les bx, [bp + 0xa]
    cmp word [es:bx], 0x3b
    jb short L_426b
    jmp near L_4385
L_426b:
    push word [bp - 0xa]
    mov al, byte [bp + 0xe]
    push ax
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3c93
    add sp, 8
    TRR 0x0a, al, al
    je short L_428e
    mov al, 0
    jmp near L_4572
L_428e:
    cmp byte [bp - 7], 0
    je short L_42b0
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3d25
    add sp, 4
    TRR 0x0b, ax, ax
    je short L_42b0
    mov al, 1
    jmp near L_4572
L_42b0:
    cmp byte [bp + 0x10], 3
    jne short L_42f2
    push word [bp - 0xa]
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3f3b
    add sp, 6
    TRR 0x0a, al, al
    je short L_42f2
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push di
    push si
    mov al, byte [bp - 7]
    push ax
    push cs
    call L_3f8d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_42f2
    mov al, 0
    jmp near L_4572
L_42f2:
    mov al, byte [bp + 0x10]
    mov ah, 0
    test ax, 1
    jne short L_433e
    mov al, byte [bp + 0x12]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_433e
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3a6b
    add sp, 4
    TRR 0x0a, al, al
    je short L_433e
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push di
    push si
    mov al, byte [bp - 7]
    push ax
    push cs
    call L_3f8d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_433e
    mov al, 1
    jmp near L_4572
L_433e:
    mov al, byte [bp + 0x10]
    mov ah, 0
    test ax, 2
    jne short L_4385
    mov al, byte [bp + 0xe]
    push ax
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3dc7
    add sp, 6
    TRR 0x0b, ax, ax
    je short L_4385
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push di
    push si
    mov al, byte [bp - 7]
    push ax
    push cs
    call L_3f8d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_4385
    mov al, 1
    jmp near L_4572
L_4385:
    mov al, byte [bp - 5]
    cbw
    imul word [bp - 2]
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    les bx, [bp + 6]
    mov word [es:bx], dx
    cmp byte [bp - 5], 0
    jge short L_43a2
    les bx, [bp + 6]
    dec word [es:bx]
L_43a2:
    mov al, byte [bp - 6]
    cbw
    imul word [bp - 4]
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    les bx, [bp + 0xa]
    mov word [es:bx], dx
    les bx, [bp + 6]
    cmp word [es:bx], 4
    jae short L_43bf
    jmp near L_4504
L_43bf:
    les bx, [bp + 6]
    cmp word [es:bx], 0x90
    jb short L_43cc
    jmp near L_4504
L_43cc:
    les bx, [bp + 0xa]
    cmp word [es:bx], 0
    ja short L_43d8
    jmp near L_4504
L_43d8:
    les bx, [bp + 0xa]
    cmp word [es:bx], 0x3b
    jb short L_43e4
    jmp near L_4504
L_43e4:
    push word [bp - 0xa]
    mov al, byte [bp + 0xe]
    push ax
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3c93
    add sp, 8
    TRR 0x0a, al, al
    je short L_4407
    mov al, 0
    jmp near L_4572
L_4407:
    cmp byte [bp - 7], 0
    je short L_4429
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3d25
    add sp, 4
    TRR 0x0b, ax, ax
    je short L_4429
    mov al, 1
    jmp near L_4572
L_4429:
    mov al, byte [bp + 0x10]
    mov ah, 0
    and ax, strict word 3
    cmp ax, strict word 3
    jne short L_4472
    push word [bp - 0xa]
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3f3b
    add sp, 6
    TRR 0x0a, al, al
    je short L_4472
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push di
    push si
    mov al, byte [bp - 7]
    push ax
    push cs
    call L_3f8d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_4472
    mov al, 0
    jmp near L_4572
L_4472:
    mov al, byte [bp + 0x10]
    mov ah, 0
    test ax, 1
    jne short L_44be
    mov al, byte [bp + 0x12]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_44be
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3a6b
    add sp, 4
    TRR 0x0a, al, al
    je short L_44be
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push di
    push si
    mov al, byte [bp - 7]
    push ax
    push cs
    call L_3f8d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_44be
    mov al, 1
    jmp near L_4572
L_44be:
    mov al, byte [bp + 0x10]
    mov ah, 0
    test ax, 2
    jne short L_4504
    mov al, byte [bp + 0xe]
    push ax
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push cs
    call L_3dc7
    add sp, 6
    TRR 0x0b, ax, ax
    je short L_4504
    les bx, [bp + 0xa]
    push word [es:bx]
    les bx, [bp + 6]
    push word [es:bx]
    push di
    push si
    mov al, byte [bp - 7]
    push ax
    push cs
    call L_3f8d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_4504
    mov al, 1
    jmp short L_4572
L_4504:
    mov al, byte [bp - 6]
    add al, 2
    mov byte [bp - 6], al
L_450c:
    cmp byte [bp - 6], 1
    jg short L_4515
    jmp near L_420c
L_4515:
    mov al, byte [bp - 5]
    add al, 2
    mov byte [bp - 5], al
L_451d:
    cmp byte [bp - 5], 1
    jg short L_4526
    jmp near L_4205
L_4526:
    inc word [bp - 4]
L_4529:
    mov ax, word [bp - 4]
    cmp ax, word [bp - 2]
    jg short L_4534
    jmp near L_41fe
L_4534:
    inc word [bp - 2]
L_4537:
    cmp word [bp - 2], 0x94
    jge short L_4541
    jmp near L_41f6
L_4541:
    mov al, byte [bp + 0x10]
    mov ah, 0
    test ax, 1
    jne short L_4564
    mov al, byte [bp + 0xe]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    or byte [es:bx + 0x5d], 2
L_4564:
    les bx, [bp + 6]
    mov word [es:bx], si
    les bx, [bp + 0xa]
    mov word [es:bx], di
    mov al, 0
L_4572:
    pop di
    pop si
    leave
    retf
L_4576:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov di, word [bp + 8]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 2
    je short L_45bc
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 4
    je short L_45bc
    TRR 0x33, ax, ax
    jmp near L_4971
L_45bc:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    jne short L_45da
    jmp near L_4856
L_45da:
    push word [bp + 0xa]
    push di
    push cs
    call L_3d25
    add sp, 4
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 2
    je short L_4632
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_4616
    mov ax, 0x72
    jmp near L_4971
L_4616:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_462c
    mov ax, 0x71
    jmp near L_4971
L_462c:
    mov ax, 0x70
    jmp near L_4971
L_4632:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_4680
    mov ax, word [bp - 4]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_4680
    mov ax, word [bp - 4]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 0
    je short L_4677
    mov ax, word [bp - 4]
    jmp near L_4971
L_4677:
    mov ax, word [bp - 4]
    add ax, strict word 6
    jmp near L_4971
L_4680:
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_46d2
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_46e6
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
    jae short L_46e6
L_46d2:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    inc ax
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    jmp near L_4971
L_46e6:
    push 0xc
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_474a
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x2b
    TRR 0x8b, si, ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    push bx
    push es
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    pop bx
    pop es
    TRR 0x8b, cx, bx
    pop bx
    cmp word [es:bx + 0x58], 0
    TRR 0x8b, bx, ax
    mov es, dx
    jl short L_474a
    jne short L_4745
    cmp cx, word [es:bx + 0x125]
    jb short L_474a
L_4745:
    TRR 0x8b, ax, si
    jmp near L_4971
L_474a:
    push 0xc
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_47ae
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, 0xec
    TRR 0x8b, si, ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    push bx
    push es
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    pop bx
    pop es
    TRR 0x8b, cx, bx
    pop bx
    cmp word [es:bx + 0x58], 0
    TRR 0x8b, bx, ax
    mov es, dx
    jl short L_47ae
    jne short L_47a9
    cmp cx, word [es:bx + 0x125]
    jb short L_47ae
L_47a9:
    TRR 0x8b, ax, si
    jmp near L_4971
L_47ae:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 1], al
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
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
    mov al, byte [es:bx + 0x2724]
    mov ah, 0
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 4], dx
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    push bx
    push es
    push ax
    mov ax, word [bp - 4]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    pop bx
    pop es
    TRR 0x8b, cx, bx
    pop bx
    cmp word [es:bx + 0x58], 0
    TRR 0x8b, bx, ax
    mov es, dx
    jl short L_483b
    jne short L_4835
    cmp cx, word [es:bx + 0x125]
    jb short L_483b
L_4835:
    mov ax, word [bp - 4]
    jmp near L_4971
L_483b:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2724]
    mov ah, 0
    jmp near L_4971
L_4856:
    mov al, byte [bp + 6]
    push ax
    push word [bp + 0xa]
    push di
    push cs
    call L_3dc7
    add sp, 6
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_4886
    mov ax, word [bp - 4]
    jmp near L_4971
L_4886:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 2
    je short L_48a6
    TRR 0x33, ax, ax
    jmp near L_4971
L_48a6:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    or ax, word [es:bx + 0x58]
    jne short L_48c9
    TRR 0x33, ax, ax
    jmp near L_4971
L_48c9:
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
    jae short L_490c
    TRR 0x33, ax, ax
    jmp short L_4971
L_490c:
    mov al, byte [bp + 6]
    push ax
    call 0x13ba:0x002f   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 4], ax
    mov al, byte [bp - 4]
    push ax
    call 0x13ba:0x002a   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, si, ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    push bx
    push es
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    pop bx
    pop es
    TRR 0x8b, cx, bx
    pop bx
    cmp word [es:bx + 0x58], 0
    TRR 0x8b, bx, ax
    mov es, dx
    jl short L_496f
    jne short L_496b
    cmp cx, word [es:bx + 0x125]
    jb short L_496f
L_496b:
    TRR 0x8b, ax, si
    jmp short L_4971
L_496f:
    TRR 0x33, ax, ax
L_4971:
    pop di
    pop si
    leave
    retf
L_4975:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x92c6]
    mov byte [bp - 6], al
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0xa8], 0
    jne short L_49a7
    jmp near L_4abe
L_49a7:
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 5], al
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa8]
    mov ah, 0
    mov dx, 0x64
    imul dx
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov dl, byte [es:bx + 0xa8]
    mov dh, 0
    inc dx
    push ax
    push dx
    TRR 0x33, dx, dx
    pop bx
    pop ax
    div bx
    mov dl, byte [bp - 5]
    mov dh, 0
    TRR 0x3b, ax, dx
    ja short L_4a04
    jmp near L_4abe
L_4a04:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa8]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 3], al
    mov byte [bp - 4], 0
    mov byte [bp - 6], 0
    jmp short L_4aad
L_4a35:
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6d44]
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
    cmp byte [es:bx + 0x133], 0x12
    jne short L_4aaa
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6d44]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp + 6]
    jne short L_4aaa
    mov al, byte [bp - 4]
    cmp al, byte [bp - 3]
    je short L_4abe
    inc byte [bp - 4]
L_4aaa:
    inc byte [bp - 6]
L_4aad:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x92c6]
    cmp al, byte [bp - 6]
    jbe short L_4abe
    jmp near L_4a35
L_4abe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x92c6]
    cmp al, byte [bp - 6]
    ja short L_4b04
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov word [bp - 8], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov word [bp - 0xa], ax
    jmp short L_4b5a
L_4b04:
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6d44]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 4]
    mov word [bp - 8], ax
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6d44]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 0xa], ax
L_4b5a:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x58], 0
    jg short L_4b84
    jl short L_4b7e
    cmp word [es:bx + 0x56], 0xa
    jae short L_4b84
L_4b7e:
    mov byte [bp - 2], 1
    jmp short L_4b88
L_4b84:
    mov byte [bp - 2], 0
L_4b88:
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
    test word [es:bx + 0x2712], 0x80
    je short L_4bbd
    mov byte [bp - 1], 3
    jmp short L_4bc1
L_4bbd:
    mov byte [bp - 1], 0
L_4bc1:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 2
    je short L_4be0
    or byte [bp - 1], 1
L_4be0:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 4
    je short L_4bff
    or byte [bp - 1], 2
L_4bff:
    mov al, byte [bp - 2]
    push ax
    mov al, byte [bp - 1]
    push ax
    mov al, byte [bp + 6]
    push ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push ss
    lea ax, [bp - 8]
    push ax
    push cs
    call L_416e
    add sp, 0xe
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_4c25
    jmp near L_4d49
L_4c25:
    cmp ax, strict word 1
    je short L_4c2d
    jmp near L_4dd6
L_4c2d:
    push word [bp - 0xa]
    push word [bp - 8]
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_4576
    add sp, 6
    mov word [bp - 0xc], ax
    cmp word [bp - 0xc], 0
    jne short L_4c4a
    jmp near L_4d13
L_4c4a:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x60
    je short L_4c65
    jmp near L_4cf5
L_4c65:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x56]
    push bx
    push es
    push ax
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    pop bx
    pop es
    pop si
    cmp word [es:si + 0x58], 0
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    jl short L_4cd5
    jne short L_4ca2
    cmp ax, word [es:bx + 0x125]
    jb short L_4cd5
L_4ca2:
    mov ax, word [bp - 0xc]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub word [es:bx + 0x56], ax
    sbb word [es:bx + 0x58], 0
    jmp short L_4cf5
L_4cd5:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0
L_4cf5:
    mov al, byte [bp + 6]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp - 0xa]
    push word [bp - 8]
    mov al, byte [bp - 0xc]
    push ax
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    jmp short L_4d49
L_4d13:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov word [bp - 8], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov word [bp - 0xa], ax
L_4d49:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_4d78
    push 0
    push 0
    push 0
    mov al, byte [bp + 6]
    push ax
    call 0x1342:0x002a   ; [reloc]
    add sp, 8
    jmp short L_4dd6
L_4d78:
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
    jae short L_4dc0
    push 1
    push word [bp - 0xa]
    push word [bp - 8]
    mov al, byte [bp + 6]
    push ax
    call 0x1342:0x002a   ; [reloc]
    add sp, 8
    jmp short L_4dd6
L_4dc0:
    push 0
    push word [bp - 0xa]
    push word [bp - 8]
    mov al, byte [bp + 6]
    push ax
    call 0x1342:0x002a   ; [reloc]
    add sp, 8
    jmp short L_4dd6
L_4dd6:
    pop si
    leave
    retf
L_4dd9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov byte [bp - 3], 0
    mov word [bp - 2], 0
    jmp near L_5016
L_4deb:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_4e05
    jmp near L_5013
L_4e05:
    mov bx, word [bp - 2]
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
    mov al, byte [es:bx + 0x276a]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov bx, word [bp - 2]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp al, byte [es:bx + 0x2e]
    jb short L_4e50
    jmp near L_5013
L_4e50:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_4e97
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x5b]
    mov bx, word [bp - 2]
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x4d]
    jae short L_4e97
    jmp near L_5013
L_4e97:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], 0x21c
    jae short L_4eb8
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp near L_5013
L_4eb8:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    jne short L_4ed2
    jmp near L_4f8f
L_4ed2:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x47], 0
    jne short L_4efc
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp near L_5013
L_4efc:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x19
    jae short L_4f26
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp near L_5013
L_4f26:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x32
    jae short L_4f66
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_4f50
    jmp near L_5013
L_4f50:
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp near L_5013
    db 0xe9,0xad,0x00
L_4f66:
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_4f79
    jmp near L_5013
L_4f79:
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp near L_5013
    db 0xe9,0x84,0x00
L_4f8f:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x23
    jae short L_4fb8
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp short L_5013
L_4fb8:
    mov bx, word [bp - 2]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x45], 0x4b
    jae short L_4ff3
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_5013
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
    jmp short L_5013
    db 0xeb,0x20
L_4ff3:
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_5013
    push ss
    lea ax, [bp - 3]
    push ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_4975
    add sp, 6
L_5013:
    inc word [bp - 2]
L_5016:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_5029
    jmp near L_4deb
L_5029:
    cmp byte [bp - 3], 0
    je short L_5036
    call 0x12ef:0x0039   ; [reloc]
    jmp short L_503b
L_5036:
    call 0x12ef:0x0034   ; [reloc]
L_503b:
    leave
    retf
L_503d:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_507b
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899d]
    add dx, -2
    TRR 0x3b, ax, dx
    jl short L_5074
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jle short L_50a6
L_5074:
    mov al, 0
    jmp near L_510c
    db 0xeb,0x2b
L_507b:
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899d]
    add dx, -4
    TRR 0x3b, ax, dx
    jl short L_50a2
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jle short L_50a6
L_50a2:
    mov al, 0
    jmp short L_510c
L_50a6:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dl, byte [bp + 8]
    mov dh, 0
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899d]
    TRR 0x2b, bx, dx
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov cx, word [es:0x899f]
    mov es, dx
    add cx, word [es:bx - 0x73ed]
    TRR 0x3b, ax, cx
    jl short L_5106
    mov al, byte [bp + 6]
    mov ah, 0
    mov dl, byte [bp + 8]
    mov dh, 0
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899d]
    TRR 0x2b, bx, dx
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov cx, word [es:0x899f]
    mov es, dx
    add cx, word [es:bx - 0x73ff]
    TRR 0x3b, ax, cx
    jle short L_510a
L_5106:
    mov al, 0
    jmp short L_510c
L_510a:
    mov al, 1
L_510c:
    pop bp
    retf
L_510e:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_514a
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899d]
    dec dx
    TRR 0x3b, ax, dx
    jl short L_5143
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jle short L_5175
L_5143:
    mov al, 0
    jmp near L_51db
    db 0xeb,0x2b
L_514a:
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899d]
    add dx, -2
    TRR 0x3b, ax, dx
    jl short L_5171
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jle short L_5175
L_5171:
    mov al, 0
    jmp short L_51db
L_5175:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dl, byte [bp + 8]
    mov dh, 0
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899d]
    TRR 0x2b, bx, dx
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov cx, word [es:0x899f]
    mov es, dx
    add cx, word [es:bx - 0x73ed]
    TRR 0x3b, ax, cx
    jl short L_51d5
    mov al, byte [bp + 6]
    mov ah, 0
    mov dl, byte [bp + 8]
    mov dh, 0
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x899d]
    TRR 0x2b, bx, dx
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov cx, word [es:0x899f]
    mov es, dx
    add cx, word [es:bx - 0x73ff]
    TRR 0x3b, ax, cx
    jle short L_51d9
L_51d5:
    mov al, 0
    jmp short L_51db
L_51d9:
    mov al, 1
L_51db:
    pop bp
    retf
