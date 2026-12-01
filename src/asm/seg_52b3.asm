; reconstructed from STRONG.EXE flat seg 52b3 (9673 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 4
    jne short L_002e
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xc
    jb short L_002e
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    add al, 0x37
    jmp short L_0086
L_002e:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 5
    jne short L_0059
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xa
    jb short L_0059
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    add al, 0x39
    jmp short L_0086
L_0059:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 6
    jne short L_0084
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 8
    jb short L_0084
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    add al, 0x39
    jmp short L_0086
L_0084:
    mov al, 0x30
L_0086:
    pop bp
    retf
L_0088:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 4
    jne short L_00ab
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xc
    jbe short L_00ab
    mov al, 0xc
    jmp short L_00f6
L_00ab:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 5
    jne short L_00cb
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xa
    jbe short L_00cb
    mov al, 0xa
    jmp short L_00f6
L_00cb:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 6
    jne short L_00eb
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 8
    jbe short L_00eb
    mov al, 8
    jmp short L_00f6
L_00eb:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
L_00f6:
    pop bp
    retf
L_00f8:
    push bp
    TRR 0x8b, bp, sp
    push 0
    push 0x1410   ; [reloc]
    push 0x5ce5
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cf]
    push word [es:0x89cd]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push 0xa000
    push 0xadf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89ab]
    push word [es:0x89a9]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    pop bp
    retf
L_013d:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 4
    jne short L_0160
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xc
    jb short L_0160
    mov al, 1
    jmp short L_01a2
L_0160:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 5
    jne short L_0180
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xa
    jb short L_0180
    mov al, 1
    jmp short L_01a2
L_0180:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 6
    jne short L_01a0
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 8
    jb short L_01a0
    mov al, 1
    jmp short L_01a2
L_01a0:
    mov al, 0
L_01a2:
    pop bp
    retf
L_01a4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push word [0x9286]
    push word [0x9284]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 2]
    push word [bp - 4]
    call 0x13c2:0x002f   ; [reloc]
    add sp, 8
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x60]
    or ax, word [es:bx + 0x62]
    je short L_0263
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x78]
    or ax, word [es:bx + 0x7a]
    je short L_0263
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 0x7a]
    push word [es:bx + 0x78]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 0xed
    mov ax, word [bp - 4]
    add ax, strict word 3
    push word [bp - 2]
    push ax
    mov ax, word [bp + 0xc]
    add ax, strict word 3
    push word [bp + 0xe]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0x90
    mov ax, word [bp - 4]
    add ax, 0x1e0
    push word [bp - 2]
    push ax
    mov ax, word [bp + 0xc]
    add ax, 0x1e0
    push word [bp + 0xe]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
L_0263:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0280
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
L_0280:
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x60]
    or ax, word [es:bx + 0x62]
    je short L_02d9
    push 0xa000
    push 0xec
    push 0x72
    push 0x83
    push 9
    push 0xf
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xa
    push 0x10
    mov al, byte [bp + 0xa]
    mov ah, 0
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 0x62]
    push word [es:bx + 0x60]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_02d9:
    leave
    retf
L_02db:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov byte [bp - 1], 0
    mov byte [bp - 2], 0
    TRR 0x33, si, si
    jmp short L_0320
L_02ee:
    les bx, [bp + 0xc]
    cmp byte [es:bx + si], 0x2c
    jne short L_0304
    inc byte [bp - 1]
    cmp byte [bp - 2], 0
    je short L_031f
    jmp short L_0332
    db 0xeb,0x1b
L_0304:
    mov al, byte [bp - 1]
    cmp al, byte [bp + 6]
    jne short L_031f
    les bx, [bp + 0xc]
    mov al, byte [es:bx + si]
    les bx, [bp + 8]
    mov byte [es:bx], al
    inc word [bp + 8]
    mov byte [bp - 2], 1
L_031f:
    inc si
L_0320:
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x3b, ax, si
    ja short L_02ee
L_0332:
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0357
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov dx, word [bp + 0xa]
    mov ax, word [bp + 8]
    jmp short L_0364
L_0357:
    les bx, [bp + 8]
    mov byte [es:bx], 0
    mov dx, word [bp + 0xa]
    mov ax, word [bp + 8]
