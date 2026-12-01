; reconstructed from STRONG.EXE flat seg 2b98 (7684 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8ffe], 0
    jne short L_002a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91d6], 0
    jne short L_002a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9202], 0
    je short L_002e
L_002a:
    mov al, 1
    jmp short L_0030
L_002e:
    mov al, 0
L_0030:
    pop bp
    retf
L_0032:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    cmp si, 0xc
    jge short L_0041
    mov si, 0xc
L_0041:
    cmp si, 0xde
    jle short L_004a
    mov si, 0xde
L_004a:
    TRR 0x8b, bx, si
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x34c]
    pop si
    pop bp
    retf
L_005e:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x0b, si, si
    jge short L_006b
    TRR 0x33, si, si
L_006b:
    cmp si, 0xd2
    jle short L_0074
    mov si, 0xd2
L_0074:
    TRR 0x8b, ax, si
    pop si
    pop bp
    retf
L_0079:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jle short L_0090
    les bx, [bp + 6]
    cmp byte [es:bx + 0x25], 1
    jne short L_00a3
L_0090:
    les bx, [bp + 6]
    cmp word [es:bx], 0xd2
    jg short L_00a3
    les bx, [bp + 6]
    cmp word [es:bx], 0
    jge short L_00a7
L_00a3:
    mov al, 1
    jmp short L_00b5
L_00a7:
    push word [bp + 8]
    push word [bp + 6]
    call 0x1408:0x002a   ; [reloc]
    add sp, 4
L_00b5:
    pop bp
    retf
L_00b7:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_00ca
    mov al, 0
    jmp short L_00cc
L_00ca:
    mov al, 1
L_00cc:
    pop bp
    retf
L_00ce:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jle short L_00ec
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
    jmp near L_0422
L_00ec:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    sar ax, 1
    mov word [bp - 4], ax
    cmp word [bp - 4], 0
    jge short L_013c
    mov word [bp - 4], 0
L_013c:
    cmp word [bp - 4], 9
    jle short L_0147
    mov word [bp - 4], 9
L_0147:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_019e
    mov byte [bp - 0xb], 1
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x21]
    cbw
    les bx, [bp - 0x14]
    add ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    dec ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x22]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x21]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x03, ax, dx
    mov word [bp - 0xa], ax
    jmp short L_01e9
L_019e:
    mov byte [bp - 0xb], 0xff
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x21]
    cbw
    neg ax
    les bx, [bp - 0x14]
    sub ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    inc ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x22]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x21]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
L_01e9:
    cmp word [bp - 8], 0
    jge short L_01f4
    mov word [bp - 8], 0
L_01f4:
    cmp word [bp - 0xa], 0
    jge short L_01ff
    mov word [bp - 0xa], 0
L_01ff:
    cmp word [bp - 8], 0x69
    jl short L_020a
    mov word [bp - 8], 0x68
L_020a:
    cmp word [bp - 0xa], 0x69
    jl short L_0215
    mov word [bp - 0xa], 0x68
L_0215:
    mov di, word [bp - 8]
L_0218:
    mov word [bp - 6], 0
    jmp near L_03f5
L_0220:
    mov byte [bp - 0xc], 0xff
    jmp near L_03d4
L_0227:
    mov al, byte [bp - 0xc]
    cbw
    push ax
    mov ax, word [bp - 6]
    pop dx
    imul dx
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    TRR 0x0b, si, si
    jge short L_0240
    jmp near L_03cc
L_0240:
    cmp si, 0xa
    jl short L_0248
    jmp near L_03cc
L_0248:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x8fa], 0
    jne short L_0261
    jmp near L_0313
L_0261:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    cmp al, byte [0x8ffe]
    jbe short L_027d
    jmp near L_0313
L_027d:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_0313
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0313
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_00b7
    add sp, 4
    TRR 0x0a, al, al
    je short L_0313
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    jmp near L_0422
L_0313:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x4e0], 0
    jne short L_032c
    jmp near L_03cc
L_032c:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    cmp al, byte [0x8ffe]
    jbe short L_0348
    jmp near L_03cc
L_0348:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_03cc
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03cc
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    jmp short L_0422
L_03cc:
    mov al, byte [bp - 0xc]
    add al, 2
    mov byte [bp - 0xc], al
L_03d4:
    cmp byte [bp - 0xc], 1
    jg short L_03e3
    cmp word [bp - 6], 0
    je short L_03e3
    jmp near L_0227
L_03e3:
    cmp byte [bp - 0xc], 0xff
    jne short L_03f2
    cmp word [bp - 6], 0
    jne short L_03f2
    jmp near L_0227
L_03f2:
    inc word [bp - 6]
L_03f5:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x23]
    cbw
    sar ax, 1
    cmp ax, word [bp - 6]
    jl short L_040b
    jmp near L_0220
