; reconstructed from STRONG.EXE flat seg 488d (8063 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [bp + 6]
    add ax, strict word 2
    and ax, strict word 0xfffc
    pop bp
    retf
L_000e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    TRR 0x33, di, di
    jmp short L_0033
L_001a:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x18], 0
    inc di
L_0033:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], di
    ja short L_001a
    TRR 0x33, di, di
    jmp near L_0183
L_0044:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0064
    jmp near L_0182
L_0064:
    TRR 0x8b, ax, di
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
    mov byte [bp - 5], al
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 4], ax
    TRR 0x33, si, si
    jmp near L_0173
L_00d0:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 4]
    je short L_00ef
    jmp near L_0172
L_00ef:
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
    cmp al, byte [bp - 5]
    je short L_0172
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    cmp ax, word [bp - 2]
    jne short L_0172
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x18], 1
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x18], 1
    jmp short L_0182
L_0172:
    inc si
L_0173:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0182
    jmp near L_00d0
L_0182:
    inc di
L_0183:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], di
    jbe short L_0192
    jmp near L_0044
L_0192:
    pop di
    pop si
    leave
    retf
L_0196:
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
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x12ff:0x0048   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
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
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    add al, byte [es:bx + 0x2718]
    push ax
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
    pop ax
    add al, byte [es:bx + 0x271a]
    add al, 9
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x13ac:0x0048   ; [reloc]
    add sp, 4
    pop dx
    TRR 0x2a, dl, al
    mov byte [bp - 1], dl
    cmp byte [bp - 1], 0
    jge short L_0268
    mov byte [bp - 1], 0
L_0268:
    mov al, byte [bp - 1]
    pop si
    leave
    retf
L_026e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2c
    push si
    push di
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 0x1e], ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 0x1c], ax
    push 8
    push 0
    push ss
    lea ax, [bp - 0x2a]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 0x18], si
    push 2
    push -0x7f
    push ss
    lea ax, [bp - 0x20]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 2
    push -0x7f
    push ss
    lea ax, [bp - 0x22]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
L_02e9:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 0x11], al
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x19], 1
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 0xd], al
    push si
    push cs
    call L_0196
    add sp, 2
    mov byte [bp - 0xf], al
    mov al, byte [bp - 0xf]
    mov ah, 0
    mov dl, byte [bp - 0xf]
    mov dh, 0
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    imul dx
    cwd
    mov bl, byte [bp - 0xd]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x2a]
    TRR 0x03, bx, cx
    add word [ss:bx], ax
    adc word [ss:bx + 2], dx
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2712], 8
    jne short L_0415
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 0x20
    jne short L_0415
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    push ax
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
    pop bx
    cmp byte [ss:bx], al
    jge short L_0415
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    push ax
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
    pop bx
    mov byte [ss:bx], al
L_0415:
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2712], 8
    jne short L_0491
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x20]
    TRR 0x03, ax, dx
    push ax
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
    pop bx
    cmp byte [ss:bx], al
    jge short L_0491
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x20]
    TRR 0x03, ax, dx
    push ax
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
    pop bx
    mov byte [ss:bx], al
L_0491:
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x20]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp byte [ss:bx], 2
    jge short L_04cd
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2712], 2
    je short L_04cd
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x20]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 2
L_04cd:
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp byte [ss:bx], 2
    jge short L_0523
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2712], 2
    je short L_0523
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xf], 5
    jb short L_0523
    mov al, byte [bp - 0xd]
    mov ah, 0
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 2
L_0523:
    mov word [bp - 0x1a], si
    inc si
    jmp short L_052a
L_0529:
    inc si
L_052a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0574
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 0x1e]
    jne short L_0529
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    cmp ax, word [bp - 0x1c]
    jne short L_0529
L_0574:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0583
    jmp near L_02e9
