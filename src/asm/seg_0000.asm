; reconstructed from STRONG.EXE flat seg 0000 (12316 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    mov dx, 0x1410   ; [reloc]
    mov word [cs:0x260], dx
    mov ah, 0x30
    int 0x21
    mov bp, word [2]
    mov bx, word [0x2c]
    mov ds, dx
    mov word [0x7d], ax
    mov word [0x7b], es
    mov word [0x77], bx
    mov word [0x91], bp
    call L_017a
    les di, [0x75]
    TRR 0x8b, ax, di
    TRR 0x8b, bx, ax
    mov cx, 0x7fff
    cld
L_0034:
    repne scasb
    jcxz L_007b
    inc bx
    cmp byte [es:di], al
    jne short L_0034
    or ch, 0x80
    neg cx
    mov word [0x75], cx
    mov cx, 2
    shl bx, cl
    add bx, 0x10
    and bx, 0xfff0
    mov word [0x79], bx
    mov dx, ss
    TRR 0x2b, bp, dx
    mov di, 0x1410   ; [reloc]
    mov es, di
    mov di, word [es:0x43d]
    cmp di, 0x200
    jae short L_0072
    mov di, 0x200
    mov word [es:0x43d], di
L_0072:
    mov cl, 4
    shr di, cl
    inc di
    TRR 0x3b, bp, di
    jae short L_007e
L_007b:
    jmp near L_0249
L_007e:
    TRR 0x8b, bx, di
    TRR 0x03, bx, dx
    mov word [0x89], bx
    mov word [0x8d], bx
    mov ax, word [0x7b]
    TRR 0x2b, bx, ax
    mov es, ax
    mov ah, 0x4a
    push di
    int 0x21
    pop di
    shl di, cl
    cli
    mov ss, dx
    TRR 0x8b, sp, di
    sti
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x43d], di
    TRR 0x33, ax, ax
    mov es, word [cs:0x260]
    mov di, 0x8934
    mov cx, 0x949a
    TRR 0x2b, cx, di
    cld
    rep stosb
    cmp word [0x87b6], 0x14
    jbe short L_0109
    cmp byte [0x7d], 3
    jb short L_0109
    ja short L_00d2
    cmp byte [0x7e], 0x1e
    jb short L_0109
L_00d2:
    mov ax, 0x5801
    mov bx, 2
    int 0x21
    jb short L_0106
    mov ah, 0x67
    mov bx, word [0x87b6]
    int 0x21
    jb short L_0106
    mov ah, 0x48
    mov bx, 1
    int 0x21
    jb short L_0106
    inc ax
    mov word [0x91], ax
    dec ax
    mov es, ax
    mov ah, 0x49
    int 0x21
    jb short L_0106
    mov ax, 0x5801
    mov bx, 0
    int 0x21
    jae short L_0109
L_0106:
    jmp near L_0249
L_0109:
    mov ah, 0
    int 0x1a
    mov word [0x81], dx
    mov word [0x83], cx
    TRR 0x0a, al, al
    je short L_0125
    mov ax, 0x40
    mov es, ax
    mov bx, 0x70
    mov byte [es:bx], 1
L_0125:
    TRR 0x33, bp, bp
    mov es, word [cs:0x260]
    mov si, 0x8916
    mov di, 0x892e
    call L_01ea
    push word [0x73]
    push word [0x71]
    push word [0x6f]
    push word [0x6d]
    push word [0x6b]
    call 0x0301:0x000c   ; [reloc]
    push ax
    nop
    push cs
    call L_08fd
L_0154:
    mov es, word [cs:0x260]
    push si
    push di
    mov si, 0x892e
    mov di, 0x8934
    call L_01ea
    pop di
    pop si
    retf
L_0167:
    retf
L_0168:
    TRR 0x8b, bp, sp
    mov ah, 0x4c
    mov al, byte [bp + 4]
    int 0x21
    mov cx, 0xe
    mov dx, 0x2f
    jmp near L_024f
L_017a:
    push ds
    mov ax, 0x3500
    int 0x21
    mov word [0x5b], bx
    mov word [0x5d], es
    mov ax, 0x3504
    int 0x21
    mov word [0x5f], bx
    mov word [0x61], es
    mov ax, 0x3505
    int 0x21
    mov word [0x63], bx
    mov word [0x65], es
    mov ax, 0x3506
    int 0x21
    mov word [0x67], bx
    mov word [0x69], es
    mov ax, 0x2500
    mov dx, cs
    mov ds, dx
    mov dx, 0x171
    int 0x21
    pop ds
    ret
L_01bd:
    push ds
    mov ax, 0x2500
    lds dx, [0x5b]
    int 0x21
    pop ds
    push ds
    mov ax, 0x2504
    lds dx, [0x5f]
    int 0x21
    pop ds
    push ds
    mov ax, 0x2505
    lds dx, [0x63]
    int 0x21
    pop ds
    push ds
    mov ax, 0x2506
    lds dx, [0x67]
    int 0x21
    pop ds
    retf
L_01ea:
    cmp si, 0x8916
    je short L_01f4
    TRR 0x32, ah, ah
    jmp short L_01f6
L_01f4:
    mov ah, 0xff
L_01f6:
    TRR 0x8b, dx, di
    TRR 0x8b, bx, si
L_01fa:
    TRR 0x3b, bx, di
    je short L_0221
    cmp byte [es:bx], 0xff
    je short L_021c
    cmp si, 0x8916
    je short L_0210
    cmp ah, byte [es:bx + 1]
    jmp short L_0214
L_0210:
    cmp byte [es:bx + 1], ah
L_0214:
    ja short L_021c
    mov ah, byte [es:bx + 1]
    TRR 0x8b, dx, bx
L_021c:
    add bx, 6
    jmp short L_01fa
L_0221:
    TRR 0x3b, dx, di
    je short L_0240
    TRR 0x8b, bx, dx
    cmp byte [es:bx], 0
    mov byte [es:bx], 0xff
    push es
    je short L_0239
    call far [es:bx + 2]
    pop es
    jmp short L_01ea
L_0239:
    db 0x26,0xff,0x57,0x02   ; call word ptr es:[bx + 2]
    pop es
    jmp short L_01ea
L_0240:
    ret
L_0241:
    mov ah, 0x40
    mov bx, 2
    int 0x21
    ret
L_0249:
    mov cx, 0x1e
    mov dx, 0x3d
L_024f:
    mov ds, word [cs:0x260]
    call L_0241
    mov ax, 3
    push ax
    nop
    push cs
    call L_090c
    add byte [bx + si], al
    add al, 0xc0
    add byte [bp + si], al
    add byte [bx + si], al
    add ax, word [bp + si]
    add byte [bx + si], al
L_026c:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, word [bp + 6]
    mov es, ax
    sub ax, strict word 0x10
    mov word [cs:0x266], ax
    call far [cs:0x264]
    TRR 0x0b, ax, ax
    je short L_028c
    TRR 0x33, ax, ax
    jmp short L_028f
L_028c:
    mov ax, 1
L_028f:
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_0295:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, word [bp + 6]
    sub ax, strict word 0x10
    mov word [cs:0x26a], ax
    call far [cs:0x268]
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
    db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
L_02c9:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov ax, 0x4300
    int 0x2f
    cmp al, 0x80
    jne short L_0322
    mov ax, 0x4310
    int 0x2f
    mov word [cs:0x2b1], bx
    mov word [cs:0x2b3], es
    mov ah, 8
    call far [cs:0x2b1]
    mov word [cs:0x2b5], ax
    TRR 0x0b, ax, ax
    je short L_0322
    TRR 0x8b, dx, ax
    mov ah, 9
    call far [cs:0x2b1]
    TRR 0x0b, ax, ax
    je short L_0322
    mov word [cs:0x2b7], dx
    mov ax, word [cs:0x2b5]
    mov cl, 0xa
    shl ax, cl
    mov dx, word [cs:0x2b5]
    mov cl, 6
    shr dx, cl
    pop di
    pop es
    pop ds
    pop bp
    retf
L_0322:
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
    mov word [cs:0x2b5], ax
    pop di
    pop es
    pop ds
    pop bp
    retf
L_032f:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov ax, word [cs:0x2b7]
    mov word [cs:0x2bd], ax
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
    mov word [cs:0x2bf], ax
    mov word [cs:0x2c1], dx
    mov word [cs:0x2c3], 0
    mov ax, word [bp + 6]
    mov dx, word [bp + 8]
    mov word [cs:0x2c5], ax
    mov word [cs:0x2c7], dx
    mov si, 0x2b9
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0x10]
    test al, 1
    je short L_03ac
    mov word [cs:0x2b9], 2
    mov word [cs:0x2bb], 0
    mov ah, 0xb
    call far [cs:0x2b1]
    add word [cs:0x2bf], 1
    adc word [cs:0x2c1], 0
    inc word [cs:0x2c5]
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0x10]
    sub ax, strict word 1
    sbb dx, 0
    jne short L_03ac
    TRR 0x0b, ax, ax
    je short L_03bc
L_03ac:
    mov word [cs:0x2b9], ax
    mov word [cs:0x2bb], dx
    mov ah, 0xb
    call far [cs:0x2b1]
L_03bc:
    pop di
    pop es
    pop si
    pop ds
    pop bp
    retf
L_03c2:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov word [cs:0x2bd], 0
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
    mov word [cs:0x2bf], ax
    mov word [cs:0x2c1], dx
    mov ax, word [cs:0x2b7]
    mov word [cs:0x2c3], ax
    mov ax, word [bp + 6]
    mov dx, word [bp + 8]
    mov word [cs:0x2c5], ax
    mov word [cs:0x2c7], dx
    mov si, 0x2b9
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0x10]
    test al, 1
    je short L_0439
    mov word [cs:0x2b9], 2
    mov word [cs:0x2bb], 0
    mov ah, 0xb
    call far [cs:0x2b1]
    inc word [cs:0x2bf]
    add word [cs:0x2c5], 1
    adc word [cs:0x2c7], 0
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0x10]
    sub ax, strict word 1
    sbb dx, 0
L_0439:
    mov word [cs:0x2b9], ax
    mov word [cs:0x2bb], dx
    mov ah, 0xb
    call far [cs:0x2b1]
    pop di
    pop es
    pop si
    pop ds
    pop bp
    retf
L_044f:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov ax, word [cs:0x2b5]
    TRR 0x0b, ax, ax
    je short L_046d
    mov ah, 0xa
    mov dx, word [cs:0x2b7]
    call far [cs:0x2b1]
L_046d:
    pop di
    pop es
    pop ds
    pop bp
    retf
L_0472:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov bx, word [bp + 6]
    add bx, 0x3ff
    mov dx, word [bp + 8]
    adc dx, 0
    mov cx, 0xa
L_048c:
    shr dx, 1
    rcr bx, 1
    loop L_048c
    mov word [cs:0x2b5], bx
    mov ah, 0xf
    mov dx, word [cs:0x2b7]
    call far [cs:0x2b1]
    pop di
    pop es
    pop ds
    pop bp
    retf
    db 0x45,0x4d,0x4d,0x58,0x58,0x58,0x58,0x30,0x00,0x00,0x00
L_04b3:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    mov dx, cs
    mov ds, dx
    mov dx, 0x4a8
    mov ax, 0x3d00
    int 0x21
    jb short L_0527
    TRR 0x8b, bx, ax
    mov ax, 0x4400
    int 0x21
    jb short L_0523
    and dx, 0x80
    je short L_0523
    mov ax, 0x4407
    int 0x21
    jb short L_0523
    TRR 0x0a, al, al
    je short L_0523
    mov ah, 0x3e
    int 0x21
    jb short L_0527
    mov ah, 0x40
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0527
    mov ah, 0x46
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0527
    cmp al, 0x40
    jb short L_0527
    mov ah, 0x42
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0527
    TRR 0x0b, bx, bx
    je short L_0527
    mov ah, 0x43
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0527
    mov word [cs:0x4b1], dx
    TRR 0x8b, ax, bx
    TRR 0x33, dx, dx
    mov cx, 0xe
L_051b:
    shl ax, 1
    rcl dx, 1
    loop L_051b
    jmp short L_052b
L_0523:
    mov ah, 0x3e
    int 0x21
L_0527:
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
L_052b:
    pop ds
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0532:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    mov dx, cs
    mov ds, dx
    mov dx, 0x4a8
    mov ax, 0x3d00
    int 0x21
    jb short L_05a8
    TRR 0x8b, bx, ax
    mov ax, 0x4400
    int 0x21
    jb short L_05a4
    and dx, 0x80
    je short L_05a4
    mov ax, 0x4407
    int 0x21
    jb short L_05a4
    TRR 0x0a, al, al
    je short L_05a4
    mov ah, 0x3e
    int 0x21
    jb short L_05a8
    mov ah, 0x40
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_05a8
    mov ah, 0x46
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_05a8
    cmp al, 0x40
    jb short L_05a8
    mov ah, 0x42
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_05a8
    TRR 0x0b, bx, bx
    je short L_05a8
    mov ah, 0x43
    push bx
    int 0x67
    pop bx
    TRR 0x0a, ah, ah
    jne short L_05a8
    mov word [cs:0x4b1], dx
    TRR 0x8b, ax, bx
    TRR 0x33, dx, dx
    mov cx, 0xe
L_059c:
    shl ax, 1
    rcl dx, 1
    loop L_059c
    jmp short L_05ac
L_05a4:
    mov ah, 0x3e
    int 0x21
L_05a8:
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
L_05ac:
    pop ds
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
    db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
L_05c5:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov byte [cs:0x5b7], 1
    mov ax, word [cs:0x4b1]
    mov word [cs:0x5b8], ax
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
    shl ax, 1
    rcl dx, 1
    shl ax, 1
    rcl dx, 1
    mov cl, 2
    shr ax, cl
    mov word [cs:0x5ba], ax
    mov word [cs:0x5bc], dx
    mov byte [cs:0x5be], 0
    mov word [cs:0x5bf], 0
    mov ax, word [bp + 6]
    mov dx, word [bp + 8]
    mov word [cs:0x5c1], ax
    mov word [cs:0x5c3], dx
    mov si, 0x5b3
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0x10]
    mov word [cs:0x5b3], ax
    mov word [cs:0x5b5], dx
    mov ax, 0x5700
    int 0x67
    pop di
    pop es
    pop si
    pop ds
    pop bp
    retf
L_0632:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov byte [cs:0x5b7], 0
    mov word [cs:0x5b8], 0
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
    mov word [cs:0x5ba], ax
    mov word [cs:0x5bc], dx
    mov byte [cs:0x5be], 1
    mov ax, word [cs:0x4b1]
    mov word [cs:0x5bf], ax
    mov ax, word [bp + 6]
    mov dx, word [bp + 8]
    shl ax, 1
    rcl dx, 1
    shl ax, 1
    rcl dx, 1
    mov cl, 2
    shr ax, cl
    mov word [cs:0x5c1], ax
    mov word [cs:0x5c3], dx
    mov si, 0x5b3
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0x10]
    mov word [cs:0x5b3], ax
    mov word [cs:0x5b5], dx
    mov ax, 0x5700
    int 0x67
    pop di
    pop es
    pop si
    pop ds
    pop bp
    retf
L_069f:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push es
    push di
    mov dx, cs
    mov ds, dx
    mov dx, word [cs:0x4b1]
    TRR 0x0b, dx, dx
    je short L_06be
    mov ah, 0x45
    int 0x67
    mov word [cs:0x4b1], 0
L_06be:
    pop di
    pop es
    pop si
    pop ds
    pop bp
    retf