L_040b:
    cmp di, word [bp - 0xa]
    je short L_0419
    mov al, byte [bp - 0xb]
    cbw
    TRR 0x03, di, ax
    jmp near L_0218
L_0419:
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
L_0422:
    pop di
    pop si
    leave
    retf
L_0426:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    les bx, [bp + 6]
    cmp al, byte [es:bx + 0x22]
    jae short L_0468
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x820
    jne short L_0468
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x20
    jne short L_0468
    mov al, byte [bp + 0xe]
    inc al
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    mov al, 1
    jmp near L_093a
L_0468:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    sar ax, 1
    mov word [bp - 4], ax
    cmp word [bp - 4], 0
    jge short L_04b8
    mov word [bp - 4], 0
L_04b8:
    cmp word [bp - 4], 9
    jle short L_04c3
    mov word [bp - 4], 9
L_04c3:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_051a
    mov byte [bp - 0xb], 1
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1b]
    cbw
    les bx, [bp - 0x14]
    add ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    dec ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1c]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x1b]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x03, ax, dx
    mov word [bp - 0xa], ax
    jmp short L_0565
L_051a:
    mov byte [bp - 0xb], 0xff
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1b]
    cbw
    neg ax
    les bx, [bp - 0x14]
    sub ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    inc ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1c]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x1b]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
L_0565:
    cmp word [bp - 8], 0
    jge short L_0570
    mov word [bp - 8], 0
L_0570:
    cmp word [bp - 0xa], 0
    jge short L_057b
    mov word [bp - 0xa], 0
L_057b:
    cmp word [bp - 8], 0x69
    jl short L_0586
    mov word [bp - 8], 0x68
L_0586:
    cmp word [bp - 0xa], 0x69
    jl short L_0591
    mov word [bp - 0xa], 0x68
L_0591:
    mov di, word [bp - 8]
    jmp near L_0929
L_0597:
    mov word [bp - 6], 0
    jmp near L_090d
L_059f:
    mov byte [bp - 0xc], 0xff
    jmp near L_08ec
L_05a6:
    mov al, byte [bp - 0xc]
    cbw
    push ax
    mov ax, word [bp - 6]
    pop dx
    imul dx
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    TRR 0x0b, si, si
    jge short L_05bf
    jmp near L_08e4
L_05bf:
    cmp si, 0xa
    jl short L_05c7
    jmp near L_08e4
L_05c7:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x8fa], 0
    jne short L_05e0
    jmp near L_0792
L_05e0:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    cmp al, byte [0x8ffe]
    jbe short L_05fc
    jmp near L_0792
L_05fc:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x21
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x22
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx]
    jb short L_065b
    jmp near L_0792
L_065b:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_068f
    jmp near L_0792
L_068f:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xe9,0xff   ; les bx, ptr es:[bx - 0x17]
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_06c0
    jmp near L_0792
L_06c0:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xe9,0xff   ; les bx, ptr es:[bx - 0x17]
    test word [es:bx + 0x3c], 0x20
    je short L_06f1
    jmp near L_0792
L_06f1:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_00b7
    add sp, 4
    TRR 0x0a, al, al
    je short L_0792
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x21
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    les bx, [bp + 0xa]
    mov dl, byte [es:bx]
    mov dh, 0
    mov bx, 0x34
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x22
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx]
    jae short L_0792
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0xf7,0xff,0x20,0x08   ; test word ptr es:[bx - 9], 0x820
    jne short L_0792
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    jmp near L_093a
L_0792:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x4e0], 0
    jne short L_07ab
    jmp near L_08e4
L_07ab:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    cmp al, byte [0x8ffe]
    jbe short L_07c7
    jmp near L_08e4
L_07c7:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x21
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x22
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx]
    jb short L_0826
    jmp near L_08e4
L_0826:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_085a
    jmp near L_08e4
L_085a:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xe9,0xff   ; les bx, ptr es:[bx - 0x17]
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    jne short L_08e4
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xe9,0xff   ; les bx, ptr es:[bx - 0x17]
    test word [es:bx + 0x3c], 0x20
    jne short L_08e4
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    jmp short L_093a
L_08e4:
    mov al, byte [bp - 0xc]
    add al, 2
    mov byte [bp - 0xc], al
L_08ec:
    cmp byte [bp - 0xc], 1
    jg short L_08fb
    cmp word [bp - 6], 0
    je short L_08fb
    jmp near L_05a6
L_08fb:
    cmp byte [bp - 0xc], 0xff
    jne short L_090a
    cmp word [bp - 6], 0
    jne short L_090a
    jmp near L_05a6
L_090a:
    inc word [bp - 6]
L_090d:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1d]
    cbw
    sar ax, 1
    cmp ax, word [bp - 6]
    jl short L_0923
    jmp near L_059f
L_0923:
    mov al, byte [bp - 0xb]
    cbw
    TRR 0x03, di, ax
L_0929:
    cmp di, word [bp - 0xa]
    je short L_0931
    jmp near L_0597