L_0583:
    mov word [bp - 0x14], 0
    mov word [bp - 0x16], 0xc8
    mov ax, word [bp - 0x28]
    mov dx, word [bp - 0x2a]
    cmp ax, word [bp - 0x14]
    jl short L_05ab
    jg short L_059f
    cmp dx, word [bp - 0x16]
    jbe short L_05ab
L_059f:
    mov ax, word [bp - 0x28]
    mov dx, word [bp - 0x2a]
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
L_05ab:
    mov ax, word [bp - 0x24]
    mov dx, word [bp - 0x26]
    cmp ax, word [bp - 0x14]
    jl short L_05c9
    jg short L_05bd
    cmp dx, word [bp - 0x16]
    jbe short L_05c9
L_05bd:
    mov ax, word [bp - 0x24]
    mov dx, word [bp - 0x26]
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
L_05c9:
    push word [bp - 0x14]
    push word [bp - 0x16]
    mov cx, word [bp - 0x28]
    mov bx, word [bp - 0x2a]
    TRR 0x33, dx, dx
    mov ax, 0xc8
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    add ax, strict word 0x14
    adc dx, 0
    mov word [bp - 0x28], dx
    mov word [bp - 0x2a], ax
    push word [bp - 0x14]
    push word [bp - 0x16]
    mov cx, word [bp - 0x24]
    mov bx, word [bp - 0x26]
    TRR 0x33, dx, dx
    mov ax, 0xc8
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    add ax, strict word 0x14
    adc dx, 0
    mov word [bp - 0x24], dx
    mov word [bp - 0x26], ax
    push word [bp - 0x2a]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 0xa], ax
    push word [bp - 0x26]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 0xc], ax
    push word [bp - 0x2a]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 2], ax
    push word [bp - 0x26]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 4], ax
    mov ax, word [bp - 0xa]
    cmp ax, word [bp - 0xc]
    jbe short L_0678
    mov bx, word [bp - 4]
    inc bx
    mov ax, word [bp - 2]
    TRR 0x33, dx, dx
    div bx
    inc ax
    mov word [bp - 6], ax
    mov byte [bp - 0xe], 1
    jmp short L_069b
L_0678:
    mov ax, word [bp - 2]
    cmp ax, word [bp - 4]
    jb short L_0683
    jmp near L_0d56
L_0683:
    mov bx, word [bp - 2]
    inc bx
    mov ax, word [bp - 4]
    TRR 0x33, dx, dx
    div bx
    inc ax
    mov word [bp - 6], ax
    mov byte [bp - 0xe], 0
    jmp short L_069b
    db 0xe9,0xbb,0x06
L_069b:
    cmp word [bp - 6], 2
    jbe short L_06a6
    mov word [bp - 6], 2
L_06a6:
    mov byte [bp - 0x2b], 0xff
    mov byte [bp - 0x2c], 0
    mov di, 0xffff
    mov word [bp - 8], 0xffff
    mov si, word [bp - 0x18]
    jmp near L_08b6
L_06bc:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp - 0x1e]
    je short L_06db
    jmp near L_08b5
L_06db:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    cmp ax, word [bp - 0x1c]
    je short L_0700
    jmp near L_08b5
L_0700:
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
    cmp al, byte [bp - 0xe]
    je short L_0732
    jmp near L_0850
L_0732:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp - 0x2b]
    jb short L_0780
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp - 0x2b]
    je short L_076d
    jmp near L_08b5
L_076d:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0780
    jmp near L_08b5
L_0780:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 0x11], al
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x40
    je short L_07cc
    mov al, byte [bp - 0xe]
    mov ah, 0
    xor ax, strict word 1
    lea dx, [bp - 0x20]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp byte [ss:bx], 2
    jge short L_07cc
    jmp near L_08b5
L_07cc:
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 8
    je short L_07fe
    mov al, byte [bp - 0xe]
    mov ah, 0
    xor ax, strict word 1
    lea dx, [bp - 0x20]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp byte [ss:bx], 1
    jge short L_07fe
    jmp near L_08b5
