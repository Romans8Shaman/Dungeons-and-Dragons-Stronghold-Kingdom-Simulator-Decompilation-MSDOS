; reconstructed from STRONG.EXE flat seg 1e00 (3094 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    TRR 0x8b, bx, ax
    mov cl, 4
    shr bx, cl
    TRR 0x03, dx, bx
    and ax, strict word 0xf
    pop bp
    retf
L_0016:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov ax, word [bp + 6]
    int 0x10
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop ds
    pop es
    pop bp
    retf
L_0030:
    push bp
    TRR 0x8b, bp, sp
    TRR 0x32, ah, ah
    int 0x16
    pop bp
    retf
L_0039:
    push bp
    TRR 0x8b, bp, sp
    mov ah, 1
    int 0x16
    mov ax, 0
    je short L_0048
    mov ax, 1
L_0048:
    pop bp
    retf
L_004a:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    mov ax, 3
    int 0x33
    TRR 0x8b, ax, bx
    and ax, strict word 7
    pop di
    pop es
    pop bp
    retf
L_005d:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push es
    push ds
    mov ax, word [bp + 8]
    xchg al, ah
    TRR 0x8b, si, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, si, ax
    add si, word [bp + 6]
    TRR 0x8b, di, si
    mov cx, word [bp + 0xc]
    sub cx, word [bp + 8]
    add cx, 1
    mov bx, word [bp + 0xa]
    sub bx, word [bp + 6]
    add bx, 1
    mov dx, 0x140
    TRR 0x2b, dx, bx
    mov ax, word [bp + 0xe]
    mov ds, ax
    mov ax, word [bp + 0x10]
    mov es, ax
    cld
L_0098:
    push cx
    TRR 0x8b, cx, bx
    rep movsb
    TRR 0x03, si, dx
    TRR 0x03, di, dx
    pop cx
    loop L_0098
    pop ds
    pop es
    pop di
    pop si
    pop bp
    retf
L_00aa:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push es
    push ds
    cld
    lds si, [bp + 6]
    les di, [bp + 0xa]
    mov ah, 1
    mov cl, byte [bp + 0x10]
    rol ah, cl
    mov cx, word [bp + 0xe]
    mov dh, 0x80
    mov bx, word [bp + 0x12]
    TRR 0x8b, bp, si
L_00c9:
    TRR 0x8b, si, bp
    TRR 0x32, al, al
    mov dl, 1
L_00cf:
    test byte [si], dh
    je short L_00d5
    TRR 0x0a, al, dl
L_00d5:
    rol dl, 1
    TRR 0x03, si, bx
    TRR 0x3a, dl, ah
    jne short L_00cf
    stosb
    ror dh, 1
    jae short L_00e3
    inc bp
L_00e3:
    loop L_00c9
    pop ds
    pop es
    pop di
    pop si
    pop bp
    retf
L_00eb:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 9]
    mov ah, byte [bp + 8]
    mov dl, byte [bp + 6]
    mov dh, byte [bp + 7]
    pop bp
    retf
L_00fc:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 7]
    mov ah, byte [bp + 6]
    pop bp
    retf
L_0107:
    push bp
    TRR 0x8b, bp, sp
    mov bl, byte [bp + 8]
    mov bh, byte [bp + 6]
    mov dl, byte [bp + 0xa]
    TRR 0x32, dh, dh
    TRR 0x02, dl, bh
    TRR 0x02, dl, bl
    adc dh, 0
    mov cl, 7
    shr dx, cl
    cmp dl, 2
    jbe short L_0127
    mov dl, 2
L_0127:
    TRR 0x8a, dh, dl
    mov cl, 2
    shl dl, cl
    TRR 0x02, dl, dh
    add dl, 0xf4
    TRR 0x2a, bl, bh
    sar bl, cl
    TRR 0x02, bl, cl
    jns short L_013e
    TRR 0x32, bl, bl
    jmp short L_0145
L_013e:
    cmp bl, 4
    jbe short L_0145
    mov bl, 4
L_0145:
    TRR 0x2a, dl, bl
    TRR 0x8a, al, dl
    pop bp
    retf
L_014b:
    push bp
    TRR 0x8b, bp, sp
    mov bl, byte [bp + 8]
    mov bh, byte [bp + 6]
    mov dl, byte [bp + 0xa]
    TRR 0x32, dh, dh
    TRR 0x02, dl, bh
    TRR 0x02, dl, bl
    adc dh, 0
    mov cl, 7
    shr dx, cl
    cmp dl, 2
    jbe short L_016b
    mov dl, 2