L_0931:
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
L_093a:
    pop di
    pop si
    leave
    retf
L_093e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    les bx, [bp + 0x12]
    mov word [es:bx], 0xffff
    mov byte [bp - 2], 0
    jmp near L_0a34
L_095f:
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2f,0x00   ; mov al, byte ptr es:[bx + 0x2f]
    cmp al, byte [bp - 1]
    jne short L_097d
    jmp near L_0a31
L_097d:
    les bx, [bp + 6]
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, di, ax
    push es
    mov es, dx
    db 0x26,0x8b,0x85,0x00,0x00   ; mov ax, word ptr es:[di]
    pop es
    sub ax, word [es:bx]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    les bx, [bp + 6]
    mov dl, byte [bp - 2]
    mov dh, 0
    mov cx, 0x34
    push ax
    TRR 0x8b, ax, dx
    imul cx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, di, ax
    push es
    mov es, dx
    db 0x26,0x8b,0x85,0x02,0x00   ; mov ax, word ptr es:[di + 2]
    pop es
    sub ax, word [es:bx + 2]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    les bx, [bp + 0x12]
    cmp word [es:bx], si
    jbe short L_0a31
    les bx, [bp + 0x12]
    mov word [es:bx], si
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    les bx, [bp + 6]
    sub ax, word [es:bx]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    les bx, [bp + 0xa]
    mov word [es:bx], ax
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    les bx, [bp + 6]
    sub ax, word [es:bx + 2]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    les bx, [bp + 0xe]
    mov word [es:bx], ax
L_0a31:
    inc byte [bp - 2]
L_0a34:
    mov al, byte [bp - 2]
    cmp al, byte [0x8ffe]
    jae short L_0a40
    jmp near L_095f
L_0a40:
    les bx, [bp + 0x12]
    cmp word [es:bx], -1
    jne short L_0a4d
    mov al, 0
    jmp short L_0a4f
L_0a4d:
    mov al, 1
L_0a4f:
    pop di
    pop si
    leave
    retf
L_0a53:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov byte [es:bx + 0xe], 0xff
    les bx, [bp + 6]
    mov byte [es:bx + 0xc], 0xff
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 0
    les bx, [bp + 6]
    and word [es:bx + 0x2b], 0xfff5
    les bx, [bp + 6]
    mov byte [es:bx + 0x2e], 0
    mov byte [0x7e2], 0
    pop bp
    retf
L_0a8d:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
    mov byte [0x7e2], 0
    pop bp
    retf
L_0a9f:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 4
    jne short L_0abe
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0a53
    add sp, 4
L_0abe:
    pop bp
    retf
L_0ac0:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x20
    je short L_0af2
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x7f8
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp near L_0c1c
L_0af2:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 4
    je short L_0b21
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x803
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp near L_0c1c
L_0b21:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x800
    je short L_0b50
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x80d
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp near L_0c1c
L_0b50:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    test word [es:bx + 0x14], 1
    je short L_0b83
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x817
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp near L_0c1c
L_0b83:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x200
    je short L_0bb1
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x823
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp short L_0c1c
L_0bb1:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x80
    je short L_0bdf
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x830
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp short L_0c1c
L_0bdf:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x40
    je short L_0c0d
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    push ds
    push 0x83c
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp short L_0c1c
L_0c0d:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov dx, word [es:bx + 0x26]
    mov ax, word [es:bx + 0x24]
L_0c1c:
    pop bp
    retf
L_0c1e:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x29]
    TRR 0x8a, cl, al
    cmp cl, 3
    ja short L_0c4b
    mov al, 0xfd
    jmp short L_0c7a
L_0c4b:
    cmp cl, 5
    ja short L_0c54
    mov al, 0xfe
    jmp short L_0c7a
L_0c54:
    cmp cl, 8
    ja short L_0c5d
    mov al, 0xff
    jmp short L_0c7a
L_0c5d:
    cmp cl, 0xc
    ja short L_0c66
    mov al, 0
    jmp short L_0c7a
L_0c66:
    cmp cl, 0xf
    ja short L_0c6f
    mov al, 1
    jmp short L_0c7a
L_0c6f:
    cmp cl, 0x11
    ja short L_0c78
    mov al, 2
    jmp short L_0c7a
L_0c78:
    mov al, 3
L_0c7a:
    pop bp
    retf
L_0c7c:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x36]
    mov ah, 0
    mov bx, 6
    cwd
    idiv bx
    TRR 0x8a, cl, dl
    cmp cl, 4
    jl short L_0c9b
    TRR 0x8a, al, cl
    add al, 0xfa
    TRR 0x8a, cl, al
L_0c9b:
    TRR 0x8a, al, cl
    pop bp
    retf
L_0c9f:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x36]
    mov ah, 0
    mov bx, 6
    cwd
    idiv bx
    TRR 0x8a, cl, dl
    cmp cl, 4
    jl short L_0cc2
    TRR 0x8a, al, cl
    add al, 0xfa
    TRR 0x8a, cl, al
