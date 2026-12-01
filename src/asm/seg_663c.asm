; reconstructed from STRONG.EXE flat seg 663c (9319 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    mov word [bp - 0xc], ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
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
    mov al, byte [es:bx + si + 0x94]
    cbw
    mov word [bp - 8], ax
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
    mov word [bp - 6], ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x128]
    cbw
    mov word [bp - 4], ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x129]
    cbw
    mov word [bp - 2], ax
    cmp word [bp - 0xc], 0
    jne short L_00db
    cmp word [bp - 0xa], 0
    je short L_00e7
L_00db:
    cmp word [bp - 4], 0
    jne short L_00f3
    cmp word [bp - 2], 0
    jne short L_00f3
L_00e7:
    cmp word [bp - 8], 0
    je short L_0117
    cmp word [bp - 6], 0
    je short L_0117
L_00f3:
    cmp word [bp - 8], 0
    jne short L_011b
    cmp word [bp - 6], 0
    jne short L_011b
    cmp word [bp - 0xc], 0
    je short L_0117
    cmp word [bp - 0xa], 0
    je short L_0117
    cmp word [bp - 4], 0
    je short L_0117
    cmp word [bp - 2], 0
    jne short L_011b
L_0117:
    mov al, 0
    jmp short L_011d
L_011b:
    mov al, 1
L_011d:
    pop di
    pop si
    leave
    retf
L_0121:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, 0x94
    jge short L_013f
    TRR 0x0b, si, si
    jl short L_013f
    cmp di, 0x3c
    jge short L_013f
    TRR 0x0b, di, di
    jge short L_0143
L_013f:
    TRR 0x33, ax, ax
    jmp short L_0175
L_0143:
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
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
L_0175:
    pop di
    pop si
    pop bp
    retf
L_0179:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, 0x94
    jge short L_0197
    TRR 0x0b, si, si
    jl short L_0197
    cmp di, 0x3c
    jge short L_0197
    TRR 0x0b, di, di
    jge short L_019b
L_0197:
    TRR 0x33, ax, ax
    jmp short L_01b7
L_019b:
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
L_01b7:
    pop di
    pop si
    pop bp
    retf
L_01bb:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    mov byte [bp - 1], 0xff
    TRR 0x33, si, si
    jmp near L_029e
L_01cf:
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
    cmp ax, word [bp + 8]
    je short L_01f5
    jmp near L_029d
L_01f5:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 0xa]
    je short L_0214
    jmp near L_029d
L_0214:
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
    jne short L_029d
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    TRR 0x3b, ax, di
    jle short L_029d
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp - 1]
    jae short L_029d
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 1], al
    les bx, [bp + 0xc]
    mov word [es:bx], si
L_029d:
    inc si
L_029e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_02ad
    jmp near L_01cf
L_02ad:
    cmp byte [bp - 1], 0xff
    jne short L_02b8
    mov ax, 0xffff
    jmp short L_02bd
L_02b8:
    mov al, byte [bp - 1]
    mov ah, 0
L_02bd:
    pop di
    pop si
    leave
    retf
L_02c1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    les bx, [bp + 0xe]
    mov byte [es:bx], 0
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp + 6], ax
    les bx, [bp + 0xa]
    mov word [es:bx], 0xffff
    mov word [bp - 4], 0xffff
    mov di, 0xffff
    mov word [bp - 2], 0xffff
    TRR 0x33, si, si
    jmp near L_044a
L_02f8:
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
    cmp ax, word [bp + 6]
    je short L_031e
    jmp near L_0449
L_031e:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 8]
    je short L_033d
    jmp near L_0449
L_033d:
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
    je short L_036f
    mov al, 0
    jmp near L_04d4
L_036f:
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
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_039f
    jmp near L_0449
L_039f:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x1a], 0xff
    jne short L_03bc
    jmp near L_0449
L_03bc:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp + 0x12]
    jne short L_03e0
    les bx, [bp + 0xa]
    mov word [es:bx], si
    jmp short L_0400
L_03e0:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [0x74ac]
    jne short L_0400
    mov word [bp - 4], si
L_0400:
    TRR 0x8b, di, si
    cmp word [bp - 2], -1
    je short L_042d
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    cmp ax, word [bp - 2]
    je short L_042d
    les bx, [bp + 0xe]
    mov byte [es:bx], 1
L_042d:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    mov word [bp - 2], ax
L_0449:
    inc si
L_044a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_0459
    jmp near L_02f8
L_0459:
    les bx, [bp + 0xa]
    cmp word [es:bx], -1
    jne short L_0484
    cmp word [bp - 4], -1
    je short L_0473
    les bx, [bp + 0xa]
    mov ax, word [bp - 4]
    mov word [es:bx], ax
    jmp short L_0484
L_0473:
    cmp di, -1
    je short L_0480
    les bx, [bp + 0xa]
    mov word [es:bx], di
    jmp short L_0484
L_0480:
    mov al, 0
    jmp short L_04d4
L_0484:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [0x74ac], al
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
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
    mov cl, byte [es:bx + 0x271c]
    mov al, 1
    shl al, cl