L_016b:
    TRR 0x8a, dh, dl
    mov cl, 2
    shl dl, cl
    TRR 0x02, dl, dh
    add dl, 0xf2
    TRR 0x8a, al, dl
    pop bp
    retf
L_017a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push es
    push ds
    push cs
    pop es
    mov ax, 0xc
    TRR 0x33, cx, cx
    int 0x33
    pop ds
    pop es
    pop di
    pop si
    pop bp
    retf
L_0190:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    push ds
    push si
    mov ax, 5
    TRR 0x33, bx, bx
    int 0x33
    and ax, strict word 7
    pop si
    pop ds
    pop di
    pop es
    pop bp
    retf
L_01a7:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    push ds
    push si
    mov ax, 4
    mov cx, word [bp + 6]
    mov dx, word [bp + 8]
    int 0x33
    pop si
    pop ds
    pop di
    pop es
    pop bp
    retf
L_01bf:
    push bp
    TRR 0x8b, bp, sp
    push si
    push ds
    mov dx, 0x3c8
    mov al, byte [bp + 0xa]
    out dx, al
    inc dx
    mov cx, word [bp + 0xc]
    lds si, [bp + 6]
    cld
L_01d3:
    lodsb
    out dx, al
    lodsb
    out dx, al
    lodsb
    out dx, al
    loop L_01d3
    pop ds
    pop si
    pop bp
    retf
L_01df:
    push bp
    TRR 0x8b, bp, sp
    push cx
    push dx
    push si
    push ds
    mov dx, 0x3c8
    mov ax, 0
    out dx, al
    inc dx
    mov cx, 0x100
    lds si, [bp + 6]
    cld
L_01f5:
    lodsb
    out dx, al
    lodsb
    out dx, al
    lodsb
    out dx, al
    loop L_01f5
    pop ds
    pop si
    pop dx
    pop cx
    pop bp
    retf
L_0203:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    push es
    cld
    TRR 0x32, ch, ch
    lds si, [bp + 6]
    les di, [bp + 0xa]
    mov dx, word [bp + 0xe]
    TRR 0x03, dx, di
L_0218:
    lodsb
    cmp al, 0x80
    je short L_0218
    jae short L_0228
    TRR 0x8a, cl, al
    add cl, 1
    rep movsb
    jmp short L_0232
L_0228:
    xor al, 0xff
    TRR 0x8a, cl, al
    add cl, 2
    lodsb
    rep stosb
L_0232:
    TRR 0x3b, di, dx
    jb short L_0218
    sub si, word [bp + 6]
    TRR 0x8b, ax, si
    pop es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_0241:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    push es
    cld
    TRR 0x32, ch, ch
    lds si, [bp + 6]
    les di, [bp + 0xa]
    mov dx, word [bp + 0xe]
    TRR 0x03, dx, di
L_0256:
    lodsb
    cmp al, 0x80
    je short L_0256
    jae short L_0271
    TRR 0x8a, cl, al
    add cl, 1
L_0262:
    lodsb
    TRR 0x0a, al, al
    je short L_026a
    mov byte [es:di], al
L_026a:
    add di, 1
    loop L_0262
    jmp short L_0283
L_0271:
    xor al, 0xff
    TRR 0x8a, cl, al
    add cl, 2
    lodsb
    TRR 0x0a, al, al
    je short L_0281
    rep stosb
    jmp short L_0283
L_0281:
    TRR 0x03, di, cx
L_0283:
    TRR 0x3b, di, dx
    jb short L_0256
    sub si, word [bp + 6]
    TRR 0x8b, ax, si
    pop es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_0292:
    push bp
    TRR 0x8b, bp, sp
    push si
    push ds
    cld
    lds si, [bp + 6]
    mov dl, byte [bp + 0xa]
    mov dh, byte [bp + 0xc]
    mov cx, 0xfa00
L_02a4:
    mov al, byte [si]
    TRR 0x3a, al, dl
    jne short L_02ac
    mov byte [si], dh
L_02ac:
    add si, 1
    loop L_02a4
    pop ds
    pop si
    pop bp
    retf
L_02b5:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    push es
    lds si, [bp + 0xa]
    mov bx, word [bp + 0x10]
    TRR 0x03, bx, si
    les di, [bp + 6]
    mov dx, word [bp + 0x12]
    TRR 0x03, dx, di
    mov cx, word [bp + 0x14]
    mov bp, word [bp + 0xe]
L_02d2:
    TRR 0x3b, di, dx
    jae short L_02f8
    TRR 0x3b, si, bx
    jae short L_02f8
    test cx, 1
    je short L_02f3
    TRR 0x0b, bp, bp
    je short L_02e9
    sub bp, 1
    jmp short L_02f3