L_0cc2:
    TRR 0x8a, al, cl
    pop bp
    retf
L_0cc6:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x36]
    mov ah, 0
    mov bx, 6
    cwd
    idiv bx
    mov bx, 6
    cwd
    idiv bx
    TRR 0x8a, cl, dl
    cmp cl, 5
    jl short L_0ceb
    TRR 0x8a, al, cl
    add al, 0xfa
    TRR 0x8a, cl, al
L_0ceb:
    TRR 0x8a, al, cl
    pop bp
    retf
L_0cef:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x36]
    mov ah, 0
    mov bx, 6
    cwd
    idiv bx
    mov bx, 6
    cwd
    idiv bx
    TRR 0x8a, cl, dl
    cmp cl, 5
    jl short L_0d18
    TRR 0x8a, al, cl
    add al, 0xfa
    TRR 0x8a, cl, al
L_0d18:
    TRR 0x8a, al, cl
    pop bp
    retf
L_0d1c:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp byte [es:bx + 0xe], 0xff
    je short L_0d2d
    mov al, 0
    jmp short L_0d4b
L_0d2d:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 2
    jge short L_0d3b
    mov al, 1
    jmp short L_0d4b
L_0d3b:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 4
    jne short L_0d49
    mov al, 1
    jmp short L_0d4b
L_0d49:
    mov al, 0
L_0d4b:
    pop bp
    retf
L_0d4d:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov ax, word [es:bx]
    les bx, [bp + 0xa]
    cmp ax, word [es:bx]
    jge short L_0d6e
    les bx, [bp + 0xa]
    cmp byte [es:bx + 0xf], 0
    je short L_0d7e
    mov al, 1
    jmp short L_0d80
    db 0xeb,0x10
L_0d6e:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0d7e
    mov al, 1
    jmp short L_0d80
L_0d7e:
    mov al, 0
L_0d80:
    pop bp
    retf
L_0d82:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push si
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 6], 0x726   ; [reloc]
    mov word [bp - 8], ax
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    les bx, [bp - 8]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_0de3
    push 0x12
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0de3:
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x26]
    les bx, [bp + 6]
    sub ax, word [es:bx + 8]
    TRR 0x8b, si, ax
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xa]
    mov ah, 0
    les bx, [bp - 8]
    mov dx, word [es:bx + 0x28]
    TRR 0x2b, dx, ax
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xd]
    sar ax, 1
    TRR 0x2b, dx, ax
    mov word [bp - 0xe], dx
    TRR 0x8b, ax, si
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    cmp ax, strict word 4
    jge short L_0e59
    mov ax, word [bp - 0xe]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    cmp ax, strict word 4
    jge short L_0e59
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a7   ; [reloc]
    add sp, 6
    mov byte [0x7e2], 3
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0a53
    add sp, 4
    jmp near L_1032
L_0e59:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0x11]
    neg ax
    cmp ax, word [bp - 0xe]
    jle short L_0e75
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0x11]
    neg ax
    mov word [bp - 0xe], ax
    jmp short L_0e8b
L_0e75:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0x11]
    cmp ax, word [bp - 0xe]
    jge short L_0e8b
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0x11]
    mov word [bp - 0xe], ax
L_0e8b:
    les bx, [bp + 0xe]
    cmp byte [es:bx + 5], 0
    je short L_0ea6
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xa]
    add al, byte [bp - 0xe]
    les bx, [bp + 6]
    mov byte [es:bx + 0xa], al
L_0ea6:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xa]
    mov ah, 0
    les bx, [bp - 8]
    mov dx, word [es:bx + 0x28]
    TRR 0x2b, dx, ax
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xd]
    sar ax, 1
    TRR 0x2b, dx, ax
    mov word [bp - 0xe], dx
    les bx, [bp + 0xa]
    cmp word [es:bx + 0xf], si
    jge short L_0ed8
    les bx, [bp + 0xa]
    mov si, word [es:bx + 0xf]
    jmp short L_0ef0
L_0ed8:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0xf]
    neg ax
    TRR 0x3b, ax, si
    jle short L_0ef0
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0xf]
    neg ax
    TRR 0x8b, si, ax
L_0ef0:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x1c]
    mov ah, 0
    test ax, 4
    jne short L_0f40
    cmp word [bp - 0xe], 0
    jne short L_0f22
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xb]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0f14
    TRR 0x0b, si, si
    jl short L_0f22
L_0f14:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xb], 0
    je short L_0f40
    TRR 0x0b, si, si
    jle short L_0f40
L_0f22:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xb], 0
    je short L_0f39
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0xf]
    neg ax
    TRR 0x8b, si, ax
    jmp short L_0f40
L_0f39:
    les bx, [bp + 0xa]
    mov si, word [es:bx + 0xf]