L_04d4:
    pop di
    pop si
    leave
    retf
L_04d8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x40
    push si
    push di
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp + 6], ax
    TRR 0x33, si, si
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov word [bp - 4], ax
    mov di, 0xffff
    jmp short L_054d
L_04fe:
    push ss
    lea ax, [bp - 4]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push di
    push cs
    call L_01bb
    add sp, 0xa
    TRR 0x8b, di, ax
    cmp di, -1
    je short L_0552
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 0x40]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    mov word [ss:bx], ax
    TRR 0x8b, bx, di
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x2c]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
L_054d:
    cmp si, 0xa
    jl short L_04fe
L_0552:
    cmp si, 1
    jg short L_0595
    les bx, [bp + 0xa]
    mov ax, word [bp - 4]
    mov word [es:bx], ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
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
    mov cl, byte [es:bx + 0x271c]
    mov al, 1
    shl al, cl
    jmp near L_067f
L_0595:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ds
    push 0x74b8
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push si
    push ss
    lea ax, [bp - 0x2c]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0618
    mov al, 0xff
    jmp short L_067f
L_0618:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x42]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx]
    les bx, [bp + 0xa]
    mov word [es:bx], ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [0x74ac], al
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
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
    mov cl, byte [es:bx + 0x271c]
    mov al, 1
    shl al, cl
L_067f:
    pop di
    pop si
    leave
    retf
L_0683:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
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
    je short L_06be
    mov al, 1
    jmp short L_0704
L_06be:
    push di
    push si
    push cs
    call L_0179
    add sp, 4
    mov word [bp - 2], ax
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
    test word [es:bx + 0x121], 0x18
    je short L_0702
    mov al, 1
    jmp short L_0704
L_0702:
    mov al, 0
L_0704:
    pop di
    pop si
    leave
    retf
L_0708:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp + 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x128]
    and ax, strict word 3
    cmp ax, strict word 3
    jne short L_073e
    mov al, 1
    jmp short L_0740
L_073e:
    mov al, 0
L_0740:
    pop bp
    retf
L_0742:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp + 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    je short L_0774
    mov al, 1
    jmp short L_0776
L_0774:
    mov al, 0
L_0776:
    pop bp
    retf
L_0778:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 8]
    mov di, word [bp + 0xa]
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x10
    jne short L_07a0
    jmp near L_0842
L_07a0:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0683
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07d8
    push di
    push si
    push cs
    call L_0683
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07d8
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_0683
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07d8
    mov al, 0
    jmp near L_0900
L_07d8:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0708
    add sp, 4
    TRR 0x0a, al, al
    je short L_080a
    push di
    push si
    push cs
    call L_0708
    add sp, 4
    TRR 0x0a, al, al
    je short L_080a
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_0708
    add sp, 4
    TRR 0x0a, al, al
    je short L_080a
    mov al, 0
    jmp near L_0900
L_080a:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0742
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0842
    push di
    push si
    push cs
    call L_0742
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0842
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_0742
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0842
    mov al, 0
    jmp near L_0900
L_0842:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 8
    jne short L_085f
    jmp near L_08fe
L_085f:
    push di
    push si
    push cs
    call L_0683
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0896
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0683
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0896
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0683
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0896
    mov al, 0
    jmp short L_0900
L_0896:
    push di
    push si
    push cs
    call L_0708
    add sp, 4
    TRR 0x0a, al, al
    je short L_08c7
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0708
    add sp, 4
    TRR 0x0a, al, al
    je short L_08c7
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0708
    add sp, 4
    TRR 0x0a, al, al
    je short L_08c7
    mov al, 0
    jmp short L_0900
L_08c7:
    push di
    push si
    push cs
    call L_0742
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08fe
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0742
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08fe
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0742
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08fe
    mov al, 0
    jmp short L_0900
L_08fe:
    mov al, 1
L_0900:
    pop di
    pop si
    pop bp
    retf
L_0904:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x87], 0xa
    jbe short L_092c
    mov si, 0xa
    jmp short L_0945
L_092c:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov si, word [es:bx + 0x87]
L_0945:
    push 0
    push 0xa
    TRR 0x8b, bx, si
    TRR 0x33, cx, cx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov dx, word [es:0x8993]
    mov ax, word [es:0x8991]
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    pop si
    leave
    retf
L_0976:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov cl, byte [bp + 6]
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp word [es:bx + 0x87], 0xa
    jbe short L_099d
    mov si, 0x64
    jmp short L_09bc
L_099d:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x87]
    mov dx, 0xa
    imul dx
    TRR 0x8b, si, ax
L_09bc:
    TRR 0x8b, ax, si
    pop si
    pop bp
    retf
L_09c1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0904
    add sp, 2
    add word [bp - 4], ax
    adc word [bp - 2], dx
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_0a02:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    cmp ax, word [bp + 0xa]
    jl short L_0a55
    jne short L_0a30
    cmp dx, word [bp + 8]
    jb short L_0a55
L_0a30:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 8]
    sub word [es:bx + 0x56], dx
    sbb word [es:bx + 0x58], ax
    jmp near L_0ae8