L_07fe:
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 0x10
    je short L_0830
    mov al, byte [bp - 0xe]
    mov ah, 0
    xor ax, strict word 1
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp byte [ss:bx], 0
    jge short L_0830
    jmp near L_08b5
L_0830:
    TRR 0x8b, di, si
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov byte [bp - 0x2b], al
    jmp short L_08b5
    db 0xeb,0x65
L_0850:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp - 0x2c]
    ja short L_0898
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp - 0x2c]
    jne short L_08b5
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08b5
L_0898:
    mov word [bp - 8], si
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov byte [bp - 0x2c], al
L_08b5:
    inc si
L_08b6:
    cmp si, word [bp - 0x1a]
    jg short L_08be
    jmp near L_06bc
L_08be:
    cmp word [bp - 8], -1
    jne short L_08c7
    jmp near L_0d56
L_08c7:
    cmp di, -1
    je short L_08cf
    jmp near L_09cc
L_08cf:
    mov ax, word [bp - 8]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xc]
    push ax
    mov ax, word [bp - 8]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x1315:0x0057   ; [reloc]
    add sp, 6
    push 0
    push 0
    push 0
    push 0
    push word [bp - 8]
    call 0x1315:0x007a   ; [reloc]
    add sp, 0xa
    mov ax, word [bp - 8]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 0x11], al
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 0xd], al
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_095d
    jmp near L_0d56
L_095d:
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ds
    push 0x5680
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp near L_0d56
    db 0xe9,0x8a,0x03
L_09cc:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    cmp ax, word [bp - 6]
    ja short L_0a06
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    mov word [bp - 6], ax
L_0a06:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    sub al, byte [bp - 6]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0xe], al
    mov ax, word [bp - 8]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    mov al, byte [bp - 6]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x13d5:0x0043   ; [reloc]
    add sp, 0xa
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x137f:0x002a   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xe], 0
    jne short L_0ab5
    jmp near L_0d56
L_0ab5:
    push di
    nop
    push cs
    call L_181d
    add sp, 2
    mov ax, word [bp - 8]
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
    test word [es:bx + 0x2714], 4
    jne short L_0af0
    jmp near L_0bcf
L_0af0:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 1
    je short L_0b0e
    jmp near L_0bcf
L_0b0e:
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x1389:0x0043   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0b3a
    jmp near L_0bcf
L_0b3a:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    or word [es:bx + 0x14], 1
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
    TRR 0x8b, ax, di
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
    push 0x56bb
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0bcf:
    mov ax, word [bp - 8]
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
    test word [es:bx + 0x2714], 0xc00
    jne short L_0c01
    jmp near L_0d56
L_0c01:
    push 3
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x1389:0x0043   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0c2d
    jmp near L_0d56
L_0c2d:
    mov ax, word [bp - 8]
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
    test word [es:bx + 0x2714], 0x800
    je short L_0c62
    mov byte [bp - 0x10], 2
    jmp short L_0c66
L_0c62:
    mov byte [bp - 0x10], 1
L_0c66:
    mov al, byte [bp - 0x10]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908e]
    TRR 0x03, dx, ax
    push word [es:0x9090]
    push dx
    call 0x1389:0x0052   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_0cd9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0ca8
    push ds
    push 0x56f8
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
L_0ca8:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xe], 0
    je short L_0cd9
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    dec byte [es:bx + 0xe]
L_0cd9:
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
    TRR 0x8b, ax, di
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
    push 0x5700
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_0d56:
    pop di
    pop si
    leave
    retf
L_0d5a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_0d6f
    jmp near L_1003
L_0d6f:
    TRR 0x33, si, si
    jmp short L_0d8c
L_0d73:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x19], 0
    inc si
L_0d8c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_0d73
    TRR 0x33, si, si
    jmp near L_0e4f
L_0d9d:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x18], 0
    jne short L_0dba
    jmp near L_0e45
L_0dba:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x19]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e3d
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
    jne short L_0e3d
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    push cs
    call L_0000
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_0e45
L_0e3d:
    push si
    push cs
    call L_026e
    add sp, 2