L_06c4:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push es
    push di
    mov ax, cs
    mov ds, ax
    mov ax, word [bp + 6]
    mov dx, word [bp + 8]
    add ax, 0x3fff
    adc dx, 0
    shl ax, 1
    rcl dx, 1
    shl ax, 1
    rcl dx, 1
    TRR 0x8b, bx, dx
    mov ah, 0x51
    mov dx, word [cs:0x4b1]
    int 0x67
    pop di
    pop es
    pop ds
    pop bp
    retf
    db 0x00,0x00,0x00,0x00,0x00,0x00
L_06f8:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push es
    push ds
    push cx
    stc
    mov al, byte [cs:0x6f3]
    adc al, byte [cs:0x6f6]
    adc al, byte [cs:0x6f7]
    mov byte [cs:0x6f2], al
    std
    mov cx, 5
    mov ax, cs
    mov es, ax
    mov ds, ax
    mov si, 0x6f6
    TRR 0x8b, di, si
    inc di
    rep movsb
    mov al, byte [cs:0x6f2]
    pop cx
    pop ds
    pop es
    pop di
    pop si
    pop bp
    retf
L_0730:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    xor al, 0x55
    mov byte [cs:0x6f3], al
    xor al, 0x55
    mov al, byte [bp + 7]
    xor al, 0x55
    mov byte [cs:0x6f4], al
    mov al, byte [bp + 8]
    xor al, 0x55
    mov byte [cs:0x6f5], al
    mov al, byte [bp + 9]
    xor al, 0x55
    mov byte [cs:0x6f6], al
    TRR 0x32, al, al
    mov byte [cs:0x6f2], al
    mov byte [cs:0x6f7], al
    mov cx, 0xc8
L_0766:
    push cs
    call L_06f8
    loop L_0766
    pop bp
    retf
    db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
L_0776:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push es
    mov ax, 0x3524
    int 0x21
    mov word [cs:0x772], bx
    mov word [cs:0x774], es
    mov ax, cs
    mov ds, ax
    mov dx, 0x7a7
    mov ax, 0x2524
    int 0x21
    mov word [cs:0x770], 0
    mov byte [cs:0x76e], 5
    pop es
    pop ds
    pop bp
    retf
    db 0x50,0x53,0x51,0x52,0x56,0x57,0x55,0x1e,0x06,0xb4,0x59,0x33,0xdb,0xcd,0x21,0x07,0x1f,0x5d,0x5f,0x5e,0x5a,0x59,0x5b,0x2e,0xa3,0x70,0x07,0x3d,0x20,0x00,0x74,0x16,0x2e,0x80,0x3e,0x6e,0x07,0x00,0x74,0x12,0x3d,0x37,0x00,0x75,0x0d,0x2e,0xfe,0x0e,0x6e,0x07,0x58,0xb0,0x01,0xcf,0x58,0xb0,0x03,0xcf,0x58,0x2e,0xff,0x2e,0x72,0x07
L_07e7:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push es
    mov ds, word [cs:0x774]
    mov dx, word [cs:0x772]
    mov ax, 0x2524
    int 0x21
    mov ax, word [cs:0x770]
    pop es
    pop ds
    pop bp
    retf
    db 0x52,0x75,0x6e,0x74,0x69,0x6d,0x65,0x20,0x6f,0x76,0x65,0x72,0x6c,0x61,0x79,0x20,0x65,0x72,0x72,0x6f,0x72,0x0d,0x0a
L_081a:
    mov cx, 0x17
    mov dx, 0x803
    push cs
    pop ds
    mov ah, 0x40
    mov bx, 2
    int 0x21
    mov ax, 4
    push ax
    mov ax, 0x1410   ; [reloc]
    mov ds, ax
    nop
    push cs
    call L_090c
    retf
L_0838:
    push bp
    TRR 0x8b, bp, sp
    cmp word [0x8516], 0x20
    jne short L_0847
    mov ax, 1
    jmp short L_0863
L_0847:
    mov bx, word [0x8516]
    shl bx, 1
    shl bx, 1
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [bx - 0x6be6], ax
    mov word [bx - 0x6be8], dx
    inc word [0x8516]
    TRR 0x33, ax, ax
L_0863:
    pop bp
    retf
L_0865:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ah, 0x3b
    lds dx, [bp + 6]
    int 0x21
    pop ds
    jb short L_0877
    TRR 0x33, ax, ax
    jmp short L_087b
L_0877:
    push ax
    call L_0b59
L_087b:
    pop bp
    retf
L_087d:
    push bp
    TRR 0x8b, bp, sp
    mov ah, 0x19
    int 0x21
    mov ah, 0
    inc ax
    les bx, [bp + 6]
    mov word [es:bx], ax
    pop bp
    retf
L_088f:
    push bp
    TRR 0x8b, bp, sp
    mov dl, byte [bp + 6]
    dec dl
    mov ah, 0xe
    int 0x21
    mov ah, 0
    les bx, [bp + 8]
    mov word [es:bx], ax
    pop bp
    retf
L_08a5:
    retf
L_08a6:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 8]
    TRR 0x0b, si, si
    jne short L_08d3
    jmp short L_08c3
L_08b3:
    dec word [0x8516]
    mov bx, word [0x8516]
    shl bx, 1
    shl bx, 1
    call far [bx - 0x6be8]
L_08c3:
    cmp word [0x8516], 0
    jne short L_08b3
    nop
    push cs
    call L_0154
    call far [0x861a]
L_08d3:
    nop
    push cs
    call L_01bd
    nop
    push cs
    call L_0167
    cmp word [bp + 6], 0
    jne short L_08f8
    TRR 0x0b, si, si
    jne short L_08ef
    call far [0x861e]
    call far [0x8622]
L_08ef:
    push word [bp + 4]
    nop
    push cs
    call L_0168
    pop cx
L_08f8:
    pop si
    pop bp
    ret 6
L_08fd:
    push bp
    TRR 0x8b, bp, sp
    TRR 0x33, ax, ax
    push ax
    push ax
    push word [bp + 6]
    call L_08a6
    pop bp
    retf
L_090c:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 1
    push ax
    TRR 0x33, ax, ax
    push ax
    push word [bp + 6]
    call L_08a6
    pop bp
    retf
    db 0x33,0xc0,0x50,0xb8,0x01,0x00,0x50,0x33,0xc0,0x50,0xe8,0x7b,0xff,0xcb,0xb8,0x01,0x00,0x50,0x50,0x33,0xc0,0x50,0xe8,0x6f,0xff,0xcb
L_0938:
    push si
    xchg si, ax
    xchg dx, ax
    test ax, ax
    je short L_0941
    mul bx
L_0941:
    jcxz L_0948
    xchg cx, ax
    mul si
    TRR 0x03, ax, cx
L_0948:
    xchg si, ax
    mul bx
    TRR 0x03, dx, si
    pop si
    retf
L_094f:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    lds si, [bp + 6]
    les di, [bp + 0xa]
    cld
    shr cx, 1
    rep movsw
    TRR 0x13, cx, cx
    rep movsb
    pop ds
    pop di
    pop si
    pop bp
    retf 8
L_096b:
    push bp
    TRR 0x8b, bp, sp
    push si
    push ds
    mov ah, 0x47
    mov dl, byte [bp + 6]
    lds si, [bp + 8]
    int 0x21
    pop ds
    jb short L_0981
    TRR 0x33, ax, ax
    jmp short L_0985
L_0981:
    push ax
    call L_0b59
L_0985:
    pop si
    pop bp
    retf
L_0988:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push ss
    lea ax, [bp - 2]
    push ax
    nop
    push cs
    call L_087d
    pop cx
    pop cx
    mov ax, word [bp - 2]
    dec ax
    TRR 0x8b, sp, bp
    pop bp
    retf
L_09a2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push ss
    lea ax, [bp - 2]
    push ax
    mov ax, word [bp + 6]
    inc ax
    push ax
    nop
    push cs
    call L_088f
    add sp, 6
    mov ax, word [bp - 2]
    TRR 0x8b, sp, bp
    pop bp
    retf
    db 0x59,0x0e,0x51
L_09c4:
    TRR 0x33, cx, cx
    jmp short L_09de
    db 0x59,0x0e,0x51
L_09cb:
    mov cx, 1
    jmp short L_09de
    db 0x59,0x0e,0x51
L_09d3:
    mov cx, 2
    jmp short L_09de
    db 0x59,0x0e,0x51,0xb9,0x03,0x00
L_09de:
    push bp
    push si
    push di
    TRR 0x8b, bp, sp
    TRR 0x8b, di, cx
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
    mov bx, word [bp + 0xe]
    mov cx, word [bp + 0x10]
    TRR 0x0b, cx, cx
    jne short L_09fd
    TRR 0x0b, dx, dx
    je short L_0a62
    TRR 0x0b, bx, bx
    je short L_0a62
L_09fd:
    test di, 1
    jne short L_0a1f
    TRR 0x0b, dx, dx
    jns short L_0a11
    neg dx
    neg ax
    sbb dx, 0
    or di, 0xc
L_0a11:
    TRR 0x0b, cx, cx
    jns short L_0a1f
    neg cx
    neg bx
    sbb cx, 0
    xor di, 4
L_0a1f:
    TRR 0x8b, bp, cx
    mov cx, 0x20
    push di
    TRR 0x33, di, di
    TRR 0x33, si, si
L_0a29:
    shl ax, 1
    rcl dx, 1
    rcl si, 1
    rcl di, 1
    TRR 0x3b, di, bp
    jb short L_0a40
    ja short L_0a3b
    TRR 0x3b, si, bx
    jb short L_0a40
L_0a3b:
    TRR 0x2b, si, bx
    TRR 0x1b, di, bp
    inc ax
L_0a40:
    loop L_0a29
    pop bx
    test bx, 2
    je short L_0a4f
    TRR 0x8b, ax, si
    TRR 0x8b, dx, di
    shr bx, 1
L_0a4f:
    test bx, 4
    je short L_0a5c
    neg dx
    neg ax
    sbb dx, 0
L_0a5c:
    pop di
    pop si
    pop bp
    retf 8
L_0a62:
    div bx
    test di, 2
    je short L_0a6b
    xchg dx, ax
L_0a6b:
    TRR 0x33, dx, dx
    jmp short L_0a5c
L_0a6f:
    pop bx
    push cs
    push bx
L_0a72:
    cmp cl, 0x10
    jae short L_0a87
    TRR 0x8b, bx, ax
    shl ax, cl
    shl dx, cl
    neg cl
    add cl, 0x10
    shr bx, cl
    TRR 0x0b, dx, bx
    retf
L_0a87:
    sub cl, 0x10
    xchg dx, ax
    TRR 0x33, ax, ax
    shl dx, cl
    retf
    db 0x5b,0x0e,0x53
L_0a93:
    cmp cl, 0x10
    jae short L_0aa8
    TRR 0x8b, bx, dx
    shr ax, cl
    sar dx, cl
    neg cl
    add cl, 0x10
    shl bx, cl
    TRR 0x0b, ax, bx
    retf
L_0aa8:
    sub cl, 0x10
    xchg dx, ax
    cwd
    sar ax, cl
    retf
    db 0x5b,0x0e,0x53
L_0ab3:
    cmp cl, 0x10
    jae short L_0ac8
    TRR 0x8b, bx, dx
    shr ax, cl
    shr dx, cl
    neg cl
    add cl, 0x10
    shl bx, cl
    TRR 0x0b, ax, bx
    retf
L_0ac8:
    sub cl, 0x10
    xchg dx, ax
    TRR 0x33, dx, dx
    shr ax, cl
    retf
L_0ad1:
    pop es
    push cs
    push es
L_0ad4:
    TRR 0x0b, cx, cx
    jge short L_0ae4
    not bx
    not cx
    add bx, 1
    adc cx, 0
    jmp short L_0b13
L_0ae4:
    TRR 0x03, ax, bx
    jae short L_0aec
    add dx, 0x1000
L_0aec:
    TRR 0x8a, ch, cl
    mov cl, 4
    shl ch, cl
    TRR 0x02, dh, ch
    TRR 0x8a, ch, al
    shr ax, cl
    TRR 0x03, dx, ax
    TRR 0x8a, al, ch
    and ax, strict word 0xf
    retf
    db 0x07,0x0e,0x06,0x0b,0xc9,0x7d,0x0c,0xf7,0xd3,0xf7,0xd1,0x83,0xc3,0x01,0x83,0xd1,0x00,0xeb,0xd1
L_0b13:
    TRR 0x2b, ax, bx
    jae short L_0b1b
    sub dx, 0x1000
L_0b1b:
    TRR 0x8a, bh, cl
    mov cl, 4
    shl bh, cl
    TRR 0x32, bl, bl
    TRR 0x2b, dx, bx
    TRR 0x8a, ch, al
    shr ax, cl
    TRR 0x03, dx, ax
    TRR 0x8a, al, ch
    and ax, strict word 0xf
    retf
L_0b31:
    pop es
    push cs
    push es
    push di
    TRR 0x8b, di, cx
    TRR 0x8a, ch, dh
    mov cl, 4
    shl dx, cl
    shr ch, cl
    TRR 0x03, dx, ax
    adc ch, 0
    TRR 0x8b, ax, di
    shl di, cl
    shr ah, cl
    TRR 0x03, bx, di
    adc ah, 0
    TRR 0x2b, dx, bx
    TRR 0x1a, ch, ah
    TRR 0x8a, al, ch
    cbw
    xchg dx, ax
    pop di
    retf
L_0b59:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 4]
    TRR 0x0b, si, si
    jl short L_0b79
    cmp si, 0x58
    jle short L_0b6c
L_0b69:
    mov si, 0x57
L_0b6c:
    mov word [0x87e4], si
    mov al, byte [si - 0x781a]
    cbw
    TRR 0x8b, si, ax
    jmp short L_0b86
L_0b79:
    neg si
    cmp si, 0x23
    jg short L_0b69
    mov word [0x87e4], 0xffff
L_0b86:
    mov word [0x7f], si
    mov ax, 0xffff
    pop si
    pop bp
    ret 2
L_0b92:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 4]
    push si
    call L_0b59
    TRR 0x8b, ax, si
    pop si
    pop bp
    ret 2
L_0ba4:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x4400
    mov bx, word [bp + 6]
    int 0x21
    xchg dx, ax
    and ax, 0x80
    pop bp
    retf
L_0bb5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x22
    push si
    push di
    push es
    les di, [bp + 0xa]
    mov bx, word [bp + 8]
    cmp bx, 0x24
    ja short L_0c25
    cmp bl, 2
    jb short L_0c25
    mov ax, word [bp + 0xe]
    mov cx, word [bp + 0x10]
    TRR 0x0b, cx, cx
    jge short L_0bea
    cmp byte [bp + 6], 0
    je short L_0bea
    mov byte [es:di], 0x2d
    inc di
    neg cx
    neg ax
    sbb cx, 0
L_0bea:
    lea si, [bp - 0x22]
    jcxz L_0bff
L_0bef:
    xchg cx, ax
    TRR 0x2b, dx, dx
    div bx
    xchg cx, ax
    div bx
    mov byte [ss:si], dl
    inc si
    jcxz L_0c07
    jmp short L_0bef
L_0bff:
    TRR 0x2b, dx, dx
    div bx
    mov byte [ss:si], dl
    inc si
L_0c07:
    TRR 0x0b, ax, ax
    jne short L_0bff
    lea cx, [bp - 0x22]
    neg cx
    TRR 0x03, cx, si
    cld
L_0c13:
    dec si
    mov al, byte [ss:si]
    sub al, 0xa
    jae short L_0c1f
    add al, 0x3a
    jmp short L_0c22
L_0c1f:
    add al, byte [bp + 4]
L_0c22:
    stosb
    loop L_0c13
