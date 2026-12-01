; reconstructed from STRONG.EXE flat seg 5e8c (938 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x308
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    TRR 0x33, si, si
    jmp near L_011f
L_0019:
    mov ax, word [bp + 0xc]
    mov dx, word [bp + 0xa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    add dx, 6
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp - 4]
    mov bx, word [es:bx + 4]
    sub bx, 0xb
    cmp bx, 5
    jbe short L_0046
    jmp near L_0103
L_0046:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x2e,0x01   ; jmp word ptr cs:[bx + 0x12e]
    db 0x16,0x8d,0x86,0xf8,0xfc,0x50,0xff,0x76,0xfa,0xff,0x76,0xf8,0x9a,0x70,0x00,0xa6,0x12,0x83,0xc4,0x08,0x9a,0x7a,0x00,0xa6,0x12,0x68,0x00,0x03,0x16,0x8d,0x86,0xf8,0xfc,0x50,0xff,0x76,0x10,0xff,0x76,0x0e,0x9a,0xd7,0x26,0x00,0x00,0x83,0xc4,0x0a,0x68,0x00,0x01,0x6a,0x00,0xff,0x76,0x10,0xff,0x76,0x0e,0x9a,0x1a,0x01,0xa6,0x12,0x83,0xc4,0x08,0xeb,0x71,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x30,0x04,0x6a,0x00,0xff,0x76,0xfa,0xff,0x76,0xf8,0x9a,0x7f,0x00,0xa6,0x12,0x83,0xc4,0x08,0xeb,0x55,0x68,0x00,0x7d,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x30,0x04,0x6a,0x00,0x9a,0x89,0x00,0xa6,0x12,0x83,0xc4,0x06,0xeb,0x3c,0x68,0xc8,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x30,0x04,0x6a,0x00,0xff,0x76,0xfa,0xff,0x76,0xf8,0x9a,0x84,0x00,0xa6,0x12,0x83,0xc4,0x0a,0xeb,0x1d,0x68,0x00,0x7d,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x30,0x04,0x6a,0x00,0xff,0x76,0xfa,0xff,0x76,0xf8,0x9a,0x75,0x00,0xa6,0x12,0x83,0xc4,0x0a
L_0103:
    les bx, [bp - 4]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx]
    push word [bp + 0xc]
    push ax
    call 0x12a6:0x006b   ; [reloc]
    add sp, 4
    mov word [bp + 0xc], dx
    mov word [bp + 0xa], ax
    inc si
L_011f:
    les bx, [bp + 6]
    cmp word [es:bx + 6], si
    jle short L_012b
    jmp near L_0019
L_012b:
    pop si
    leave
    retf
    db 0x4d,0x00,0x92,0x00,0xae,0x00,0x03,0x01,0xc7,0x00,0xe6,0x00
L_013a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    mov si, word [bp + 0xa]
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0x10]
    push ax
    push si
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    cmp word [bp - 0xc], 0xf1fa
    je short L_0167
    push 0x46
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0167:
    sub word [bp - 0x10], 0x10
    mov ax, word [bp - 0x10]
    sbb word [bp - 0xe], 0
    mov dx, word [bp - 0xe]
    TRR 0x0b, ax, dx
    je short L_01a6
    push word [bp - 0xe]
    push word [bp - 0x10]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push si
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push ss
    lea ax, [bp - 0x10]
    push ax
    push cs
    call L_0000
    add sp, 0xc
L_01a6:
    pop si
    leave
    retf
L_01a9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x86
    push si
    push di
    push 0
    push 0x80
    push ss
    lea ax, [bp - 0x86]
    push ax
    push word [bp + 6]
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    cmp word [bp - 0x82], 0xaf11
    je short L_01da
    push 0x47
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_01da:
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ffb], dx
    mov word [es:0x8ff9], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ffb]
    push word [es:0x8ff9]
    push word [bp + 6]
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_013a
    add sp, 0xa
    call 0x12de:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov byte [bp - 5], 0
    TRR 0x33, di, di
    jmp near L_02ed
L_0239:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_025d
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x8b, si, ax
    cmp si, 0x11b
    jne short L_0253
    mov byte [bp - 5], 2
L_0253:
    cmp si, 0x1c0d
    jne short L_025d
    mov byte [bp - 5], 1
L_025d:
    call 0x12de:0x003e   ; [reloc]
    TRR 0x0b, ax, ax
    jne short L_0273
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_0288
L_0273:
    mov byte [bp - 5], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_0288
    mov byte [bp - 5], 2
L_0288:
    cmp byte [bp - 5], 1
    jae short L_02c7
    push word [bp - 2]
    push word [bp - 4]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    mov bl, byte [bp + 0xc]
    mov bh, 0
    TRR 0x0b, dx, dx
    jb short L_0239
    jne short L_02ab
    TRR 0x3b, ax, bx
    jb short L_0239
L_02ab:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_02c7
    db 0xe9,0x72,0xff
L_02c7:
    cmp byte [bp - 5], 1
    jae short L_02f8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ffb]
    push word [es:0x8ff9]
    push word [bp + 6]
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_013a
    add sp, 0xa
    inc di
L_02ed:
    mov ax, word [bp - 0x80]
    dec ax
    TRR 0x3b, ax, di
    jbe short L_02f8
    jmp near L_0239
L_02f8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ffb]
    push word [es:0x8ff9]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov al, byte [bp - 5]
    pop di
    pop si
    leave
    retf
L_0322:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    push word [es:bx + 3]
    push word [es:bx + 1]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    call 0x1337:0x003e   ; [reloc]
    add sp, 6
    mov al, byte [bp + 0xe]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    push cs
    call L_01a9
    add sp, 8
    pop bp
    retf
L_035f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push word [bp + 6]
    call 0x1337:0x002a   ; [reloc]
    add sp, 2
    TRR 0x8b, si, ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0x2420], 0
    jge short L_0388
    mov al, 1
    jmp short L_03a7
L_0388:
    push 4
    push word [bp + 0xa]
    push word [bp + 8]
    push si
    push cs
    call L_01a9
    add sp, 8
    mov byte [bp - 1], al
    push si
    call 0x1337:0x002f   ; [reloc]
    add sp, 2
    mov al, byte [bp - 1]
L_03a7:
    pop si
    leave
    retf