L_0364:
    pop si
    leave
    retf
L_0367:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2766]
    or ax, word [es:bx + 0x2768]
    je short L_03da
    les bx, [bp + 0x10]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x4000
    je short L_03aa
    push ds
    push 0x6204
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_0409
L_03aa:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2768]
    push word [es:bx + 0x2766]
    push word [bp + 8]
    push word [bp + 6]
    mov al, byte [bp + 0xe]
    push ax
    push cs
    call L_02db
    add sp, 0xa
    jmp short L_0409
    db 0xeb,0x2f
L_03da:
    mov al, byte [bp + 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03f7
    push ds
    push 0x6210
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_0409
L_03f7:
    push ds
    push 0x6217
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
L_0409:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop bp
    retf
L_0411:
    push bp
    TRR 0x8b, bp, sp
    cmp byte [bp + 0xa], 1
    jne short L_045c
    mov al, byte [bp + 0xe]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0436
    push ds
    push 0x620f
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_0453
L_0436:
    cmp byte [bp + 0xe], 0
    jle short L_0453
    mov al, byte [bp + 0xe]
    cbw
    push ax
    push ds
    push 0x6220
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
L_0453:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_05b5
L_045c:
    mov al, byte [bp + 0xe]
    sub byte [bp + 0xc], al
    cmp byte [bp + 0xa], 3
    jne short L_04d4
    mov al, byte [bp + 0xc]
    cbw
    sub ax, strict word 6
    TRR 0x8b, bx, ax
    cmp bx, 4
    ja short L_04b9
    shl bx, 1
    db 0x2e,0xff,0xa7,0xc9,0x05   ; jmp word ptr cs:[bx + 0x5c9]
    db 0x1e,0x68,0x32,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x3a,0x1e,0x68,0x3b,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x26,0x1e,0x68,0x49,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x12
L_04b9:
    push ds
    push 0x625a
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_05b5
L_04d4:
    mov al, byte [bp + 0xc]
    cbw
    TRR 0x8b, bx, ax
    cmp bx, 8
    ja short L_04e6
    shl bx, 1
    db 0x2e,0xff,0xa7,0xb7,0x05   ; jmp word ptr cs:[bx + 0x5b7]
L_04e6:
    push ds
    push 0x6232
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_05af
    db 0x1e,0x68,0x6b,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xe9,0x9f,0x00,0x1e,0x68,0x3b,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xe9,0x8a,0x00,0x1e,0x68,0x72,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x76,0x1e,0x68,0x7e,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x62,0x1e,0x68,0x89,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x4e,0x1e,0x68,0x96,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x3a,0x1e,0x68,0xa1,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x26,0x1e,0x68,0xb2,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08,0xeb,0x12,0x1e,0x68,0xc6,0x62,0xff,0x76,0x08,0xff,0x76,0x06,0x9a,0x31,0x2d,0x00,0x00,0x83,0xc4,0x08
L_05af:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
L_05b5:
    pop bp
    retf
    db 0x9d,0x05,0x89,0x05,0x75,0x05,0x61,0x05,0x4d,0x05,0x39,0x05,0x25,0x05,0x10,0x05,0xfb,0x04,0xa5,0x04,0x91,0x04,0x7d,0x04,0x7d,0x04,0x7d,0x04
L_05d3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_0614
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271d]
    jmp short L_065a
L_0614:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0057   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271d]
    sub al, byte [bp - 2]
    push ax
    push 3
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x12ff:0x003e   ; [reloc]
    add sp, 4
    pop dx
    TRR 0x2a, dl, al
    mov byte [bp - 1], dl
    mov al, byte [bp - 1]
L_065a:
    leave
    retf
L_065c:
    push bp
    TRR 0x8b, bp, sp
    push si
    cmp word [bp + 0xc], 0xf
    jg short L_0685
    jl short L_066f
    cmp word [bp + 0xa], 0x4240
    jae short L_0685
L_066f:
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    jmp short L_06ca
L_0685:
    push 0
    push 0x3e8
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x0000:0x09c4   ; [reloc]
    push dx
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    les bx, [bp + 6]
    mov byte [es:bx + si], 0x4b
    les bx, [bp + 6]
    mov byte [es:bx + si + 1], 0
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
L_06ca:
    pop si
    pop bp
    retf