L_0c25:
    mov al, 0
    stosb
    pop es
    mov dx, word [bp + 0xc]
    mov ax, word [bp + 0xa]
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    ret 0xe
L_0c37:
    push bp
    TRR 0x8b, bp, sp
    TRR 0x33, ax, ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 4]
    mov ax, 0xa
    push ax
    mov al, 0
    push ax
    mov al, 0x61
    push ax
    call L_0bb5
    pop bp
    ret 6
L_0c57:
    push bp
    TRR 0x8b, bp, sp
    mov bx, word [bp + 6]
    shl bx, 1
    and word [bx - 0x7848], 0xfdff
    mov ah, 0x42
    mov al, byte [bp + 0xc]
    mov bx, word [bp + 6]
    mov cx, word [bp + 0xa]
    mov dx, word [bp + 8]
    int 0x21
    jb short L_0c79
    jmp short L_0c7e
L_0c79:
    push ax
    call L_0b59
    cwd
L_0c7e:
    pop bp
    retf
L_0c80:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ah, 0x39
    lds dx, [bp + 6]
    int 0x21
    pop ds
    jb short L_0c92
    TRR 0x33, ax, ax
    jmp short L_0c96
L_0c92:
    push ax
    call L_0b59
L_0c96:
    pop bp
    retf
L_0c98:
    push si
    xchg si, ax
    xchg dx, ax
    test ax, ax
    je short L_0ca1
    mul bx
L_0ca1:
    jcxz L_0ca8
    xchg cx, ax
    mul si
    TRR 0x03, ax, cx
L_0ca8:
    xchg si, ax
    mul bx
    TRR 0x03, dx, si
    pop si
    ret
L_0caf:
    push cx
    TRR 0x8a, ch, al
    mov cl, 4
    shr ax, cl
    TRR 0x03, dx, ax
    TRR 0x8a, al, ch
    TRR 0x8a, ah, bl
    shr bx, cl
    pop cx
    TRR 0x03, cx, bx
    TRR 0x8a, bl, ah
    and ax, strict word 0xf
    and bx, 0xf
    TRR 0x3b, dx, cx
    jne short L_0ccf
    TRR 0x3b, ax, bx
L_0ccf:
    ret
L_0cd0:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [bp + 6]
    mov word [0x8842], 0
    mov word [0x8840], ax
    pop bp
    retf
L_0ce1:
    mov cx, word [0x8842]
    mov bx, word [0x8840]
    mov dx, 0x15a
    mov ax, 0x4e35
    call L_0c98
    add ax, strict word 1
    adc dx, 0
    mov word [0x8842], dx
    mov word [0x8840], ax
    mov ax, word [0x8842]
    cwd
    and ax, 0x7fff
    retf
L_0d07:
    push bp
    TRR 0x8b, bp, sp
    mov bx, word [bp + 6]
    shl bx, 1
    test word [bx - 0x7848], 2
    je short L_0d1d
    mov ax, 5
    push ax
    jmp short L_0d31
L_0d1d:
    push ds
    mov ah, 0x3f
    mov bx, word [bp + 6]
    mov cx, word [bp + 0xc]
    lds dx, [bp + 8]
    int 0x21
    pop ds
    jb short L_0d30
    jmp short L_0d34
L_0d30:
    push ax
L_0d31:
    call L_0b59
L_0d34:
    pop bp
    retf
    db 0xb9,0x05,0x00,0x3b,0x0e,0xb6,0x87,0x73,0x38,0x8b,0xd9,0xd1,0xe3,0xc7,0x87,0xb8,0x87,0x00,0x00,0x8b,0xc1,0xba,0x14,0x00,0xf7,0xea,0x8b,0xd8,0xc6,0x87,0x2a,0x86,0xff,0x8b,0xc1,0xba,0x14,0x00,0xf7,0xea,0x05,0x26,0x86,0x50,0x8b,0xc1,0xba,0x14,0x00,0xf7,0xea,0x8b,0xd8,0x58,0x89,0x87,0x38,0x86,0x41,0x3b,0x0e,0xb6,0x87,0x72,0xc8,0xa0,0x2a,0x86,0x98,0x50,0x90,0x0e,0xe8,0x23,0xfe,0x59,0x0b,0xc0,0x75,0x06,0x81,0x26,0x28,0x86,0xff,0xfd,0xb8,0x00,0x02,0x50,0xf7,0x06,0x28,0x86,0x00,0x02,0x74,0x05,0xb8,0x01,0x00,0xeb,0x02,0x33,0xc0,0x50,0x33,0xc0,0x50,0x50,0x1e,0xb8,0x26,0x86,0x50,0x90,0x0e,0xe8,0x76,0x1d,0x83,0xc4,0x0c,0xa0,0x3e,0x86,0x98,0x50,0x90,0x0e,0xe8,0xe9,0xfd,0x59,0x0b,0xc0,0x75,0x06,0x81,0x26,0x3c,0x86,0xff,0xfd,0xb8,0x00,0x02,0x50,0xf7,0x06,0x3c,0x86,0x00,0x02,0x74,0x05,0xb8,0x02,0x00,0xeb,0x02,0x33,0xc0,0x50,0x33,0xc0,0x50,0x50,0x1e,0xb8,0x3a,0x86,0x50,0x90,0x0e,0xe8,0x3c,0x1d,0x83,0xc4,0x0c,0xc3
L_0dec:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 1
    push ax
    TRR 0x33, ax, ax
    push ax
    push ax
    push word [bp + 6]
    nop
    push cs
    call L_0c57
    add sp, 8
    pop bp
    retf
L_0e04:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 6]
    cmp dx, -1
    jne short L_0e14
    mov ax, 0xffff
    jmp short L_0e2e
L_0e14:
    TRR 0x8a, al, dl
    mov ah, 0
    TRR 0x8b, bx, ax
    test byte [bx - 0x7ae7], 4
    je short L_0e2a
    TRR 0x8a, al, dl
    mov ah, 0
    add ax, strict word 0x20
    jmp short L_0e2e
L_0e2a:
    TRR 0x8a, al, dl
    mov ah, 0
L_0e2e:
    pop bp
    retf
L_0e30:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 6]
    cmp dx, -1
    jne short L_0e40
    mov ax, 0xffff
    jmp short L_0e5a
L_0e40:
    TRR 0x8a, al, dl
    mov ah, 0
    TRR 0x8b, bx, ax
    test byte [bx - 0x7ae7], 8
    je short L_0e56
    TRR 0x8a, al, dl
    mov ah, 0
    add ax, strict word 0xffe0
    jmp short L_0e5a
L_0e56:
    TRR 0x8a, al, dl
    mov ah, 0
L_0e5a:
    pop bp
    retf
L_0e5c:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ah, 0x41
    lds dx, [bp + 6]
    int 0x21
    pop ds
    jb short L_0e6e
    TRR 0x33, ax, ax
    jmp short L_0e72
L_0e6e:
    push ax
    call L_0b59
L_0e72:
    pop bp
    retf
L_0e74:
    TRR 0x8a, al, dh
    call L_0e7b
    TRR 0x8a, al, dl
L_0e7b:
    aam 0x10
    xchg al, ah
    call L_0e84
    xchg al, ah
L_0e84:
    add al, 0x90
    daa
    adc al, 0x40
    daa
    stosb
    ret
L_0e8c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x96
    push si
    push di
    mov word [bp - 0x12], 0
    mov word [bp - 0x14], 0x50
    mov word [bp - 0x16], 0
    jmp short L_0ef0
L_0ea6:
    push di
    mov cx, 0xffff
    TRR 0x32, al, al
    repne scasb
    not cx
    dec cx
    pop di
    ret
L_0eb3:
    mov byte [ss:di], al
    inc di
    dec byte [bp - 0x14]
    jne short L_0eef
L_0ebc:
    push bx
    push cx
    push dx
    push es
    lea ax, [bp - 0x96]
    TRR 0x2b, di, ax
    push ss
    lea ax, [bp - 0x96]
    push ax
    push di
    push word [bp + 0xc]
    push word [bp + 0xa]
    db 0xff,0x56,0x0e   ; call word ptr [bp + 0xe]
    TRR 0x0b, ax, ax
    jne short L_0edf
    mov word [bp - 0x16], 1
L_0edf:
    mov word [bp - 0x14], 0x50
    add word [bp - 0x12], di
    lea di, [bp - 0x96]
    pop es
    pop dx
    pop cx
    pop bx
L_0eef:
    ret
L_0ef0:
    push es
    cld
    lea di, [bp - 0x96]
    mov word [bp - 4], di
    mov di, word [bp - 4]
    les si, [bp + 6]
L_0eff:
    es lodsb
    TRR 0x0a, al, al
    je short L_0f17
    cmp al, 0x25
    je short L_0f1a
L_0f09:
    mov byte [ss:di], al
    inc di
    dec byte [bp - 0x14]
    jg short L_0eff
    call L_0ebc
    jmp short L_0eff
L_0f17:
    jmp near L_12fa
L_0f1a:
    mov word [bp - 0x10], si
    es lodsb
    cmp al, 0x25
    je short L_0f09
    mov word [bp - 4], di
    TRR 0x33, cx, cx
    mov word [bp - 0xe], cx
    mov word [bp - 2], 0x20
    mov byte [bp - 0xb], cl
    mov word [bp - 8], 0xffff
    mov word [bp - 0xa], 0xffff
    jmp short L_0f41
    db 0x26,0xac
L_0f41:
    TRR 0x32, ah, ah
    TRR 0x8b, dx, ax
    TRR 0x8b, bx, ax
    sub bl, 0x20
    cmp bl, 0x60
    jae short L_0f62
    mov bl, byte [bx - 0x77b5]
    cmp bx, 0x17
    jbe short L_0f5b
    jmp near L_12e6
L_0f5b:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x1a,0x13   ; jmp word ptr cs:[bx + 0x131a]
L_0f62:
    jmp near L_12e6
    db 0x80,0xfd,0x00,0x77,0xf8,0x83,0x4e,0xfe,0x01,0xeb,0xcf,0x80,0xfd,0x00,0x77,0xed,0x83,0x4e,0xfe,0x02,0xeb,0xc4,0x80,0xfd,0x00,0x77,0xe2,0x80,0x7e,0xf5,0x2b,0x74,0x03,0x88,0x56,0xf5,0xeb,0xb4,0x83,0x66,0xfe,0xdf,0xeb,0x04,0x83,0x4e,0xfe,0x20,0xb5,0x05,0xeb,0xa6,0x80,0xfd,0x00,0x77,0x4d,0xf7,0x46,0xfe,0x02,0x00,0x75,0x29,0x83,0x4e,0xfe,0x08,0xb5,0x01,0xeb,0x92,0xe9,0x36,0x03,0x8b,0x7e,0x04,0x36,0x8b,0x05,0x83,0x46,0x04,0x02,0x80,0xfd,0x02,0x73,0x12,0x0b,0xc0,0x79,0x06,0xf7,0xd8,0x83,0x4e,0xfe,0x02,0x89,0x46,0xf8,0xb5,0x03,0xe9,0x6e,0xff,0x80,0xfd,0x04,0x75,0xd7,0x89,0x46,0xf6,0xfe,0xc5,0xe9,0x61,0xff,0x80,0xfd,0x04,0x73,0xca,0xb5,0x04,0xff,0x46,0xf6,0xe9,0x54,0xff,0x92,0x2c,0x30,0x98,0x80,0xfd,0x02,0x77,0x19,0xb5,0x02,0x87,0x46,0xf8,0x0b,0xc0,0x7c,0xd1,0xd1,0xe0,0x8b,0xd0,0xd1,0xe0,0xd1,0xe0,0x03,0xc2,0x01,0x46,0xf8,0xe9,0x32,0xff,0x80,0xfd,0x04,0x75,0x9b,0x87,0x46,0xf6,0x0b,0xc0,0x74,0xb5,0xd1,0xe0,0x8b,0xd0,0xd1,0xe0,0xd1,0xe0,0x03,0xc2,0x01,0x46,0xf6,0xe9,0x16,0xff,0x83,0x4e,0xfe,0x10,0xe9,0x65,0xff,0x81,0x4e,0xfe,0x00,0x01,0x83,0x66,0xfe,0xef,0xe9,0x59,0xff,0xb7,0x08,0xeb,0x0a,0xb7,0x0a,0xeb,0x0a,0xb7,0x10,0xb3,0xe9,0x02,0xda,0xc6,0x46,0xf5,0x00,0x88,0x56,0xfb,0x33,0xd2,0x88,0x56,0xfa,0x8b,0x7e,0x04,0x36,0x8b,0x05,0xeb,0x10,0xb7,0x0a,0xc6,0x46,0xfa,0x01,0x88,0x56,0xfb,0x8b,0x7e,0x04,0x36,0x8b,0x05,0x99,0x47,0x47,0x89,0x76,0x06,0xf7,0x46,0xfe,0x10,0x00,0x74,0x05,0x36,0x8b,0x15,0x47,0x47,0x89,0x7e,0x04,0x8d,0x7e,0xbb,0x0b,0xc0,0x75,0x0d,0x0b,0xd2,0x75,0x09,0x83,0x7e,0xf6,0x00,0x75,0x07,0xe9,0x63,0xfe,0x83,0x4e,0xfe,0x04,0x52,0x50,0x16,0x57,0x8a,0xc7,0x98,0x50,0x8a,0x46,0xfa,0x50,0x53,0xe8,0x0b,0xfb,0x16,0x07,0x8b,0x56,0xf6,0x0b,0xd2,0x7d,0x03,0xe9,0xf4,0x00,0xe9,0xff,0x00,0x88,0x56,0xfb,0x89,0x76,0x06,0x8d,0x7e,0xba,0x8b,0x5e,0x04,0x36,0xff,0x37,0x43,0x43,0x89,0x5e,0x04,0xf7,0x46,0xfe,0x20,0x00,0x74,0x10,0x36,0x8b,0x17,0x43,0x43,0x89,0x5e,0x04,0x16,0x07,0xe8,0x93,0xfd,0xb0,0x3a,0xaa,0x16,0x07,0x5a,0xe8,0x8a,0xfd,0x36,0xc6,0x05,0x00,0xc6,0x46,0xfa,0x00,0x83,0x66,0xfe,0xfb,0x8d,0x4e,0xba,0x2b,0xf9,0x87,0xcf,0x8b,0x56,0xf6,0x3b,0xd1,0x7f,0x02,0x8b,0xd1,0xe9,0xa1,0x00,0x89,0x76,0x06,0x88,0x56,0xfb,0x8b,0x7e,0x04,0x36,0x8b,0x05,0x83,0x46,0x04,0x02,0x16,0x07,0x8d,0x7e,0xbb,0x32,0xe4,0x36,0x89,0x05,0xb9,0x01,0x00,0xe9,0xc4,0x00,0x89,0x76,0x06,0x88,0x56,0xfb,0x8b,0x7e,0x04,0xf7,0x46,0xfe,0x20,0x00,0x75,0x0d,0x36,0x8b,0x3d,0x83,0x46,0x04,0x02,0x1e,0x07,0x0b,0xff,0xeb,0x0b,0x36,0xc4,0x3d,0x83,0x46,0x04,0x04,0x8c,0xc0,0x0b,0xc7,0x75,0x05,0x1e,0x07,0xbf,0x44,0x88,0xe8,0x4b,0xfd,0x3b,0x4e,0xf6,0x76,0x03,0x8b,0x4e,0xf6,0xe9,0x87,0x00,0x89,0x76,0x06,0x88,0x56,0xfb,0x8b,0x7e,0x04,0x8b,0x4e,0xf6,0x0b,0xc9,0x7d,0x03,0xb9,0x06,0x00,0x16,0x57,0x51,0x16,0x8d,0x5e,0xbb,0x53,0x52,0xb8,0x01,0x00,0x23,0x46,0xfe,0x50,0x8b,0x46,0xfe,0xa9,0x00,0x01,0x74,0x09,0xb8,0x08,0x00,0x83,0x46,0x04,0x0a,0xeb,0x07,0x83,0x46,0x04,0x08,0xb8,0x06,0x00,0x50,0xe8,0x44,0x0b,0x16,0x07,0x8d,0x7e,0xbb,0xf7,0x46,0xfe,0x08,0x00,0x74,0x18,0x8b,0x56,0xf8,0x0b,0xd2,0x7e,0x11,0xe8,0xeb,0xfc,0x26,0x80,0x3d,0x2d,0x75,0x01,0x49,0x2b,0xd1,0x7e,0x03,0x89,0x56,0xf2,0x26,0x80,0x3d,0x2d,0x74,0x0b,0x8a,0x46,0xf5,0x0a,0xc0,0x74,0x14,0x4f,0x26,0x88,0x05,0x83,0x7e,0xf2,0x00,0x7e,0x0a,0x8b,0x4e,0xf6,0x0b,0xc9,0x7d,0x03,0xff,0x4e,0xf2,0xe8,0xb9,0xfc,0x8b,0xf7,0x8b,0x7e,0xfc,0x8b,0x5e,0xf8,0xb8,0x05,0x00,0x23,0x46,0xfe,0x3d,0x05,0x00,0x75,0x13,0x8a,0x66,0xfb,0x80,0xfc,0x6f,0x75,0x0d,0x83,0x7e,0xf2,0x00,0x7f,0x05,0xc7,0x46,0xf2,0x01,0x00,0xeb,0x1b,0x80,0xfc,0x78,0x74,0x05,0x80,0xfc,0x58,0x75,0x11,0x83,0x4e,0xfe,0x40,0x4b,0x4b,0x83,0x6e,0xf2,0x02,0x7d,0x05,0xc7,0x46,0xf2,0x00,0x00,0x03,0x4e,0xf2,0xf7,0x46,0xfe,0x02,0x00,0x75,0x0c,0xeb,0x06,0xb0,0x20,0xe8,0x72,0xfc,0x4b,0x3b,0xd9,0x7f,0xf6,0xf7,0x46,0xfe,0x40,0x00,0x74,0x0b,0xb0,0x30,0xe8,0x61,0xfc,0x8a,0x46,0xfb,0xe8,0x5b,0xfc,0x8b,0x56,0xf2,0x0b,0xd2,0x7e,0x27,0x2b,0xca,0x2b,0xda,0x26,0x8a,0x04,0x3c,0x2d,0x74,0x08,0x3c,0x20,0x74,0x04,0x3c,0x2b,0x75,0x07,0x26,0xac,0xe8,0x3c,0xfc,0x49,0x4b,0x87,0xca,0xe3,0x07,0xb0,0x30,0xe8,0x31,0xfc,0xe2,0xf9,0x87,0xca,0xe3,0x12,0x2b,0xd9,0x26,0xac,0x36,0x88,0x05,0x47,0xfe,0x4e,0xec,0x7f,0x03,0xe8,0x24,0xfc,0xe2,0xf0,0x0b,0xdb,0x7e,0x09,0x8b,0xcb,0xb0,0x20,0xe8,0x0e,0xfc,0xe2,0xf9,0xe9,0x52,0xfc,0x89,0x76,0x06,0x8b,0x7e,0x04,0xf7,0x46,0xfe,0x20,0x00,0x75,0x0b,0x36,0x8b,0x3d,0x83,0x46,0x04,0x02,0x1e,0x07,0xeb,0x07,0x36,0xc4,0x3d,0x83,0x46,0x04,0x04,0xb8,0x50,0x00,0x2a,0x46,0xec,0x03,0x46,0xee,0x26,0x89,0x05,0xf7,0x46,0xfe,0x10,0x00,0x74,0x07,0x47,0x47,0x26,0xc7,0x05,0x00,0x00,0xe9,0x13,0xfc