L_0a55:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    sub word [bp + 8], dx
    sbb word [bp + 0xa], ax
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], 0
    mov word [es:bx + 0x56], 0
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0904
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 8]
    cmp ax, word [bp - 2]
    jl short L_0ad1
    jne short L_0aba
    cmp dx, word [bp - 4]
    jb short L_0ad1
L_0aba:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov bx, word [bp - 4]
    mov es, ax
    sub word [es:0x8991], bx
    sbb word [es:0x8993], dx
    jmp short L_0ae8
L_0ad1:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp + 0xa]
    mov bx, word [bp + 8]
    mov es, ax
    sub word [es:0x8991], bx
    sbb word [es:0x8993], dx
    jmp short L_0ae8
L_0ae8:
    leave
    retf
L_0aea:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b0d
    mov al, 0
    jmp near L_0bbd
L_0b0d:
    push di
    push si
    call 0x136f:0x0039   ; [reloc]
    add sp, 4
    cmp ax, strict word 0xffff
    je short L_0b21
    mov al, 0
    jmp near L_0bbd
L_0b21:
    push di
    push si
    push cs
    call L_0121
    add sp, 4
    TRR 0x0b, ax, ax
    je short L_0b33
    mov al, 0
    jmp near L_0bbd
L_0b33:
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0121
    add sp, 4
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    jb short L_0b5f
    mov al, 0
    jmp short L_0bbd
L_0b5f:
    push di
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    push cs
    call L_0121
    add sp, 4
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 3
    jb short L_0b8d
    mov al, 0
    jmp short L_0bbd
L_0b8d:
    push di
    TRR 0x8b, ax, si
    add ax, strict word 0xfffd
    push ax
    push cs
    call L_0121
    add sp, 4
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 4
    jb short L_0bbb
    mov al, 0
    jmp short L_0bbd
L_0bbb:
    mov al, 1
L_0bbd:
    pop di
    pop si
    leave
    retf
L_0bc1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_0bd9
    mov al, 0
    jmp short L_0c34
L_0bd9:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 4
    jae short L_0bf9
    mov al, 4
    jmp short L_0c34
L_0bf9:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 9
    jae short L_0c32
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x86]
    inc al
    jmp short L_0c34
L_0c32:
    mov al, 0
L_0c34:
    leave
    retf
L_0c36:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x17
    je short L_0c5c
    mov al, 0
    jmp near L_0d5d
L_0c5c:
    mov si, 0xf8
    jmp short L_0cd4
L_0c61:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    TRR 0x8a, cl, al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x17
    jne short L_0cd3
    cmp cl, 0xff
    je short L_0cd3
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
    jne short L_0cd3
    mov al, 1
    jmp near L_0d5d
L_0cd3:
    inc si
L_0cd4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    ja short L_0c61
    TRR 0x33, di, di
    jmp short L_0d4f
L_0ce4:
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    TRR 0x8a, cl, al
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x17
    jne short L_0d4e
    cmp cl, 0xff
    je short L_0d4e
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
    jne short L_0d4e
    mov al, 1
    jmp short L_0d5d
L_0d4e:
    inc di
L_0d4f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x91df], di
    ja short L_0ce4
    mov al, 0
L_0d5d:
    pop di
    pop si
    leave
    retf
L_0d61:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x3f2
    push si
    push di
    mov di, word [bp + 8]
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    add al, 0xfe
    mov dl, byte [bp + 6]
    TRR 0x2a, dl, al
    mov byte [bp - 0x11], dl
    mov byte [bp - 0xd], 0
L_0d86:
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0xf], al
    mov al, byte [bp - 0xf]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x85]
    push ax
    call 0x13ba:0x0025   ; [reloc]
    add sp, 2
    mov byte [bp - 0x10], al
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x112]
    or ax, word [es:bx + 0x114]
    je short L_0e33
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x114]
    push word [es:bx + 0x112]
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    jmp short L_0e6a
L_0e33:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x74f0
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
L_0e6a:
    TRR 0x33, si, si
    mov byte [bp - 0xc], 0
    mov al, byte [bp - 0x10]
    push ax
    push cs
    call L_0c36
    add sp, 2
    TRR 0x0a, al, al
    je short L_0e98
    push ds
    push 0x74f4
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_0e98:
    push di
    push word [bp + 6]
    mov al, byte [bp - 0x10]
    push ax
    push cs
    call L_0778
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ec6
    push ds
    push 0x7518
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_0ec6:
    mov al, byte [bp - 0xf]
    push ax
    mov al, byte [bp - 0x10]
    push ax
    call 0x13ba:0x0034   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0edf
    jmp near L_1005