L_06cd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x444
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    jne short L_06f2
    lea ax, [bp - 0x444]
    mov word [bp + 0xc], ss
    mov word [bp + 0xa], ax
L_06f2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0705
    push cs
    call L_00f8
L_0705:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_072d
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    push word [es:bx + 0x12]
    push word [es:bx + 0x10]
    push ds
    push 0x62d1
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
L_072d:
    mov byte [bp - 3], 0
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    test word [es:bx + 0x16], 1
    je short L_074a
    mov byte [bp - 2], 1
    mov byte [bp - 3], 1
    jmp short L_074e
L_074a:
    mov byte [bp - 2], 0
L_074e:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 4
    jb short L_0764
    mov al, byte [bp - 2]
    add al, 4
    mov byte [bp - 2], al
L_0764:
    push word [bp + 0xc]
    push word [bp + 0xa]
    mov al, byte [bp - 2]
    push ax
    les bx, [bp + 6]
    push word [es:bx + 0x1f]
    push word [es:bx + 0x1d]
    push cs
    call L_01a4
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ss
    lea ax, [bp - 0x7c]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07dc
    jmp near L_0a5c
L_07dc:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07fc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_07fc
    jmp near L_0a5c
L_07fc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x13
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    test byte [es:bx + 0x33], 1
    je short L_087c
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xb3
    push 0x10
    push word [0x927a]
    push word [0x9278]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x47
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push ds
    push 0x62db
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x13
    jmp short L_089b
L_087c:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xb3
    push 0x10
    push word [0x9276]
    push word [0x9274]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_089b:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push ds
    push 0x62dd
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x57
    les bx, [bp + 6]
    push word [es:bx + 0x1b]
    nop
    push cs
    call L_1572
    add sp, 2
    TRR 0x0a, al, al
    je short L_0941
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xb3
    push 0x54
    push word [0x927a]
    push word [0x9278]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x8b
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push ds
    push 0x62db
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x57
    jmp short L_0960
L_0941:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xb3
    push 0x54
    push word [0x9276]
    push word [0x9274]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_0960:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push ds
    push 0x62e3
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x9b
    les bx, [bp + 6]
    push word [es:bx + 0x1b]
    nop
    push cs
    call L_1572
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a1b
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 1
    jne short L_0a1b
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xb3
    push 0x98
    push word [0x927a]
    push word [0x9278]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xcf
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push ds
    push 0x62db
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x9b
    jmp short L_0a3b
L_0a1b:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0xb3
    push 0x98
    push word [0x9276]
    push word [0x9274]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_0a3b:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push ds
    push 0x62e8
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0a5c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x11
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    push ax
    push ds
    push 0x62f3
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x1b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_0adb
    jmp near L_0c02
L_0adb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    cmp ax, strict word 0x30
    jae short L_0b8e
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push 3
    push 0x56
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ds
    push 0x62fe
    push ss
    lea ax, [bp - 0xf4]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0c02
L_0b8e:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push 3
    push 0x56
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ds
    push 0x630a
    push ss
    lea ax, [bp - 0xf4]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0c02:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 0xff
    jne short L_0c2b
    jmp near L_0d01
L_0c2b:
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_013d
    add sp, 4
    TRR 0x0a, al, al
    je short L_0ca7
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 4
    cbw
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0088
    add sp, 4
    mov ah, 0
    push ax
    call 0x1356:0x002a   ; [reloc]
    add sp, 2
    push dx
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0088
    add sp, 4
    mov ah, 0
    push ax
    push ds
    push 0x6313
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0d01
L_0ca7:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0088
    add sp, 4
    mov ah, 0
    push ax
    call 0x1356:0x002a   ; [reloc]
    add sp, 2
    push dx
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0088
    add sp, 4
    mov ah, 0
    push ax
    push ds
    push 0x6323
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0d01:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 0xff
    je short L_0d72
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0x1a], 0xff
    je short L_0d72
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4929]
    push word [es:bx + 0x4927]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0db0