L_0f40:
    les bx, [bp + 0xe]
    cmp byte [es:bx + 5], 0
    je short L_0f51
    les bx, [bp + 6]
    add word [es:bx + 8], si
L_0f51:
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x26]
    les bx, [bp + 6]
    sub ax, word [es:bx + 8]
    TRR 0x8b, si, ax
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xa]
    mov ah, 0
    les bx, [bp - 8]
    mov dx, word [es:bx + 0x28]
    TRR 0x2b, dx, ax
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xd]
    sar ax, 1
    TRR 0x2b, dx, ax
    mov word [bp - 0xe], dx
    TRR 0x8b, ax, si
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    cmp ax, strict word 4
    jge short L_0fc6
    mov ax, word [bp - 0xe]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    cmp ax, strict word 4
    jge short L_0fc6
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a7   ; [reloc]
    add sp, 6
    mov byte [0x7e2], 5
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0a53
    add sp, 4
    jmp short L_1032
L_0fc6:
    les bx, [bp + 6]
    cmp word [es:bx + 8], -0xe
    jl short L_0fdb
    les bx, [bp + 6]
    cmp word [es:bx + 8], 0xe0
    jle short L_0fef
L_0fdb:
    mov byte [0x7e2], 4
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0a53
    add sp, 4
    jmp short L_1032
L_0fef:
    les bx, [bp + 6]
    inc byte [es:bx + 0xe]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xe]
    les bx, [bp + 0xa]
    cmp al, byte [es:bx + 0x1b]
    jb short L_1032
    les bx, [bp + 0xa]
    cmp byte [es:bx + 0x1a], 0xff
    je short L_1020
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x1a]
    les bx, [bp + 6]
    mov byte [es:bx + 0xe], al
    jmp short L_1032
L_1020:
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0a53
    add sp, 4
    mov byte [0x7e2], 6
L_1032:
    pop si
    leave
    retf
L_1035:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 2], 0x726   ; [reloc]
    mov word [bp - 4], ax
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x30]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    jne short L_10ae
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9094]
    mov dx, word [es:0x9092]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
L_10ae:
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x30]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x31,0x00   ; mov al, byte ptr es:[bx + 0x31]
    push ax
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x30]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    push word [es:bx + 0x5a]
    push word [es:bx + 0x58]
    call 0x1337:0x0025   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    les bx, [bp - 4]
    cmp byte [es:bx + 0x30], 0xd
    jne short L_111d
    les bx, [bp - 4]
    mov si, word [es:bx + 0x28]
    jmp short L_114d
L_111d:
    les bx, [bp - 4]
    cmp byte [es:bx + 0x30], 0xc
    jne short L_1139
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x28]
    les bx, [bp - 0x10]
    sub ax, word [es:bx + 0xd]
    TRR 0x8b, si, ax
    jmp short L_114d
L_1139:
    les bx, [bp - 0x10]
    mov ax, word [es:bx + 0xd]
    sar ax, 1
    les bx, [bp - 4]
    mov dx, word [es:bx + 0x28]
    TRR 0x2b, dx, ax
    TRR 0x8b, si, dx
L_114d:
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x33]
    push ax
    push 0x10
    push word [bp + 0xa]
    push word [bp + 8]
    push si
    les bx, [bp - 4]
    push word [es:bx + 0x26]
    mov ax, word [bp - 8]
    add ax, strict word 6
    push word [bp - 6]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    les bx, [bp - 4]
    inc byte [es:bx + 0x31]
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x31]
    les bx, [bp - 0x14]
    cmp al, byte [es:bx + 0x1b]
    jb short L_11b0
    les bx, [bp - 0x14]
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_11a2
    les bx, [bp - 4]
    mov byte [es:bx + 0x30], 0
    jmp short L_11b0
L_11a2:
    les bx, [bp - 0x14]
    mov al, byte [es:bx + 0x1a]
    les bx, [bp - 4]
    mov byte [es:bx + 0x31], al
L_11b0:
    push word [bp - 2]
    push word [bp - 4]
    nop
    push cs
    call L_11c1
    add sp, 4
    pop si
    leave
    retf
L_11c1:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x30]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1209
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x100
    je short L_11ee
    les bx, [bp + 6]
    mov byte [es:bx + 0x30], 0xd
    les bx, [bp + 6]
    mov byte [es:bx + 0x31], 5
    jmp short L_1209
L_11ee:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x80
    je short L_1209
    les bx, [bp + 6]
    mov byte [es:bx + 0x30], 0xc
    les bx, [bp + 6]
    mov byte [es:bx + 0x31], 0
L_1209:
    pop bp
    retf
L_120b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov cx, word [bp + 6]
    TRR 0x8b, ax, cx
    cmp ax, word [bp + 8]
    jl short L_1220
    jmp near L_13ee
L_1220:
    TRR 0x33, di, di
    jmp near L_1338
L_1225:
    TRR 0x33, si, si
    jmp near L_132f
