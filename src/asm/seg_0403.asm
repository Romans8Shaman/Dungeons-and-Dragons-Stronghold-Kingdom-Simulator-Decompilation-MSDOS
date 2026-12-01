; reconstructed from STRONG.EXE flat seg 0403 (4693 bytes)
bits 16
%include "tasm.inc"
org 0
    db 0xc9,0xcb,0x5d,0x12,0x10,0x14,0x50,0x41,0x54,0x48,0x3d,0x00,0x00
L_000d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push ds
    mov ds, word [cs:2]
    push si
    push di
    cld
    cmp word [0x110], 0
    jne short L_0026
    jmp near L_0132
L_0026:
    call L_01be
    jae short L_0057
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_003d
    mov word [bp + 6], 0x2d8
    mov word [bp + 8], 0x1277   ; [reloc]
L_003d:
    call L_01b2
    jae short L_0057
    call L_0203
    jae short L_0057
    mov ax, 0xfffe
    jmp near L_0134
L_004d:
    mov ah, 0x3e
    int 0x21
    mov ax, 0xffff
    jmp near L_0134
L_0057:
    TRR 0x8b, bx, ax
    mov word [0x128], bx
    mov cx, 0x14
    call L_0288
    mov cx, 0xfffd
    jb short L_004d
    TRR 0x33, ax, ax
    TRR 0x33, dx, dx
    cmp word [bp - 0x14], 0x5a4d
    je short L_0078
    mov cx, 0xfffc
    jmp short L_004d
L_0078:
    mov ax, word [bp - 0x10]
    mov cx, word [bp - 0x12]
    jcxz L_0081
    dec ax
L_0081:
    mov dx, 0x200
    mul dx
    TRR 0x03, ax, cx
    add ax, strict word 0xf
    adc dx, 0
    and ax, strict word 0xfff0
L_0091:
    push dx
    push ax
    TRR 0x8b, cx, dx
    TRR 0x8b, dx, ax
    mov ax, 0x4200
    int 0x21
    mov cx, 0x10
    call L_0288
    pop ax
    pop dx
    mov cx, 0xfffd
    jb short L_004d
    add ax, strict word 0x10
    adc dx, 0
    cmp word [bp - 0x14], 0x4246
    mov cx, 0xfffc
    je short L_00bb
    jmp short L_004d
L_00bb:
    cmp word [bp - 0x12], 0x564f
    je short L_00ca
    add ax, word [bp - 0x10]
    adc dx, word [bp - 0xe]
    jmp short L_0091
L_00ca:
    mov word [0x114], ax
    mov word [0x116], dx
    mov es, word [cs:4]
    mov ax, word [bp - 0x10]
    mov word [es:0x8512], ax
    mov ax, word [bp - 0xe]
    mov word [es:0x8514], ax
    mov ah, 0x3e
    int 0x21
    mov word [0x128], 0
    nop
    push cs
    call L_013d
    mov ax, word [bp + 0xc]
    inc ax
    mov word [0x124], ax
    mov word [0x120], ax
    mov bx, word [bp + 0xa]
    mov word [0x126], bx
    call L_0298
    mov bx, word [0x126]
    sub bx, word [0x124]
    cmp bx, word [0x11a]
    jae short L_011b
    mov cx, 0xfffb
    jmp near L_004d
L_011b:
    shr bx, 1
    shr bx, 1
    mov word [0x118], bx
    call L_0318
    jae short L_0132
    mov bx, word [0x128]
    mov cx, 0xffff
    jmp short L_0134
    db 0x90
L_0132:
    TRR 0x33, ax, ax
L_0134:
    pop di
    pop si
    pop ds
    TRR 0x8b, sp, bp
    pop bp
    retf 8
L_013d:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    mov al, byte [0x111]
    mov ah, 0x35
    int 0x21
    push es
    push bx
    push ds
    mov al, byte [0x111]
    mov dx, word [2]
    mov ds, word [4]
    mov ah, 0x25
    int 0x21
    pop ds
    pop word [2]
    pop word [4]
    cmp word [0x128], 0
    je short L_017f
    mov bx, word [0x128]
    mov ah, 0x3e
    int 0x21
    mov word [0x128], 0
    jmp short L_018d
L_017f:
    lea dx, [0x8c]
    mov ah, 0x3d
    mov al, byte [6]
    int 0x21
    mov word [0x128], ax
L_018d:
    pop ds
    pop bp
    retf
L_0190:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    cmp word [0x128], 0
    je short L_01a5
    nop
    push cs
    call L_013d
L_01a5:
    push cs
    db 0xff,0x16,0x84,0x00   ; call word ptr [0x84]
    push cs
    db 0xff,0x16,0x82,0x00   ; call word ptr [0x82]
    pop ds
    pop bp
    retf
L_01b2:
    push ds
    lea di, [0x8c]
    push ds
    pop es
    call L_0260
    pop ds
    ret
L_01be:
    mov ah, 0x30
    int 0x21
    cmp al, 3
    jb short L_0202
    mov byte [6], 0x20
    push ds
    mov ax, 0x1410   ; [reloc]
    mov ds, ax
    mov ds, word [0x77]
    TRR 0x33, si, si
    cld
L_01d8:
    lodsb
    TRR 0x0a, al, al
    jne short L_01d8
    lodsb
    TRR 0x0a, al, al
    jne short L_01d8
    lodsw
    lea di, [0x8c]
    mov ax, 0x125d   ; [reloc]
    mov es, ax
    TRR 0x8b, bx, di
L_01ee:
    lodsb
    stosb
    TRR 0x0a, al, al
    je short L_01fc
    cmp al, 0x5c
    jne short L_01ee
    TRR 0x8b, bx, di
    jmp short L_01ee
L_01fc:
    TRR 0x8b, di, bx
    call L_0260
    pop ds
L_0202:
    ret
L_0203:
    push ds
    mov ax, 0x1410   ; [reloc]
    mov ds, ax
    mov ds, word [0x77]
    TRR 0x33, si, si
L_020f:
    mov di, 6
    push cs
    pop es
    mov cx, 5
    cld
    repe cmpsb
    je short L_0229
    dec si
L_021d:
    lodsb
    TRR 0x0a, al, al
    jne short L_021d
    cmp al, byte [si]
    jne short L_020f
L_0226:
    pop ds
    stc
    ret