L_0edf:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x12
    jne short L_0f57
    push cs
    call L_0bc1
    TRR 0x0a, al, al
    je short L_0f3f
    push cs
    call L_0bc1
    mov ah, 0
    shl ax, 3
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4957]
    push word [es:bx + 0x4955]
    push ds
    push 0x753c
    push ss
    lea ax, [bp - 0xb2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    jmp near L_0ffe
L_0f3f:
    push ds
    push 0x7560
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    jmp near L_0ffe
    db 0xe9,0xa7,0x00
L_0f57:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x134], 0x80
    je short L_0fc3
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x134]
    mov ah, 0
    and ax, strict word 0x7f
    shl ax, 3
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x4957]
    push word [es:bx + 0x4955]
    push ds
    push 0x7581
    push ss
    lea ax, [bp - 0xb2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    jmp short L_0ffe
L_0fc3:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x134]
    mov ah, 0
    push ax
    push ds
    push 0x7599
    push ss
    lea ax, [bp - 0xb2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
L_0ffe:
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_1005:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 4
    je short L_1021
    jmp near L_10d0
L_1021:
    push di
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, word [bp + 6]
    TRR 0x2b, dx, ax
    push dx
    push cs
    call L_0aea
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_108c
    push di
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, word [bp + 6]
    TRR 0x2b, dx, ax
    inc dx
    push dx
    push cs
    call L_0aea
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_108c
    push di
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, word [bp + 6]
    TRR 0x2b, dx, ax
    add dx, 2
    push dx
    push cs
    call L_0aea
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_108c
    push di
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, word [bp + 6]
    TRR 0x2b, dx, ax
    add dx, 3
    push dx
    push cs
    call L_0aea
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_10d0
L_108c:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    push ds
    push 0x75b7
    push ss
    lea ax, [bp - 0xb2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_10d0:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    jne short L_115b
    cmp byte [bp - 0x11], 3
    je short L_1100
    push di
    mov ax, word [bp + 6]
    inc ax
    push ax
    push cs
    call L_0aea
    add sp, 4
    TRR 0x0a, al, al
    jne short L_115b
L_1100:
    cmp byte [bp - 0x11], 0
    je short L_1117
    push di
    mov ax, word [bp + 6]
    dec ax
    push ax
    push cs
    call L_0aea
    add sp, 4
    TRR 0x0a, al, al
    jne short L_115b
L_1117:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    push ds
    push 0x75d7
    push ss
    lea ax, [bp - 0xb2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_115b:
    push di
    push word [bp + 6]
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    push ax
    nop
    push cs
    call L_234a
    add sp, 6
    TRR 0x0a, al, al
    je short L_119b
    push ds
    push 0x75f9
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_119b:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11a], 2
    je short L_1211
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 1
    je short L_1211
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 2
    je short L_1211
    push di
    push word [bp + 6]
    call 0x1315:0x0061   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1211
    push ds
    push 0x7613
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_1211:
    push di
    push word [bp + 6]
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_126d
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    jne short L_126d
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 0
    jne short L_126d
    push ds
    push 0x763a
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov byte [bp - 0xc], 1
    jmp near L_1314
L_126d:
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x125]
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    push 3
    push 0x55
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0xf]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x102]
    push ax
    nop
    push cs
    call L_226e
    add sp, 0x10
    push dx
    push ax
    push ds
    push 0x7665
    push ss
    lea ax, [bp - 0xb2]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    lea dx, [bp - 0x3ca]
    TRR 0x03, ax, dx
    push ss
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
L_1314:
    mov al, byte [bp - 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1379
    push di
    push word [bp + 6]
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_1360
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    jne short L_1360
    mov al, byte [bp - 0x10]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 0
    je short L_1379
L_1360:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x3f2]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x7685
    mov byte [bp + si - 0xa], 1
    inc si
L_1379:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x3f2]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x768b
    mov byte [bp + si - 0xa], 2
    inc si
    cmp byte [bp + 0xe], 0
    je short L_13b1
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x3f2]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x769b
    mov byte [bp + si - 0xa], 3
    inc si
L_13b1:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x3f2]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x76a8
    mov byte [bp + si - 0xa], 4
    inc si
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 0xf]
    mov es, ax
    mov byte [es:0x5cef], dl
    push ss
    lea ax, [bp - 0x3ca]
    push ax
    push si
    push ss
    lea ax, [bp - 0x3f2]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0xe], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cef], 0xff
    cmp byte [bp - 0xe], 0
    je short L_1412
    mov al, byte [bp - 0xe]
    mov ah, 0
    lea dx, [bp - 0xb]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0xe], al
L_1412:
    mov byte [bp - 0xd], 0
    mov al, byte [bp - 0xe]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 4
    jbe short L_1425
    jmp near L_1698