L_122a:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jle short L_1278
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    mov dx, word [bp + 8]
    inc dx
    TRR 0x3b, ax, dx
    jg short L_1278
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    dec byte [es:bx + si + 0x8fa]
    jmp short L_12ac
L_1278:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jne short L_12ac
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp + 8]
    inc bl
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx + si + 0x8fa], al
L_12ac:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jle short L_12fa
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    mov dx, word [bp + 8]
    inc dx
    TRR 0x3b, ax, dx
    jg short L_12fa
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    dec byte [es:bx + si + 0x4e0]
    jmp short L_132e
L_12fa:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jne short L_132e
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp + 8]
    inc bl
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx + si + 0x4e0], al
L_132e:
    inc si
L_132f:
    cmp si, 0x69
    jge short L_1337
    jmp near L_122a
L_1337:
    inc di
L_1338:
    cmp di, 0xa
    jge short L_1340
    jmp near L_1225
L_1340:
    mov word [bp - 2], 0
    jmp near L_13de
L_1348:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0c,0x00,0xff   ; cmp byte ptr es:[bx + 0xc], 0xff
    je short L_13db
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x3b, ax, cx
    jle short L_13aa
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    cmp ax, word [bp + 8]
    jg short L_13aa
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x8f,0x0c,0x00   ; dec byte ptr es:[bx + 0xc]
    jmp short L_13db
L_13aa:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x3b, ax, cx
    jne short L_13db
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp + 8]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
L_13db:
    inc word [bp - 2]
L_13de:
    mov al, byte [0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_13eb
    jmp near L_1348
L_13eb:
    jmp near L_15b9
L_13ee:
    TRR 0x33, di, di
    jmp near L_1506
L_13f3:
    TRR 0x33, si, si
    jmp near L_14fd
L_13f8:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    mov dx, word [bp + 8]
    inc dx
    TRR 0x3b, ax, dx
    jl short L_1446
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jge short L_1446
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    inc byte [es:bx + si + 0x8fa]
    jmp short L_147a
L_1446:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jne short L_147a
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp + 8]
    inc bl
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx + si + 0x8fa], al
L_147a:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    mov dx, word [bp + 8]
    inc dx
    TRR 0x3b, ax, dx
    jl short L_14c8
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jge short L_14c8
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    inc byte [es:bx + si + 0x4e0]
    jmp short L_14fc
L_14c8:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x8b, dx, cx
    inc dx
    TRR 0x3b, ax, dx
    jne short L_14fc
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp + 8]
    inc bl
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx + si + 0x4e0], al
L_14fc:
    inc si
L_14fd:
    cmp si, 0x69
    jge short L_1505
    jmp near L_13f8
L_1505:
    inc di
L_1506:
    cmp di, 0xa
    jge short L_150e
    jmp near L_13f3
L_150e:
    mov word [bp - 2], 0
    jmp near L_15ac
L_1516:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0c,0x00,0xff   ; cmp byte ptr es:[bx + 0xc], 0xff
    je short L_15a9
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    cmp ax, word [bp + 8]
    jl short L_1578
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x3b, ax, cx
    jge short L_1578
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x87,0x0c,0x00   ; inc byte ptr es:[bx + 0xc]
    jmp short L_15a9
L_1578:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x3b, ax, cx
    jne short L_15a9
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp + 8]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
L_15a9:
    inc word [bp - 2]