L_02e9:
    mov al, byte [si]
    TRR 0x0a, al, al
    je short L_02f2
    mov byte [es:di], al
L_02f2:
    inc di
L_02f3:
    inc si
    ror cx, 1
    jmp short L_02d2
L_02f8:
    pop es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_02fe:
    push bp
    TRR 0x8b, bp, sp
    push si
    push ds
    cld
    mov dx, word [bp + 0xa]
    cmp dx, word [bp + 0xc]
    jbe short L_030f
    mov dx, word [bp + 0xc]
L_030f:
    lds si, [bp + 6]
    TRR 0x8b, bx, si
    TRR 0x03, dx, si
    lodsb
    TRR 0x8a, ah, al
L_0319:
    TRR 0x3b, si, dx
    jae short L_0325
    lodsb
    TRR 0x3a, ah, al
    je short L_0319
    sub si, 1
L_0325:
    TRR 0x2b, si, bx
    TRR 0x8b, ax, si
    pop ds
    pop si
    pop bp
    retf
L_032d:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    push es
    push bp
    cld
    lds si, [bp + 6]
    TRR 0x8b, bx, si
    mov dx, word [bp + 0xe]
    TRR 0x03, dx, si
    les di, [bp + 0xa]
L_0343:
    TRR 0x8b, bp, si
    TRR 0x8b, cx, dx
    TRR 0x2b, cx, si
    cmp cx, 0x80
    jb short L_0352
    mov cx, 0x80
L_0352:
    TRR 0x03, cx, si
    mov al, byte [si]
L_0356:
    inc si
    TRR 0x3b, si, cx
    jae short L_035f
    cmp al, byte [si]
    je short L_0356
L_035f:
    TRR 0x2b, si, bp
    xchg bp, si
    cmp bp, 3
    jb short L_038d
    TRR 0x3b, bx, si
    je short L_037b
    TRR 0x8b, cx, si
    TRR 0x2b, cx, bx
    TRR 0x8a, al, cl
    dec al
    stosb
    TRR 0x8b, si, bx
    rep movsb
    TRR 0x8b, bx, si
L_037b:
    mov al, 1
    TRR 0x2b, ax, bp
    stosb
    mov al, byte [si]
    stosb
    TRR 0x03, si, bp
    TRR 0x8b, bx, si
    TRR 0x3b, si, dx
    jb short L_0343
    jmp short L_03aa
L_038d:
    inc si
    TRR 0x8b, cx, si
    TRR 0x2b, cx, bx
    cmp cl, 0x80
    jae short L_039b
    TRR 0x3b, si, dx
    jb short L_0343
L_039b:
    TRR 0x8a, al, cl
    dec al
    stosb
    TRR 0x8b, si, bx
    rep movsb
    TRR 0x8b, bx, si
    TRR 0x3b, si, dx
    jb short L_0343
L_03aa:
    TRR 0x8b, ax, di
    pop bp
    sub ax, word [bp + 0xa]
    pop es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_03b6:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    push es
    std
    TRR 0x32, ch, ch
    lds si, [bp + 6]
    les dx, [bp + 0xa]
    mov di, word [bp + 0xe]
    TRR 0x03, di, dx
    dec di
L_03cc:
    cld
    lodsb
    cmp al, 0x80
    je short L_03cc
    jae short L_03e1
    TRR 0x8a, cl, al
    add cl, 1
L_03d9:
    cld
    lodsb
    std
    stosb
    loop L_03d9
    jmp short L_03ed
L_03e1:
    xor al, 0xff
    TRR 0x8a, cl, al
    add cl, 2
    cld
    lodsb
    std
    rep stosb
L_03ed:
    TRR 0x3b, di, dx
    jae short L_03cc
    sub si, word [bp + 6]
    TRR 0x8b, ax, si
    pop es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_03fc:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    push ds
    push es
    TRR 0x32, ch, ch
    lds si, [bp + 6]
    les dx, [bp + 0xa]
    mov di, word [bp + 0xe]
    TRR 0x03, di, dx
    dec di
    cld
L_0412:
    lodsb
    cmp al, 0x80
    je short L_0412
    jae short L_042b
    TRR 0x8a, cl, al
    add cl, 1
L_041e:
    lodsb
    TRR 0x0a, al, al
    je short L_0426
    mov byte [es:di], al
L_0426:
    dec di
    loop L_041e
    jmp short L_043f
L_042b:
    xor al, 0xff
    TRR 0x8a, cl, al
    add cl, 2
    lodsb
    TRR 0x0a, al, al
    je short L_043d
    std
    rep stosb
    cld
    jmp short L_043f