L_0e45:
    push si
    nop
    push cs
    call L_1bff
    add sp, 2
    inc si
L_0e4f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0e5e
    jmp near L_0d9d
L_0e5e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x20
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    dec ax
    TRR 0x8b, si, ax
    jmp near L_0ffc
L_0e79:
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
    je short L_0e99
    jmp near L_0ffb
L_0e99:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0eab
    jmp near L_0f6e
L_0eab:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0ee7
    jmp near L_0f6e
L_0ee7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    dec ax
    TRR 0x8b, di, ax
    jmp short L_0f0d
L_0ef7:
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], si
    je short L_0f11
    dec di
L_0f0d:
    TRR 0x0b, di, di
    jge short L_0ef7
L_0f11:
    TRR 0x0b, di, di
    jl short L_0f18
    jmp near L_0ff4
L_0f18:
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
    je short L_0f53
    push 0
    push 0xb
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    jmp short L_0f5f
L_0f53:
    push 0
    push 8
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_0f5f:
    push si
    call 0x1322:0x0034   ; [reloc]
    add sp, 2
    jmp near L_0ff4
    db 0xe9,0x86,0x00
L_0f6e:
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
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
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ds
    push 0x5739
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push si
    call 0x1322:0x0034   ; [reloc]
    add sp, 2
L_0ff4:
    les bx, [bp + 6]
    mov byte [es:bx], 1
L_0ffb:
    dec si
L_0ffc:
    TRR 0x0b, si, si
    jl short L_1003
    jmp near L_0e79
L_1003:
    pop di
    pop si
    pop bp
    retf
L_1007:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov di, word [es:bx + 0x39]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov word [bp - 2], ax
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 3], al
    mov al, byte [bp + 6]
    cmp al, byte [bp - 3]
    je short L_1072
    TRR 0x8b, ax, di
    dec ax
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    shl ax, 1
    TRR 0x03, bx, ax
    mov si, word [es:bx]
    jmp short L_1092
L_1072:
    TRR 0x8b, ax, di
    sub ax, strict word 2
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    shl ax, 1
    TRR 0x03, bx, ax
    mov si, word [es:bx]
L_1092:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 4], al
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp + 6]
    je short L_10cb
    mov al, 1
    jmp short L_112a
L_10cb:
    mov al, byte [bp - 4]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    jne short L_10e9
    mov al, 1
    jmp short L_112a
L_10e9:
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
    jne short L_1128
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1128
    mov al, 1
    jmp short L_112a
L_1128:
    mov al, 0
L_112a:
    pop di
    pop si
    leave
    retf
L_112e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xda
    push si
    push di
    mov byte [0x91e2], 0
    mov byte [bp - 2], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_1150
    jmp near L_1819
L_1150:
    mov byte [bp - 8], 0
    mov byte [bp - 0x12], 0
    mov word [bp - 4], 0
    jmp near L_15f8
L_1160:
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_117a
    jmp near L_15f5
L_117a:
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 7], al
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov byte [bp - 5], al
    mov al, byte [bp - 5]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov dx, 0x1000
    TRR 0x8a, cl, al
    shl dx, cl
    mov word [bp - 0xa], dx
    mov al, 0
    mov cl, byte [bp - 5]
    shl al, cl
    mov byte [bp - 6], al
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 0xc], ax
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov di, word [es:bx + 0x3b]
    mov word [bp - 0xe], 0
    mov si, 0xfffe
    jmp short L_1227
L_1202:
    mov ax, word [bp - 0xc]
    TRR 0x03, ax, si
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
    mov ax, word [es:bx]
    or word [bp - 0xe], ax
    inc si