L_12e6:
    mov si, word [bp - 0x10]
    mov es, word [bp + 8]
    mov di, word [bp - 4]
    mov al, 0x25
L_12f1:
    call L_0eb3
    es lodsb
    TRR 0x0a, al, al
    jne short L_12f1
L_12fa:
    cmp byte [bp - 0x14], 0x50
    jge short L_1303
    call L_0ebc
L_1303:
    pop es
    cmp word [bp - 0x16], 0
    je short L_130f
    mov ax, 0xffff
    jmp short L_1312
L_130f:
    mov ax, word [bp - 0x12]
L_1312:
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    ret 0xc
    db 0x7b,0x0f,0x65,0x0f,0xb0,0x0f,0x70,0x0f,0xde,0x0f,0xeb,0x0f,0x29,0x10,0x30,0x10,0x35,0x10,0x99,0x0f,0x5e,0x10,0x3c,0x10,0x40,0x10,0x44,0x10,0xb9,0x10,0x66,0x11,0x09,0x11,0x29,0x11,0xaa,0x12,0xe6,0x12,0xe6,0x12,0xe6,0x12,0x8b,0x0f,0x91,0x0f
L_134a:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [0x88b4]
    mov ah, 0
    mov dx, word [bp + 4]
    dec dx
    imul dx
    push ax
    mov ax, word [0x88b7]
    pop dx
    TRR 0x03, ax, dx
    mov dx, word [bp + 6]
    dec dx
    TRR 0x03, ax, dx
    shl ax, 1
    mov dx, word [0x88b9]
    pop bp
    ret 4
L_136f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov al, byte [0x88b6]
    mov ah, 0
    mov word [bp - 2], ax
    push ds
    mov cx, word [bp + 4]
    jcxz L_13df
    les di, [bp + 0xa]
    lds si, [bp + 6]
    cld
    TRR 0x3b, si, di
    jae short L_139a
    TRR 0x8b, ax, cx
    dec ax
    shl ax, 1
    TRR 0x03, si, ax
    TRR 0x03, di, ax
    std
L_139a:
    cmp word [bp - 2], 0
    jne short L_13a4
    rep movsw
    jmp short L_13df
L_13a4:
    mov dx, 0x3da
    mov ax, es
    mov bx, ds
    TRR 0x3b, ax, bx
    je short L_13c0
L_13af:
    cli
L_13b0:
    in al, dx
    ror al, 1
    jb short L_13b0
L_13b5:
    in al, dx
    ror al, 1
    jae short L_13b5
    movsw
    sti
    loop L_13af
    jmp short L_13df
L_13c0:
    cli
L_13c1:
    in al, dx
    ror al, 1
    jb short L_13c1
L_13c6:
    in al, dx
    ror al, 1
    jae short L_13c6
    lodsw
    sti
    TRR 0x8b, bx, ax
L_13cf:
    in al, dx
    ror al, 1
    jb short L_13cf
L_13d4:
    in al, dx
    ror al, 1
    jae short L_13d4
    TRR 0x8b, ax, bx
    stosw
    sti
    loop L_13c0
L_13df:
    cld
    pop ds
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    ret 0xa
L_13e9:
    mov al, 6
    push ax
    mov al, byte [0x88ac]
    push ax
    mov al, byte [0x88ad]
    push ax
    mov al, byte [0x88ae]
    push ax
    mov al, byte [0x88af]
    push ax
    mov al, 0
    push ax
    call L_1ec4
    mov dl, byte [0x88ac]
    mov dh, byte [0x88ad]
    mov ah, 2
    mov bh, 0
    call L_1453
    retf
L_1412:
    nop
    push cs
    call L_1b63
    retf
L_1418:
    push bp
    TRR 0x8b, bp, sp
    jmp short L_1435
L_141d:
    les bx, [bp + 4]
    inc word [bp + 4]
    mov al, byte [es:bx]
    les bx, [bp + 8]
    inc word [bp + 8]
    cmp al, byte [es:bx]
    je short L_1435
    TRR 0x33, ax, ax
    jmp short L_1441
L_1435:
    les bx, [bp + 4]
    cmp byte [es:bx], 0
    jne short L_141d
    mov ax, 1
L_1441:
    pop bp
    ret 8
L_1445:
    mov ah, 0x12
    mov bl, 0x10
    call L_1453
    TRR 0x8a, al, bl
    add al, 0xf0
    mov ah, 0
    ret
L_1453:
    push bp
    push ds
    push cx
    mov cx, 0x40
    mov ds, cx
    pop cx
    cmp ah, 0
    je short L_146a
    cmp ah, 0xf
    je short L_14bc
L_1466:
    int 0x10
    jmp short L_14d4
L_146a:
    cmp al, 3
    jne short L_1488
    mov ax, 0x1a00
    int 0x10
    cmp al, 0x1a
    je short L_147c
    and byte [0x87], 0xfe
L_147c:
    mov ah, 1
    mov cx, 0x607
    int 0x10
    mov ax, 3
    jmp short L_1466
L_1488:
    cmp al, 0x40
    jne short L_1466
    mov bl, 0x10
    mov ah, 0x12
    int 0x10
    cmp bl, 0x10
    je short L_14d4
    mov ax, 0x1112
    TRR 0x32, bl, bl
    int 0x10
    mov ax, 0x1200
    mov bl, 0x20
    int 0x10
    mov ax, 0x1a00
    int 0x10
    cmp al, 0x1a
    je short L_14d4
    or byte [0x87], 1
    mov ah, 1
    mov cx, 0x600
    int 0x10
    jmp short L_14d4
L_14bc:
    int 0x10
    cmp al, 3
    jne short L_14d4
    push ax
    call L_1445
    TRR 0x0a, al, al
    pop ax
    je short L_14d4
    cmp byte [0x84], 0x18
    je short L_14d4
    mov al, 0x40
L_14d4:
    pop ds
    pop bp
    ret
    db 0xb4,0x0f,0xe8,0x77,0xff,0x50,0xe8,0x14,0x00,0x59,0xb4,0x08,0xb7,0x00,0xe8,0x6b,0xff,0x80,0xe4,0x7f,0x88,0x26,0xb1,0x88,0x88,0x26,0xb0,0x88,0xc3
L_14f4:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 4]
    mov byte [0x88b2], al
    mov ah, 0xf
    call L_1453
    mov byte [0x88b4], ah
    cmp al, byte [0x88b2]
    je short L_1539
    mov al, byte [0x88b2]
    mov ah, 0
    call L_1453
    mov ah, 0xf
    call L_1453
    mov byte [0x88b2], al
    mov byte [0x88b4], ah
    cmp byte [0x88b2], 3
    jne short L_1539
    mov ax, 0x40
    mov es, ax
    cmp byte [es:0x84], 0x18
    jle short L_1539
    mov byte [0x88b2], 0x40
L_1539:
    cmp byte [0x88b2], 3
    jbe short L_1553
    cmp byte [0x88b2], 0x40
    jae short L_1553
    cmp byte [0x88b2], 7
    je short L_1553
    mov ax, 1
    jmp short L_1555
L_1553:
    TRR 0x33, ax, ax
L_1555:
    mov byte [0x88b5], al
    cmp byte [0x88b2], 0x40
    je short L_1563
    mov al, 0x19
    jmp short L_156e
L_1563:
    mov ax, 0x40
    mov es, ax
    mov al, byte [es:0x84]
    inc al
L_156e:
    mov byte [0x88b3], al
    cmp byte [0x88b2], 7
    je short L_1598
    mov ax, 0xf000
    mov dx, 0xffea
    push ax
    push dx
    push ds
    mov ax, 0x88bd
    push ax
    call L_1418
    TRR 0x0b, ax, ax
    jne short L_1598
    call L_1445
    TRR 0x0b, ax, ax
    jne short L_1598
    mov ax, 1
    jmp short L_159a
L_1598:
    TRR 0x33, ax, ax
L_159a:
    mov byte [0x88b6], al
    cmp byte [0x88b2], 7
    jne short L_15a9
    mov ax, 0xb000
    jmp short L_15ac
L_15a9:
    mov ax, 0xb800
L_15ac:
    mov word [0x88b9], ax
    mov word [0x88b7], 0
    mov al, 0
    mov byte [0x88ad], al
    mov byte [0x88ac], al
    mov al, byte [0x88b4]
    add al, 0xff
    mov byte [0x88ae], al
    mov al, byte [0x88b3]
    add al, 0xff
    mov byte [0x88af], al
    pop bp
    ret
L_15cf:
    mov dx, 0x88c4
    jmp short L_15d7
    db 0xba,0xc9,0x88
L_15d7:
    mov cx, 5
    mov ah, 0x40
    mov bx, 2
    int 0x21
    mov cx, 0x27
    mov dx, 0x88ce
    mov ah, 0x40
    int 0x21
    jmp near L_0249
    db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
L_15fa:
    cmp dx, word [cs:0x15ee]
    je short L_1638
    mov ds, dx
    mov ds, word [2]
    cmp word [2], 0
    je short L_1615
    mov word [cs:0x15f0], ds
    jmp short L_164d
L_1615:
    mov ax, ds
    cmp ax, word [cs:0x15ee]
    je short L_1633
    mov ax, word [8]
    mov word [cs:0x15f0], ax
    push ds
    TRR 0x33, ax, ax
    push ax
    call L_16ce
    mov ds, word [cs:0x15f4]
    jmp short L_1656
L_1633:
    mov dx, word [cs:0x15ee]
L_1638:
    mov word [cs:0x15ee], 0
    mov word [cs:0x15f0], 0
    mov word [cs:0x15f2], 0
L_164d:
    mov ds, word [cs:0x15f4]
    push dx
    TRR 0x33, ax, ax
    push ax
L_1656:
    call L_1a96
    add sp, 4
    ret
L_165d:
    mov ds, dx
    push ds
    mov es, word [2]
    mov word [2], 0
    mov word [8], es
    cmp dx, word [cs:0x15ee]
    je short L_16a3
    cmp word [es:2], 0
    jne short L_16a3
    mov ax, word [0]
    pop bx
    push es
    add word [es:0], ax
    mov cx, es
    TRR 0x03, dx, ax
    mov es, dx
    cmp word [es:2], 0
    jne short L_169c
    mov word [es:8], cx
    jmp short L_16a6
L_169c:
    mov word [es:2], cx
    jmp short L_16a6
L_16a3:
    call L_16f7
L_16a6:
    pop es
    mov ax, es
    add ax, word [es:0]
    mov ds, ax
    cmp word [2], 0
    je short L_16b8
    ret
L_16b8:
    mov ax, word [0]
    add word [es:0], ax
    mov ax, es
    mov bx, ds
    add bx, word [0]
    mov es, bx
    mov word [es:2], ax
L_16ce:
    mov bx, ds
    cmp bx, word [6]
    je short L_16ef
    mov es, word [6]
    mov ds, word [4]
    mov word [6], es
    mov word [es:4], ds
    mov word [cs:0x15f2], ds
    mov ds, bx
    ret
L_16ef:
    mov word [cs:0x15f2], 0
    ret
L_16f7:
    mov ax, word [cs:0x15f2]
    TRR 0x0b, ax, ax
    je short L_1720
    mov bx, ss
    pushf
    cli
    mov ss, ax
    mov es, word [ss:6]
    mov word [ss:6], ds
    mov word [4], ss
    mov ss, bx
    popf
    mov word [es:4], ds
    mov word [6], es
    ret
L_1720:
    mov word [cs:0x15f2], ds
    mov word [4], ds
    mov word [6], ds
    ret
L_172e:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov word [cs:0x15f4], ds
    mov dx, word [bp + 8]
    TRR 0x0b, dx, dx
    je short L_174e
    cmp dx, word [cs:0x15f0]
    jne short L_174b
    call L_15fa
    jmp short L_174e