L_043d:
    TRR 0x2b, di, cx
L_043f:
    TRR 0x3b, di, dx
    jae short L_0412
    sub si, word [bp + 6]
    TRR 0x8b, ax, si
    pop es
    pop ds
    pop di
    pop si
    pop bp
    retf
L_044e:
    cld
    push bp
    TRR 0x8b, bp, sp
    push di
    push si
    push ds
    push es
    mov cx, word [bp + 0xa]
    les di, [bp + 6]
    mov dh, byte [bp + 0xe]
    lds si, [bp + 0x10]
    TRR 0x32, al, al
    mov bl, byte [bp + 0xc]
    mov bp, word [bp + 0x14]
    TRR 0x0a, bl, bl
    je short L_0494
L_046e:
    mov ah, byte [es:di]
    TRR 0x0a, ah, ah
    je short L_048f
    inc bp
    and bp, 0xff
    mov dl, byte [ds:bp + si]
    TRR 0x3a, dl, dh
    jae short L_048a
    xchg al, bl
    stosb
    xchg al, bl
    loop L_046e
    jmp short L_04b1
L_048a:
    stosb
    loop L_046e
    jmp short L_04b1
L_048f:
    inc di
    loop L_046e
    jmp short L_04b1
L_0494:
    mov al, byte [es:di]
    TRR 0x0a, al, al
    je short L_04ae
    mov dl, byte [ds:bp + si]
    inc bp
    and bp, 0xff
    TRR 0x3a, dl, dh
    jb short L_04a9
    TRR 0x32, al, al
L_04a9:
    stosb
    loop L_0494
    jmp short L_04b1
L_04ae:
    inc di
    loop L_0494
L_04b1:
    pop es
    pop ds
    pop si
    pop di
    pop bp
    retf
L_04b7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push es
    push si
    push di
    push cx
    push dx
    push bx
    cld
    mov si, 0x140
    mov cx, word [bp + 0xa]
    sub cx, word [bp + 6]
    je short L_0524
    jns short L_04e5
    neg cx
    mov bx, word [bp + 0xa]
    xchg word [bp + 6], bx
    mov word [bp + 0xa], bx
    mov bx, word [bp + 0xc]
    xchg word [bp + 8], bx
    mov word [bp + 0xc], bx
L_04e5:
    mov bx, word [bp + 0xc]
    sub bx, word [bp + 8]
    je short L_054b
    jns short L_04f3
    neg bx
    neg si
L_04f3:
    push si
    mov word [bp - 6], 0x560
    TRR 0x3b, bx, cx
    jle short L_0504
    mov word [bp - 6], 0x578
    xchg cx, bx
L_0504:
    shl bx, 1
    mov word [bp - 2], bx
    TRR 0x2b, bx, cx
    TRR 0x8b, si, bx
    TRR 0x2b, bx, cx
    mov word [bp - 4], bx
    push cx
    mov ax, word [bp + 8]
    mov bx, word [bp + 6]
    call L_0599
    TRR 0x8b, di, bx
    pop cx
    inc cx
    pop bx
    db 0xff,0x66,0xfa   ; jmp word ptr [bp - 6]
L_0524:
    mov ax, word [bp + 8]
    mov bx, word [bp + 0xc]
    TRR 0x8b, cx, bx
    TRR 0x2b, cx, ax
    jge short L_0534
    neg cx
    TRR 0x8b, ax, bx
L_0534:
    inc cx
    mov bx, word [bp + 6]
    push cx
    call L_0599
    pop cx
    TRR 0x8b, di, bx
    dec si
    mov al, byte [bp + 0xe]
L_0543:
    stosb
    TRR 0x03, di, si
    loop L_0543
    jmp short L_058f
    db 0x90
L_054b:
    push cx
    mov ax, word [bp + 8]
    mov bx, word [bp + 6]
    call L_0599
    TRR 0x8b, di, bx
    pop cx
    inc cx
    mov al, byte [bp + 0xe]
    rep stosb
    jmp short L_058f
    db 0x8a,0x46,0x0e,0xaa,0x0b,0xf6,0x79,0x07,0x03,0x76,0xfe,0xe2,0xf6,0xeb,0x20,0x03,0x76,0xfc,0x03,0xfb,0xe2,0xed,0xeb,0x17,0x8a,0x46,0x0e,0xaa,0x03,0xfb,0x0b,0xf6,0x79,0x08,0x03,0x76,0xfe,0x4f,0xe2,0xf3,0xeb,0x05,0x03,0x76,0xfc,0xe2,0xec