L_1227:
    cmp si, 2
    jl short L_1202
    mov al, byte [bp - 6]
    mov ah, 0
    test word [bp - 0xe], ax
    jne short L_1263
    mov ax, word [bp - 0xa]
    test word [bp - 0xe], ax
    je short L_1263
    mov al, byte [bp - 4]
    push ax
    push cs
    call L_1007
    add sp, 2
    TRR 0x0a, al, al
    je short L_1263
    mov al, byte [bp - 5]
    push ax
    push di
    push word [bp - 0xc]
    nop
    push cs
    call L_1eeb
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1292
L_1263:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x164], 0
    je short L_1276
    cmp byte [bp - 5], 0
    jne short L_1292
L_1276:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x165], 0
    jne short L_1286
    jmp near L_15f5
L_1286:
    mov al, byte [bp - 5]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1292
    jmp near L_15f5
L_1292:
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x164], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x165], 0
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 5], 0
    je short L_12d7
    push 0
    push 0x2c
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x6a86]
    mov byte [bp - 8], 1
    jmp short L_12e3
L_12d7:
    push 0
    push 0x44
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_12e3:
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x800
    je short L_133b
    push 0xa000
    push di
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push cs
    call L_0000
    add sp, 2
    push ax
    push ds
    push 0x576a
    push ss
    lea ax, [bp - 0x8a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp short L_13a2
L_133b:
    push 0xa000
    push di
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x39]
    push cs
    call L_0000
    add sp, 2
    push ax
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ss
    lea ax, [bp - 0xda]
    push ax
    call 0x1322:0x002a   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ds
    push 0x578d
    push ss
    lea ax, [bp - 0x8a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_13a2:
    mov al, byte [bp - 1]
    mov ah, 0
    cmp ax, word [bp - 4]
    je short L_13d7
    push 0xff
    push ss
    lea ax, [bp - 0x11]
    push ax
    push di
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    dec ax
    push ax
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    jmp short L_1402
L_13d7:
    push 0xff
    push ss
    lea ax, [bp - 0x11]
    push ax
    push di
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    sub ax, strict word 2
    push ax
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
L_1402:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0xff
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x3d], 0
    mov byte [bp - 0x12], 1
    call 0x1356:0x004d   ; [reloc]
    push 0x5a
    call 0x12c4:0x0052   ; [reloc]
    add sp, 2
    push 2
    push 0
    push ss
    lea ax, [bp - 0x10]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    cmp byte [bp - 5], 0
    jne short L_144f
    jmp near L_15ad
L_144f:
    mov al, byte [bp - 4]
    push ax
    call 0x13c2:0x0020   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1464
    jmp near L_15e9
L_1464:
    TRR 0x33, si, si
    jmp short L_149f
L_1468:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_149e
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    lea dx, [bp - 0x10]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 1
L_149e:
    inc si
L_149f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_1468
    mov al, byte [bp - 0xf]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1529
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9210], 2
    jb short L_1529
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x6a88]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1529
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x33], 2
    je short L_1525
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x33], 1
    jne short L_1529
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 9
    jb short L_1529
L_1525:
    mov byte [bp - 2], 1
L_1529:
    cmp byte [bp - 2], 0
    je short L_156d
    push 5
    push 0
    push 0
    mov bx, word [bp - 4]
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
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push 2
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
    jmp short L_15e9
L_156d:
    push 6
    push 0
    push 0
    mov bx, word [bp - 4]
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
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push 3
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
    jmp short L_15e9
    db 0xeb,0x3c
L_15ad:
    push 4
    push 0
    push 0
    mov bx, word [bp - 4]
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
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push 1
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
L_15e9:
    mov al, byte [bp - 4]
    push ax
    nop
    push cs
    call L_190b
    add sp, 2
L_15f5:
    inc word [bp - 4]
L_15f8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 4]
    jle short L_160b
    jmp near L_1160
L_160b:
    cmp byte [bp - 0x12], 0
    jne short L_1614
    jmp near L_1819
L_1614:
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    push 2
    push 0
    push ss
    lea ax, [bp - 0x10]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 4], 0
    jmp short L_166f
L_1634:
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_166c
    mov bx, word [bp - 4]
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    lea dx, [bp - 0x10]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 1
L_166c:
    inc word [bp - 4]