L_0229:
    cmp byte [si], 0
    je short L_0226
    lea di, [0x8c]
    mov ax, 0x125d   ; [reloc]
    mov es, ax
    TRR 0x32, al, al
L_0239:
    TRR 0x8a, ah, al
    lodsb
    TRR 0x0a, al, al
    je short L_0247
    cmp al, 0x3b
    je short L_0248
    stosb
    jmp short L_0239
L_0247:
    dec si
L_0248:
    cmp ah, 0x3a
    je short L_0255
    cmp ah, 0x5c
    je short L_0255
    mov al, 0x5c
    stosb
L_0255:
    push ds
    push si
    call L_0260
    pop si
    pop ds
    jb short L_0229
    pop ds
    ret
L_0260:
    lds si, [bp + 6]
    mov ax, ds
    TRR 0x0b, ax, si
    je short L_0277
    mov cx, 0xc
L_026c:
    lodsb
    stosb
    TRR 0x0a, al, al
    je short L_0277
    loop L_026c
    TRR 0x2a, al, al
    stosb
L_0277:
    lea dx, [0x8c]
    mov ax, 0x125d   ; [reloc]
    mov ds, ax
    mov ah, 0x3d
    mov al, byte [6]
    int 0x21
    ret
L_0288:
    push ds
    lea dx, [bp - 0x14]
    push ss
    pop ds
    mov ah, 0x3f
    int 0x21
    pop ds
    jb short L_0297
    TRR 0x3b, ax, cx
L_0297:
    ret
L_0298:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7b]
    add ax, strict word 0x10
    mov word [cs:0xb], ax
    mov ax, 0x126e   ; [reloc]
    mov es, ax
    TRR 0x33, bx, bx
    TRR 0x33, di, di
    lea si, [0x1a0]
L_02b5:
    test word [si + 4], 2
    je short L_02c2
    cmp word [si + 2], 0
    jne short L_02c5
L_02c2:
    jmp short L_0303
    db 0x90
L_02c5:
    mov ax, word [si]
    push es
    mov word [es:0x12], ax
    mov es, ax
    cmp byte [es:0x1a], 0xff
    jne short L_02e1
    pop es
    mov word [es:0x12], 0
    jmp short L_0303
    db 0x90
L_02e1:
    pop ax
    mov word [es:0x18], 0x4c3
    mov ax, word [0x114]
    mov dx, word [0x116]
    add word [es:4], ax
    adc word [es:6], dx
    call L_07aa
    TRR 0x3b, bx, dx
    jae short L_0303
    xchg dx, bx
L_0303:
    add si, 8
    cmp si, 0x478
    jae short L_030e
    jmp short L_02b5
L_030e:
    TRR 0x33, ax, ax
    add bx, 2
    mov word [0x11a], bx
    ret
L_0318:
    mov cx, word [0x122]
    mov word [0x12c], cx
    TRR 0x8b, bx, cx
    mov si, word [0x124]
    mov di, word [0x126]
    push ds
L_032b:
    mov ds, cx
    mov cx, word [0x12]
    jcxz L_0361
    mov es, cx
    mov ax, word [es:4]
    mov dx, word [es:6]
    sub ax, word [4]
    sbb dx, word [6]
    mov cx, 0x10
    div cx
    TRR 0x03, ax, si
    TRR 0x3b, ax, di
    ja short L_0361
    mov word [0x10], si
    TRR 0x8b, si, ax
    mov cx, es
    mov word [0x1c], cx
    mov bx, ds
    jmp short L_032b
L_0361:
    mov ds, bx
    mov word [0x1c], 0
    pop ds
    mov word [0x120], si
    mov ax, word [0x124]
    TRR 0x2b, si, ax
    jne short L_0378
    jmp short L_03d6
    db 0x90
L_0378:
    mov cl, 4
    rol si, cl
    TRR 0x8b, di, si
    and di, 0xf
    and si, 0xfff0
    mov es, word [0x12c]
    mov dx, word [es:4]
    mov cx, word [es:6]
    call L_03e5
    jb short L_03d7
    mov ax, word [0x12c]
    push ds
L_039b:
    mov es, ax
    mov cx, word [es:0xa]
    jcxz L_03a7
    call L_041e
L_03a7:
    cmp word [es:0xc], 0
    je short L_03b2
    call L_0690
L_03b2:
    mov ax, word [es:0x10]
    dec ax
    mov ds, ax
    mov word [0xe], es
    push es
    mov ax, 0xffff
    TRR 0x8b, bx, ax
    mov ds, word [cs:2]
    call far [0x86]
    pop es
    mov ax, word [es:0x1c]
    TRR 0x0b, ax, ax
    jne short L_039b
    pop ds
L_03d6:
    clc
L_03d7:
    ret
    db 0xb1,0x04,0xd3,0xe8,0xd3,0xca,0x81,0xe2,0x00,0xf0,0x0b,0xc2,0xc3
L_03e5:
    push ax
    mov bx, word [0x128]
    mov ax, 0x4200
    int 0x21
    pop ax
    push ds
    mov ds, ax
    jmp short L_03fc
L_03f5:
    mov ax, ds
    add ax, 0xfff
    mov ds, ax
L_03fc:
    mov cx, 0xfff0
    TRR 0x0b, di, di
    jne short L_0405
    TRR 0x8b, cx, si
L_0405:
    TRR 0x33, dx, dx
    mov ah, 0x3f
    int 0x21
    jb short L_041c
    TRR 0x3b, ax, cx
    jb short L_041c
    TRR 0x2b, si, ax
    sbb di, 0
    TRR 0x8b, ax, si
    TRR 0x0b, ax, di
    jne short L_03f5
L_041c:
    pop ds
    ret
L_041e:
    push ds
    push es
    mov ax, word [es:8]
    TRR 0x8b, si, ax
    and si, 0xf
    shr ax, 1
    shr ax, 1
    shr ax, 1
    shr ax, 1
    mov dx, word [es:0x10]
    TRR 0x03, ax, dx
    mov ds, ax
    mov es, dx
    shr cx, 1
    cld
L_043f:
    lodsw
    TRR 0x8b, bx, ax
    mov di, word [es:bx]
    push ds
    mov ax, 0x1277   ; [reloc]
    mov ds, ax
    TRR 0x8b, ax, di
    and di, 0xfff8
    mov dx, word [di]
    mov word [es:bx], dx
    test ax, 1
    je short L_045d
    call L_0463