L_058f:
    pop bx
    pop dx
    pop cx
    pop di
    pop si
    pop es
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0599:
    xchg al, ah
    TRR 0x03, bx, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, bx, ax
    mov ax, word [bp + 0x10]
    mov es, ax
    ret
L_05a9:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    mov ax, word [bp + 0xe]
    mov es, ax
    mov ax, word [bp + 6]
    cmp ax, word [bp + 8]
    jbe short L_05c4
    mov di, word [bp + 8]
    mov word [bp + 8], ax
    mov word [bp + 6], di
L_05c4:
    mov di, word [bp + 6]
    mov ax, word [bp + 0xa]
    xchg ah, al
    TRR 0x03, di, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, di, ax
    mov cx, word [bp + 8]
    sub cx, word [bp + 6]
    inc cx
    mov al, byte [bp + 0xc]
    cld
    rep stosb
    pop di
    pop es
    pop bp
    retf
L_05e5:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    push ax
    push cx
    push bx
    push dx
    mov ax, word [bp + 0x10]
    mov es, ax
    mov ax, word [bp + 6]
    cmp ax, word [bp + 0xa]
    jbe short L_0604
    mov di, word [bp + 0xa]
    mov word [bp + 0xa], ax
    mov word [bp + 6], di
L_0604:
    mov ax, word [bp + 8]
    cmp ax, word [bp + 0xc]
    jbe short L_0615
    mov di, word [bp + 0xc]
    mov word [bp + 0xc], ax
    mov word [bp + 8], di
L_0615:
    mov di, word [bp + 6]
    mov ax, word [bp + 8]
    xchg ah, al
    TRR 0x03, di, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, di, ax
    mov cx, word [bp + 0xc]
    sub cx, word [bp + 8]
    add cx, 1
    mov bx, word [bp + 0xa]
    sub bx, word [bp + 6]
    add bx, 1
    mov dx, 0x140
    TRR 0x2b, dx, bx
    cld
L_063d:
    push cx
    TRR 0x8b, cx, bx
    mov al, byte [bp + 0xe]
    rep stosb
    TRR 0x03, di, dx
    pop cx
    loop L_063d
    pop dx
    pop bx
    pop cx
    pop ax
    pop di
    pop es
    pop bp
    retf
L_0652:
    push bp
    cld
    TRR 0x8b, bp, sp
    push es
    push di
    mov ax, word [bp + 0xe]
    mov es, ax
    mov di, word [bp + 6]
    mov ah, byte [bp + 8]
    TRR 0x32, al, al
    TRR 0x03, di, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, di, ax
    mov al, byte [bp + 0xa]
    TRR 0x8a, ah, al
    stosw
    add di, 0x13e
    stosb
    mov al, byte [bp + 0xc]
    TRR 0x8a, ah, al
    stosb
    add di, 0x13e
    stosw
    pop di
    pop es
    pop bp
    retf
L_0687:
    push bp
    cld
    TRR 0x8b, bp, sp
    push es
    push di
    mov ax, word [bp + 0xe]
    mov es, ax
    mov di, word [bp + 6]
    mov ah, byte [bp + 8]
    TRR 0x32, al, al
    TRR 0x03, di, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, di, ax
    mov al, byte [bp + 0xa]
    TRR 0x8a, ah, al
    stosw
    add di, 0x13f
    stosb
    sub di, 2
    mov al, byte [bp + 0xc]
    TRR 0x8a, ah, al
    stosb
    add di, 0x13f
    stosw
    pop di
    pop es
    pop bp
    retf
L_06bf:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x689
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_06d1:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x68b
    lds si, [bp + 6]
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_06e6:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x694
    lds si, [bp + 6]
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_06fb:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x68f
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_070d:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    mov ax, 0x68a
    lds si, [bp + 6]
    int 0x66
    pop si
    pop ds
    pop bp
    retf
L_071e:
    push ds
    push si
    mov si, 0x198
    TRR 0x33, ax, ax
    mov ds, ax
    lds si, [si]
    TRR 0x0b, si, si
    je short L_075b
    sub si, 6
    cmp word [si], 0x494d
    jne short L_0748
    cmp word [si + 2], 0x4944
    jne short L_0748
    mov ax, 0x701
    int 0x66
    TRR 0x0b, ax, ax
    jne short L_0755
    je short L_075b
L_0748:
    cmp word [si], 0x454b
    jne short L_075b
    cmp word [si + 2], 0x4e52
    jne short L_075b
L_0755:
    mov ax, 1
L_0758:
    pop si
    pop ds
    retf
L_075b:
    TRR 0x33, ax, ax
    jmp short L_0758