L_15ac:
    mov al, byte [0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_15b9
    jmp near L_1516
L_15b9:
    pop di
    pop si
    leave
    retf
L_15bd:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov cx, word [bp + 6]
    TRR 0x33, di, di
    jmp near L_16c1
L_15ca:
    TRR 0x33, si, si
    jmp near L_16b8
L_15cf:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    cmp al, byte [0x8ffe]
    ja short L_1616
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x3b, ax, cx
    jle short L_1616
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    dec byte [es:bx + si + 0x8fa]
    jmp short L_1643
L_1616:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x3b, ax, cx
    jne short L_1643
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov byte [es:bx + si + 0x8fa], 0
L_1643:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    cmp al, byte [0x8ffe]
    ja short L_168a
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x3b, ax, cx
    jle short L_168a
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    dec byte [es:bx + si + 0x4e0]
    jmp short L_16b7
L_168a:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x3b, ax, cx
    jne short L_16b7
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov byte [es:bx + si + 0x4e0], 0
L_16b7:
    inc si
L_16b8:
    cmp si, 0x69
    jge short L_16c0
    jmp near L_15cf
L_16c0:
    inc di
L_16c1:
    cmp di, 0xa
    jge short L_16c9
    jmp near L_15ca
L_16c9:
    pop di
    pop si
    pop bp
    retf
L_16cd:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov cx, word [bp + 6]
    TRR 0x33, di, di
    jmp near L_1773
L_16da:
    TRR 0x33, si, si
    jmp near L_176a
L_16df:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    cmp al, byte [0x8ffe]
    ja short L_1724
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    TRR 0x3b, ax, cx
    jl short L_1724
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    inc byte [es:bx + si + 0x8fa]
L_1724:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    cmp al, byte [0x8ffe]
    ja short L_1769
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    TRR 0x3b, ax, cx
    jl short L_1769
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    inc byte [es:bx + si + 0x4e0]
L_1769:
    inc si
L_176a:
    cmp si, 0x69
    jge short L_1772
    jmp near L_16df
L_1772:
    inc di
L_1773:
    cmp di, 0xa
    jge short L_177b
    jmp near L_16da
L_177b:
    pop di
    pop si
    pop bp
    retf
L_177f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x34
    push si
    push di
    mov di, word [bp + 6]
    TRR 0x0b, di, di
    jg short L_1791
    jmp near L_1876
L_1791:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x02,0x00   ; cmp ax, word ptr es:[bx + 2]
    jg short L_17c4
    jmp near L_1876
L_17c4:
    TRR 0x8b, ax, di
    dec ax
    TRR 0x8b, si, ax
    jmp short L_17cc
L_17cb:
    dec si
L_17cc:
    TRR 0x0b, si, si
    jle short L_1800
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x02,0x00   ; cmp ax, word ptr es:[bx + 2]
    jg short L_17cb
L_1800:
    push 0x34
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push ss
    lea ax, [bp - 0x34]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    TRR 0x8b, ax, di
    TRR 0x2b, ax, si
    mov dx, 0x34
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0x34
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 0x34
    push ss
    lea ax, [bp - 0x34]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push si
    push di
    push cs
    call L_120b
    add sp, 4
    mov al, 0
    jmp near L_1967
L_1876:
    mov al, byte [0x8ffe]
    mov ah, 0
    TRR 0x8b, dx, di
    inc dx
    TRR 0x3b, ax, dx
    jg short L_1885
    jmp near L_1965
L_1885:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x36,0x00   ; cmp ax, word ptr es:[bx + 0x36]
    jg short L_18b2
    jmp near L_1965
L_18b2:
    TRR 0x8b, ax, di
    inc ax
    TRR 0x8b, si, ax
    jmp short L_18ba
L_18b9:
    inc si
L_18ba:
    mov al, byte [0x8ffe]
    mov ah, 0
    TRR 0x8b, dx, si
    inc dx
    TRR 0x3b, ax, dx
    jle short L_18f0
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x36,0x00   ; cmp ax, word ptr es:[bx + 0x36]
    jg short L_18b9
L_18f0:
    push 0x34
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push ss
    lea ax, [bp - 0x34]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    mov dx, 0x34
    imul dx
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0x34
    push 0x726   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    push 0x34
    push ss
    lea ax, [bp - 0x34]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push si
    push di
    push cs
    call L_120b
    add sp, 4
    mov al, 1
    jmp short L_1967
L_1965:
    mov al, 0
L_1967:
    pop di
    pop si
    leave
    retf
L_196b:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_19d4
L_1973:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x19,0x00   ; mov ax, word ptr es:[bx + 0x19]
    db 0x26,0x8b,0x97,0x17,0x00   ; mov dx, word ptr es:[bx + 0x17]
    cmp ax, word [bp + 8]
    jne short L_19d3
    cmp dx, word [bp + 6]
    jne short L_19d3
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x25,0x00,0x02   ; cmp byte ptr es:[bx + 0x25], 2
    jae short L_19bf
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x25,0x00,0x01   ; mov byte ptr es:[bx + 0x25], 1
L_19bf:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x04,0x00,0x00   ; mov byte ptr es:[bx + 4], 0
L_19d3:
    inc si
L_19d4:
    mov al, byte [0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_1973
    pop si
    pop bp
    retf
L_19e0:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [0x7e3]
    or ax, word [0x7e5]
    je short L_19fc
    push word [0x7e5]
    push word [0x7e3]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_19fc:
    mov ax, word [0x7e7]
    or ax, word [0x7e9]
    je short L_1a15
    push word [0x7e9]
    push word [0x7e7]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_1a15:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x28
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1a3c
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    jmp short L_1a46
L_1a3c:
    push 0
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
L_1a46:
    push 0x4d
    push 0xde
    push 7
    push 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x448]
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov word [0x7e5], dx
    mov word [0x7e3], ax
    push 0x96
    push 0xde
    push 0x4e
    push 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x448]
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov word [0x7e9], dx
    mov word [0x7e7], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x29
    cmp byte [0x7eb], 0
    je short L_1aa7
    call 0x1322:0x0098   ; [reloc]
L_1aa7:
    mov byte [0x7eb], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x448]
    mov word [0x8ff7], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x2a
    call 0x1408:0x0039   ; [reloc]
    push cs
    call L_0000
    TRR 0x0a, al, al
    je short L_1ad6
    mov byte [0x8ff6], 1