L_0d72:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x45]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4929]
    push word [es:bx + 0x4927]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0db0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x2f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 0xff
    jne short L_0dd9
    jmp near L_0f42
L_0dd9:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0dec
    jmp near L_0f42
L_0dec:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x6330
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x36
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x46]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    db 0x26,0x0b,0x87,0x02,0x00   ; or ax, word ptr es:[bx + 2]
    jne short L_0e5f
    jmp near L_0ef3
L_0e5f:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x46]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x144]
    push ax
    push cs
    call L_065c
    add sp, 8
    push dx
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    push word [es:bx + 0x12]
    push word [es:bx + 0x10]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    push cs
    call L_065c
    add sp, 8
    push dx
    push ax
    push ds
    push 0x6342
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0f42
L_0ef3:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    push word [es:bx + 0x12]
    push word [es:bx + 0x10]
    push ss
    lea ax, [bp - 0xf4]
    push ax
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ds
    push 0x6307
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0f42:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx], 0
    je short L_0f94
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    push word [es:bx + 0x19]
    push word [es:bx + 0x17]
    call 0x13d5:0x00ca   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6348
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0f94:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x40
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x22]
    mov ah, 0
    push ax
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    push ax
    push ds
    push 0x6354
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x4a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2766]
    or ax, word [es:bx + 0x2768]
    jne short L_1030
    jmp near L_1155
L_1030:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0043   ; [reloc]
    add sp, 4
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_1092
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    mov al, byte [bp - 3]
    push ax
    mov al, byte [bp - 1]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 1]
    push ax
    push ss
    lea ax, [bp - 0x144]
    push ax
    push cs
    call L_0367
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp near L_1159
L_1092:
    cmp byte [bp - 1], 0
    jge short L_10f3
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    mov al, byte [bp - 3]
    push ax
    mov al, byte [bp - 1]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 1]
    push ax
    push ss
    lea ax, [bp - 0x144]
    push ax
    push cs
    call L_0367
    add sp, 0xe
    push dx
    push ax
    push ds
    push 0x6365
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_1159
L_10f3:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push word [bp + 8]
    push word [bp + 6]
    mov al, byte [bp - 3]
    push ax
    mov al, byte [bp - 1]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 1]
    push ax
    push ss
    lea ax, [bp - 0x144]
    push ax
    push cs
    call L_0367
    add sp, 0xe
    push dx
    push ax
    mov al, byte [bp - 1]
    cbw
    push ax
    push ds
    push 0x6370
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_1159
    db 0xeb,0x04
L_1155:
    mov byte [bp - 1], 0
L_1159:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x54
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1194
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0052   ; [reloc]
    add sp, 4
    mov byte [bp - 1], al
    jmp short L_1198
L_1194:
    mov byte [bp - 1], 0
L_1198:
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    les bx, [bp + 6]
    push word [es:bx + 0x19]
    push word [es:bx + 0x17]
    push cs
    call L_05d3
    add sp, 4
    cbw
    push ax
    push ds
    push 0x6377
    push ss
    lea ax, [bp - 0x7c]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_124e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x5e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    mov al, byte [bp - 1]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x47]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 1]
    push ax
    push ss
    lea ax, [bp - 0x144]
    push ax
    push cs
    call L_0411
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_1252
L_124e:
    mov byte [bp - 1], 0
L_1252:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    test word [es:bx + 0x14], 2
    je short L_129a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x68
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x87
    push 0xe0
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x6386
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_129a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_12b5
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x13d0:0x0025   ; [reloc]
    add sp, 4
L_12b5:
    leave
    retf
L_12b7:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 1
    jne short L_1317
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x638d
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp short L_1351
L_1317:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x63a2
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
L_1351:
    pop bp
    retf
L_1353:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov cl, byte [bp + 6]
    TRR 0x33, si, si
    jmp short L_1392
L_135e:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    TRR 0x3a, al, cl
    jne short L_1391
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and byte [es:bx + 0x33], 0xfb
L_1391:
    inc si
L_1392:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_135e
    pop si
    pop bp
    retf