L_045d:
    pop ds
    loop L_043f
    pop es
    pop ds
    ret
L_0463:
    push cx
    mov ds, dx
    mov ah, byte [es:bx - 1]
    TRR 0x8a, al, ah
    and ax, 0xf807
    cmp ah, 0xb8
    jne short L_04bf
    TRR 0x8b, cx, ax
    mov ah, byte [es:bx + 2]
    TRR 0x8a, al, ah
    and ax, 0xf807
    cmp ah, 0x50
    jne short L_04bf
    TRR 0x3a, al, cl
    jne short L_04bf
    TRR 0x8b, dx, ax
    mov ah, byte [es:bx + 3]
    TRR 0x8a, al, ah
    and ax, 0xf807
    TRR 0x3b, cx, ax
    jne short L_04bf
    mov ah, byte [es:bx + 6]
    TRR 0x8a, al, ah
    and ax, 0xf807
    TRR 0x3b, ax, dx
    jne short L_04bf
    mov di, 0x20
    mov cx, word [0xc]
    mov ax, word [es:bx + 4]
L_04af:
    cmp ax, word [di + 2]
    je short L_04bb
    add di, 5
    loop L_04af
    jmp short L_04c1
L_04bb:
    mov word [es:bx + 4], di
L_04bf:
    pop cx
    ret
L_04c1:
    pop cx
    ret
    db 0x26,0x8b,0x36,0x08,0x00,0x33,0xff,0x26,0x03,0x36,0x0a,0x00,0x83,0xd7,0x00,0x26,0x8b,0x16,0x04,0x00,0x26,0x8b,0x0e,0x06,0x00,0x26,0xa1,0x10,0x00,0xe8,0x02,0xff,0x72,0x0b,0x26,0x8b,0x0e,0x0a,0x00,0xe3,0x03,0xe8,0x2f,0xff,0xf8,0xc3
L_04f1:
    push bp
    TRR 0x8b, bp, sp
    test bp, 1
    je short L_04ff
    jmp 0x0000:0x081a   ; [reloc]
L_04ff:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    push ds
    push es
    mov ax, 0x125d   ; [reloc]
    mov ds, ax
    sti
    les bx, [bp + 2]
    push word [es:bx]
    sub word [bp + 2], 2
    jne short L_051e
    call L_05a1
    jmp short L_0536
L_051e:
    add bp, 6
    mov ax, word [bp]
    xchg word [bp - 6], ax
    mov word [bp], ax
    call L_05a1
    mov ax, word [bp]
    xchg word [bp - 6], ax
    mov word [bp], ax
L_0536:
    pop bx
    mov al, byte [es:0x1a]
    and al, 8
    and byte [es:0x1a], 0xf7
    cbw
    mov ds, word [cs:2]
    call far [0x86]
    pop es
    pop ds
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    pop bp
    iret
L_0557:
    push es
    inc word [0x12a]
    call L_07aa
    jmp short L_058f
L_0561:
    popf
    push dx
    jae short L_0568
    call L_0634
L_0568:
    mov es, word [0x12c]
    mov ax, word [es:0x1c]
    mov word [0x12c], ax
    cmp byte [es:0x1b], 0
    jne short L_0583
    call L_061c
    call L_079e
    jmp short L_058e
L_0583:
    dec byte [es:0x1b]
    call L_06e1
    call L_0732
L_058e:
    pop dx
L_058f:
    call L_0782
    pushf
    TRR 0x3b, dx, ax
    ja short L_0561
    popf
    pop es
    mov ax, word [0x120]
    mov word [es:0x10], ax
    ret
L_05a1:
    inc word [0x11c]
    cmp word [es:0x10], 0
    je short L_05bc
    mov byte [es:0x1b], 1
    or byte [es:0x1a], 4
    jmp short L_05d8
    db 0x90
L_05bc:
    or byte [es:0x1a], 8
    call L_0557
    push ds
    dec ax
    mov ds, ax
    mov word [0xe], es
    pop ds
    db 0x26,0xff,0x16,0x18,0x00   ; call word ptr es:[0x18]
    jb short L_0617
    call L_0732
L_05d8:
    call L_066f
    mov al, byte [es:0x1a]
    and al, 3
    add byte [es:0x1b], al
    push es
    call L_0782
    mov es, word [0x12c]
L_05ee:
    mov cx, word [es:0x1c]
    jcxz L_0615
    cmp ax, word [0x118]
    jae short L_0615
    push cx
    push ax
    cmp byte [es:0x1b], 0
    je short L_0609
    TRR 0x33, ax, ax
    jmp short L_060f
L_0609:
    call L_06ae
    call L_079e
L_060f:
    pop cx
    pop es
    TRR 0x03, ax, cx
    jmp short L_05ee
L_0615:
    pop es
    ret
L_0617:
    jmp 0x0000:0x081a   ; [reloc]
L_061c:
    call L_06ae
    cmp word [es:0x18], 0x4c3
    jne short L_062c
    db 0xff,0x16,0x80,0x00   ; call word ptr [0x80]
L_062c:
    mov word [es:0x10], 0
    ret
L_0634:
    mov ax, word [0x12c]
    TRR 0x33, cx, cx
L_0639:
    inc cx
    push ax
    mov es, ax
    mov ax, word [es:0x1c]
    TRR 0x0b, ax, ax
    jne short L_0639
    mov word [0x12c], ax
    mov ax, word [0x126]
    mov word [0x120], ax
L_064e:
    pop es
    push cx
    mov ax, word [0x12c]
    mov word [es:0x1c], ax
    mov word [0x12c], es
    call L_079e
    sub word [0x120], ax
    call L_06e1
    pop cx
    loop L_064e
    mov ax, word [0x124]
    mov word [0x120], ax
    ret
L_066f:
    cmp word [es:0xc], 0
    jne short L_0678
    ret
L_0678:
    cmp byte [es:0x20], 0xea
    je short L_06ad
    mov cx, word [es:2]
    jcxz L_0690
    mov ax, word [es:0x10]
    mov dx, es
    call L_0750
L_0690:
    mov bx, word [es:0x10]
    mov cx, word [es:0xc]
    mov di, 0x20
    cld
L_069e:
    mov dx, word [es:di + 2]
    mov al, 0xea
    stosb
    TRR 0x8b, ax, dx
    stosw
    TRR 0x8b, ax, bx
    stosw
    loop L_069e
L_06ad:
    ret