L_174b:
    call L_165d
L_174e:
    mov ds, word [cs:0x15f4]
    pop di
    pop si
    pop bp
    retf
L_1757:
    push ax
    mov ds, word [cs:0x15f4]
    TRR 0x33, ax, ax
    push ax
    push ax
    call L_1ad5
    add sp, 4
    and ax, strict word 0xf
    je short L_1780
    mov dx, 0x10
    TRR 0x2b, dx, ax
    TRR 0x33, ax, ax
    mov ds, word [cs:0x15f4]
    push ax
    push dx
    call L_1ad5
    add sp, 4
L_1780:
    pop ax
    push ax
    TRR 0x33, bx, bx
    TRR 0x8a, bl, ah
    mov cl, 4
    shr bx, cl
    shl ax, cl
    mov ds, word [cs:0x15f4]
    push bx
    push ax
    call L_1ad5
    add sp, 4
    pop bx
    cmp ax, strict word 0xffff
    je short L_17b7
    mov word [cs:0x15ee], dx
    mov word [cs:0x15f0], dx
    mov ds, dx
    mov word [0], bx
    mov word [2], dx
    mov ax, 4
    ret
L_17b7:
    TRR 0x33, ax, ax
    cwd
    ret
L_17bb:
    push ax
    TRR 0x33, bx, bx
    TRR 0x8a, bl, ah
    mov cl, 4
    shr bx, cl
    shl ax, cl
    mov ds, word [cs:0x15f4]
    push bx
    push ax
    call L_1ad5
    add sp, 4
    pop bx
    cmp ax, strict word 0xffff
    je short L_1811
    and ax, strict word 0xf
    jne short L_17f6
L_17de:
    mov cx, word [cs:0x15f0]
    mov word [cs:0x15f0], dx
    mov ds, dx
    mov word [0], bx
    mov word [2], cx
    mov ax, 4
    ret
L_17f6:
    push bx
    push dx
    neg ax
    add ax, strict word 0x10
    TRR 0x33, bx, bx
    push bx
    push ax
    call L_1ad5
    add sp, 4
    pop dx
    pop bx
    cmp ax, strict word 0xffff
    je short L_1811
    inc dx
    jmp short L_17de
L_1811:
    TRR 0x33, ax, ax
    cwd
    ret
L_1815:
    TRR 0x8b, bx, dx
    sub word [0], ax
    add dx, word [0]
    mov ds, dx
    mov word [0], ax
    mov word [2], bx
    TRR 0x8b, bx, dx
    add bx, word [0]
    mov ds, bx
    mov word [2], dx
    mov ax, 4
    ret
L_1838:
    push bp
    TRR 0x8b, bp, sp
    TRR 0x33, dx, dx
    mov ax, word [bp + 6]
    jmp short L_184b
L_1842:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
L_184b:
    TRR 0x8b, cx, ax
    TRR 0x0b, cx, dx
    push si
    push di
    mov word [cs:0x15f4], ds
    je short L_18b6
    add ax, strict word 0x13
    adc dx, 0
    jb short L_18a1
    test dx, 0xfff0
    jne short L_18a1
    mov cl, 4
    shr ax, cl
    shl dx, cl
    TRR 0x0a, ah, dl
    mov dx, word [cs:0x15ee]
    TRR 0x0b, dx, dx
    je short L_1897
    mov dx, word [cs:0x15f2]
    TRR 0x0b, dx, dx
    je short L_1892
    TRR 0x8b, bx, dx
L_1882:
    mov ds, dx
    cmp word [0], ax
    jae short L_18a6
    mov dx, word [6]
    TRR 0x3b, dx, bx
    jne short L_1882
L_1892:
    call L_17bb
    jmp short L_18b6
L_1897:
    call L_1757
    jmp short L_18b6
L_189c:
    call L_1815
    jmp short L_18b6
L_18a1:
    TRR 0x33, ax, ax
    cwd
    jmp short L_18b6
L_18a6:
    ja short L_189c
    call L_16ce
    mov bx, word [8]
    mov word [2], bx
    mov ax, 4
L_18b6:
    mov ds, word [cs:0x15f4]
    pop di
    pop si
    pop bp
    retf
L_18bf:
    push bx
    mov si, word [cs:0x15f6]
    push si
    mov si, word [cs:0x15f8]
    push si
    push cs
    call L_1842
    add sp, 4
    TRR 0x0b, dx, dx
    jne short L_18d9
    pop bx
    ret
L_18d9:
    pop ds
    mov es, dx
    push es
    push ds
    push bx
    mov dx, word [0]
    cld
    dec dx
    mov di, 4
    TRR 0x8b, si, di
    mov cx, 6
    rep movsw
    TRR 0x0b, dx, dx
    je short L_192a
    mov ax, es
    inc ax
    mov es, ax
    mov ax, ds
    inc ax
    mov ds, ax
L_18fd:
    TRR 0x33, di, di
    TRR 0x8b, si, di
    TRR 0x8b, cx, dx
    cmp cx, 0x1000
    jbe short L_190c
    mov cx, 0x1000
L_190c:
    shl cx, 1
    shl cx, 1
    shl cx, 1
    rep movsw
    sub dx, 0x1000
    jbe short L_192a
    mov ax, es
    add ax, 0x1000
    mov es, ax
    mov ax, ds
    add ax, 0x1000
    mov ds, ax
    jmp short L_18fd
L_192a:
    mov ds, word [cs:0x15f4]
    push cs
    call L_172e
    add sp, 4
    pop dx
    mov ax, 4
    ret
L_193b:
    cmp bx, word [cs:0x15f0]
    je short L_1987
    TRR 0x8b, di, bx
    TRR 0x03, di, ax
    mov es, di
    TRR 0x8b, si, cx
    TRR 0x2b, si, ax
    mov word [es:0], si
    mov word [es:2], bx
    push es
    push ax
    mov es, bx
    mov word [es:0], ax
    TRR 0x8b, dx, bx
    TRR 0x03, dx, cx
    mov es, dx
    cmp word [es:2], 0
    je short L_1973
    mov word [es:2], di
    jmp short L_1978
L_1973:
    mov word [es:8], di
L_1978:
    TRR 0x8b, si, bx
    push cs
    call L_172e
    add sp, 4
    TRR 0x8b, dx, si
    mov ax, 4
    ret
L_1987:
    push bx
    mov es, bx
    mov word [es:0], ax
    TRR 0x03, bx, ax
    push bx
    TRR 0x33, ax, ax
    push ax
    call L_1a96
    add sp, 4
    pop dx
    mov ax, 4
    ret
L_199f:
    push bp
    TRR 0x8b, bp, sp
    TRR 0x33, dx, dx
    jmp short L_19ac
L_19a6:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 0xc]
L_19ac:
    mov ax, word [bp + 0xa]
    mov bx, word [bp + 8]
    push si
    push di
    mov word [cs:0x15f4], ds
    mov word [cs:0x15f6], dx
    mov word [cs:0x15f8], ax
    TRR 0x0b, bx, bx
    je short L_1a00
    TRR 0x8b, cx, ax
    TRR 0x0b, cx, dx
    je short L_1a0b
    add ax, strict word 0x13
    adc dx, 0
    jb short L_1a14
    test dx, 0xfff0
    jne short L_1a14
    mov cl, 4
    shr ax, cl
    shl dx, cl
    TRR 0x0a, ah, dl
    mov es, bx
    mov cx, word [es:0]
    TRR 0x3b, cx, ax
    jb short L_19fb
    ja short L_19f6
    TRR 0x8b, dx, bx
    mov ax, 4
    jmp short L_1a17
L_19f6:
    call L_193b
    jmp short L_1a17
L_19fb:
    call L_18bf
    jmp short L_1a17
L_1a00:
    push dx
    push ax
    push cs
    call L_1842
    add sp, 4
    jmp short L_1a17
L_1a0b:
    push bx
    push ax
    push cs
    call L_172e
    add sp, 4
L_1a14:
    TRR 0x33, ax, ax
    cwd
L_1a17:
    mov ds, word [cs:0x15f4]
    pop di
    pop si
    pop bp
    retf
L_1a20:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    inc si
    sub si, word [0x7b]
    add si, 0x3f
    mov cl, 6
    shr si, cl
    cmp si, word [0x88f6]
    jne short L_1a4b
L_1a39:
    mov ax, word [bp + 6]
    mov dx, word [bp + 4]
    mov word [0x8d], ax
    mov word [0x8b], dx
    mov ax, 1
    jmp short L_1a91
L_1a4b:
    mov cl, 6
    shl si, cl
    mov dx, word [0x91]
    TRR 0x8b, ax, si
    add ax, word [0x7b]
    TRR 0x3b, ax, dx
    jbe short L_1a63
    TRR 0x8b, si, dx
    sub si, word [0x7b]
L_1a63:
    push si
    push word [0x7b]
    nop
    push cs
    call L_2157
    pop cx
    pop cx
    TRR 0x8b, dx, ax
    cmp dx, -1
    jne short L_1a81
    TRR 0x8b, ax, si
    mov cl, 6
    shr ax, cl
    mov word [0x88f6], ax
    jmp short L_1a39
L_1a81:
    mov ax, word [0x7b]
    TRR 0x03, ax, dx
    mov word [0x91], ax
    mov word [0x8f], 0
    TRR 0x33, ax, ax
L_1a91:
    pop si
    pop bp
    ret 4
L_1a96:
    push bp
    TRR 0x8b, bp, sp
    mov cx, word [0x89]
    mov bx, word [0x87]
    mov dx, word [bp + 6]
    mov ax, word [bp + 4]
    call L_0caf
    jb short L_1acc
    mov cx, word [0x91]
    mov bx, word [0x8f]
    mov dx, word [bp + 6]
    mov ax, word [bp + 4]
    call L_0caf
    ja short L_1acc
    push word [bp + 6]
    push word [bp + 4]
    call L_1a20
    TRR 0x0b, ax, ax
    jne short L_1ad1
L_1acc:
    mov ax, 0xffff
    jmp short L_1ad3
L_1ad1:
    TRR 0x33, ax, ax
L_1ad3:
    pop bp
    ret
L_1ad5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    mov ax, word [0x8d]
    TRR 0x33, dx, dx
    mov cl, 4
    call L_0a6f
    add ax, word [0x8b]
    adc dx, 0
    add ax, word [bp + 4]
    adc dx, word [bp + 6]
    cmp dx, 0xf
    jl short L_1b06
    jg short L_1afe
    cmp ax, strict word 0xffff
    jbe short L_1b06
L_1afe:
    mov dx, 0xffff
    mov ax, 0xffff
    jmp short L_1b5f
L_1b06:
    mov dx, word [0x8d]
    mov ax, word [0x8b]
    mov cx, word [bp + 6]
    mov bx, word [bp + 4]
    call L_0ad1
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov cx, word [0x89]
    mov bx, word [0x87]
    mov dx, word [bp - 2]
    call L_0caf
    jb short L_1afe
    mov cx, word [0x91]
    mov bx, word [0x8f]
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    call L_0caf
    ja short L_1afe
    mov ax, word [0x8d]
    mov dx, word [0x8b]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    push word [bp - 2]
    push word [bp - 4]
    call L_1a20
    TRR 0x0b, ax, ax
    je short L_1afe
    mov dx, word [bp - 6]
    mov ax, word [bp - 8]
L_1b5f:
    TRR 0x8b, sp, bp
    pop bp
    ret
L_1b63:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov word [bp - 2], 0
    mov word [bp - 4], 0
    mov dx, word [0x91]
    mov ax, word [0x8f]
    mov cx, word [0x8d]
    mov bx, word [0x8b]
    call L_0b31
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    cmp word [bp - 2], 0
    jb short L_1ba1
    ja short L_1b99
    cmp word [bp - 4], 0x10
    jbe short L_1ba1
L_1b99:
    sub word [bp - 4], 0x10
    sbb word [bp - 2], 0
L_1ba1:
    and word [bp - 4], 0xfff0
    and word [bp - 2], 0xffff
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    TRR 0x8b, sp, bp
    pop bp
    retf
L_1bb3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    mov si, word [bp + 8]
    push di
    push si
    push word [bp + 0xa]
    push word [bp + 0xc]
    call L_1e5f
    TRR 0x0b, ax, ax
    jne short L_1bd4
    TRR 0x33, ax, ax
    jmp short L_1c03
L_1bd4:
    mov ax, word [bp + 0xa]
    TRR 0x2b, ax, di
    inc ax
    mov word [bp - 2], ax
    jmp short L_1bfb
L_1bdf:
    push word [bp + 0x10]
    push word [bp + 0xe]
    push di
    push si
    call L_134a
    push dx
    push ax
    push word [bp - 2]
    call L_1e23
    mov ax, word [bp - 2]
    shl ax, 1
    add word [bp + 0xe], ax
    inc si
L_1bfb:
    cmp si, word [bp + 0xc]
    jle short L_1bdf
    mov ax, 1
L_1c03:
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_1c09:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    mov ax, word [bp + 0xa]
    TRR 0x2b, ax, di
    inc ax
    mov word [bp - 2], ax
    mov si, word [bp + 8]
    jmp short L_1c3e
L_1c22:
    push di
    push si
    call L_134a
    push dx
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    push word [bp - 2]
    call L_1e23
    mov ax, word [bp - 2]
    shl ax, 1
    add word [bp + 0xe], ax
    inc si
L_1c3e:
    cmp si, word [bp + 0xc]
    jle short L_1c22
    mov ax, 1
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_1c4c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov si, word [bp + 8]
    mov di, word [bp + 0xc]
    push word [bp + 6]
    push si
    push word [bp + 0xa]
    push di
    call L_1e5f
    TRR 0x0b, ax, ax
    je short L_1c8c
    push word [bp + 0xe]
    push word [bp + 0x10]
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    mov dx, word [bp + 0xe]
    TRR 0x03, dx, ax
    push dx
    TRR 0x8b, ax, di
    TRR 0x2b, ax, si
    mov dx, word [bp + 0x10]
    TRR 0x03, dx, ax
    push dx
    call L_1e5f
    TRR 0x0b, ax, ax
    jne short L_1c90
L_1c8c:
    TRR 0x33, ax, ax
    jmp short L_1ce3
L_1c90:
    TRR 0x8b, dx, si
    mov word [bp - 2], di
    mov word [bp - 4], 1
    cmp si, word [bp + 0x10]
    jge short L_1ca9
    TRR 0x8b, dx, di
    mov word [bp - 2], si
    mov word [bp - 4], 0xffff
L_1ca9:
    TRR 0x8b, di, dx
    jmp short L_1cd6
L_1cad:
    push word [bp + 0xe]
    TRR 0x8b, ax, di
    TRR 0x2b, ax, si
    mov dx, word [bp + 0x10]
    TRR 0x03, dx, ax
    push dx
    call L_134a
    push dx
    push ax
    push word [bp + 6]
    push di
    call L_134a
    push dx
    push ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    inc ax
    push ax
    call L_1e23
    add di, word [bp - 4]
L_1cd6:
    mov ax, word [bp - 2]
    add ax, word [bp - 4]
    TRR 0x3b, ax, di
    jne short L_1cad
    mov ax, 1
L_1ce3:
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_1ce9:
    db 0xff,0x26,0x0e,0x89   ; jmp word ptr [0x890e]
L_1ced:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, word [bp + 4]
    shr ax, 1
    TRR 0x8b, cx, ax
    mov al, byte [0x88b4]
    mov ah, 0
    push ax
    TRR 0x8b, ax, cx
    TRR 0x33, dx, dx
    pop bx
    div bx
    TRR 0x8a, bl, al
    mov ah, 0
    mov dl, byte [0x88b4]
    mov dh, 0
    imul dx
    TRR 0x8a, dl, cl
    TRR 0x2a, dl, al
    mov byte [bp - 1], dl
    TRR 0x8a, ah, bl
    mov al, byte [bp - 1]
    TRR 0x8b, sp, bp
    pop bp
    ret 4