L_13a1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xd0
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x33]
    xor al, 1
    mov dl, byte [bp + 6]
    mov dh, 0
    mov bx, 0x34
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    pop ax
    mov byte [es:bx + 0x33], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    test byte [es:bx + 0x33], 1
    je short L_146b
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    push ax
    push cs
    call L_1353
    add sp, 2
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    or byte [es:bx + 0x33], 4
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    mov word [bp - 2], ax
    push ss
    lea ax, [bp - 8]
    push ax
    push 0
    push 0
    push word [bp - 2]
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
    jmp short L_1486
L_146b:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    and byte [es:bx + 0x33], 0xfb
L_1486:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x33]
    and al, 0xfd
    mov dl, byte [bp + 6]
    mov dh, 0
    mov bx, 0x34
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    pop ax
    mov byte [es:bx + 0x33], al
    push 0
    push 0
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_06cd
    add sp, 8
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 1
    jne short L_1542
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x63b1
    push ss
    lea ax, [bp - 0x80]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    nop
    push cs
    call L_24c2
    add sp, 4
    jmp short L_1570
L_1542:
    push ss
    lea ax, [bp - 0xd0]
    push ax
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_12b7
    add sp, 6
    push dx
    push ax
    push ds
    push 0x63c8
    push ss
    lea ax, [bp - 0x80]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    nop
    push cs
    call L_24c2
    add sp, 4
L_1570:
    leave
    retf
L_1572:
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
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 2
    jne short L_159c
    mov al, 0
    jmp near L_169f
L_159c:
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
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_15d7
    mov al, 0
    jmp near L_169f
L_15d7:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    je short L_15ff
    mov al, 0
    jmp near L_169f
L_15ff:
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
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_163a
    mov al, 0
    jmp short L_169f
L_163a:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    je short L_1661
    mov al, 0
    jmp short L_169f
L_1661:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 8], 0
    je short L_167f
    mov al, 0
    jmp short L_169f
L_167f:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 0xa], 0
    je short L_169d
    mov al, 0
    jmp short L_169f
L_169d:
    mov al, 1
L_169f:
    pop si
    pop bp
    retf
L_16a2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xd2
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x1b,0x00   ; mov si, word ptr es:[bx + 0x1b]
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1f,0x00   ; mov ax, word ptr es:[bx + 0x1f]
    db 0x26,0x8b,0x97,0x1d,0x00   ; mov dx, word ptr es:[bx + 0x1d]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x136f:0x0066   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    pop es
    mov word [es:bx + 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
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
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    pop es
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
    push ss
    lea ax, [bp - 6]
    push ax
    push 0
    push 0
    push si
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x6406
    push ss
    lea ax, [bp - 0xd2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    nop
    push cs
    call L_24c2
    add sp, 4
    push 0
    push 0
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_06cd
    add sp, 8
    pop si
    leave
    retf
L_1837:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xd2
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x1b,0x00   ; mov si, word ptr es:[bx + 0x1b]
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1f,0x00   ; mov ax, word ptr es:[bx + 0x1f]
    db 0x26,0x8b,0x97,0x1d,0x00   ; mov dx, word ptr es:[bx + 0x1d]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x136f:0x0066   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    pop es
    mov word [es:bx + 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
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
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    pop es
    mov word [es:bx + 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and byte [es:bx + 0x33], 0xfd
    push ss
    lea ax, [bp - 6]
    push ax
    push 0
    push 0
    push si
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x644e
    push ss
    lea ax, [bp - 0xd2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    nop
    push cs
    call L_24c2
    add sp, 4
    push 0
    push 0
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_06cd
    add sp, 8
    pop si
    leave
    retf
L_1997:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x1b,0x00   ; mov di, word ptr es:[bx + 0x1b]
    mov byte [bp - 1], 0xff
    mov si, 0x7fff
    TRR 0x33, cx, cx
    jmp short L_1a03
L_19c0:
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], di
    jbe short L_1a02
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], si
    jae short L_1a02
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x1b,0x00   ; mov si, word ptr es:[bx + 0x1b]
    TRR 0x8a, al, cl
    mov byte [bp - 1], al
L_1a02:
    inc cx
L_1a03:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, cx
    jg short L_19c0
    mov al, byte [bp - 1]
    pop di
    pop si
    leave
    retf
L_1a19:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x1b,0x00   ; mov di, word ptr es:[bx + 0x1b]
    mov byte [bp - 1], 0xff
    mov si, 0xffff
    TRR 0x33, cx, cx
    jmp short L_1a85
L_1a42:
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], di
    jae short L_1a84
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], si
    jle short L_1a84
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x1b,0x00   ; mov si, word ptr es:[bx + 0x1b]
    TRR 0x8a, al, cl
    mov byte [bp - 1], al
L_1a84:
    inc cx
L_1a85:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, cx
    jg short L_1a42
    mov al, byte [bp - 1]
    pop di
    pop si
    leave
    retf
L_1a9b:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x1b,0x00   ; push word ptr es:[bx + 0x1b]
    call 0x1322:0x0075   ; [reloc]
    add sp, 2
    pop bp
    retf
L_1abe:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    mov word [bp - 2], ax
    call 0x1356:0x0048   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x26a8], 2
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_06cd
    add sp, 8
    push ds
    push 0x620f
    nop
    push cs
    call L_24c2
    add sp, 4
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x26d6], 0
    je short L_1b80
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 8
    je short L_1b6f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x59
    jmp near L_1c7d