L_06ae:
    cmp byte [es:0x20], 0xcd
    je short L_06e0
    mov ax, es
    mov dx, word [es:0x10]
    TRR 0x33, cx, cx
    call L_0750
    mov word [es:2], cx
    mov cx, word [es:0xc]
    mov di, 0x20
    cld
L_06d0:
    mov dx, word [es:di + 1]
    mov ax, word [0x110]
    stosw
    TRR 0x8b, ax, dx
    stosw
    TRR 0x32, al, al
    stosb
    loop L_06d0
L_06e0:
    ret
L_06e1:
    mov ax, word [0x120]
    mov dx, word [es:0x10]
    mov word [es:0x10], ax
    mov cx, word [es:8]
    inc cx
    shr cx, 1
    TRR 0x33, si, si
    cld
    TRR 0x3b, ax, dx
    jb short L_0702
    TRR 0x8b, si, cx
    dec si
    shl si, 1
    std
L_0702:
    TRR 0x8b, di, si
    push ds
    push es
    mov ds, dx
    mov es, ax
    rep movsw
    cld
    dec ax
    mov ds, ax
    pop es
    mov word [0xe], es
    inc ax
    pop ds
    cmp byte [es:0x20], 0xcd
    je short L_0731
    call L_075c
    mov cx, word [es:0xc]
    mov di, 0x23
    cld
L_072b:
    stosw
    add di, 3
    loop L_072b
L_0731:
    ret
L_0732:
    call L_079e
    add word [0x120], ax
    push ds
    mov ax, 0x126e   ; [reloc]
L_073d:
    mov ds, ax
    mov ax, word [0x1c]
    TRR 0x0b, ax, ax
    jne short L_073d
    mov word [0x1c], es
    mov word [es:0x1c], ax
    pop ds
    ret
L_0750:
    call L_075c
    TRR 0x0b, bx, bx
    je short L_075b
    xchg word [ss:bx + 2], cx
L_075b:
    ret
L_075c:
    TRR 0x33, bx, bx
    push cx
    push bp
    jmp short L_0766
L_0762:
    shl cx, 1
    TRR 0x8b, bp, cx
L_0766:
    mov cx, word [bp]
    shr cx, 1
    je short L_077f
    jb short L_0762
    cmp dx, word [bp + 4]
    jne short L_0762
    mov word [bp + 4], ax
    TRR 0x0b, bx, bx
    jne short L_0762
    TRR 0x8b, bx, bp
    jmp short L_0762
L_077f:
    pop bp
    pop cx
    ret
L_0782:
    mov ax, word [0x12c]
    TRR 0x0b, ax, ax
    je short L_0795
    mov es, ax
    mov ax, word [es:0x10]
    sub ax, word [0x120]
    jae short L_079d
L_0795:
    mov ax, word [0x126]
    sub ax, word [0x120]
    stc
L_079d:
    ret
L_079e:
    mov ax, word [es:8]
    add ax, strict word 0x11
    mov cl, 4
    shr ax, cl
    ret
L_07aa:
    mov cl, 4
    mov ax, word [es:8]
    add ax, strict word 0x11
    shr ax, cl
    mov dx, word [es:0xa]
    add dx, 0xf
    shr dx, cl
    TRR 0x03, dx, ax
    ret
    db 0x1e,0x06,0x2e,0x8e,0x1e,0x02,0x00,0x3b,0x06,0x24,0x01,0x72,0x23,0x3b,0x06,0x26,0x01,0x73,0x1d,0x48,0x8e,0xc0,0x26,0x8e,0x06,0x0e,0x00,0x40,0x8b,0x1e,0x10,0x01,0x26,0x3b,0x1e,0x00,0x00,0x75,0x09,0x26,0x3b,0x06,0x10,0x00,0x8c,0xc0,0x74,0x03,0x33,0xc0,0xf9,0x07,0x1f,0xcb
L_07f8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 2], 0
    push ds
    mov ds, word [cs:2]
    push si
    push di
    TRR 0x8b, bx, bp
    mov ax, word [0x110]
    mov dx, word [0x124]
    jmp short L_0819
L_0815:
    shl si, 1
    TRR 0x8b, bx, si
L_0819:
    TRR 0x3b, bx, cx
    jae short L_0847
    mov si, word [ss:bx]
    shr si, 1
    je short L_0847
    jb short L_0815
    mov di, word [ss:bx + 4]
    TRR 0x3b, di, dx
    jae short L_0815
    mov es, di
    mov di, word [ss:bx + 2]
    TRR 0x0b, di, di
    jne short L_0815
    cmp word [es:di], ax
    jne short L_0815
    mov byte [bp - 2], 1
    mov word [es:di + 2], di
    jmp short L_0815
L_0847:
    cmp byte [bp - 2], 1
    je short L_0854
    jmp short L_0889
    db 0x90
L_0850:
    shl si, 1
    TRR 0x8b, bx, si
L_0854:
    mov si, word [ss:bx]
    shr si, 1
    je short L_0889
    jb short L_0850
    mov di, word [ss:bx + 4]
    TRR 0x3b, di, dx
    jae short L_0850
    mov es, di
    mov di, word [ss:bx + 2]
    TRR 0x0b, di, di
    je short L_0850
    cmp word [es:0], ax
    jne short L_0850
    cmp word [es:2], 0
    jne short L_0850
    xchg word [es:2], di
    mov word [ss:bx + 2], di
    jmp short L_0850
L_0889:
    pop di
    pop si
    pop ds
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0890:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    mov es, word [bp + 8]
    mov cx, word [0x110]
    cmp cx, word [es:0]
    jne short L_08e5
    cmp word [es:0x10], 0
    je short L_08b7
    cmp byte [es:0x20], 0xcd
    jne short L_08de
L_08b7:
    mov word [bp + 8], 0
    push si
    push di
    call L_05a1
    pop di
    pop si
    mov bx, word [bp + 6]
    push es
    mov al, byte [es:0x1a]
    and al, 8
    and byte [es:0x1a], 0xf7
    cbw
    mov ds, word [cs:2]
    call far [0x86]
    pop es
L_08de:
    mov ax, word [es:0x10]
    mov word [bp + 8], ax
L_08e5:
    pop ds
    pop bp
    retf
L_08e8:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    test byte [0x10], 1
    je short L_08fe
L_08f8:
    mov ax, 0xffff
    jmp near L_09c5