L_1425:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xa8,0x16   ; jmp word ptr cs:[bx + 0x16a8]
    db 0xc6,0x46,0xf3,0x01,0xe9,0x65,0x02,0x8a,0x46,0xf1,0x50,0x0e,0xe8,0x86,0xf5,0x83,0xc4,0x02,0x8a,0x5e,0xf0,0xb7,0x00,0xb9,0x27,0x00,0x50,0x8b,0xc3,0x52,0xf7,0xe9,0xba,0x5d,0x09,0x5b,0x0b,0xdb,0x8b,0xd8,0x8e,0xc2,0x58,0x7e,0x03,0xe9,0x99,0x00,0x7c,0x0a,0x26,0x3b,0x87,0x25,0x01,0x72,0x03,0xe9,0x8d,0x00,0x8a,0x46,0xf0,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x8a,0x46,0xf1,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x02,0x00,0x26,0xff,0xb7,0x00,0x00,0x1e,0x68,0xad,0x76,0x16,0x8d,0x86,0x4e,0xff,0x50,0x9a,0x7a,0x00,0x37,0x13,0x83,0xc4,0x10,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc4,0x1e,0x5b,0x01,0x26,0x8b,0x47,0x02,0x26,0x8b,0x17,0xbb,0x10,0x14,0x8e,0xc3,0x26,0xa3,0x8c,0x89,0x26,0x89,0x16,0x8a,0x89,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x05,0x24,0x00,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0xa3,0x01,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x3e,0xdf,0x91,0x32,0x72,0x49,0x1e,0x68,0xe9,0x76,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc4,0x1e,0x5b,0x01,0x26,0x8b,0x47,0x02,0x26,0x8b,0x17,0xbb,0x10,0x14,0x8e,0xc3,0x26,0xa3,0x8c,0x89,0x26,0x89,0x16,0x8a,0x89,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x05,0x24,0x00,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0x4d,0x01,0x8a,0x46,0xf0,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x80,0xbf,0x1b,0x01,0x02,0x75,0x31,0x80,0x7e,0xef,0x03,0x74,0x11,0x57,0x8b,0x46,0x06,0x40,0x50,0x0e,0xe8,0x76,0xf5,0x83,0xc4,0x04,0x0a,0xc0,0x75,0x1a,0x80,0x7e,0xef,0x00,0x74,0x14,0x57,0x8b,0x46,0x06,0x48,0x50,0x0e,0xe8,0x5f,0xf5,0x83,0xc4,0x04,0x0a,0xc0,0x74,0x03,0xff,0x4e,0x06,0x8a,0x46,0xf0,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x80,0xbf,0x1b,0x01,0x04,0x75,0x08,0x8a,0x46,0xef,0xb4,0x00,0x29,0x46,0x06,0x8a,0x46,0xf0,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf7,0x87,0x21,0x01,0x20,0x00,0x74,0x0e,0x6a,0x00,0x6a,0x56,0x9a,0x20,0x00,0xf8,0x12,0x83,0xc4,0x04,0xeb,0x0c,0x6a,0x00,0x6a,0x4f,0x9a,0x20,0x00,0xf8,0x12,0x83,0xc4,0x04,0x8a,0x46,0xf0,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x6a,0x00,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x25,0x01,0x8a,0x46,0xf1,0x50,0x0e,0xe8,0xf8,0xf3,0x83,0xc4,0x06,0x8b,0x46,0x0a,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0x16,0x8d,0x46,0xf5,0x50,0x57,0xff,0x76,0x06,0x8a,0x46,0xf1,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xc4,0x9f,0x00,0x00,0x26,0x8a,0x87,0x85,0x00,0x50,0x9a,0x2a,0x00,0xba,0x13,0x83,0xc4,0x02,0x50,0x9a,0x2a,0x00,0x6f,0x13,0x83,0xc4,0x0c,0xc6,0x46,0xf3,0x01,0xeb,0x38,0xeb,0x36,0x8a,0x46,0xf1,0x50,0x9a,0x20,0x00,0xba,0x13,0x83,0xc4,0x02,0xeb,0x28,0x16,0x8d,0x46,0x0a,0x50,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x9d,0x89,0xff,0x76,0x06,0x0e,0xe8,0x52,0xee,0x83,0xc4,0x08,0x88,0x46,0x0c,0x80,0x7e,0x0c,0xff,0x75,0x06,0xc6,0x46,0xf3,0x01,0xeb,0x00
L_1698:
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_16a4
    jmp near L_0d86
L_16a4:
    pop di
    pop si
    leave
    retf
    db 0x2c,0x14,0x33,0x14,0x62,0x16,0x70,0x16,0x2c,0x14
L_16b2:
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
    jne short L_16d7
    mov al, 0
    jmp short L_1751
L_16d7:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    cmp ax, strict word 4
    je short L_1727
    cmp ax, strict word 5
    je short L_1711
    jmp short L_173d
L_1711:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    cmp al, 1
    jae short L_1723
    mov al, 1
    jmp short L_1751
L_1723:
    mov al, 0
    jmp short L_1751
L_1727:
    push 5
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    cmp al, 4
    jae short L_1739
    mov al, 1
    jmp short L_1751
L_1739:
    mov al, 0
    jmp short L_1751
L_173d:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    cmp al, 2
    jae short L_174f
    mov al, 1
    jmp short L_1751
L_174f:
    mov al, 0
L_1751:
    pop si
    pop bp
    retf
L_1754:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x28e
    push si
    push di
    mov di, word [bp + 0xc]
    TRR 0x33, si, si
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x28e]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x7706
    mov byte [bp + si - 0xa], 1
    inc si
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x116]
    or ax, word [es:bx + 0x118]
    je short L_17c7
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x118]
    mov dx, word [es:bx + 0x116]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x28e]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    jmp short L_17db