L_1ad6:
    pop bp
    retf
L_1ad8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x7ec
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    mov byte [0x8ffd], 0
    push cs
    call L_0000
    TRR 0x0a, al, al
    je short L_1b01
    mov byte [0x8ff6], 1
L_1b01:
    mov al, byte [0x8ff6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1b0d
    jmp near L_1bbf
L_1b0d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_1b1d
    jmp near L_1bbf
L_1b1d:
    inc word [0x7f6]
    cmp word [0x7f6], 3
    jge short L_1b2b
    jmp near L_1bbf
L_1b2b:
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [0x8ffb], dx
    mov word [0x8ff9], ax
    push word [0x8ffb]
    push word [0x8ff9]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    mov word [0x8ff7], dx
    mov ax, word [0x8ff7]
    mov word [bp - 2], ax
    push cs
    call L_0000
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1b68
    mov byte [0x8ff6], 0
L_1b68:
    call 0x1408:0x0039   ; [reloc]
    mov word [0x7f6], 0
    nop
    push cs
    call L_1d0c
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0xa000
    push word [0x8ff7]
    push 0x96
    push 0xde
    push 7
    push 0xc
    call 0x12a6:0x0043   ; [reloc]
    add sp, 0xc
    call 0x12de:0x0043   ; [reloc]
    push word [0x8ffb]
    push word [0x8ff9]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    cmp byte [0x8ffd], 0
    je short L_1bbf
    call 0x12ef:0x0034   ; [reloc]
L_1bbf:
    leave
    retf
L_1bc1:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 6]
    cmp dl, 8
    ja short L_1bd0
    TRR 0x8a, al, dl
    jmp short L_1bf3
L_1bd0:
    cmp dl, 9
    jb short L_1be7
    cmp dl, 0x10
    ja short L_1be7
    TRR 0x8a, al, dl
    mov ah, 0
    add ax, strict word 0xfff7
    sar ax, 1
    add al, 9
    jmp short L_1bf3
L_1be7:
    TRR 0x8a, al, dl
    mov ah, 0
    add ax, strict word 0xffef
    sar ax, 2
    add al, 0xd
L_1bf3:
    pop bp
    retf
L_1bf5:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1c05
    mov al, 0
    jmp short L_1c24
L_1c05:
    mov al, byte [bp + 8]
    push ax
    push cs
    call L_1bc1
    add sp, 2
    mov ah, 0
    add ax, strict word 2
    mov dl, byte [bp + 6]
    mov dh, 0
    TRR 0x3b, ax, dx
    jl short L_1c22
    mov al, 1
    jmp short L_1c24
L_1c22:
    mov al, 0
L_1c24:
    pop bp
    retf
L_1c26:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 1
    je short L_1c3c
    mov al, 0
    jmp near L_1d0a
L_1c3c:
    mov word [bp - 2], 0
    jmp near L_1cfb
L_1c44:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2f,0x00   ; mov al, byte ptr es:[bx + 0x2f]
    les bx, [bp + 6]
    cmp al, byte [es:bx + 0x2f]
    jne short L_1c64
    jmp near L_1cf8
L_1c64:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    jne short L_1cf8
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x24,0x00   ; mov al, byte ptr es:[bx + 0x24]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1cf8
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx + 0x42]
    push ax
    push cs
    call L_1bf5
    add sp, 4
    TRR 0x0a, al, al
    je short L_1cf8
    les bx, [bp + 6]
    or word [es:bx + 0x2b], 3
    mov al, byte [bp - 2]
    inc al
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    push word [bp + 8]
    push word [bp + 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x3b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov al, 1
    jmp short L_1d0a
L_1cf8:
    inc word [bp - 2]
L_1cfb:
    mov al, byte [0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_1d08
    jmp near L_1c44
L_1d08:
    mov al, 0
L_1d0a:
    leave
    retf
L_1d0c:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1d21
    jmp near L_1da3
L_1d21:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x15f], 0
    je short L_1da3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x15f], 4
    ja short L_1da3
    push word [0x8ff7]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x897c]
    mov dx, 0x140
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x897e]
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x15f]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x748d]
    push word [es:bx - 0x748f]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x15f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x15f], 4
    jbe short L_1da3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x15f], 0
L_1da3:
    pop bp
    retf
L_1da5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 2
    jne short L_1dbe
    mov al, 1
    jmp short L_1e02
L_1dbe:
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0c9f
    add sp, 4
    mov byte [bp - 1], al
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x40
    je short L_1de7
    cmp byte [bp - 1], 2
    jge short L_1de7
    mov al, 0
    jmp short L_1e02
L_1de7:
    les bx, [bp + 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 8
    je short L_1e00
    cmp byte [bp - 1], 1
    jge short L_1e00
    mov al, 0
    jmp short L_1e02
L_1e00:
    mov al, 1
L_1e02:
    leave
    retf