L_08fe:
    cmp word [bp + 6], 0
    je short L_0915
    mov cx, word [bp + 0xa]
    jcxz L_08f8
    cmp cx, word [bp + 8]
    jbe short L_08f8
    or byte [0x38], 1
    jmp short L_0932
L_0915:
    nop
    push cs
    call L_0d88
    TRR 0x0b, ax, ax
    je short L_08f8
    mov bx, word [bp + 8]
    TRR 0x3b, bx, ax
    jae short L_08f8
    TRR 0x2b, ax, bx
    mov cx, word [bp + 0xa]
    jcxz L_0930
    TRR 0x3b, cx, ax
    jb short L_0932
L_0930:
    TRR 0x8b, cx, ax
L_0932:
    mov es, word [cs:4]
    mov bx, 0x4000
    mov ax, word [es:0x8512]
    mov dx, word [es:0x8514]
    add ax, 0x3fff
    adc dx, 0
    div bx
    TRR 0x3b, cx, ax
    jbe short L_0951
    TRR 0x8b, cx, ax
L_0951:
    cmp cx, 4
    jae short L_0963
    mov ax, 0x400
    mul cx
    cmp ax, word [0x11a]
    jae short L_0963
    jmp short L_08f8
L_0963:
    push word [bp + 6]
    push word [bp + 8]
    mov word [bp + 0xa], cx
    push cx
    nop
    push cs
    call L_0e3a
    TRR 0x0b, ax, ax
    jne short L_09c5
    push di
    mov di, 0x140
    push ds
    pop es
    cld
    mov ax, 0x4000
    mul word [bp + 8]
    TRR 0x8b, bx, ax
    stosw
    TRR 0x8b, cx, dx
    TRR 0x8b, ax, dx
    stosw
    mov ax, 0x4000
    mul word [bp + 0xa]
    TRR 0x03, ax, bx
    TRR 0x13, dx, cx
    stosw
    TRR 0x8b, ax, dx
    stosw
    TRR 0x8b, ax, bx
    stosw
    TRR 0x8b, ax, cx
    stosw
    mov word [0x14c], 0xa48
    mov word [0x14e], 0
    mov word [0x112], 1
    or byte [0x10], 2
    mov word [0x84], 0xe9f
    mov word [0x80], 0xd0e
    TRR 0x33, ax, ax
    pop di
L_09c5:
    pop ds
    pop bp
    retf
    db 0xb8,0x71,0x12,0xe8,0x5d,0x02,0x72,0x77,0x06,0x50,0x53,0x51,0x52,0xb8,0x01,0x00,0xff,0x1e,0x86,0x00,0x5a,0x59,0x5b,0x58,0x07,0x8b,0xc3,0x8b,0xd1,0xbb,0x00,0x40,0xf7,0xf3,0x8b,0xd8,0x8b,0xfa,0x8b,0x16,0x32,0x00,0xb4,0x47,0xcd,0x67,0xd0,0xe4,0x72,0x48,0x26,0x8b,0x16,0x08,0x00,0x33,0xf6,0xb9,0x00,0x40,0x2b,0xcf,0x3b,0xca,0x72,0x02,0x8b,0xca,0x2b,0xd1,0x52,0x8b,0x16,0x32,0x00,0xb8,0x00,0x44,0xcd,0x67,0x5a,0xd0,0xe4,0x72,0x19,0x1e,0x06,0xa1,0x30,0x00,0x26,0x8e,0x1e,0x10,0x00,0x8e,0xc0,0xfc,0xf3,0xa4,0x07,0x1f,0x43,0x33,0xff,0x0b,0xd2,0x75,0xcc,0xf8,0x9c,0x8b,0x16,0x32,0x00,0xb4,0x48,0xcd,0x67,0x9d,0x73,0x05,0xea,0x1a,0x08,0x00,0x00,0xc3,0x8b,0x16,0x32,0x00,0xb4,0x47,0xcd,0x67,0xd0,0xe4,0x72,0x58,0x26,0xa1,0x14,0x00,0x26,0x8b,0x16,0x16,0x00,0xbb,0x00,0x40,0xf7,0xf3,0x8b,0xd8,0x8b,0xf2,0x26,0x8b,0x16,0x08,0x00,0x33,0xff,0xb9,0x00,0x40,0x2b,0xce,0x3b,0xca,0x72,0x02,0x8b,0xca,0x2b,0xd1,0x52,0x8b,0x16,0x32,0x00,0xb8,0x00,0x44,0xcd,0x67,0x5a,0xd0,0xe4,0x72,0x17,0x1e,0x06,0x8e,0x1e,0x30,0x00,0x26,0x8e,0x06,0x10,0x00,0xfc,0xf3,0xa4,0x07,0x1f,0x43,0x33,0xf6,0x0b,0xd2,0x75,0xcd,0x9c,0x8b,0x16,0x32,0x00,0xb4,0x48,0xcd,0x67,0x9d,0x73,0x05,0xea,0x1a,0x08,0x00,0x00,0xc3
L_0ab2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push ds
    mov ds, word [cs:2]
    push si
    push di
    test byte [0x10], 2
    je short L_0acc
    TRR 0x33, ax, ax
    jmp near L_0bc5
L_0acc:
    mov byte [bp - 2], 0
    nop
    push cs
    call L_0eca
    TRR 0x0b, ax, dx
    jne short L_0adf
L_0ad9:
    mov ax, 0xffff
    jmp near L_0bc5
L_0adf:
    mov bx, word [bp + 6]
    mov cx, word [bp + 8]
    cmp cx, word [0x3c]
    jb short L_0af3
    ja short L_0afb
    cmp bx, word [0x3a]
    jae short L_0afb
L_0af3:
    mov cx, word [0x3c]
    mov bx, word [0x3a]
L_0afb:
    cmp cx, word [0x40]
    ja short L_0ad9
    jb short L_0b09
    cmp bx, word [0x3e]
    ja short L_0ad9
L_0b09:
    mov word [bp + 6], bx
    mov word [bp + 8], cx
    mov ax, word [0x3e]
    mov dx, word [0x40]
    TRR 0x2b, ax, bx
    TRR 0x1b, dx, cx
    mov si, word [bp + 0xa]
    or si, word [bp + 0xc]
    je short L_0b35
    cmp dx, word [bp + 0xc]
    jb short L_0b35
    ja short L_0b2f
    cmp ax, word [0x3e]
    jbe short L_0b35