L_17c7:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x28e]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x770f
L_17db:
    mov byte [bp + si - 0xa], 2
    inc si
    cmp byte [bp + 6], 0
    je short L_17ff
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x28e]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x7716
    mov byte [bp + si - 0xa], 3
    inc si
L_17ff:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x28e]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x76a8
    mov byte [bp + si - 0xa], 4
    inc si
    mov byte [bp - 0x14], 0
L_181c:
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    push 3
    push 0x55
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x66]
    push ax
    nop
    push cs
    call L_226e
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x7723
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push ss
    lea ax, [bp - 0x266]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x5cef], al
    push ss
    lea ax, [bp - 0x266]
    push ax
    push si
    push ss
    lea ax, [bp - 0x28e]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x13], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cef], 0xff
    cmp byte [bp - 0x13], 0
    je short L_192c
    mov al, byte [bp - 0x13]
    mov ah, 0
    lea dx, [bp - 0xb]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0x13], al
L_192c:
    cmp byte [bp - 0x13], 1
    je short L_1935
    jmp near L_1abd
L_1935:
    push word [bp + 0xa]
    push cs
    call L_16b2
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1994
    push 0
    push 0x2f
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push ds
    push 0x7766
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    jmp near L_1a9b
L_1994:
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_19f3
    push 0
    push 0x2a
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push ds
    push 0x777e
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push 0x72
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    jmp near L_1a9b
L_19f3:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_1a4f
    push 0
    push 0x2a
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push ds
    push 0x778f
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push 0x70
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    jmp short L_1a9b
L_1a4f:
    push 0
    push 0x2b
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push ds
    push 0x77a9
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push 0x71
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
L_1a9b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    shl ax, 1
    add ax, strict word 0x12
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    mov byte [bp - 0x14], 1
    jmp near L_1b92
L_1abd:
    cmp byte [bp - 0x13], 2
    je short L_1ac6
    jmp near L_1b51
L_1ac6:
    mov word [bp - 0x10], ds
    mov word [bp - 0x12], 0x770f
    mov word [bp - 0xc], ds
    mov word [bp - 0xe], 0x77ba
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    push ds
    push 0x77bd
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    push 2
    push ss
    lea ax, [bp - 0x12]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x13], al
    cmp byte [bp - 0x13], 1
    jne short L_1b4b
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
L_1b4b:
    mov byte [bp - 0x14], 1
    jmp short L_1b92
L_1b51:
    cmp byte [bp - 0x13], 3
    jne short L_1b7f
    push ss
    lea ax, [bp + 0xa]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push cs
    call L_04d8
    add sp, 8
    mov byte [bp - 0x15], al
    cmp byte [bp - 0x15], 0xff
    jne short L_1b92
    mov byte [bp - 0x14], 1
    jmp short L_1b92
    db 0xeb,0x13
L_1b7f:
    cmp byte [bp - 0x13], 4
    je short L_1b8e
    mov al, byte [bp - 0x13]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1b92
L_1b8e:
    mov byte [bp - 0x14], 1
L_1b92:
    mov al, byte [bp - 0x14]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1b9e
    jmp near L_181c
L_1b9e:
    pop di
    pop si
    leave
    retf
L_1ba2:
    push bp
    TRR 0x8b, bp, sp
    cmp word [bp + 6], 1
    jne short L_1baf
    mov al, 0
    jmp short L_1bb1
L_1baf:
    mov al, 1
L_1bb1:
    pop bp
    retf
L_1bb3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x290
    push si
    push di
    mov di, word [bp + 0xc]
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 0x18], ax
    TRR 0x33, si, si
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x290]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x77f0
    mov byte [bp + si - 0xa], 1
    inc si
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x116]
    or ax, word [es:bx + 0x118]
    je short L_1c46
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x118]
    mov dx, word [es:bx + 0x116]
    TRR 0x8b, bx, si
    shl bx, 2
    lea cx, [bp - 0x290]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    jmp short L_1c5a
L_1c46:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x290]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x77f6
L_1c5a:
    mov byte [bp + si - 0xa], 2
    inc si
    cmp byte [bp + 6], 0
    je short L_1c7e
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x290]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x7716
    mov byte [bp + si - 0xa], 3
    inc si
L_1c7e:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x290]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x76a8
    mov byte [bp + si - 0xa], 4
    inc si
    mov byte [bp - 0xc], 0
L_1c9b:
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x1363:0x003e   ; [reloc]
    add sp, 2
    push dx
    push ax
    push 3
    push 0x55
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x68]
    push ax
    nop
    push cs
    call L_226e
    add sp, 0x10
    push dx
    push ax
    push word [bp - 0x18]
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x110]
    push word [es:bx + 0x10e]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x7800
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    push ss
    lea ax, [bp - 0x268]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x5cef], al
    push ss
    lea ax, [bp - 0x268]
    push ax
    push si
    push ss
    lea ax, [bp - 0x290]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0xb], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cef], 0xff
    cmp byte [bp - 0xb], 0
    je short L_1dae
    mov al, byte [bp - 0xb]
    mov ah, 0
    lea dx, [bp - 0xb]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0xb], al
L_1dae:
    cmp byte [bp - 0xb], 1
    je short L_1db7
    jmp near L_1f61