L_1d25:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 8]
    mov dx, word [es:bx]
    les bx, [bp + 4]
    cmp dx, word [es:bx]
    je short L_1d43
    mov bh, 0
    mov ah, 2
    call L_1453
    les bx, [bp + 4]
    mov word [es:bx], dx
L_1d43:
    inc dl
    cmp dl, byte [0x88b4]
    jb short L_1d4f
    inc dh
    mov dl, 0
L_1d4f:
    les bx, [bp + 8]
    mov word [es:bx], dx
    pop bp
    ret 8
L_1d59:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    mov di, word [bp + 4]
    call L_2173
    mov word [bp - 8], ax
    mov word [bp - 6], ax
    mov ax, word [bp + 0xc]
    cmp ax, word [0x88b9]
    jne short L_1d7b
    mov ax, 1
    jmp short L_1d7d
L_1d7b:
    TRR 0x33, ax, ax
L_1d7d:
    mov word [bp - 0xa], ax
    TRR 0x0b, ax, ax
    je short L_1d90
    push word [bp + 0xc]
    push word [bp + 0xa]
    call L_1ced
    mov word [bp - 2], ax
L_1d90:
    mov ax, word [bp + 8]
    cmp ax, word [0x88b9]
    jne short L_1d9e
    mov ax, 1
    jmp short L_1da0
L_1d9e:
    TRR 0x33, ax, ax
L_1da0:
    mov word [bp - 0xc], ax
    TRR 0x0b, ax, ax
    je short L_1e0a
    push word [bp + 8]
    push word [bp + 6]
    call L_1ced
    mov word [bp - 4], ax
    jmp short L_1e0a
L_1db5:
    cmp word [bp - 0xc], 0
    je short L_1dd3
    push ss
    lea ax, [bp - 4]
    push ax
    push ss
    lea ax, [bp - 6]
    push ax
    call L_1d25
    mov bh, 0
    mov ah, 8
    call L_1453
    TRR 0x8b, si, ax
    jmp short L_1ddd
L_1dd3:
    les bx, [bp + 6]
    mov si, word [es:bx]
    add word [bp + 6], 2
L_1ddd:
    cmp word [bp - 0xa], 0
    je short L_1e00
    push ss
    lea ax, [bp - 2]
    push ax
    push ss
    lea ax, [bp - 6]
    push ax
    call L_1d25
    TRR 0x8b, ax, si
    TRR 0x8a, bl, ah
    mov cx, 1
    mov bh, 0
    mov ah, 9
    call L_1453
    jmp short L_1e0a
L_1e00:
    les bx, [bp + 0xa]
    mov word [es:bx], si
    add word [bp + 0xa], 2
L_1e0a:
    TRR 0x8b, ax, di
    dec di
    TRR 0x0b, ax, ax
    jne short L_1db5
    mov dx, word [bp - 8]
    mov bh, 0
    mov ah, 2
    call L_1453
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    ret 0xa
L_1e23:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 4]
    mov al, byte [0x88b5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1e4b
    cmp word [0x88bb], 0
    je short L_1e4b
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push dx
    call L_136f
    jmp short L_1e5b
L_1e4b:
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push dx
    call L_1d59
L_1e5b:
    pop bp
    ret 0xa
L_1e5f:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov bx, word [bp + 0xa]
    mov si, word [bp + 8]
    mov di, word [bp + 6]
    mov al, byte [0x88b4]
    mov ah, 0
    TRR 0x8b, cx, ax
    mov al, byte [0x88b3]
    mov ah, 0
    TRR 0x8b, dx, ax
    TRR 0x3b, bx, cx
    ja short L_1e9a
    TRR 0x3b, di, cx
    ja short L_1e9a
    TRR 0x3b, bx, di
    jg short L_1e9a
    TRR 0x3b, si, dx
    ja short L_1e9a
    cmp word [bp + 4], dx
    ja short L_1e9a
    cmp si, word [bp + 4]
    jg short L_1e9a
    mov ax, 1
    jmp short L_1e9c
L_1e9a:
    TRR 0x33, ax, ax
L_1e9c:
    pop di
    pop si
    pop bp
    ret 8
L_1ea2:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 6]
    mov ch, byte [0x88b0]
    mov cl, 0x20
    jmp short L_1ebb
L_1eb0:
    les bx, [bp + 8]
    mov word [es:bx], cx
    add word [bp + 8], 2
    inc dx
L_1ebb:
    cmp dx, word [bp + 4]
    jle short L_1eb0
    pop bp
    ret 8
L_1ec4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa0
    mov al, byte [0x88b5]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1ed7
    jmp near L_2011
L_1ed7:
    cmp word [0x88bb], 0
    jne short L_1ee1
    jmp near L_2011
L_1ee1:
    cmp byte [bp + 4], 1
    je short L_1eea
    jmp near L_2011
L_1eea:
    inc byte [bp + 0xc]
    inc byte [bp + 0xa]
    inc byte [bp + 8]
    inc byte [bp + 6]
    cmp byte [bp + 0xe], 6
    je short L_1eff
    jmp near L_1f90
L_1eff:
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    inc ax
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    nop
    push cs
    call L_1c4c
    add sp, 0xc
    push ss
    lea ax, [bp - 0xa0]
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    nop
    push cs
    call L_1bb3
    add sp, 0xc
    push ss
    lea ax, [bp - 0xa0]
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    call L_1ea2
    push ss
    lea ax, [bp - 0xa0]
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    mov al, byte [bp + 6]
L_1f7c:
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    nop
    push cs
    call L_1c09
    add sp, 0xc
    jmp near L_202a
L_1f90:
    mov al, byte [bp + 0xa]
    mov ah, 0
    inc ax
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    dec ax
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    nop
    push cs
    call L_1c4c
    add sp, 0xc
    push ss
    lea ax, [bp - 0xa0]
    push ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    nop
    push cs
    call L_1bb3
    add sp, 0xc
    push ss
    lea ax, [bp - 0xa0]
    push ax
    mov al, byte [bp + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    call L_1ea2
    push ss
    lea ax, [bp - 0xa0]
    push ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    mov al, byte [bp + 0xa]
    jmp near L_1f7c
L_2011:
    mov bh, byte [0x88b0]
    mov ah, byte [bp + 0xe]
    mov al, byte [bp + 4]
    mov ch, byte [bp + 0xa]
    mov cl, byte [bp + 0xc]
    mov dh, byte [bp + 6]
    mov dl, byte [bp + 8]
    call L_1453
L_202a:
    TRR 0x8b, sp, bp
    pop bp
    ret 0xc
    db 0x00,0x00,0x8f,0x06,0xfe,0x88,0x8f,0x06,0x00,0x89,0x8f,0x06,0x02,0x89,0x2e,0x8c,0x1e,0x30,0x20,0x89,0x36,0x04,0x89,0x89,0x3e,0x06,0x89,0xfc,0x8e,0x06,0x7b,0x00,0xbe,0x80,0x00,0x32,0xe4,0x26,0xac,0x40,0x8c,0xc5,0x87,0xd6,0x93,0x8b,0x36,0x75,0x00,0x46,0x46,0xb9,0x01,0x00,0x80,0x3e,0x7d,0x00,0x03,0x72,0x11,0x8e,0x06,0x77,0x00,0x8b,0xfe,0xb1,0x7f,0x32,0xc0,0xf2,0xae,0xe3,0x6e,0x80,0xf1,0x7f,0x50,0x8b,0xc1,0x03,0xc3,0x40,0x25,0xfe,0xff,0x8b,0xfc,0x2b,0xf8,0x72,0x5c,0x8b,0xe7,0x06,0x1f,0x16,0x07,0x51,0x49,0xf3,0xa4,0x32,0xc0,0xaa,0x8e,0xdd,0x87,0xf2,0x87,0xd9,0x8b,0xc3,0x8b,0xd0,0x43,0xe8,0x19,0x00,0x77,0x07,0x72,0x42,0xe8,0x12,0x00,0x77,0xf9,0x3c,0x20,0x74,0x08,0x3c,0x0d,0x74,0x04,0x3c,0x09,0x75,0xe8,0x32,0xc0,0xeb,0xe4,0x0b,0xc0,0x74,0x07,0x42,0xaa,0x0a,0xc0,0x75,0x01,0x43,0x86,0xe0,0x32,0xc0,0xf9,0xe3,0x15,0xac,0x49,0x2c,0x22,0x74,0x0f,0x04,0x22,0x3c,0x5c,0x75,0x07,0x80,0x3c,0x22,0x75,0x02,0xac,0x49,0x0b,0xf6,0xc3,0x90,0x90,0xe9,0x5b,0xe1,0x59,0x03,0xca,0x2e,0x8e,0x1e,0x30,0x20,0x89,0x1e,0xf8,0x88,0x43,0x03,0xdb,0x03,0xdb,0x8b,0xf4,0x8b,0xec,0x2b,0xeb,0x72,0xe2,0x8b,0xe5,0x89,0x2e,0xfa,0x88,0x8c,0x16,0xfc,0x88,0xe3,0x11,0x89,0x76,0x00,0x8c,0x56,0x02,0x83,0xc5,0x04,0x36,0xac,0x0a,0xc0,0xe0,0xfa,0x74,0xed,0x33,0xc0,0x89,0x46,0x00,0x89,0x46,0x02,0x2e,0x8e,0x1e,0x30,0x20,0x8b,0x36,0x04,0x89,0x8b,0x3e,0x06,0x89,0xff,0x36,0x02,0x89,0xff,0x36,0x00,0x89,0xa1,0xf8,0x88,0xa3,0x6b,0x00,0xa1,0xfc,0x88,0xa3,0x6f,0x00,0xa1,0xfa,0x88,0xa3,0x6d,0x00,0xff,0x26,0xfe,0x88
L_2157:
    push bp
    TRR 0x8b, bp, sp
    mov ah, 0x4a
    mov bx, word [bp + 8]
    mov es, word [bp + 6]
    int 0x21
    jb short L_216b
    mov ax, 0xffff
    jmp short L_2171
L_216b:
    push bx
    push ax
    call L_0b59
    pop ax
L_2171:
    pop bp
    retf
L_2173:
    mov ah, 3
    mov bh, 0
    call L_1453
    TRR 0x8b, ax, dx
    ret
    db 0xe8,0xf3,0xff,0xb4,0x00,0x8a,0x16,0xac,0x88,0xb6,0x00,0x2b,0xc2,0x40,0xcb,0xe8,0xe4,0xff,0xb1,0x08,0xd3,0xe8,0xb4,0x00,0x8a,0x16,0xad,0x88,0xb6,0x00,0x2b,0xc2,0x40,0xcb
L_219f:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push es
    push bp
    les si, [bp + 6]
    cld
    TRR 0x2b, ax, ax
    cwd
    mov cx, 0xa
    mov bh, 0
    mov di, 0x8519
L_21b5:
    mov bl, byte [es:si]
    inc si
    test byte [bx + di], 1
    jne short L_21b5
    mov bp, 0
    cmp bl, 0x2b
    je short L_21cc
    cmp bl, 0x2d
    jne short L_21d0
    inc bp
L_21cc:
    mov bl, byte [es:si]
    inc si
L_21d0:
    cmp bl, 0x39
    ja short L_2204
    sub bl, 0x30
    jb short L_2204
    mul cx
    TRR 0x03, ax, bx
    TRR 0x12, dl, dh
    je short L_21cc
    jmp short L_21f6
L_21e4:
    TRR 0x8b, di, dx
    mov cx, 0xa
    mul cx
    xchg di, ax
    xchg cx, dx
    mul dx
    xchg dx, ax
    xchg di, ax
    TRR 0x03, ax, bx
    TRR 0x13, dx, cx
L_21f6:
    mov bl, byte [es:si]
    inc si
    cmp bl, 0x39
    ja short L_2204
    sub bl, 0x30
    jae short L_21e4
L_2204:
    dec bp
    jl short L_220e
    neg dx
    neg ax
    sbb dx, 0
L_220e:
    pop bp
    pop es
    pop di
    pop si
    pop bp
    retf
L_2214:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_219f
    pop cx
    pop cx
    pop bp
    retf
L_2225:
    push bp
    TRR 0x8b, bp, sp
    mov ah, 0x3e
    mov bx, word [bp + 6]
    int 0x21
    jb short L_223d
    shl bx, 1
    mov word [bx - 0x7848], 0
    TRR 0x33, ax, ax
    jmp short L_2241
L_223d:
    push ax
    call L_0b59
L_2241:
    pop bp
    retf
L_2243:
    push bp
    TRR 0x8b, bp, sp
    push si
    push ds
    mov ah, byte [bp + 6]
    mov cx, word [bp + 8]
    lds dx, [bp + 0xa]
    int 0x21
    pop ds
    jb short L_2267
    TRR 0x8b, si, ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, word [bp + 4]
    mov word [bx - 0x7848], ax
    TRR 0x8b, ax, si
    jmp short L_226b
L_2267:
    push ax
    call L_0b59
L_226b:
    pop si
    pop bp
    ret 0xa
L_2270:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xa]
    mov al, 0x3c
    push ax
    mov ax, 0x8004
    push ax
    call L_2243
    pop bp
    retf
L_2288:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xa]
    mov al, 0x5a
    push ax
    mov ax, word [0x87e0]
    or ax, strict word 4
    push ax
    call L_2243
    pop bp
    retf
L_22a3:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xa]
    mov al, 0x5b
    push ax
    mov ax, word [0x87e0]
    or ax, strict word 4
    push ax
    call L_2243
    pop bp
    retf
L_22be:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_22d2
    nop
    push cs
    call L_23cc
    jmp near L_2386
L_22d2:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x12]
    cmp ax, word [bp + 6]
    je short L_22e4
L_22de:
    mov ax, 0xffff
    jmp near L_2388
L_22e4:
    les bx, [bp + 6]
    cmp word [es:bx], 0
    jl short L_233e
    test word [es:bx + 2], 8
    jne short L_230d
    mov ax, word [es:bx + 0xe]
    mov dx, word [bp + 6]
    add dx, 5
    cmp ax, word [bp + 8]
    je short L_2307
    jmp near L_2386
L_2307:
    cmp word [es:bx + 0xc], dx
    jne short L_2386
L_230d:
    les bx, [bp + 6]
    mov word [es:bx], 0
    mov ax, word [es:bx + 0xe]
    mov dx, word [bp + 6]
    add dx, 5
    cmp ax, word [bp + 8]
    jne short L_2386
    cmp word [es:bx + 0xc], dx
    jne short L_2386
    mov ax, word [es:bx + 0xa]
    mov dx, word [es:bx + 8]
    mov word [es:bx + 0xe], ax
    mov word [es:bx + 0xc], dx
    jmp short L_2386
    db 0xeb,0x48
L_233e:
    les bx, [bp + 6]
    mov ax, word [es:bx + 6]
    add ax, word [es:bx]
    inc ax
    TRR 0x8b, si, ax
    sub word [es:bx], si
    push ax
    mov ax, word [es:bx + 0xa]
    mov dx, word [es:bx + 8]
    mov word [es:bx + 0xe], ax
    mov word [es:bx + 0xc], dx
    push ax
    push dx
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_2e59
    add sp, 8
    TRR 0x3b, ax, si
    je short L_2386
    les bx, [bp + 6]
    test word [es:bx + 2], 0x200
    jne short L_2386
    or word [es:bx + 2], 0x10
    jmp near L_22de