L_0b2f:
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
L_0b35:
    mov es, word [cs:4]
    cmp dx, word [es:0x8514]
    jb short L_0b53
    ja short L_0b4a
    cmp ax, word [es:0x8512]
    jbe short L_0b53
L_0b4a:
    mov dx, word [es:0x8514]
    mov ax, word [es:0x8512]
L_0b53:
    mov word [bp + 0xa], ax
    mov word [bp + 0xc], dx
    TRR 0x0b, dx, dx
    jne short L_0b6b
    push ax
    shr ax, 4
    cmp ax, word [0x11a]
    pop ax
    jae short L_0b6b
    jmp near L_0ad9
L_0b6b:
    push cx
    push bx
    push dx
    push ax
    mov di, 0x130
    push ds
    pop es
    cld
    push ax
    TRR 0x8b, ax, bx
    stosw
    TRR 0x8b, ax, cx
    stosw
    pop ax
    TRR 0x03, ax, bx
    TRR 0x13, dx, cx
    stosw
    TRR 0x8b, ax, dx
    stosw
    TRR 0x8b, ax, bx
    stosw
    TRR 0x8b, ax, cx
    stosw
    nop
    push cs
    call L_107a
    TRR 0x0b, ax, ax
    jne short L_0bc5
    cmp byte [bp - 2], 0
    jne short L_0ba0
    inc byte [bp - 2]
    jmp near L_0adf
L_0ba0:
    mov word [0x13c], 0xbfb
    mov word [0x13e], 0
    mov word [0x112], 1
    or byte [0x10], 1
    mov word [0x82], 0x1152
    mov word [0x80], 0xd0e
    TRR 0x33, ax, ax
L_0bc5:
    pop di
    pop si
    pop ds
    TRR 0x8b, sp, bp
    pop bp
    retf
    db 0xb8,0x70,0x12,0xe8,0x59,0x00,0x72,0x26,0x06,0x50,0x53,0x51,0x52,0xb8,0x01,0x00,0xff,0x1e,0x86,0x00,0x5a,0x59,0x5b,0x58,0x07,0x51,0x26,0xa1,0x10,0x00,0xba,0x10,0x00,0xf7,0xe2,0x59,0xe8,0xb3,0x05,0x73,0x05,0xea,0x1a,0x08,0x00,0x00,0xc3,0xe8,0x21,0x00,0x26,0xa1,0x10,0x00,0xba,0x10,0x00,0xf7,0xe2,0x8b,0xd8,0x8b,0xca,0x26,0xa1,0x14,0x00,0x26,0x8b,0x16,0x16,0x00,0xe8,0x8f,0x05,0x73,0x05,0xea,0x1a,0x08,0x00,0x00,0xc3,0x26,0x8b,0x36,0x08,0x00,0x46,0x83,0xe6,0xfe,0x33,0xff,0xc3,0x1e,0x8e,0xd8,0x55,0x06,0xa1,0x04,0x00,0x8b,0x1e,0x08,0x00,0x2b,0xc3,0x50,0x8b,0x16,0x06,0x00,0x8b,0x0e,0x0a,0x00,0x1b,0xd1,0x52,0xe8,0xd7,0xff,0x2b,0xc6,0x1b,0xd7,0x73,0x40,0x5f,0x5e,0x8b,0x2e,0x0c,0x00,0xe8,0x7b,0x00,0x0b,0xc0,0x74,0x1c,0x8e,0xc0,0x8b,0x16,0x0e,0x00,0x26,0xa1,0x0e,0x00,0xa3,0x0e,0x00,0x26,0xc7,0x06,0x0e,0x00,0x00,0x00,0xe8,0x8f,0x00,0x26,0x89,0x16,0x0e,0x00,0x8b,0x1e,0x00,0x00,0x89,0x1e,0x08,0x00,0x8b,0x0e,0x02,0x00,0x89,0x0e,0x0a,0x00,0x07,0x06,0xe8,0x93,0xff,0xeb,0x03,0x83,0xc4,0x04,0xbd,0xc3,0x04,0xe8,0x3b,0x00,0x0b,0xc0,0x74,0x09,0x8e,0xc0,0x26,0xa1,0x0e,0x00,0xa3,0x0e,0x00,0x07,0x5d,0x01,0x36,0x08,0x00,0x11,0x3e,0x0a,0x00,0x26,0x89,0x1e,0x14,0x00,0x26,0x89,0x0e,0x16,0x00,0xa1,0x0c,0x00,0x26,0xa3,0x18,0x00,0x8c,0xc2,0xe8,0x3d,0x00,0x26,0x89,0x16,0x0e,0x00,0x8e,0xc2,0x26,0xa3,0x0e,0x00,0xf8,0x1f,0xc3,0x1e,0x33,0xc0,0x8e,0xc0,0xeb,0x1d,0x8e,0xd8,0xa1,0x14,0x00,0x2b,0xc3,0x8b,0x16,0x16,0x00,0x1b,0xd1,0x72,0x15,0x2b,0xc6,0x1b,0xd7,0x73,0x0f,0x89,0x2e,0x18,0x00,0x8c,0xd8,0x8e,0xc0,0xa1,0x0e,0x00,0x0b,0xc0,0x75,0xdc,0x8c,0xc0,0x1f,0xc3,0x8c,0xd8,0x8e,0xc0,0x26,0xa1,0x0e,0x00,0x0b,0xc0,0x75,0xf6,0xc3,0xf6,0x06,0x10,0x00,0x01,0x74,0x04,0xe8,0xb4,0xfe,0xc3,0xf6,0x06,0x10,0x00,0x02,0x74,0x03,0xe8,0xa5,0xfc,0xc3,0x1e,0x56,0x57,0xb8,0x5d,0x12,0x8e,0xd8,0xe8,0x69,0xf5,0x8b,0x1e,0x1a,0x01,0xb8,0x10,0x14,0x8e,0xd8,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x3b,0x1e,0x3b,0x04,0x73,0x07,0x26,0x8b,0x1e,0x3b,0x04,0xeb,0x02,0xd1,0xe3,0x43,0x53,0xb8,0x10,0x00,0xf7,0xe3,0x52,0x50,0x9a,0x42,0x18,0x00,0x00,0x5b,0x5b,0x5b,0x8b,0xc8,0x0b,0xca,0xe3,0x16,0x42,0x03,0xda,0x52,0x53,0x33,0xc0,0x50,0x50,0x90,0x0e,0xe8,0x9b,0xf2,0x0b,0xc0,0x75,0x04,0x5f,0x5e,0x1f,0xcb,0xea,0x49,0x02,0x00,0x00,0x45,0x4d,0x4d,0x58,0x58,0x58,0x58,0x30,0x00