L_166f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    cmp ax, word [bp - 4]
    jg short L_1634
    cmp byte [bp - 1], 0xff
    je short L_16a3
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3d]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1717
L_16a3:
    push 0
    push 0x44
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x44
    push 0xa000
    push ds
    push 0x57af
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8990], 1
    call 0x13c8:0x0020   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x13ac:0x0034   ; [reloc]
    call 0x13c8:0x0025   ; [reloc]
    call 0x12de:0x0039   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    jmp near L_1819
L_1717:
    mov al, byte [bp - 0xf]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_173a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9210], 1
    jne short L_173a
    push 1
    call 0x139b:0x0020   ; [reloc]
    add sp, 2
    jmp near L_1819
L_173a:
    cmp byte [bp - 8], 0
    jne short L_1743
    jmp near L_1819
L_1743:
    mov al, byte [bp - 0xf]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_174f
    jmp near L_1819
L_174f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9210], 2
    jae short L_175f
    jmp near L_1819
L_175f:
    call 0x12f8:0x002a   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0x54
    push 0
    push 0x54
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push 0xa000
    push ds
    push 0x57e3
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f4]
    shl al, 4
    push ax
    call 0x12c4:0x0052   ; [reloc]
    add sp, 2
    cmp byte [bp - 2], 0
    je short L_17f0
    call 0x13c8:0x0020   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x13ac:0x0034   ; [reloc]
    push 0xa000
    push ds
    push 0x5802
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    call 0x13c8:0x0025   ; [reloc]
    call 0x12de:0x0039   ; [reloc]
    call 0x1391:0x0057   ; [reloc]
    call 0x13d5:0x0089   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    jmp short L_1809
L_17f0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f4]
    mov ah, 0
    shl ax, 4
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
L_1809:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    call 0x12f8:0x002a   ; [reloc]
L_1819:
    pop di
    pop si
    leave
    retf
L_181d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 6]
    push 0
    push 0x8000
    call 0x0000:0x0ce1   ; [reloc]
    cwd
    mov cl, 3
    call 0x0000:0x0a72   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x0b, ax, ax
    je short L_1847
    jmp near L_1908
L_1847:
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
    test word [es:bx + 0x2712], 0x2000
    jne short L_1878
    jmp near L_1908
L_1878:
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
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    jl short L_1908
    dec byte [bp - 1]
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
    mov al, byte [bp - 1]
    push ax
    call 0x1363:0x0034   ; [reloc]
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
L_1908:
    pop si
    leave
    retf
L_190b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov word [bp - 6], 0xffff
    mov word [bp - 8], 0xffff
    mov byte [bp - 3], 0xff
    mov byte [bp - 4], 0xff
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
    je short L_1946
    jmp near L_1a29
L_1946:
    mov cl, 0
    jmp near L_1a16
L_194b:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_1968
    jmp near L_1a14
L_1968:
    TRR 0x8a, al, cl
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
    jne short L_1a14
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x39]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    TRR 0x8a, dl, cl
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x3b]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    cmp di, word [bp - 6]
    jae short L_1a14
    mov word [bp - 6], di
    TRR 0x8a, al, cl
    mov byte [bp - 3], al
L_1a14:
    inc cl
L_1a16:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    TRR 0x3a, al, cl
    jbe short L_1a26
    jmp near L_194b
L_1a26:
    jmp near L_1af7
L_1a29:
    mov cl, 0
    jmp near L_1ae7
L_1a2e:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_1a4b
    jmp near L_1ae5
L_1a4b:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1ae5
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x39]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    TRR 0x8a, dl, cl
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    mov dl, byte [bp + 6]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    sub ax, word [es:bx + 0x3b]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    shl ax, 1
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    cmp di, word [bp - 8]
    jae short L_1ae5
    mov word [bp - 8], di
    TRR 0x8a, al, cl
    mov byte [bp - 4], al
L_1ae5:
    inc cl