L_2386:
    TRR 0x33, ax, ax
L_2388:
    pop si
    pop bp
    retf
L_238b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, 0x4201
    mov bx, word [bp + 6]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    int 0x21
    jb short L_23c3
    push dx
    push ax
    mov ax, 0x4202
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    int 0x21
    mov word [bp - 4], ax
    mov word [bp - 2], dx
    pop dx
    pop cx
    jb short L_23c3
    mov ax, 0x4200
    int 0x21
    jb short L_23c3
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    jmp short L_23c8
L_23c3:
    push ax
    call L_0b59
    cwd
L_23c8:
    TRR 0x8b, sp, bp
    pop bp
    retf
L_23cc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    TRR 0x33, di, di
    mov si, word [0x87b6]
    mov word [bp - 2], ds
    mov word [bp - 4], 0x8626
    jmp short L_23ff
L_23e4:
    les bx, [bp - 4]
    test word [es:bx + 2], 3
    je short L_23fb
    push word [bp - 2]
    push bx
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    inc di
L_23fb:
    add word [bp - 4], 0x14
L_23ff:
    TRR 0x8b, ax, si
    dec si
    TRR 0x0b, ax, ax
    jne short L_23e4
    TRR 0x8b, ax, di
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_240e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    les bx, [bp + 4]
    cmp word [es:bx], 0
    jge short L_242a
    mov cx, word [es:bx + 6]
    add cx, word [es:bx]
    inc cx
    TRR 0x8b, si, cx
    jmp short L_2439
L_242a:
    les bx, [bp + 4]
    mov ax, word [es:bx]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    TRR 0x8b, cx, ax
    TRR 0x8b, si, ax
L_2439:
    les bx, [bp + 4]
    test word [es:bx + 2], 0x40
    jne short L_2487
    les bx, [bp + 4]
    mov ax, word [es:bx + 0xe]
    mov dx, word [es:bx + 0xc]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    cmp word [es:bx], 0
    jge short L_2480
    jmp short L_246a
L_245d:
    dec word [bp - 4]
    les bx, [bp - 4]
    cmp byte [es:bx], 0xa
    jne short L_246a
    inc si
L_246a:
    TRR 0x8b, ax, cx
    dec cx
    TRR 0x0b, ax, ax
    jne short L_245d
    jmp short L_2487
L_2473:
    les bx, [bp - 4]
    inc word [bp - 4]
    cmp byte [es:bx], 0xa
    jne short L_2480
    inc si
L_2480:
    TRR 0x8b, ax, cx
    dec cx
    TRR 0x0b, ax, ax
    jne short L_2473
L_2487:
    TRR 0x8b, ax, si
    pop si
    TRR 0x8b, sp, bp
    pop bp
    ret 4
L_2490:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 0xe]
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    TRR 0x0b, ax, ax
    je short L_24ad
    mov ax, 0xffff
    jmp short L_250d
L_24ad:
    cmp si, 1
    jne short L_24c9
    les bx, [bp + 6]
    cmp word [es:bx], 0
    jle short L_24c9
    push word [bp + 8]
    push bx
    call L_240e
    cwd
    sub word [bp + 0xa], ax
    sbb word [bp + 0xc], dx
L_24c9:
    les bx, [bp + 6]
    and word [es:bx + 2], 0xfe5f
    mov word [es:bx], 0
    mov ax, word [es:bx + 0xa]
    mov dx, word [es:bx + 8]
    mov word [es:bx + 0xe], ax
    mov word [es:bx + 0xc], dx
    push si
    push word [bp + 0xc]
    push word [bp + 0xa]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_0c57
    add sp, 8
    cmp dx, -1
    jne short L_250b
    cmp ax, strict word 0xffff
    jne short L_250b
    mov ax, 0xffff
    jmp short L_250d
L_250b:
    TRR 0x33, ax, ax
L_250d:
    pop si
    pop bp
    retf
L_2510:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_0dec
    pop cx
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    cmp dx, -1
    jne short L_2535
    cmp ax, strict word 0xffff
    je short L_255e
L_2535:
    les bx, [bp + 6]
    cmp word [es:bx], 0
    jge short L_254e
    push word [bp + 8]
    push bx
    call L_240e
    cwd
    add word [bp - 4], ax
    adc word [bp - 2], dx
    jmp short L_255e
L_254e:
    push word [bp + 8]
    push word [bp + 6]
    call L_240e
    cwd
    sub word [bp - 4], ax
    sbb word [bp - 2], dx
L_255e:
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    TRR 0x8b, sp, bp
    pop bp
    retf
L_2568:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x44
    push si
    mov si, word [bp + 0xa]
    nop
    push cs
    call L_0988
    add al, 0x41
    mov byte [bp - 0x44], al
    mov byte [bp - 0x43], 0x3a
    mov byte [bp - 0x42], 0x5c
    push ss
    lea ax, [bp - 0x41]
    push ax
    TRR 0x33, ax, ax
    push ax
    nop
    push cs
    call L_096b
    add sp, 6
    cmp ax, strict word 0xffff
    jne short L_259f
L_2599:
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_25f1
L_259f:
    push ss
    lea ax, [bp - 0x44]
    push ax
    nop
    push cs
    call L_2d9b
    pop cx
    pop cx
    TRR 0x3b, ax, si
    jb short L_25b7
    mov word [0x7f], 0x22
    jmp short L_2599
L_25b7:
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_25d8
    push si
    nop
    push cs
    call L_1838
    pop cx
    mov word [bp + 8], dx
    mov word [bp + 6], ax
    TRR 0x0b, ax, dx
    jne short L_25d8
    mov word [0x7f], 8
    jmp short L_2599
L_25d8:
    push ss
    lea ax, [bp - 0x44]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_2d31
    add sp, 8
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
L_25f1:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_25f6:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    mov ax, word [bp + 0xe]
    TRR 0x8b, cx, ax
    jcxz L_2617
    lds si, [bp + 6]
    les di, [bp + 0xa]
    cld
    repe cmpsb
    mov al, byte [si - 1]
    TRR 0x32, ah, ah
    mov cl, byte [es:di - 1]
    TRR 0x32, ch, ch
L_2617:
    pop ds
    TRR 0x2b, ax, cx
    pop di
    pop si
    pop bp
    retf
L_261e:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov dx, ds
    les di, [bp + 6]
    lds si, [bp + 0xa]
    mov cx, word [bp + 0xe]
    shr cx, 1
    cld
    rep movsw
    jae short L_2636
    movsb
L_2636:
    mov ds, dx
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop di
    pop si
    pop bp
    retf
L_2642:
    push bp
    TRR 0x8b, bp, sp
    push di
    les di, [bp + 6]
    mov cx, word [bp + 0xa]
    mov al, byte [bp + 0xc]
    TRR 0x8a, ah, al
    cld
    test di, 1
    je short L_265c
    jcxz L_2663
    stosb
    dec cx
L_265c:
    shr cx, 1
    rep stosw
    jae short L_2663
    stosb
L_2663:
    pop di
    pop bp
    retf
L_2666:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 0xa]
    push ax
    push word [bp + 0xc]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_2642
    add sp, 8
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop bp
    retf
L_2685:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    mov cx, word [bp + 0xc]
    mov bx, word [bp + 0xa]
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    call L_0caf
    jae short L_26a2
    std
    mov ax, 1
    jmp short L_26a5
L_26a2:
    cld
    TRR 0x33, ax, ax
L_26a5:
    lds si, [bp + 6]
    les di, [bp + 0xa]
    mov cx, word [bp + 0xe]
    TRR 0x0b, ax, ax
    je short L_26b8
    TRR 0x03, si, cx
    dec si
    TRR 0x03, di, cx
    dec di
L_26b8:
    test di, 1
    je short L_26c2
    jcxz L_26d1
    movsb
    dec cx
L_26c2:
    TRR 0x2b, si, ax
    TRR 0x2b, di, ax
    shr cx, 1
    rep movsw
    jae short L_26d1
    TRR 0x03, si, ax
    TRR 0x03, di, ax
    movsb
L_26d1:
    cld
    pop ds
    pop di
    pop si
    pop bp
    retf
L_26d7:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 0xe]
    push word [bp + 8]
    push word [bp + 6]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_2685
    add sp, 0xa
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop bp
    retf
L_26f8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, 1
    mov cx, word [bp + 0xa]
    test cx, 2
    jne short L_2713
    mov al, 2
    test cx, 4
    jne short L_2713
    mov al, 0
L_2713:
    push ds
    lds dx, [bp + 6]
    mov cl, 0xf0
    and cl, byte [bp + 0xa]
    TRR 0x0a, al, cl
    mov ah, 0x3d
    int 0x21
    pop ds
    jb short L_273f
    mov word [bp - 2], ax
    mov ax, word [bp + 0xa]
    and ax, 0xb8ff
    or ax, 0x8000
    mov bx, word [bp - 2]
    shl bx, 1
    mov word [bx - 0x7848], ax
    mov ax, word [bp - 2]
    jmp short L_2743
L_273f:
    push ax
    call L_0b59
L_2743:
    TRR 0x8b, sp, bp
    pop bp
    retf
L_2747:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x2925
    push ax
    push ds
    mov ax, 0x863a
    push ax
    push word [bp + 8]
    push word [bp + 6]
    lea ax, [bp + 0xa]
    push ax
    call L_0e8c
    pop bp
    retf
L_2762:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 8]
    dec word [es:bx]
    push word [bp + 0xa]
    push bx
    mov al, byte [bp + 6]
    cbw
    push ax
    nop
    push cs
    call L_277e
    add sp, 6
    pop bp
    retf
L_277e:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov al, byte [bp + 6]
    mov byte [0x9498], al
    les bx, [bp + 8]
    cmp word [es:bx], -1
    jge short L_27e5
    inc word [es:bx]
    mov ax, word [es:bx + 0xe]
    mov si, word [es:bx + 0xc]
    inc word [es:bx + 0xc]
    mov dl, byte [0x9498]
    mov es, ax
    mov byte [es:si], dl
    mov es, word [bp + 0xa]
    test word [es:bx + 2], 8
    jne short L_27b7
    jmp near L_2909
L_27b7:
    cmp byte [0x9498], 0xa
    je short L_27c8
    cmp byte [0x9498], 0xd
    je short L_27c8
    jmp near L_2909
L_27c8:
    push word [bp + 0xa]
    push word [bp + 8]
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    TRR 0x0b, ax, ax
    jne short L_27dc
    jmp near L_2909
L_27dc:
    mov ax, 0xffff
    jmp near L_290e
    db 0xe9,0x24,0x01
L_27e5:
    les bx, [bp + 8]
    test word [es:bx + 2], 0x90
    jne short L_27f8
    test word [es:bx + 2], 2
    jne short L_2802
L_27f8:
    les bx, [bp + 8]
    or word [es:bx + 2], 0x10
    jmp short L_27dc
L_2802:
    les bx, [bp + 8]
    or word [es:bx + 2], 0x100
    cmp word [es:bx + 6], 0
    je short L_2881
    cmp word [es:bx], 0
    je short L_2827
    push word [bp + 0xa]
    push bx
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    TRR 0x0b, ax, ax
    jne short L_27dc
L_2827:
    les bx, [bp + 8]
    mov ax, word [es:bx + 6]
    neg ax
    mov word [es:bx], ax
    mov ax, word [es:bx + 0xe]
    mov si, word [es:bx + 0xc]
    inc word [es:bx + 0xc]
    mov dl, byte [0x9498]
    mov es, ax
    mov byte [es:si], dl
    mov es, word [bp + 0xa]
    test word [es:bx + 2], 8
    jne short L_2856
    jmp near L_2909
L_2856:
    cmp byte [0x9498], 0xa
    je short L_2867
    cmp byte [0x9498], 0xd
    je short L_2867
    jmp near L_2909
L_2867:
    push word [bp + 0xa]
    push word [bp + 8]
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    TRR 0x0b, ax, ax
    jne short L_287b
    jmp near L_2909
L_287b:
    jmp near L_27dc
    db 0xe9,0x88,0x00
L_2881:
    les bx, [bp + 8]
    mov al, byte [es:bx + 4]
    cbw
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx - 0x7848], 0x800
    je short L_28ae
    mov ax, 2
    push ax
    TRR 0x33, ax, ax
    push ax
    push ax
    mov bx, word [bp + 8]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_0c57
    add sp, 8
L_28ae:
    cmp byte [0x9498], 0xa
    jne short L_28dc
    les bx, [bp + 8]
    test word [es:bx + 2], 0x40
    jne short L_28dc
    mov ax, 1
    push ax
    push ds
    mov ax, 0x8908
    push ax
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_2fa8
    add sp, 8
    cmp ax, strict word 1
    jne short L_28fb
L_28dc:
    mov ax, 1
    push ax
    push ds
    mov ax, 0x9498
    push ax
    les bx, [bp + 8]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_2fa8
    add sp, 8
    cmp ax, strict word 1
    je short L_2909
L_28fb:
    les bx, [bp + 8]
    test word [es:bx + 2], 0x200
    jne short L_2909
    jmp near L_27f8
L_2909:
    mov al, byte [0x9498]
    mov ah, 0
L_290e:
    pop si
    pop bp
    retf
L_2911:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ax, 0x863a
    push ax
    push word [bp + 6]
    push cs
    call L_277e
    add sp, 6
    pop bp
    retf
L_2925:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 8]
    mov word [bp - 2], di
    les bx, [bp + 4]
    test word [es:bx + 2], 8
    je short L_296c
    jmp short L_2962
L_2940:
    push word [bp + 6]
    push word [bp + 4]
    les bx, [bp + 0xa]
    inc word [bp + 0xa]
    mov al, byte [es:bx]
    cbw
    push ax
    push cs
    call L_277e
    add sp, 6
    cmp ax, strict word 0xffff
    jne short L_2962
L_295d:
    TRR 0x33, ax, ax
    jmp near L_2b1c
L_2962:
    TRR 0x8b, ax, di
    dec di
    TRR 0x0b, ax, ax
    jne short L_2940
    jmp near L_2b19
L_296c:
    les bx, [bp + 4]
    test word [es:bx + 2], 0x40
    jne short L_297a
    jmp near L_2a9e
L_297a:
    cmp word [es:bx + 6], 0
    jne short L_2984
    jmp near L_2a4d
L_2984:
    cmp word [es:bx + 6], di
    jae short L_29f1
    cmp word [es:bx], 0
    je short L_299f
    push word [bp + 6]
    push bx
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    TRR 0x0b, ax, ax
    jne short L_295d
L_299f:
    les bx, [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx - 0x7848], 0x800
    je short L_29cc
    mov ax, 2
    push ax
    TRR 0x33, ax, ax
    push ax
    push ax
    mov bx, word [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_0c57
    add sp, 8
L_29cc:
    push di
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_2fa8
    add sp, 8
    TRR 0x3b, ax, di
    jb short L_29eb
    jmp near L_2b19
L_29eb:
    jmp near L_295d
    db 0xe9,0x28,0x01
L_29f1:
    les bx, [bp + 4]
    mov ax, word [es:bx]
    TRR 0x03, ax, di
    jl short L_2a21
    cmp word [es:bx], 0
    jne short L_2a0d
    mov ax, 0xffff
    sub ax, word [es:bx + 6]
    mov word [es:bx], ax
    jmp short L_2a21
L_2a0d:
    push word [bp + 6]
    push word [bp + 4]
    nop
    push cs
    call L_22be
    pop cx
    pop cx
    TRR 0x0b, ax, ax
    je short L_2a21
    jmp near L_295d
L_2a21:
    push di
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 4]
    push word [es:bx + 0xe]
    push word [es:bx + 0xc]
    nop
    push cs
    call L_261e
    add sp, 0xa
    les bx, [bp + 4]
    mov ax, word [es:bx]
    TRR 0x03, ax, di
    mov word [es:bx], ax
    add word [es:bx + 0xc], di
    jmp near L_2b19