L_075f:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x702
    mov bx, word [bp + 6]
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_0774:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x703
    mov bx, word [bp + 6]
    mov cx, word [bp + 8]
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_078c:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x704
    mov bx, word [bp + 6]
    mov cx, word [bp + 8]
    mov si, word [bp + 0xa]
    mov di, word [bp + 0xc]
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_07aa:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x705
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_07bc:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x70c
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_07ce:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    mov si, 0x198
    TRR 0x33, ax, ax
    mov ds, ax
    lds si, [si]
    TRR 0x0b, si, si
    je short L_07f7
    sub si, 6
    cmp word [si], 0x494d
    jne short L_07f7
    cmp word [si + 2], 0x4944
    jne short L_07f7
    mov ax, 1
L_07f3:
    pop si
    pop ds
    pop bp
    retf
L_07f7:
    TRR 0x33, ax, ax
    jmp short L_07f3
L_07fb:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov bx, word [bp + 8]
    mov cx, word [bp + 6]
    mov dx, word [bp + 0xc]
    mov si, word [bp + 0xa]
    mov ax, 0x710
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_0819:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov dx, word [bp + 6]
    mov ax, 0x697
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_082e:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    mov ax, 0x70f
    mov bx, word [bp + 6]
    mov cx, word [bp + 8]
    int 0x66
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_0846:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x16
    push si
    push di
    push es
    push ds
    mov ax, word [bp + 0x14]
    mov es, ax
    mov al, byte [bp + 8]
    cmp al, byte [bp + 0xc]
    jbe short L_0872
    mov bl, byte [bp + 0xc]
    mov byte [bp + 0xc], al
    mov byte [bp + 8], bl
    mov ax, word [bp + 6]
    mov bx, word [bp + 0xa]
    mov word [bp + 6], bx
    mov word [bp + 0xa], ax
L_0872:
    mov al, byte [bp + 8]
    cmp al, byte [bp + 0x10]
    jbe short L_088f
    mov bl, byte [bp + 0x10]
    mov byte [bp + 0x10], al
    mov byte [bp + 8], bl
    mov ax, word [bp + 6]
    mov bx, word [bp + 0xe]
    mov word [bp + 6], bx
    mov word [bp + 0xe], ax
L_088f:
    mov al, byte [bp + 0xc]
    cmp al, byte [bp + 0x10]
    jbe short L_08ac
    mov bl, byte [bp + 0x10]
    mov byte [bp + 0x10], al
    mov byte [bp + 0xc], bl
    mov ax, word [bp + 0xa]
    mov bx, word [bp + 0xe]
    mov word [bp + 0xa], bx
    mov word [bp + 0xe], ax
L_08ac:
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 6]
    cwd
    shl dx, 1
    inc dx
    mov word [bp - 0x12], dx
    TRR 0x32, ch, ch
    mov cl, byte [bp + 0x10]
    sub cl, byte [bp + 8]
    mov byte [bp - 0x14], cl
    mov byte [bp - 0xc], cl
    jne short L_08cf
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
    jmp short L_08d8
L_08cf:
    cwd
    idiv cx
    TRR 0x0b, dx, dx
    jns short L_08d8
    neg dx
L_08d8:
    mov byte [bp - 0x10], dl
    add ax, 0x140
    mov word [bp - 0xe], ax
    shr byte [bp - 0xc], 1
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    cwd
    shl dx, 1
    inc dx
    mov word [bp - 8], dx
    TRR 0x32, ch, ch
    mov cl, byte [bp + 0xc]
    sub cl, byte [bp + 8]
    mov byte [bp - 2], cl
    mov byte [bp - 0xa], cl
    jne short L_0907
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
    jmp short L_0910
L_0907:
    cwd
    idiv cx
    TRR 0x0b, dx, dx
    jns short L_0910
    neg dx
L_0910:
    mov byte [bp - 6], dl
    add ax, 0x140
    mov word [bp - 4], ax
    shr byte [bp - 2], 1
    mov si, word [bp + 6]
    mov ah, byte [bp + 8]
    TRR 0x32, al, al
    TRR 0x03, si, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, si, ax
    TRR 0x8b, di, si
    TRR 0x0a, cl, cl
    je short L_0935
    call L_098a
L_0935:
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 0xa]
    cwd
    shl dx, 1
    inc dx
    mov word [bp - 8], dx
    TRR 0x32, ch, ch
    mov cl, byte [bp + 0x10]
    sub cl, byte [bp + 0xc]
    mov byte [bp - 0xa], cl
    mov byte [bp - 2], cl
    jne short L_0958
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
    jmp short L_0961
L_0958:
    cwd
    idiv cx
    TRR 0x0b, dx, dx
    jns short L_0961
    neg dx