L_1b6f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x29
    jmp near L_1c7d
    db 0xe9,0xfd,0x00
L_1b80:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0
    je short L_1bb2
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 4
    jne short L_1bc0
L_1bb2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x43
    jmp near L_1c7d
L_1bc0:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 2
    jne short L_1be7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x42
    jmp near L_1c7d
L_1be7:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 5
    je short L_1c19
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 1
    jne short L_1c26
L_1c19:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x27
    jmp short L_1c7d
L_1c26:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 6
    jne short L_1c4c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x28
    jmp short L_1c7d
L_1c4c:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 3
    jne short L_1c72
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x20
    jmp short L_1c7d
L_1c72:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xc
L_1c7d:
    call 0x12f8:0x0034   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1c9c
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7a6]
    push ax
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_1c9c:
    pop si
    leave
    retf
L_1c9f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x36
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    cmp al, byte [bp + 6]
    ja short L_1cb8
    jmp near L_22ed
L_1cb8:
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4926], 0
    call 0x1315:0x0020   ; [reloc]
    call 0x12bb:0x0039   ; [reloc]
    call 0x12f8:0x002a   ; [reloc]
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
    mov byte [es:0x7a6], 0xff
    jmp near L_1e1d
    db 0xe9,0xf9,0x00
L_1d24:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx + 0x46]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_1d4b
    mov byte [bp - 1], 0
L_1d4b:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x94
    imul dx
    mov dl, byte [bp + 6]
    mov dh, 0
    mov bx, 0x34
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    shl ax, 2
    pop bx
    TRR 0x03, bx, ax
    mov ax, 0x11b1   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    db 0x26,0x0b,0x87,0x02,0x00   ; or ax, word ptr es:[bx + 2]
    jne short L_1d8e
    jmp near L_1e13
L_1d8e:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x94
    imul dx
    mov dl, byte [bp + 6]
    mov dh, 0
    mov bx, 0x34
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    shl ax, 2
    pop bx
    TRR 0x03, bx, ax
    mov ax, 0x11b1   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov bl, byte [bp + 6]
    mov bh, 0
    mov cx, 0x34
    push ax
    TRR 0x8b, ax, bx
    push dx
    imul cx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    pop ax
    pop dx
    mov word [es:bx + 0x12], dx
    mov word [es:bx + 0x10], ax
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x19,0x00   ; push word ptr es:[bx + 0x19]
    db 0x26,0xff,0xb7,0x17,0x00   ; push word ptr es:[bx + 0x17]
    call 0x13d5:0x0034   ; [reloc]
    add sp, 4
L_1e13:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x163]
L_1e1d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x163], 0
    je short L_1e2d
    jmp near L_1d24
L_1e2d:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x1b,0x00   ; mov di, word ptr es:[bx + 0x1b]
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push cs
    call L_1abe
    add sp, 2
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_1ecd
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_1ecd
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x13cc:0x0020   ; [reloc]
    add sp, 2