L_1db7:
    push 0
    push 0x56
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 0
    je short L_1de4
    mov al, byte [bp + 8]
    mov byte [bp - 0xf], al
    jmp short L_1e24
L_1de4:
    mov ax, word [bp + 0xa]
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
    cmp byte [es:bx + 0x271c], 5
    jne short L_1e1c
    mov al, byte [bp + 8]
    add al, 0x18
    mov byte [bp - 0xf], al
    jmp short L_1e24
L_1e1c:
    mov al, byte [bp + 8]
    add al, 6
    mov byte [bp - 0xf], al
L_1e24:
    mov al, byte [bp - 0xf]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x120]
    mov ah, 0
    mov word [bp - 0x12], ax
    mov al, byte [bp - 0xf]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov byte [es:bx + 0x120], 1
    push 0
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    mov al, byte [bp - 0xf]
    push ax
    call 0x136f:0x003e   ; [reloc]
    add sp, 0xe
    mov al, byte [bp - 0xf]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    mov bl, byte [bp - 0x12]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx + 0x120], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    mov al, byte [bp - 0xf]
    push ax
    call 0x1363:0x0057   ; [reloc]
    add sp, 8
    mov word [bp - 0x14], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    mov al, byte [bp - 0xf]
    push ax
    call 0x1363:0x005c   ; [reloc]
    add sp, 8
    mov word [bp - 0x16], ax
    push word [bp - 0x14]
    push cs
    call L_1ba2
    add sp, 2
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x74af]
    push word [bx + 0x74ad]
    push word [bp - 0x14]
    push word [bp - 0x16]
    push ds
    push 0x784a
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    shl ax, 1
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    mov byte [bp - 0xc], 1
    jmp near L_20d8
L_1f61:
    cmp byte [bp - 0xb], 2
    je short L_1f6a
    jmp near L_2097
L_1f6a:
    push 0
    push 0x30
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push 0
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    mov byte [bp - 0xc], 1
    mov ax, word [bp + 0xa]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0xe], al
    mov ax, word [bp - 0x18]
    mov dl, byte [bp - 0xe]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x56], ax
    adc word [es:bx + 0x58], 0
    mov al, byte [bp - 0xe]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov bl, byte [bp - 0xe]
    mov bh, 0
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x8c]
    jl short L_205f
    jg short L_2027
    cmp dx, word [es:bx + 0x8a]
    jbe short L_205f
L_2027:
    mov al, byte [bp - 0xe]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x8c]
    mov dx, word [es:bx + 0x8a]
    mov bl, byte [bp - 0xe]
    mov bh, 0
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], ax
    mov word [es:bx + 0x56], dx
L_205f:
    push word [bp - 0x18]
    push ds
    push 0x7891
    push ss
    lea ax, [bp - 0x68]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    shl ax, 1
    cwd
    push dx
    push ax
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    jmp short L_20d8
L_2097:
    cmp byte [bp - 0xb], 3
    jne short L_20c5
    push ss
    lea ax, [bp + 0xa]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push di
    push cs
    call L_04d8
    add sp, 8
    mov byte [bp - 0xd], al
    cmp byte [bp - 0xd], 0xff
    jne short L_20d8
    mov byte [bp - 0xc], 1
    jmp short L_20d8
    db 0xeb,0x13
L_20c5:
    cmp byte [bp - 0xb], 4
    je short L_20d4
    mov al, byte [bp - 0xb]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_20d8
L_20d4:
    mov byte [bp - 0xc], 1
L_20d8:
    mov al, byte [bp - 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_20e4
    jmp near L_1c9b
L_20e4:
    pop di
    pop si
    leave
    retf
L_20e8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 2], 0
    jmp short L_2150
L_20f4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov al, byte [bp - 2]
    mov ah, 0
    les bx, [bp + 6]
    mov dx, word [es:bx]
    TRR 0x2b, dx, ax
    push dx
    push cs
    call L_0121
    add sp, 4
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_214d
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    cmp al, byte [bp - 2]
    ja short L_213d
    mov byte [bp - 1], 0
    jmp short L_2148
L_213d:
    mov al, byte [bp - 2]
    mov ah, 0
    les bx, [bp + 6]
    sub word [es:bx], ax
L_2148:
    mov al, byte [bp - 1]
    jmp short L_2158
L_214d:
    inc byte [bp - 2]
L_2150:
    cmp byte [bp - 2], 4
    jb short L_20f4
    mov al, 0
L_2158:
    leave
    retf
L_215a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x0b, si, si
    jl short L_217d
    TRR 0x0b, di, di
    jl short L_217d
    TRR 0x8b, ax, si
    inc ax
    cmp ax, 0x94
    jge short L_217d
    TRR 0x8b, ax, di
    inc ax
    cmp ax, strict word 0x3c
    jl short L_2181
L_217d:
    mov al, 2
    jmp short L_21cf
L_2181:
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
    and ax, strict word 3
    cmp ax, strict word 3
    jne short L_21a9
    mov al, 2
    jmp short L_21cf