L_0961:
    mov byte [bp - 6], dl
    add ax, 0x140
    mov word [bp - 4], ax
    shr byte [bp - 2], 1
    mov si, word [bp + 0xa]
    mov ah, byte [bp + 0xc]
    TRR 0x32, al, al
    TRR 0x03, si, ax
    shr ax, 1
    shr ax, 1
    TRR 0x03, si, ax
    inc cl
    call L_098a
    pop ds
    pop es
    pop di
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_098a:
    mov bl, byte [bp - 6]
    mov bh, byte [bp - 0x10]
    mov dl, byte [bp - 2]
    mov dh, byte [bp - 0xc]
    mov al, byte [bp + 0x12]
L_0999:
    push cx
    cld
    push di
    TRR 0x8b, cx, di
    TRR 0x2b, cx, si
    jns short L_09a5
    neg cx
    std
L_09a5:
    inc cx
    TRR 0x8b, di, si
    rep stosb
    pop di
    add si, word [bp - 4]
    TRR 0x2a, dl, bl
    jae short L_09b8
    add si, word [bp - 8]
    add dl, byte [bp - 0xa]
L_09b8:
    add di, word [bp - 0xe]
    TRR 0x2a, dh, bh
    jae short L_09c5
    add di, word [bp - 0x12]
    add dh, byte [bp - 0x14]
L_09c5:
    pop cx
    loop L_0999
    ret
L_09c9:
    push bp
    TRR 0x8b, bp, sp
    push di
    push es
    push ds
    mov di, word [bp + 6]
    mov cx, word [bp + 8]
    TRR 0x3b, di, cx
    jle short L_09db
    xchg di, cx
L_09db:
    lds bx, [bp + 0xe]
    cmp di, word [bx]
    jge short L_09e4
    mov di, word [bx]
L_09e4:
    cmp cx, word [bx + 4]
    jle short L_09ec
    mov cx, word [bx + 4]
L_09ec:
    TRR 0x2b, cx, di
    jl short L_0a13
    mov dh, byte [bp + 0xa]
    cmp dh, byte [bx + 2]
    jb short L_0a13
    cmp dh, byte [bx + 6]
    ja short L_0a13
    inc cx
    TRR 0x32, dl, dl
    TRR 0x03, di, dx
    shr dx, 1
    shr dx, 1
    TRR 0x03, di, dx
    mov dx, word [bx + 8]
    mov es, dx
    mov al, byte [bp + 0xc]
    cld
    rep stosb
L_0a13:
    pop ds
    pop es
    pop di
    pop bp
    retf
L_0a18:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1600
    int 0x2f
    TRR 0x32, ah, ah
    pop bp
    retf
L_0a24:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    les di, [bp + 6]
    add di, word [bp + 0xa]
    add di, word [bp + 0xa]
    mov ax, word [bp + 0xc]
    mov bx, 0x128
    mul bx
    TRR 0x03, di, ax
    mov cx, word [bp + 0x10]
    sub cx, word [bp + 0xc]
    inc cx
    mov dx, word [bp + 0xe]
    sub dx, word [bp + 0xa]
    inc dx
    TRR 0x8b, si, di
    mov ax, word [bp + 0x12]
L_0a4f:
    push cx
    TRR 0x8b, cx, dx
L_0a52:
    or word [es:di], ax
    add di, 2
    loop L_0a52
    pop cx
    add si, 0x128
    TRR 0x8b, di, si
    loop L_0a4f
    pop di
    pop es
    pop bp
    retf
L_0a67:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    push si
    les di, [bp + 6]
    add di, word [bp + 0xa]
    add di, word [bp + 0xa]
    mov ax, word [bp + 0xc]
    mov bx, 0x128
    mul bx
    TRR 0x03, di, ax
    mov cx, word [bp + 0x10]
    sub cx, word [bp + 0xc]
    inc cx
    mov dx, word [bp + 0xe]
    sub dx, word [bp + 0xa]
    inc dx
    TRR 0x8b, si, di
    mov ax, word [bp + 0x12]
L_0a93:
    push cx
    TRR 0x8b, cx, dx
L_0a96:
    and word [es:di], ax
    add di, 2
    loop L_0a96
    pop cx
    add si, 0x128
    TRR 0x8b, di, si
    loop L_0a93
    pop si
    pop di
    pop es
    pop bp
    retf
L_0aac:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    push bx
    push cx
    cld
    lds si, [bp + 6]
    les di, [bp + 0xa]
    TRR 0x8b, dx, di
    TRR 0x32, ah, ah
    mov bp, 0xc8