L_1ecd:
    TRR 0x33, si, si
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_1a19
    add sp, 2
    cmp al, 0xff
    je short L_1ef8
    mov byte [bp + si - 0xe], 4
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x6473
    inc si
    jmp short L_1f12
L_1ef8:
    mov byte [bp + si - 0xe], 4
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
L_1f12:
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_1997
    add sp, 2
    cmp al, 0xff
    je short L_1f3b
    mov byte [bp + si - 0xe], 5
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x647c
    inc si
    jmp short L_1f55
L_1f3b:
    mov byte [bp + si - 0xe], 5
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
L_1f55:
    mov byte [bp + si - 0xe], 7
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    cmp byte [es:bx + 0x1a], 0xff
    je short L_1f8c
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x6481
    inc si
    jmp short L_1fa2
L_1f8c:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], 0
    mov word [ss:bx], 0
    inc si
L_1fa2:
    mov byte [bp + si - 0xe], 9
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x6488
    inc si
    mov byte [bp + si - 0xe], 6
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x36]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x6401
    inc si
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1ffc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5ce4], 1
L_1ffc:
    push 0
    push 0
    push 0
    push si
    push ss
    lea ax, [bp - 0x36]
    push ax
    call 0x1391:0x0020   ; [reloc]
    add sp, 0xc
    mov byte [bp - 2], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5ce4], 0
    cmp byte [bp - 2], 0
    jbe short L_203c
    cmp byte [bp - 2], 0xa
    jae short L_203c
    mov al, byte [bp - 2]
    mov ah, 0
    lea dx, [bp - 0xf]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 2], al
L_203c:
    mov byte [bp - 3], 0
    mov byte [bp - 4], 0
    mov al, byte [bp - 2]
    mov ah, 0
    cmp ax, strict word 6
    jne short L_2051
    jmp near L_22ab
L_2051:
    jg short L_2064
    TRR 0x8b, bx, ax
    cmp bx, 5
    jbe short L_205d
    jmp near L_22b3
L_205d:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xf1,0x22   ; jmp word ptr cs:[bx + 0x22f1]
L_2064:
    cmp ax, 0xfc
    je short L_2090
    jg short L_2083
    cmp ax, strict word 7
    jne short L_2073
    jmp near L_2195
L_2073:
    cmp ax, strict word 8
    je short L_20c5
    cmp ax, strict word 9
    jne short L_2080
    jmp near L_22a0
L_2080:
    jmp near L_22b3
L_2083:
    cmp ax, 0xfd
    je short L_20c5
    cmp ax, 0xfe
    je short L_20fc
    jmp near L_22b3
L_2090:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 1
    je short L_20b4
    jmp near L_22b3
L_20b4:
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_13a1
    add sp, 2
    jmp near L_22b3
    db 0xe9,0xee,0x01
L_20c5:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x1b,0x00   ; push word ptr es:[bx + 0x1b]
    push cs
    call L_1572
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_20eb
    jmp near L_22b3
L_20eb:
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_16a2
    add sp, 2
    jmp near L_22b3
    db 0xe9,0xb7,0x01
L_20fc:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    test byte [es:bx + 0x33], 1
    je short L_2124
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_13a1
    add sp, 2
L_2124:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x1b,0x00   ; push word ptr es:[bx + 0x1b]
    push cs
    call L_1572
    add sp, 2
    TRR 0x0a, al, al
    jne short L_2148
    jmp near L_22b3
L_2148:
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_1837
    add sp, 2
    jmp near L_22b3
    db 0xe9,0x5a,0x01,0x8a,0x46,0x06,0x50,0x0e,0xe8,0x3a,0xf9,0x83,0xc4,0x02,0xc6,0x46,0xfc,0x01,0xe9,0x48,0x01,0x8a,0x46,0x06,0x50,0x0e,0xe8,0xa6,0xf8,0x83,0xc4,0x02,0x88,0x46,0x06,0xc6,0x46,0xfc,0x01,0xe9,0x33,0x01,0x8a,0x46,0x06,0x50,0x0e,0xe8,0x0f,0xf8,0x83,0xc4,0x02,0x88,0x46,0x06,0xc6,0x46,0xfc,0x01,0xe9,0x1e,0x01
L_2195:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_21b5
    jmp near L_22b3