L_1ae7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    TRR 0x3a, al, cl
    jbe short L_1af7
    jmp near L_1a2e
L_1af7:
    TRR 0x33, si, si
    jmp near L_1b9e
L_1afc:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 6]
    je short L_1b1b
    jmp near L_1b9d
L_1b1b:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [bp - 3]
    mov byte [es:bx + 0x1a], al
    cmp byte [bp - 4], 0xff
    je short L_1b9d
    mov al, byte [bp - 4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 8], ax
    mov al, byte [bp - 4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0xa], ax
L_1b9d:
    inc si
L_1b9e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_1bad
    jmp near L_1afc
L_1bad:
    mov word [bp - 2], 0xf8
    jmp short L_1bed
L_1bb4:
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    cmp al, byte [bp + 6]
    jne short L_1bea
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 2], 0xff
L_1bea:
    inc word [bp - 2]
L_1bed:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    cmp ax, word [bp - 2]
    ja short L_1bb4
    pop di
    pop si
    leave
    retf
L_1bff:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov di, word [bp + 6]
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    test word [es:bx + 0x14], 1
    jne short L_1c28
    jmp near L_1ee7
L_1c28:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    mov word [bp - 2], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov word [bp - 4], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x18]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1c82
    jmp near L_1dd0
L_1c82:
    mov byte [bp - 5], 0
    TRR 0x33, si, si
    jmp short L_1cd9
L_1c8a:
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
    test word [es:bx + 0x2712], 1
    je short L_1cd8
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xf], 6
    jb short L_1cd8
    mov byte [bp - 5], 1
    jmp short L_1ce5
L_1cd8:
    inc si
L_1cd9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_1c8a
L_1ce5:
    mov al, byte [bp - 5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1d2f
    TRR 0x33, si, si
    jmp short L_1d2a
L_1cf2:
    push word [bp - 4]
    mov ax, word [bp - 2]
    TRR 0x03, ax, si
    add ax, strict word 0xfffe
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 6], al
    mov al, byte [bp - 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x100
    je short L_1d29
    mov byte [bp - 5], 1
    jmp short L_1d2f
L_1d29:
    inc si
L_1d2a:
    cmp si, 4
    jl short L_1cf2
L_1d2f:
    cmp byte [bp - 5], 0
    jne short L_1d38
    jmp near L_1dd0
L_1d38:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    and word [es:bx + 0x14], 0xfffe
    push 0xa000
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
    TRR 0x8b, ax, di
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
    push 0x5841
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp near L_1ee7
L_1dd0:
    push 0x28
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1de3
    jmp near L_1ee7
L_1de3:
    TRR 0x33, si, si
    jmp short L_1e16
L_1de7:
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
    test word [es:bx + 0x2714], 4
    jne short L_1e22
    inc si
L_1e16:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_1de7
L_1e22:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_1e31
    jmp near L_1ee7
L_1e31:
    push 0xa000
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    push cs
    call L_0000
    add sp, 2
    push ax
    TRR 0x8b, ax, di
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
    push 0x5879
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    push ax
    push di
    call 0x1322:0x007a   ; [reloc]
    add sp, 6
L_1ee7:
    pop di
    pop si
    leave
    retf
L_1eeb:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_1f00
    mov al, 0
    jmp short L_1f7c
L_1f00:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    cmp ax, word [bp + 8]
    jne short L_1f2f
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 2
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    push cs
    call L_0000
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    je short L_1f33
L_1f2f:
    mov al, 0
    jmp short L_1f7c
L_1f33:
    TRR 0x33, si, si
    jmp short L_1f6b
L_1f37:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    jne short L_1f6a
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2f,0x00   ; mov al, byte ptr es:[bx + 0x2f]
    cmp al, byte [bp + 0xa]
    jne short L_1f6a
    mov al, 1
    jmp short L_1f7c
L_1f6a:
    inc si
L_1f6b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_1f37
    mov al, 0
L_1f7c:
    pop si
    pop bp
    retf