L_2a4d:
    les bx, [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx - 0x7848], 0x800
    je short L_2a7a
    mov ax, 2
    push ax
    TRR 0x33, ax, ax
    push ax
    push ax
    mov bx, word [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_0c57
    add sp, 8
L_2a7a:
    push di
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_2fa8
    add sp, 8
    TRR 0x3b, ax, di
    jb short L_2a99
    jmp near L_2b19
L_2a99:
    jmp near L_295d
    db 0xeb,0x7b
L_2a9e:
    les bx, [bp + 4]
    cmp word [es:bx + 6], 0
    je short L_2afa
    jmp short L_2af1
L_2aaa:
    les bx, [bp + 4]
    inc word [es:bx]
    jge short L_2ad2
    mov ax, word [es:bx + 0xe]
    mov si, word [es:bx + 0xc]
    inc word [es:bx + 0xc]
    les bx, [bp + 0xa]
    inc word [bp + 0xa]
    mov dl, byte [es:bx]
    mov es, ax
    mov byte [es:si], dl
    TRR 0x8a, al, dl
    mov ah, 0
    jmp short L_2ae9
L_2ad2:
    push word [bp + 6]
    push word [bp + 4]
    les bx, [bp + 0xa]
    inc word [bp + 0xa]
    mov al, byte [es:bx]
    push ax
    push cs
    call L_2762
    add sp, 6
L_2ae9:
    cmp ax, strict word 0xffff
    jne short L_2af1
    jmp near L_295d
L_2af1:
    TRR 0x8b, ax, di
    dec di
    TRR 0x0b, ax, ax
    jne short L_2aaa
    jmp short L_2b19
L_2afa:
    push di
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 4]
    mov al, byte [es:bx + 4]
    cbw
    push ax
    nop
    push cs
    call L_2e59
    add sp, 8
    TRR 0x3b, ax, di
    jae short L_2b19
    jmp near L_295d
L_2b19:
    mov ax, word [bp - 2]
L_2b1c:
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    ret 0xa
L_2b24:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 0xe]
    mov si, word [bp + 0x10]
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x12]
    cmp ax, word [bp + 6]
    jne short L_2b46
    cmp di, 2
    jg short L_2b46
    cmp si, 0x7fff
    jbe short L_2b4c
L_2b46:
    mov ax, 0xffff
    jmp near L_2c3b
L_2b4c:
    cmp word [0x890c], 0
    jne short L_2b62
    cmp word [bp + 6], 0x863a
    jne short L_2b62
    mov word [0x890c], 1
    jmp short L_2b76
L_2b62:
    cmp word [0x890a], 0
    jne short L_2b76
    cmp word [bp + 6], 0x8626
    jne short L_2b76
    mov word [0x890a], 1
L_2b76:
    les bx, [bp + 6]
    cmp word [es:bx], 0
    je short L_2b93
    mov ax, 1
    push ax
    TRR 0x33, ax, ax
    push ax
    push ax
    push word [bp + 8]
    push bx
    nop
    push cs
    call L_2490
    add sp, 0xa
L_2b93:
    les bx, [bp + 6]
    test word [es:bx + 2], 4
    je short L_2bad
    push word [es:bx + 0xa]
    push word [es:bx + 8]
    nop
    push cs
    call L_172e
    pop cx
    pop cx
L_2bad:
    les bx, [bp + 6]
    and word [es:bx + 2], 0xfff3
    mov word [es:bx + 6], 0
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 5
    mov word [es:bx + 0xa], ax
    mov word [es:bx + 8], dx
    mov word [es:bx + 0xe], ax
    mov word [es:bx + 0xc], dx
    cmp di, 2
    je short L_2c39
    TRR 0x0b, si, si
    jbe short L_2c39
    mov word [0x861c], 0   ; [reloc]
    mov word [0x861a], 0x2fe4
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    jne short L_2c12
    push si
    nop
    push cs
    call L_1838
    pop cx
    mov word [bp + 0xc], dx
    mov word [bp + 0xa], ax
    TRR 0x0b, ax, dx
    jne short L_2c05
    jmp near L_2b46
L_2c05:
    les bx, [bp + 6]
    or word [es:bx + 2], 4
    jmp short L_2c12
    db 0xe9,0x34,0xff
L_2c12:
    les bx, [bp + 6]
    mov ax, word [bp + 0xc]
    mov dx, word [bp + 0xa]
    mov word [es:bx + 0xe], ax
    mov word [es:bx + 0xc], dx
    mov word [es:bx + 0xa], ax
    mov word [es:bx + 8], dx
    mov word [es:bx + 6], si
    cmp di, 1
    jne short L_2c39
    or word [es:bx + 2], 8
L_2c39:
    TRR 0x33, ax, ax
L_2c3b:
    pop di
    pop si
    pop bp
    retf
L_2c3f:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 8]
    push si
    push word [bp + 0xc]
    push word [bp + 0xa]
    les bx, [bp + 4]
    push word [es:bx + 2]
    push word [es:bx]
    nop
    push cs
    call L_261e
    add sp, 0xa
    les bx, [bp + 4]
    add word [es:bx], si
    push bx
    push es
    mov es, word [es:bx + 2]
    mov ax, es
    pop es
    pop bx
    mov bx, word [es:bx]
    mov es, ax
    mov byte [es:bx], 0
    TRR 0x8b, ax, si
    pop si
    pop bp
    ret 0xa
L_2c7f:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov byte [es:bx], 0
    mov ax, 0x2c3f
    push ax
    push ss
    lea ax, [bp + 6]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    lea ax, [bp + 0xe]
    push ax
    call L_0e8c
    pop bp
    retf
L_2ca1:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    mov byte [es:bx], 0
    mov ax, 0x2c3f
    push ax
    push ss
    lea ax, [bp + 6]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 0xe]
    call L_0e8c
    pop bp
    retf
L_2cc2:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    cld
    push ds
    les di, [bp + 6]
    TRR 0x8b, dx, di
    TRR 0x32, al, al
    mov cx, 0xffff
    repne scasb
    push es
    lea si, [di - 1]
    les di, [bp + 0xa]
    mov cx, 0xffff
    repne scasb
    not cx
    TRR 0x2b, di, cx
    push es
    pop ds
    pop es
    xchg di, si
    test si, 1
    je short L_2cf2
    movsb
    dec cx
L_2cf2:
    shr cx, 1
    rep movsw
    jae short L_2cf9
    movsb
L_2cf9:
    xchg dx, ax
    mov dx, es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_2d01:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov dx, ds
    cld
    TRR 0x33, ax, ax
    TRR 0x8b, bx, ax
    les di, [bp + 0xa]
    TRR 0x8b, si, di
    TRR 0x32, al, al
    mov cx, 0xffff
    repne scasb
    not cx
    TRR 0x8b, di, si
    lds si, [bp + 6]
    repe cmpsb
    mov al, byte [si - 1]
    mov bl, byte [es:di - 1]
    TRR 0x2b, ax, bx
    mov ds, dx
    pop di
    pop si
    pop bp
    retf
L_2d31:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    cld
    les di, [bp + 0xa]
    TRR 0x8b, si, di
    TRR 0x32, al, al
    mov cx, 0xffff
    repne scasb
    not cx
    push ds
    mov ax, es
    mov ds, ax
    les di, [bp + 6]
    rep movsb
    pop ds
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop di
    pop si
    pop bp
    retf
L_2d5a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov dx, ds
    cld
    lds si, [bp + 6]
    les di, [bp + 0xa]
    TRR 0x33, ax, ax
    TRR 0x8b, bx, ax
    mov cx, 0x617a
L_2d6f:
    lodsb
    mov bl, byte [es:di]
    TRR 0x0a, al, al
    je short L_2d93
    scasb
    je short L_2d6f
    TRR 0x3a, al, ch
    jb short L_2d84
    TRR 0x3a, al, cl
    ja short L_2d84
    sub al, 0x20
L_2d84:
    TRR 0x3a, bl, ch
    jb short L_2d8f
    TRR 0x3a, bl, cl
    ja short L_2d8f
    sub bl, 0x20
L_2d8f:
    TRR 0x3a, al, bl
    je short L_2d6f
L_2d93:
    TRR 0x2b, ax, bx
    mov ds, dx
    pop di
    pop si
    pop bp
    retf
L_2d9b:
    push bp
    TRR 0x8b, bp, sp
    push di
    les di, [bp + 6]
    TRR 0x33, ax, ax
    cmp ax, word [bp + 8]
    jne short L_2dad
    TRR 0x3b, ax, di
    je short L_2db7
L_2dad:
    cld
    mov cx, 0xffff
    repne scasb
    xchg cx, ax
    not ax
    dec ax
L_2db7:
    pop di
    pop bp
    retf
L_2dba:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    cld
    les di, [bp + 0xa]
    TRR 0x8b, si, di
    TRR 0x32, al, al
    mov bx, word [bp + 0xe]
    TRR 0x8b, cx, bx
    repne scasb
    TRR 0x2b, bx, cx
    push ds
    mov di, es
    mov ds, di
    les di, [bp + 6]
    xchg bx, cx
    rep movsb
    TRR 0x8b, cx, bx
    rep stosb
    pop ds
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop di
    pop si
    pop bp
    retf
L_2deb:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2e03
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp short L_2e55
L_2e03:
    push ds
    cld
    les di, [bp + 6]
    push es
    TRR 0x8b, bx, di
    TRR 0x33, ax, ax
    mov cx, 0xffff
    repne scasb
    not cx
    xchg dx, cx
    les di, [bp + 0xa]
    push es
    TRR 0x8b, bp, di
    TRR 0x33, ax, ax
    mov cx, 0xffff
    repne scasb
    inc cx
    not cx
    pop ds
    pop es
L_2e28:
    TRR 0x8b, si, bp
    lodsb
    xchg bx, di
    xchg dx, cx
    repne scasb
    TRR 0x8b, bx, di
    jne short L_2e39
    TRR 0x3b, cx, dx
    jae short L_2e42
L_2e39:
    TRR 0x33, bx, bx
    mov es, bx
    mov bx, 1
    jmp short L_2e4f
L_2e42:
    xchg dx, cx
    jcxz L_2e4f
    TRR 0x8b, ax, cx
    dec cx
    repe cmpsb
    TRR 0x8b, cx, ax
    jne short L_2e28
L_2e4f:
    pop ds
    TRR 0x8b, ax, bx
    dec ax
    mov dx, es
L_2e55:
    pop di
    pop si
    pop bp
    retf
L_2e59:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x8e
    push si
    push di
    mov di, word [bp + 6]
    cmp di, word [0x87b6]
    jb short L_2e75
    mov ax, 6
    push ax
    call L_0b59
    jmp near L_2fa2
L_2e75:
    mov ax, word [bp + 0xc]
    inc ax
    cmp ax, strict word 2
    jae short L_2e83
    TRR 0x33, ax, ax
    jmp near L_2fa2
L_2e83:
    TRR 0x8b, bx, di
    shl bx, 1
    test word [bx - 0x7848], 0x800
    je short L_2ea0
    mov ax, 2
    push ax
    TRR 0x33, ax, ax
    push ax
    push ax
    push di
    nop
    push cs
    call L_0c57
    add sp, 8
L_2ea0:
    TRR 0x8b, bx, di
    shl bx, 1
    test word [bx - 0x7848], 0x4000
    jne short L_2ec1
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push di
    nop
    push cs
    call L_2fa8
    add sp, 8
    jmp near L_2fa2
L_2ec1:
    TRR 0x8b, bx, di
    shl bx, 1
    and word [bx - 0x7848], 0xfdff
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 8]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    mov ax, word [bp + 0xc]
    mov word [bp - 6], ax
    jmp short L_2f54
L_2edf:
    dec word [bp - 6]
    les bx, [bp - 0xc]
    inc word [bp - 0xc]
    mov al, byte [es:bx]
    mov byte [bp - 7], al
    cmp al, 0xa
    jne short L_2efc
    les bx, [bp - 4]
    mov byte [es:bx], 0xd
    inc word [bp - 4]
L_2efc:
    les bx, [bp - 4]
    mov al, byte [bp - 7]
    mov byte [es:bx], al
    inc word [bp - 4]
    lea ax, [bp - 0x8e]
    mov dx, word [bp - 4]
    TRR 0x33, bx, bx
    TRR 0x2b, dx, ax
    sbb bx, 0
    TRR 0x0b, bx, bx
    jl short L_2f5e
    jne short L_2f22
    cmp dx, 0x80
    jb short L_2f5e
L_2f22:
    lea ax, [bp - 0x8e]
    mov si, word [bp - 4]
    TRR 0x33, dx, dx
    TRR 0x2b, si, ax
    sbb dx, 0
    push si
    push ss
    push ax
    push di
    nop
    push cs
    call L_2fa8
    add sp, 8
    TRR 0x8b, dx, ax
    TRR 0x3b, ax, si
    je short L_2f54
    cmp dx, -1
    jne short L_2f4c
L_2f47:
    mov ax, 0xffff
    jmp short L_2f9d
L_2f4c:
    mov ax, word [bp + 0xc]
    sub ax, word [bp - 6]
    jmp short L_2f99
L_2f54:
    lea ax, [bp - 0x8e]
    mov word [bp - 2], ss
    mov word [bp - 4], ax
L_2f5e:
    cmp word [bp - 6], 0
    je short L_2f67
    jmp near L_2edf
L_2f67:
    lea ax, [bp - 0x8e]
    mov si, word [bp - 4]
    TRR 0x33, dx, dx
    TRR 0x2b, si, ax
    sbb dx, 0
    TRR 0x8b, ax, si
    TRR 0x0b, ax, ax
    jbe short L_2f9f
    push si
    push ss
    lea ax, [bp - 0x8e]
    push ax
    push di
    nop
    push cs
    call L_2fa8
    add sp, 8
    TRR 0x8b, dx, ax
    TRR 0x3b, ax, si
    je short L_2f9f
    cmp dx, -1
    je short L_2f47
    mov ax, word [bp + 0xc]
L_2f99:
    TRR 0x03, ax, dx
    TRR 0x2b, ax, si
L_2f9d:
    jmp short L_2fa2
L_2f9f:
    mov ax, word [bp + 0xc]
L_2fa2:
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_2fa8:
    push bp
    TRR 0x8b, bp, sp
    mov bx, word [bp + 6]
    shl bx, 1
    test word [bx - 0x7848], 1
    je short L_2fbe
    mov ax, 5
    push ax
    jmp short L_2fdf
L_2fbe:
    push ds
    mov ah, 0x40
    mov bx, word [bp + 6]
    mov cx, word [bp + 0xc]
    lds dx, [bp + 8]
    int 0x21
    pop ds
    jb short L_2fde
    push ax
    mov bx, word [bp + 6]
    shl bx, 1
    or word [bx - 0x7848], 0x1000
    pop ax
    jmp short L_2fe2
L_2fde:
    push ax
L_2fdf:
    call L_0b59
L_2fe2:
    pop bp
    retf
L_2fe4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, 4
    mov word [bp - 2], ds
    mov word [bp - 4], 0x8626
    jmp short L_3013
L_2ff8:
    les bx, [bp - 4]
    test word [es:bx + 2], 3
    je short L_300e
    push word [bp - 2]
    push bx
    nop
    push cs
    call L_22be
    pop cx
    pop cx
L_300e:
    dec si
    add word [bp - 4], 0x14
L_3013:
    TRR 0x0b, si, si
    jne short L_2ff8
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