L_21b5:
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x1356:0x002f   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4926], 0
    je short L_21fc
    mov byte [bp - 3], 1
    jmp near L_22b3
L_21fc:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x1b,0x00   ; mov di, word ptr es:[bx + 0x1b]
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push cs
    call L_1abe
    add sp, 2
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_22b3
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_22b3
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x13cc:0x0020   ; [reloc]
    add sp, 2
    jmp short L_22b3
    db 0xeb,0x13
L_22a0:
    call 0x140d:0x0020   ; [reloc]
    mov byte [bp - 4], 1
    jmp short L_22b3
L_22ab:
    mov byte [bp - 4], 1
    mov byte [bp - 3], 1
L_22b3:
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_22c8
    mov al, byte [bp - 4]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_22c8
    jmp near L_1ecd
L_22c8:
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_22d4
    jmp near L_1e1d
L_22d4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x4926]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_22ed
    nop
    push cs
    call L_232d
    call 0x13d5:0x0089   ; [reloc]
L_22ed:
    pop di
    pop si
    leave
    retf
    db 0xab,0x22,0x90,0x20,0xc5,0x20,0x59,0x21,0x6b,0x21,0x80,0x21
L_22fd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push word [bp + 8]
    push word [bp + 6]
    call 0x03aa:0x005b   ; [reloc]
    add sp, 4
    mov word [bp - 2], ax
    cmp word [bp - 2], -1
    je short L_2329
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_1c9f
    add sp, 2
    mov al, 1
    jmp short L_232b
L_2329:
    mov al, 0
L_232b:
    leave
    retf
L_232d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x312
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e1], 1
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], dx
    mov word [bp - 0xc], 7
    mov word [bp - 8], 0xc2
    mov word [bp - 0xe], 8
    mov word [bp - 0xa], 0xe2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x430]
    mov word [bp - 6], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp - 0xc]
    push word [bp - 0xe]
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0
    push ss
    lea ax, [bp - 0xe]
    push ax
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cf]
    push word [es:0x89cd]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0xe]
    push ax
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90a5]
    push word [es:0x90a3]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 0x10], dx
    mov word [bp - 0x12], ax
    push ss
    lea ax, [bp - 0x312]
    push ax
    push word [bp - 0x10]
    push word [bp - 0x12]
    call 0x13c2:0x002f   ; [reloc]
    add sp, 8
    push 0xa000
    push 0
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp - 0xc]
    push word [bp - 0xe]
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push ss
    lea ax, [bp - 0x312]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0xe]
    push ax
    call 0x12ef:0x003e   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    call 0x1391:0x0057   ; [reloc]
    TRR 0x33, si, si
    jmp short L_2481
L_246b:
    push si
    call 0x12bb:0x007f   ; [reloc]
    add sp, 2
    push 0xa000
    push si
    call 0x12bb:0x0048   ; [reloc]
    add sp, 4
    inc si
L_2481:
    cmp si, 4
    jle short L_246b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9016], 0xff
    call 0x1315:0x0075   ; [reloc]
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x26a8], 0
    pop si
    leave
    retf
L_24c2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push 0xa
    push 0x1410   ; [reloc]
    push 0x44a
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x26a8], 1
    jne short L_24f7
    mov word [bp - 8], 0x9c
    mov word [bp - 4], 0xbe
    jmp short L_2515
L_24f7:
    mov word [bp - 8], 0x75
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_2510
    mov word [bp - 4], 0x96
    jmp short L_2515
L_2510:
    mov word [bp - 4], 0xb2
L_2515:
    mov word [bp - 0xa], 0x13
    mov word [bp - 6], 0xd7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0xd9], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0xa]
    push ax
    push 0
    push 0
    push word [0x929e]
    push word [0x929c]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x13
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 8]
    mov es, ax
    mov word [es:0x42e], dx
L_256c:
    push 0xed
    push 0xd7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    TRR 0x8b, si, ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x3b, ax, si
    ja short L_25aa
    call 0x1337:0x006b   ; [reloc]
    jmp short L_25c6
L_25aa:
    add word [bp + 6], si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x13
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x42e], 0xb
    jmp short L_256c
L_25c6:
    pop si
    leave
    retf