L_0ac3:
    TRR 0x8b, di, dx
    lodsb
    TRR 0x8a, bl, al
    test bl, bl
    jmp short L_0ae6
    db 0x90
L_0acd:
    lodsb
    test al, al
    js short L_0ade
    TRR 0x8b, cx, ax
    lodsb
    rep stosb
    dec bl
    jne short L_0acd
    jmp short L_0ae8
    db 0x90
L_0ade:
    neg al
    TRR 0x8b, cx, ax
    rep movsb
    dec bl
L_0ae6:
    jne short L_0acd
L_0ae8:
    add dx, 0x140
    dec bp
    jne short L_0ac3
    pop cx
    pop bx
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_0af7:
    push bp
    TRR 0x8b, bp, sp
    push es
    push ds
    push si
    push di
    push bx
    push cx
    cld
    lds si, [bp + 6]
    les di, [bp + 0xa]
    lodsw
    mov dx, 0x140
    mul dx
    TRR 0x03, di, ax
    lodsw
    TRR 0x8b, bp, ax
    TRR 0x8b, dx, di
    TRR 0x32, ah, ah
L_0b16:
    TRR 0x8b, di, dx
    lodsb
    TRR 0x8a, bl, al
    test bl, bl
    jmp short L_0b3c
    db 0x90
L_0b20:
    lodsb
    TRR 0x03, di, ax
    lodsb
    test al, al
    js short L_0b33
    TRR 0x8b, cx, ax
    rep movsb
    dec bl
    jne short L_0b20
    jmp short L_0b3e
    db 0x90
L_0b33:
    neg al
    TRR 0x8b, cx, ax
    lodsb
    rep stosb
    dec bl
L_0b3c:
    jne short L_0b20
L_0b3e:
    add dx, 0x140
    dec bp
    jne short L_0b16
    pop cx
    pop bx
    pop di
    pop si
    pop ds
    pop es
    pop bp
    retf
L_0b4d:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push di
    push cx
    push bx
    cld
    lds si, [bp + 6]
    mov di, 0
    lodsw
    TRR 0x8b, bx, ax
    test bx, bx
    jmp short L_0b82
    db 0x90
L_0b64:
    lodsb
    TRR 0x03, di, ax
    lodsb
    TRR 0x8b, cx, ax
    TRR 0x0b, cx, cx
    jne short L_0b71
    mov cx, 0x100
L_0b71:
    mov dx, 0x3c8
    TRR 0x8b, ax, di
    out dx, al
    inc di
    inc dx
    lodsb
    out dx, al
    lodsb
    out dx, al
    lodsb
    out dx, al
    loop L_0b71
    dec bx
L_0b82:
    jne short L_0b64
    pop bx
    pop cx
    pop di
    pop si
    pop ds
    pop bp
    retf
L_0b8b:
    mov dx, 0x3da
L_0b8e:
    in al, dx
    test al, 8
    je short L_0b8e
    retf
L_0b94:
    push bp
    TRR 0x8b, bp, sp
    push cx
    mov ax, word [bp + 6]
    mov dx, word [bp + 8]
    mov cl, 4
    shr ax, cl
    TRR 0x03, dx, ax
    mov ax, word [bp + 6]
    and ax, strict word 0xf
    pop cx
    pop bp
    retf
L_0bad:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    push ds
    push si
    push cx
    lds si, [bp + 6]
    les di, [bp + 0xa]
    mov cx, word [bp + 0xe]
    cld
    rep movsw
    pop cx
    pop si
    pop ds
    pop di
    pop es
    pop bp
    retf
L_0bc8:
    push bp
    TRR 0x8b, bp, sp
    push es
    push di
    push cx
    les di, [bp + 6]
    mov cx, word [bp + 0xa]
    TRR 0x33, ax, ax
    cld
    rep stosw
    pop cx
    pop di
    pop es
    pop bp
    retf
L_0bde:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push si
    push di
    push cx
    push bx
    cld
    lds si, [bp + 6]
    les di, [bp + 0xa]
    lodsw
    TRR 0x8b, bx, ax
    test bx, bx
    jmp short L_0c0d
    db 0x90
L_0bf5:
    lodsb
    TRR 0x03, di, ax
    TRR 0x03, di, ax
    TRR 0x03, di, ax
    lodsb
    TRR 0x0a, al, al
    jne short L_0c04
    mov ax, 0x100
L_0c04:
    TRR 0x8b, cx, ax
    TRR 0x03, cx, ax
    TRR 0x03, cx, ax
    rep movsb
    dec bx
L_0c0d:
    jne short L_0bf5
    pop bx
    pop cx
    pop di
    pop si
    pop ds
    pop bp
    retf