L_0d88:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x102
    push ds
    mov ds, word [cs:2]
    push si
    push di
    test byte [0x38], 1
    je short L_0dae
    test byte [0x38], 2
    jne short L_0da8
    jmp short L_0e16
    db 0x90
L_0da8:
    mov ax, word [0x36]
    jmp near L_0e33
L_0dae:
    push ds
    push cs
    pop ds
    mov dx, 0xd7f
    mov ax, 0x3d00
    int 0x21
    pop ds
    TRR 0x8b, bx, ax
    jb short L_0de0
    mov ax, 0x4400
    int 0x21
    jb short L_0ddc
    test dx, 0x80
    je short L_0ddc
    mov ax, 0x4407
    int 0x21
    jb short L_0ddc
    push ax
    mov ah, 0x3e
    int 0x21
    pop ax
    cmp al, 0xff
    je short L_0de3
L_0ddc:
    mov ah, 0x3e
    int 0x21
L_0de0:
    jmp short L_0e2c
    db 0x90
L_0de3:
    mov ax, 0x3567
    int 0x21
    mov ax, es
    TRR 0x0b, ax, bx
    je short L_0de0
    mov ah, 0x40
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0de0
    mov byte [0x38], 1
    mov ah, 0x46
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0de0
    cmp al, 0x32
    jb short L_0de0
    mov byte [0x39], al
    mov ah, 0x41
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0de0
    mov word [0x30], bx
L_0e16:
    mov ah, 0x42
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0e2c
    mov word [0x36], bx
    mov word [0x32], 0xffff
    TRR 0x8b, ax, bx
    jmp short L_0e33
L_0e2c:
    TRR 0x33, ax, ax
    mov byte [0x38], 0
L_0e33:
    pop di
    pop si
    pop ds
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0e3a:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    test byte [0x38], 1
    jne short L_0e4d
    jmp short L_0e97
    db 0x90
L_0e4d:
    test byte [0x38], 2
    je short L_0e59
    TRR 0x33, ax, ax
    jmp short L_0e9a
    db 0x90
L_0e59:
    or byte [0x38], 2
    mov ax, word [bp + 8]
    mov word [0x34], ax
    mov bx, word [bp + 6]
    mov word [0x36], bx
    mov dx, word [bp + 0xa]
    TRR 0x0b, dx, dx
    jne short L_0e7f
    mov ah, 0x43
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0e97
    or byte [0x38], 4
L_0e7f:
    mov word [0x32], dx
    mov ah, 0x47
    int 0x67
    TRR 0x0a, ah, ah
    jne short L_0e97
    mov dx, word [0x32]
    mov ah, 0x48
    int 0x67
    TRR 0x8a, al, ah
    jmp short L_0e9a
L_0e97:
    mov ax, 0xffff
L_0e9a:
    pop ds
    pop bp
    retf 6
L_0e9f:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    test byte [0x38], 4
    je short L_0ec7
    mov dx, word [0x32]
    cmp dx, -1
    je short L_0ec7
    mov ah, 0x45
    int 0x67
    mov word [0x32], 0xffff
    mov byte [0x38], 0
L_0ec7:
    pop ds
    pop bp
    retf
L_0eca:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x22
    push ds
    mov ds, word [cs:2]
    push si
    push di
    test byte [0x42], 1
    je short L_0ee9
    test byte [0x42], 2
    je short L_0eee
    jmp near L_105f
L_0ee9:
    mov byte [0x42], 1
L_0eee:
    mov word [0x3a], 0
    mov word [0x3c], 0x10
    mov word [0x3e], 0
    mov word [0x40], 0x10
    push sp
    pop ax
    TRR 0x3b, ax, sp
    jne short L_0f14
    mov ah, 0x30
    int 0x21
    cmp al, 0xa
    jb short L_0f17
L_0f14:
    jmp near L_1070
L_0f17:
    xchg ah, al
    mov word [bp - 0x22], ax
    mov ax, 0xf000
    mov es, ax
    mov al, byte [es:0xfffe]
    cmp al, 0xfc
    ja short L_0f14
    cmp al, 0xfb
    je short L_0f14
    cmp al, 0xf9
    je short L_0f14
    cmp word [bp - 0x22], 0x31
    jae short L_0f3a
L_0f37:
    jmp near L_0fb9
L_0f3a:
    mov ax, 0x4300
    int 0x2f
    cmp al, 0x80
    jne short L_0f37
    mov ax, 0x4310
    int 0x2f
    mov word [0x43], bx
    mov word [0x45], es
    TRR 0x33, ax, ax
    call far [0x43]
    cmp ah, 2
    jb short L_0fb9
    mov ah, 8
    call far [0x43]
    TRR 0x0b, ax, ax
    je short L_0fb6
    TRR 0x8b, si, ax
    xchg dx, ax
    mov ah, 9
    call far [0x43]
    TRR 0x0b, ax, ax
    je short L_0fb6
    mov word [0x47], dx
    mov ah, 0xc
    call far [0x43]
    TRR 0x0b, ax, ax
    je short L_0f9c
    mov word [0x3a], bx
    mov word [0x3c], dx
    mov ax, 0x400
    mul si
    add ax, word [0x3a]
    adc dx, word [0x3c]
    mov word [0x3e], ax
    mov word [0x40], dx
L_0f9c:
    mov ah, 0xd
    mov dx, word [0x47]
    call far [0x43]
    mov ah, 0xa
    mov dx, word [0x47]
    call far [0x43]
    mov word [0x47], 0
L_0fb6:
    jmp near L_105f
L_0fb9:
    mov ah, 0x88
    int 0x15
    TRR 0x0b, ax, ax
    jne short L_0fc4
L_0fc1:
    jmp near L_1070
L_0fc4:
    mov dx, 0x400
    mul dx
    add dl, 0x10
    mov word [0x3e], ax
    mov word [0x40], dx
    mov cx, word [0x43]
    or cx, word [0x45]
    jcxz L_0fe8
    mov byte [0x3c], 0x11
    mov word [0x3a], 0