L_21a9:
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
    je short L_21cd
    mov al, 1
    jmp short L_21cf
L_21cd:
    mov al, 0
L_21cf:
    pop di
    pop si
    pop bp
    retf
L_21d3:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bp + 8]
    mov ah, 0
    push ax
    TRR 0x8b, ax, bx
    pop dx
    imul dx
    shr ax, 3
    TRR 0x8b, bx, ax
    TRR 0x8a, al, bl
    pop bp
    retf
L_21f1:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    push word [bp + 8]
    push si
    call 0x03aa:0x000b   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_2221
    TRR 0x8b, ax, si
    sub ax, strict word 9
    mov bx, 0x30
    TRR 0x33, dx, dx
    div bx
    push ax
    call 0x1400:0x0020   ; [reloc]
    add sp, 2
    mov al, 1
    jmp short L_2223
L_2221:
    mov al, 0
L_2223:
    pop si
    pop bp
    retf
L_2226:
    push bp
    TRR 0x8b, bp, sp
    mov cl, byte [bp + 6]
    cmp cl, 0xff
    jne short L_2235
    mov al, 0
    jmp short L_2255
L_2235:
    TRR 0x8a, al, cl
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_2253
    mov al, 0
    jmp short L_2255
L_2253:
    mov al, 1
L_2255:
    pop bp
    retf
L_2257:
    push bp
    TRR 0x8b, bp, sp
    cmp word [bp + 6], 0
    jg short L_2267
    mov dx, ds
    mov ax, 0x78b2
    jmp short L_226c
L_2267:
    mov dx, ds
    mov ax, 0x78c6
L_226c:
    pop bp
    retf
L_226e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    push word [bp + 0x10]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    cmp ax, word [bp + 0x12]
    ja short L_2298
    mov dx, word [bp + 0xc]
    mov ax, word [bp + 0xa]
    jmp near L_2346
L_2298:
    cmp byte [bp + 0x14], 2
    jne short L_22b5
    push word [bp + 0x10]
    push word [bp + 0xe]
    push ds
    push 0x78d8
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    jmp short L_22ca
L_22b5:
    push word [bp + 0x10]
    push word [bp + 0xe]
    push ds
    push 0x78db
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
L_22ca:
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_22f2
L_22d0:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + si]
    cbw
    les bx, [bp + 0xe]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa1]
    mov ah, 0
    TRR 0x03, di, ax
    les bx, [bp + 0xa]
    mov al, byte [es:bx + si]
    les bx, [bp + 6]
    mov byte [es:bx + si], al
    inc si
L_22f2:
    les bx, [bp + 0xa]
    cmp byte [es:bx + si], 0
    je short L_231a
    les bx, [bp + 0xa]
    mov al, byte [es:bx + si]
    cbw
    les bx, [bp + 0xe]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa1]
    mov ah, 0
    mov dx, word [bp - 2]
    TRR 0x03, dx, di
    TRR 0x03, dx, ax
    cmp dx, word [bp + 0x12]
    jle short L_22d0
L_231a:
    les bx, [bp + 6]
    mov byte [es:bx + si], 0x2e
    inc si
    les bx, [bp + 6]
    mov byte [es:bx + si], 0x2e
    inc si
    cmp byte [bp + 0x14], 2
    je short L_2338
    les bx, [bp + 6]
    mov byte [es:bx + si], 0x2e
    inc si
L_2338:
    les bx, [bp + 6]
    mov byte [es:bx + si], 0
    inc si
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
L_2346:
    pop di
    pop si
    leave
    retf
L_234a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 8]
    mov cx, word [bp + 0xa]
    cmp byte [bp + 6], 1
    jne short L_23a8
    TRR 0x8b, ax, cx
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov si, word [es:bx + 0x128]
    test si, 4
    jne short L_2397
    test si, 1
    jne short L_238f
    jmp near L_2461
L_238f:
    mov al, 1
    jmp near L_2463
    db 0xe9,0xca,0x00
L_2397:
    test si, 2
    jne short L_23a0
    jmp near L_2461
L_23a0:
    mov al, 1
    jmp near L_2463
    db 0xe9,0xb9,0x00
L_23a8:
    cmp byte [bp + 6], 2
    je short L_23b1
    jmp near L_2461
L_23b1:
    TRR 0x8b, ax, cx
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov si, word [es:bx + 0x128]
    test si, 1
    jne short L_23e1
    mov al, 0
    jmp near L_2463
L_23e1:
    TRR 0x8b, ax, cx
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    mov si, word [es:bx]
    test si, 1
    jne short L_2407
    mov al, 0
    jmp short L_2463
L_2407:
    TRR 0x8b, ax, cx
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov si, word [es:bx + 0x126]
    test si, 2
    jne short L_2436
    mov al, 0
    jmp short L_2463
L_2436:
    TRR 0x8b, ax, cx
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    mov si, word [es:bx - 2]
    test si, 2
    jne short L_245d
    mov al, 0
    jmp short L_2463
L_245d:
    mov al, 1
    jmp short L_2463
L_2461:
    mov al, 0
L_2463:
    pop di
    pop si
    pop bp
    retf