L_0fe8:
    mov ax, ss
    mov dx, 0x10
    mul dx
    lea bx, [bp - 0x20]
    TRR 0x33, cx, cx
    TRR 0x03, bx, ax
    TRR 0x13, cx, dx
    mov ax, 0
    mov dx, 0x10
    mov si, 0x20
    TRR 0x33, di, di
    call L_11a6
    jb short L_0fc1
    lea di, [bp - 0x1d]
    push ss
    pop es
    lea si, [0x20]
    mov cx, 5
    cld
    repe cmpsb
    jne short L_1029
    mov ax, word [bp - 0x15]
    mul word [bp - 0xd]
    add dl, 0x10
    mov word [0x3a], ax
    mov byte [0x3c], dl
L_1029:
    TRR 0x33, ax, ax
    mov es, ax
    mov es, word [es:0x66]
    mov di, 0x12
    lea si, [0x20]
    mov cx, 5
    cld
    repe cmpsb
    jne short L_105f
    mov ax, word [es:0x2c]
    mov dl, byte [es:0x2e]
    cmp dl, byte [0x3c]
    jb short L_105f
    ja short L_1058
    cmp ax, word [0x3a]
    jbe short L_105f
L_1058:
    mov word [0x3a], ax
    mov byte [0x3c], dl
L_105f:
    mov ax, word [0x3e]
    mov dx, word [0x40]
    sub ax, word [0x3a]
    sbb dx, word [0x3c]
    jmp short L_1073
L_1070:
    TRR 0x33, ax, ax
    cwd
L_1073:
    pop di
    pop si
    pop ds
    TRR 0x8b, sp, bp
    pop bp
    retf
L_107a:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    push si
    push di
    test byte [0x42], 1
    jne short L_108f
    jmp near L_1148
L_108f:
    test byte [0x42], 2
    je short L_109b
    TRR 0x33, ax, ax
    jmp near L_114b
L_109b:
    or byte [0x42], 2
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 0xc]
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov bx, word [0x43]
    or bx, word [0x45]
    je short L_10f9
    TRR 0x8b, ax, si
    TRR 0x8b, dx, di
    add ax, 0x3ff
    adc dx, 0
    mov bx, 0x400
    div bx
    xchg dx, ax
    mov ah, 9
    call far [0x43]
    TRR 0x0b, ax, ax
    je short L_10f6
    mov word [0x47], dx
    mov ah, 0xc
    call far [0x43]
    TRR 0x0b, ax, ax
    je short L_10f6
    mov word [0x3a], bx
    mov word [0x3c], dx
    mov word [0x49], bx
    mov word [0x4b], dx
    TRR 0x8b, ax, bx
    TRR 0x03, ax, si
    TRR 0x13, dx, di
    jmp short L_113d
L_10f6:
    jmp short L_1148
    db 0x90
L_10f9:
    mov word [0x3a], ax
    mov word [0x3c], dx
    TRR 0x33, bx, bx
    mov es, bx
    push ds
    mov bx, 0x1272   ; [reloc]
    mov ds, bx
    mov bx, word [es:0x64]
    mov word [0x2f], bx
    mov bx, word [es:0x66]
    mov word [0x31], bx
    mov word [es:0x64], 0x3f
    mov word [es:0x66], 0x1272   ; [reloc]
    mov word [0x3a], ax
    mov byte [0x3c], dl
    TRR 0x03, ax, si
    TRR 0x13, dx, di
    mov word [0x2c], ax
    mov byte [0x2e], dl
    pop ds
L_113d:
    mov word [0x3e], ax
    mov word [0x40], dx
    TRR 0x33, ax, ax
    jmp short L_114b
L_1148:
    mov ax, 0xffff
L_114b:
    pop di
    pop si
    pop ds
    pop bp
    retf 8
L_1152:
    push bp
    TRR 0x8b, bp, sp
    push ds
    mov ds, word [cs:2]
    cmp byte [0x42], 0
    je short L_11a3
    cmp word [0x47], 0
    je short L_117f
    mov ah, 0xd
    mov dx, word [0x47]
    call far [0x43]
    mov ah, 0xa
    mov dx, word [0x47]
    call far [0x43]
    jmp short L_11a3
L_117f:
    TRR 0x33, ax, ax
    mov es, ax
    mov ax, word [es:0x66]
    cmp ax, 0x1272   ; [reloc]
    jne short L_11a3
    push ds
    mov ds, ax
    mov ax, word [0x2f]
    mov word [es:0x64], ax
    mov ax, word [0x31]
    mov word [es:0x66], ax
    pop ds
    mov byte [0x42], 0
L_11a3:
    pop ds
    pop bp
    retf
L_11a6:
    push ds
    push es
    add si, 1
    adc di, 0
    and si, 0xfffe
    cld
    mov ds, word [cs:2]
    cmp word [0x47], 0
    je short L_1228
    mov word [0x4d], si
    mov word [0x4f], di
    cmp dl, 0x10
    jb short L_11de
    mov si, word [0x47]
    mov word [0x51], si
    sub ax, word [0x49]
    sbb dx, word [0x4b]
    jmp short L_11e7
    db 0x90
L_11de:
    mov word [0x51], 0
    ror dx, 4
L_11e7:
    mov word [0x53], ax
    mov word [0x55], dx
    cmp cl, 0x10
    jb short L_1206
    mov si, word [0x47]
    mov word [0x57], si
    sub bx, word [0x49]
    sbb cx, word [0x4b]
    jmp short L_120f
    db 0x90
L_1206:
    mov word [0x57], 0
    ror cx, 4
L_120f:
    mov word [0x59], bx
    mov word [0x5b], cx
    mov ah, 0xb
    lea si, [0x4d]
    call far [0x43]
    TRR 0x0b, ax, ax
    jne short L_124e
    stc
    jmp short L_1249
L_1228:
    shr di, 1
    rcr si, 1
    mov word [0x5f], ax
    mov byte [0x61], dl
    mov word [0x67], bx
    mov byte [0x69], cl
    TRR 0x8b, cx, si
    lea si, [0x4d]
    push ds
    pop es
    mov ah, 0x87
    int 0x15
    jae short L_124e
L_1249:
    TRR 0x1b, ax, ax
    stc
    jmp short L_1250
L_124e:
    TRR 0x33, ax, ax
L_1250:
    pop es
    pop ds
    ret
    db 0xc3,0xcb
