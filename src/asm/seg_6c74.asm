; reconstructed from STRONG.EXE flat seg 6c74 (12142 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov byte [bp - 2], 0
    mov byte [bp - 1], 0
    jmp short L_002f
L_0011:
    TRR 0x33, si, si
    jmp short L_0027
L_0015:
    push ss
    lea ax, [bp - 2]
    push ax
    mov al, byte [bp - 1]
    push ax
    call 0x1363:0x0039   ; [reloc]
    add sp, 6
    inc si
L_0027:
    cmp si, 0xa
    jl short L_0015
    inc byte [bp - 1]
L_002f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    cmp al, byte [bp - 1]
    ja short L_0011
    cmp byte [bp - 2], 0
    je short L_0048
    call 0x12ef:0x0039   ; [reloc]
L_0048:
    pop si
    leave
    retf
L_004b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2ec
    push si
    push di
    mov ax, word [0x78e6]
    mov dx, word [0x78e4]
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
    call 0x1315:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8971], al
    mov byte [bp - 0x1c], 0
    call 0x1342:0x0043   ; [reloc]
    cmp byte [bp + 6], 3
    jl short L_008b
    mov byte [bp + 6], 3
L_008b:
    cmp byte [bp + 6], 0
    jge short L_0095
    mov byte [bp + 6], 0
L_0095:
    mov byte [bp - 0x1f], 0xff
    mov byte [bp - 0x22], 0xff
    mov al, byte [bp + 6]
    cbw
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899f]
    TRR 0x03, dx, ax
    add dx, -2
    mov word [bp - 0x18], dx
    push ss
    lea ax, [bp - 0x18]
    push ax
    call 0x13f1:0x008e   ; [reloc]
    add sp, 4
    mov byte [bp - 0x1b], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push word [bp - 0x18]
    call 0x13f1:0x0020   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    je short L_010e
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 0x22], al
L_010e:
    mov al, byte [bp + 6]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx - 0x6e29], -1
    je short L_019d
    mov al, byte [bp + 6]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0170
    mov al, byte [bp + 6]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0c,0x00,0x01   ; mov byte ptr es:[bx + 0xc], 1
L_0170:
    mov al, byte [bp + 6]
    mov byte [bp - 0x1f], al
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    mov byte [bp - 0x22], al
L_019d:
    mov al, byte [bp - 0x1b]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x80
    jne short L_01e8
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 2
    ja short L_01e8
    push 0
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x3f
    push ax
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_01e8:
    mov al, byte [bp - 0x22]
    push ax
    push ss
    lea ax, [bp - 0x20]
    push ax
    push ss
    lea ax, [bp - 0x1e]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x13f1:0x0048   ; [reloc]
    add sp, 0xe
    mov byte [bp - 0x1a], al
    cmp byte [bp - 0x1a], 0xff
    jne short L_0223
    call 0x13d5:0x007a   ; [reloc]
    jmp near L_0b3c
L_0223:
    mov al, byte [bp - 0x1a]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_022f
    jmp near L_05ac
L_022f:
    cmp byte [bp - 0x1f], 0xff
    jne short L_0238
    jmp near L_035f
L_0238:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    mov byte [bp - 0x1b], al
    push 2
    push 0xb9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x29c]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0b,0x00   ; mov al, byte ptr es:[bx + 0xb]
    mov ah, 0
    mov dx, 0x64
    imul dx
    mov dl, byte [bp - 0x1f]
    mov dh, 0
    shl dx, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    push ax
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    pop ax
    cwd
    idiv bx
    mov dx, 0x64
    TRR 0x2b, dx, ax
    push dx
    mov al, byte [bp - 0x1b]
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
    push 0x78ed
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_0591
L_035f:
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    jne short L_037c
    jmp near L_04f5
L_037c:
    mov al, byte [bp - 0x1b]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x130], 0x64
    jne short L_0398
    jmp near L_0481
L_0398:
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
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    mov al, byte [bp - 0x1b]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x130]
    mov ah, 0
    push ax
    mov al, byte [bp - 0x1b]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x130]
    push ax
    TRR 0x8b, ax, di
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    push ax
    call 0x13f1:0x0098   ; [reloc]
    add sp, 4
    mov ah, 0
    push ax
    mov al, byte [bp - 0x1b]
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
    push 0x790d
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push di
    nop
    push cs
    call L_2e8e
    add sp, 2
    TRR 0x0a, al, al
    jne short L_0469
    jmp near L_0591
L_0469:
    push ds
    push 0x7925
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    jmp near L_0591
    db 0xe9,0x10,0x01
L_0481:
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
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    mov al, byte [bp - 0x1b]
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
    push 0x7947
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_0591
    db 0xe9,0x9c,0x00
L_04f5:
    mov al, byte [bp - 0x1b]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0518
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push word [bp - 0x18]
    call 0x13f1:0x0093   ; [reloc]
    add sp, 4
    mov byte [bp - 0x23], al
    jmp short L_051c
L_0518:
    mov byte [bp - 0x23], 0
L_051c:
    cmp byte [bp - 0x23], 2
    jne short L_0536
    push ds
    push 0x7957
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_0591
L_0536:
    cmp byte [bp - 0x23], 1
    jne short L_0550
    push ds
    push 0x795e
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_0591
L_0550:
    mov al, byte [bp - 0x1b]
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
    push 0x7965
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
L_0591:
    push ss
    lea ax, [bp - 0x224]
    push ax
    push 1
    push ss
    lea ax, [bp - 0x16]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x19], al
    jmp near L_0b27
L_05ac:
    cmp byte [bp - 0x1f], 0xff
    jne short L_05b5
    jmp near L_0a4b
L_05b5:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    mov byte [bp - 0x1b], al
    TRR 0x33, si, si
    cmp byte [bp - 0x1b], 0
    je short L_05fd
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x24c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x7969
    mov byte [bp + si - 0x12], 1
    inc si
L_05fd:
    cmp byte [bp - 0x20], 0
    je short L_061c
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x24c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x7971
    mov byte [bp + si - 0x12], 2
    inc si
L_061c:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x24c]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x78e8
    mov byte [bp + si - 0x12], 3
    inc si
    mov byte [bp - 0x21], 0
L_0639:
    cmp byte [bp - 0x1b], 0
    jne short L_0642
    jmp near L_07b5
L_0642:
    mov ax, word [bp - 0x1e]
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
    push 0x5f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, word [bp - 0x1e]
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
    lea ax, [bp - 0x2ec]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push 2
    push 0x5f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x29c]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0b,0x00   ; mov al, byte ptr es:[bx + 0xb]
    mov ah, 0
    mov dx, 0x64
    imul dx
    mov dl, byte [bp - 0x1f]
    mov dh, 0
    shl dx, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    push ax
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    pop ax
    cwd
    idiv bx
    mov dx, 0x64
    TRR 0x2b, dx, ax
    push dx
    mov al, byte [bp - 0x1b]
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
    push 0x797e
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x16
    push dx
    push ax
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_0900
L_07b5:
    mov ax, word [bp - 0x1e]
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
    push 0x4a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, word [bp - 0x1e]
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
    lea ax, [bp - 0x2ec]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push 2
    push 0x4a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x29c]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0b,0x00   ; mov al, byte ptr es:[bx + 0xb]
    mov ah, 0
    mov dx, 0x64
    imul dx
    mov dl, byte [bp - 0x1f]
    mov dh, 0
    shl dx, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    push ax
    mov ax, word [es:bx - 0x6e29]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x8b, bx, ax
    pop ax
    cwd
    idiv bx
    mov dx, 0x64
    TRR 0x2b, dx, ax
    push dx
    push ds
    push 0x79b9
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x12
    push dx
    push ax
    push ss
    lea ax, [bp - 0x224]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
L_0900:
    mov ax, word [bp - 0x1e]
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
    lea ax, [bp - 0x224]
    push ax
    push si
    push ss
    lea ax, [bp - 0x24c]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x19], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cef], 0xff
    cmp byte [bp - 0x19], 0
    je short L_095c
    mov al, byte [bp - 0x19]
    mov ah, 0
    lea dx, [bp - 0x13]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0x19], al
L_095c:
    cmp byte [bp - 0x19], 1
    je short L_0965
    jmp near L_09e7
L_0965:
    mov ax, word [bp - 0x24a]
    mov dx, word [bp - 0x24c]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    mov word [bp - 2], ds
    mov word [bp - 4], 0x7a02
    mov al, byte [bp - 0x1b]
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
    push 0x7a05
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    push 2
    push ss
    lea ax, [bp - 8]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x19], al
    cmp byte [bp - 0x19], 1
    jne short L_09e1
    mov al, byte [bp - 0x1f]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6e29]
    call 0x136f:0x002f   ; [reloc]
    add sp, 2
L_09e1:
    mov byte [bp - 0x21], 1
    jmp short L_0a3c
L_09e7:
    cmp byte [bp - 0x19], 2
    jne short L_0a29
    push ss
    lea ax, [bp - 0x1e]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov al, byte [bp + 6]
    cbw
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899f]
    TRR 0x03, dx, ax
    add dx, -2
    push dx
    call 0x13f1:0x004d   ; [reloc]
    add sp, 8
    mov byte [bp - 0x1a], al
    cmp byte [bp - 0x1a], 0xff
    jne short L_0a3c
    mov byte [bp - 0x21], 1
    jmp short L_0a3c
    db 0xeb,0x13
L_0a29:
    cmp byte [bp - 0x19], 3
    je short L_0a38
    mov al, byte [bp - 0x19]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a3c
L_0a38:
    mov byte [bp - 0x21], 1
L_0a3c:
    mov al, byte [bp - 0x21]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a48
    jmp near L_0639
L_0a48:
    jmp near L_0b27
L_0a4b:
    mov al, byte [bp - 0x1b]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 2
    je short L_0a89
    cmp di, 0xf8
    jae short L_0a89
    push ss
    lea ax, [bp - 0x1c]
    push ax
    push word [bp - 0x18]
    push word [bp - 0x1e]
    mov al, byte [bp - 0x1b]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    call 0x13f1:0x007f   ; [reloc]
    add sp, 0xc
    jmp near L_0b27
L_0a89:
    mov al, byte [bp - 0x1b]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x20
    je short L_0ac6
    cmp di, 0xf8
    jae short L_0ac6
    push ss
    lea ax, [bp - 0x1c]
    push ax
    push word [bp - 0x18]
    push word [bp - 0x1e]
    mov al, byte [bp - 0x1b]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    call 0x13f1:0x0089   ; [reloc]
    add sp, 0xc
    jmp short L_0b27
L_0ac6:
    mov al, byte [bp - 0x1b]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b02
    mov al, byte [bp - 0x20]
    push ax
    mov al, byte [bp - 0x1a]
    push ax
    push word [bp - 0x1e]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov al, byte [bp + 6]
    cbw
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899f]
    TRR 0x03, dx, ax
    add dx, -2
    push dx
    call 0x13f1:0x0075   ; [reloc]
    add sp, 0xa
    jmp short L_0b27
L_0b02:
    mov al, byte [bp - 0x20]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push word [bp - 0x18]
    push word [bp - 0x1e]
    push ss
    lea ax, [bp - 0x1c]
    push ax
    mov al, byte [bp + 6]
    push ax
    nop
    push cs
    call L_0b9c
    add sp, 0xe
L_0b27:
    cmp byte [bp - 0x1c], 0
    je short L_0b32
    call 0x12ef:0x0039   ; [reloc]
L_0b32:
    call 0x1391:0x0057   ; [reloc]
    call 0x13d5:0x007a   ; [reloc]
L_0b3c:
    pop di
    pop si
    leave
    retf
L_0b40:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_0b58
    TRR 0x33, ax, ax
    jmp short L_0b9a
L_0b58:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x86], 5
    jb short L_0b97
    mov al, byte [bp - 1]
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
    jmp short L_0b9a
L_0b97:
    mov ax, 0x14
L_0b9a:
    leave
    retf
L_0b9c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2f0
    push si
    push di
    mov byte [bp - 0x27], 0
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x899f]
    TRR 0x03, dx, ax
    add dx, -2
    mov word [bp - 0x14], dx
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x13f1:0x008e   ; [reloc]
    add sp, 4
    mov byte [bp - 0x1f], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    push word [bp - 0x14]
    call 0x13f1:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 0x24], ax
L_0be8:
    mov ax, word [bp + 0xc]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0x20], al
    mov al, byte [bp - 0x27]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0c0f
    jmp near L_0f16
L_0c0f:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    jne short L_0c2d
    jmp near L_0e86
L_0c2d:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x130], 0x64
    jne short L_0c49
    jmp near L_0d90
L_0c49:
    mov ax, word [bp + 0xc]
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
    push 0x46
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0xc8]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push 2
    push 0x46
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, word [bp - 0x24]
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
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x78]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x130]
    mov ah, 0
    push ax
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x130]
    push ax
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    push ax
    call 0x13f1:0x0098   ; [reloc]
    add sp, 4
    mov ah, 0
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7a45
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x18
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_0d90:
    mov ax, word [bp + 0xc]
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
    push 0x46
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0xc8]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push 2
    push 0x46
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, word [bp - 0x24]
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
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x78]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7a79
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0x94,0x10
L_0e86:
    mov al, byte [bp - 0x20]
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
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x78]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7aa5
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0x04,0x10
L_0f16:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    jne short L_0f34
    jmp near L_1000
L_0f34:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    mov al, byte [bp - 0x1f]
    push ax
    call 0x1363:0x0057   ; [reloc]
    add sp, 8
    mov word [bp - 0x16], ax
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 6]
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    mov al, byte [bp - 0x1f]
    push ax
    call 0x1363:0x005c   ; [reloc]
    add sp, 8
    TRR 0x8b, di, ax
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x127]
    mov ah, 0
    mov word [bp - 0x18], ax
    jmp short L_100c
L_1000:
    mov word [bp - 0x16], 0
    TRR 0x33, di, di
    mov word [bp - 0x18], 0
L_100c:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 6
    je short L_1028
    jmp near L_10e7
L_1028:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x74b4]
    mov byte [bp - 0x26], al
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    cmp ax, strict word 4
    je short L_1088
    cmp ax, strict word 5
    je short L_107a
    cmp ax, strict word 6
    je short L_1096
    jmp short L_10a2
L_107a:
    cmp byte [bp - 0x26], 0xa
    jbe short L_10a2
    mov byte [bp - 0x26], 0xa
    jmp short L_10a2
    db 0xeb,0x1a
L_1088:
    cmp byte [bp - 0x26], 0xc
    jbe short L_10a2
    mov byte [bp - 0x26], 0xc
    jmp short L_10a2
    db 0xeb,0x0c
L_1096:
    cmp byte [bp - 0x26], 8
    jbe short L_10a2
    mov byte [bp - 0x26], 8
    jmp short L_10a2
L_10a2:
    mov al, byte [bp - 0x26]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7ac4
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    jmp near L_1f1a
L_10e7:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 1
    je short L_1103
    jmp near L_11cb
L_1103:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    jne short L_1165
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7af9
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1165:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    dec ax
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7b2f
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0x4f,0x0d
L_11cb:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x1d
    je short L_11e7
    jmp near L_12e3
L_11e7:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    jne short L_1262
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7b60
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1262:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    je short L_127e
    jmp near L_1f1a
L_127e:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7b8d
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0x37,0x0c
L_12e3:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0xd
    je short L_12ff
    jmp near L_13e1
L_12ff:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x131], 1
    jne short L_137b
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    dec ax
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7bc7
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_137b:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    dec ax
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7bfa
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0x39,0x0b
L_13e1:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0xe
    jne short L_145c
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7c33
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_145c:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0xf
    jne short L_14d7
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7c6f
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_14d7:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x17
    jne short L_153e
    push cs
    call L_0b40
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7ca5
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_153e:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x10
    jne short L_15b9
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x131]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7cd3
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_15b9:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x11
    jne short L_161b
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7d08
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_161b:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x12
    jne short L_167d
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7d5c
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_167d:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x13
    jne short L_16f5
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x12a]
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7d94
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_16f5:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x14
    jne short L_1757
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7dca
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1757:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x15
    jne short L_17b9
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7df8
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_17b9:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x16
    jne short L_1848
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0xa0]
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x128]
    mov ah, 0
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7e30
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1848:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 4
    jne short L_18c8
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    call 0x13f1:0x0061   ; [reloc]
    add sp, 2
    push ax
    push di
    mov al, byte [bp - 0x1f]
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
    push 0x7e65
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_18c8:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 2
    jne short L_1944
    push word [bp - 0x24]
    call 0x13b6:0x002a   ; [reloc]
    add sp, 2
    shl ax, 1
    push ax
    push word [bp - 0x24]
    call 0x13b6:0x002a   ; [reloc]
    add sp, 2
    push ax
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7eaa
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1944:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 5
    jne short L_19bc
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x12a]
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7f01
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_19bc:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x13
    jne short L_1a34
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x12a]
    TRR 0x8b, ax, di
    neg ax
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7f3f
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1a34:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0
    je short L_1a50
    jmp near L_1b52
L_1a50:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x12a], 0
    jbe short L_1ae7
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x12a]
    push word [bp - 0x18]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x18]
    mov al, byte [bp - 0x1f]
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
    push 0x7f7d
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1ae7:
    push word [bp - 0x18]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x18]
    mov al, byte [bp - 0x1f]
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
    push 0x7fb5
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0xc8,0x03
L_1b52:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 8
    je short L_1b6e
    jmp near L_1c70
L_1b6e:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x12a], 0
    jbe short L_1c05
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x12a]
    push word [bp - 0x18]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x18]
    mov al, byte [bp - 0x1f]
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
    push 0x7f7d
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1c05:
    push word [bp - 0x18]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x18]
    mov al, byte [bp - 0x1f]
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
    push 0x7fb5
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0xaa,0x02
L_1c70:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 9
    jne short L_1d04
    push word [bp - 0x16]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x16]
    TRR 0x8b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    push di
    call 0x13f1:0x00a2   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7fd5
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1d04:
    cmp word [bp - 0x16], 0
    ja short L_1d17
    TRR 0x0b, di, di
    ja short L_1d17
    cmp word [bp - 0x18], 0
    ja short L_1d17
    jmp near L_1f1a
L_1d17:
    cmp word [bp - 0x16], 0
    ja short L_1d20
    jmp near L_1e46
L_1d20:
    cmp word [bp - 0x18], 0
    ja short L_1d29
    jmp near L_1dc8
L_1d29:
    push word [bp - 0x16]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x18]
    TRR 0x8b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    push di
    call 0x13f1:0x00a2   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7ff2
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x1a
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
L_1dc8:
    push word [bp - 0x16]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x16]
    TRR 0x8b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    push di
    call 0x13f1:0x00a2   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x7fd5
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp near L_1f1a
    db 0xe9,0xd4,0x00
L_1e46:
    cmp word [bp - 0x18], 0
    jbe short L_1ec6
    push word [bp - 0x18]
    call 0x13f1:0x0084   ; [reloc]
    add sp, 2
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x74af]
    push word [es:bx + 0x74ad]
    push word [bp - 0x18]
    TRR 0x8b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    push di
    call 0x13f1:0x00a2   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x802e
    call 0x1337:0x004d   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_1f1a
L_1ec6:
    TRR 0x8b, ax, di
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
    push di
    call 0x13f1:0x00a2   ; [reloc]
    add sp, 2
    push dx
    push ax
    mov al, byte [bp - 0x1f]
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
    push 0x805a
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
L_1f1a:
    TRR 0x33, si, si
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    push ax
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    imul dx
    mov bx, 0x18
    TRR 0x33, dx, dx
    div bx
    inc ax
    mov word [bp - 0x1e], ax
    mov byte [bp + si - 0x12], 1
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x116]
    or ax, word [es:bx + 0x118]
    je short L_1faf
    mov al, byte [bp - 0x1f]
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
    lea cx, [bp - 0x2f0]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc si
    jmp near L_20ae
L_1faf:
    cmp word [bp - 0x24], 0xf8
    jb short L_202c
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x125], 0
    jbe short L_202c
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    jne short L_202c
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x806a
    inc si
    cmp byte [bp - 0x27], 0
    jne short L_2007
    jmp near L_20ae
L_2007:
    push word [bp - 0x1e]
    push ds
    push 0x8072
    call 0x1337:0x004d   ; [reloc]
    add sp, 6
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    jmp near L_20ae
    db 0xe9,0x82,0x00
L_202c:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    je short L_2094
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    je short L_2094
    mov ax, word [bp - 0x24]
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
    je short L_20a9
L_2094:
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x808a
    inc si
L_20a9:
    mov word [bp - 0x1e], 0
L_20ae:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    call 0x13f1:0x009d   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    jne short L_20d6
    jmp near L_215c
L_20d6:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 8
    jae short L_215c
    mov byte [bp + si - 0x12], 2
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x8093
    inc si
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov bx, 5
    TRR 0x33, dx, dx
    div bx
    inc ax
    mov word [bp - 0x1c], ax
    mov al, byte [bp - 0x27]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2137
    jmp near L_2217
L_2137:
    push word [bp - 0x1c]
    push ds
    push 0x809a
    call 0x1337:0x004d   ; [reloc]
    add sp, 6
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    jmp near L_2217
    db 0xe9,0xbb,0x00
L_215c:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    push ax
    call 0x13f1:0x009d   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    jne short L_2184
    jmp near L_2217
L_2184:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x12c], 0
    je short L_2217
    mov byte [bp + si - 0x12], 3
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x80af
    inc si
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dl, byte [bp - 0x1f]
    mov dh, 0
    mov bx, 0x27
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x12c]
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    TRR 0x03, ax, dx
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x125]
    mov word [bp - 0x1c], ax
    mov al, byte [bp - 0x27]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2217
    push word [bp - 0x1c]
    push ds
    push 0x80b7
    call 0x1337:0x004d   ; [reloc]
    add sp, 6
    push dx
    push ax
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
L_2217:
    mov ax, word [bp - 0x24]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 0x22], al
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x400
    jne short L_2289
    cmp byte [bp - 0x22], 0xff
    je short L_2289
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
    jne short L_2289
    mov byte [bp + si - 0x12], 7
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x80cd
    inc si
L_2289:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    jne short L_22e0
    cmp word [bp - 0x24], 0xf8
    jb short L_22e0
    mov ax, word [bp + 0xc]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp - 0x22]
    je short L_22e0
    mov byte [bp + si - 0x12], 6
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x80d9
    inc si
L_22e0:
    cmp byte [bp + 0x12], 0
    je short L_22ff
    mov byte [bp + si - 0x12], 4
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x80e3
    inc si
L_22ff:
    mov byte [bp + si - 0x12], 5
    TRR 0x8b, bx, si
    shl bx, 2
    lea ax, [bp - 0x2f0]
    TRR 0x03, bx, ax
    mov word [ss:bx + 2], ds
    mov word [ss:bx], 0x78e8
    inc si
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 0x20]
    mov es, ax
    mov byte [es:0x5cef], dl
    push ss
    lea ax, [bp - 0x2c8]
    push ax
    push si
    push ss
    lea ax, [bp - 0x2f0]
    push ax
    call 0x1391:0x0025   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x19], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x5cef], 0xff
    cmp byte [bp - 0x19], 0
    jbe short L_2360
    mov al, byte [bp - 0x19]
    mov ah, 0
    lea dx, [bp - 0x13]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov byte [bp - 0x19], al
L_2360:
    mov al, byte [bp - 0x19]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 7
    jbe short L_236f
    jmp near L_0be8
L_236f:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x3c,0x2b   ; jmp word ptr cs:[bx + 0x2b3c]
    db 0x81,0x7e,0xdc,0xf8,0x00,0x73,0x03,0xe9,0xcc,0x00,0x8b,0x86,0x12,0xfd,0x8b,0x96,0x10,0xfd,0x89,0x46,0xfa,0x89,0x56,0xf8,0x8c,0x5e,0xfe,0xc7,0x46,0xfc,0x02,0x7a,0x83,0x7e,0xe2,0x00,0x74,0x4a,0xff,0x76,0xe2,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0xf0,0x80,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x0a,0x52,0x50,0x6a,0x02,0x16,0x8d,0x46,0xf8,0x50,0x9a,0x25,0x00,0x91,0x13,0x83,0xc4,0x0a,0x88,0x46,0xe7,0xeb,0x5b,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf7,0x87,0x21,0x01,0x04,0x00,0x74,0x06,0xc6,0x46,0xe7,0x01,0xeb,0x3b,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x1e,0x68,0x1f,0x81,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x6a,0x02,0x16,0x8d,0x46,0xf8,0x50,0x9a,0x25,0x00,0x91,0x13,0x83,0xc4,0x0a,0x88,0x46,0xe7,0x80,0x7e,0xe7,0x01,0x74,0x0a,0xe9,0xee,0x06,0xeb,0x05,0xc7,0x46,0xe4,0x00,0x00,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf7,0x87,0x21,0x01,0x04,0x00,0x74,0x62,0xff,0x76,0x0c,0x8b,0x46,0xdc,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x47,0x02,0x50,0x90,0x0e,0xe8,0xc0,0x06,0x83,0xc4,0x04,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0xff,0x76,0x0a,0xff,0x76,0x08,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x9d,0x89,0xff,0x76,0xec,0x6a,0x00,0x9a,0x2a,0x00,0x6f,0x13,0x83,0xc4,0x0c,0xc7,0x46,0xe2,0x00,0x00,0xe9,0x8a,0x00,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf7,0x87,0x21,0x01,0x00,0x04,0x74,0x3a,0x6a,0x03,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0xff,0x76,0x0a,0xff,0x76,0x08,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x9d,0x89,0xff,0x76,0xec,0x6a,0x00,0x9a,0x3e,0x00,0x6f,0x13,0x83,0xc4,0x0e,0xeb,0x36,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0xff,0x76,0x0a,0xff,0x76,0x08,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x9d,0x89,0xff,0x76,0xec,0x6a,0x00,0x9a,0x2a,0x00,0x6f,0x13,0x83,0xc4,0x0c,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf7,0x87,0x21,0x01,0x20,0x00,0x74,0x0e,0x6a,0x00,0x6a,0x30,0x9a,0x20,0x00,0xf8,0x12,0x83,0xc4,0x04,0xeb,0x0c,0x6a,0x00,0x6a,0x2f,0x9a,0x20,0x00,0xf8,0x12,0x83,0xc4,0x04,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf7,0x87,0x21,0x01,0x00,0x04,0x74,0x56,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0x48,0x81,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0x68,0x01,0x83,0x7e,0xe2,0x00,0x77,0x03,0xe9,0x0c,0x01,0xff,0x76,0xe2,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0x5c,0x81
L_2630:
    call 0x1337:0x004d   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xc]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0x20], al
    mov ax, word [bp - 0x1e]
    mov dl, byte [bp - 0x20]
    mov dh, 0
    shl dx, 2
    mov bx, 0x117a   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    add word [es:bx + 0x56], ax
    adc word [es:bx + 0x58], 0
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov bl, byte [bp - 0x20]
    mov bh, 0
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x8c]
    jl short L_26f3
    jg short L_26bb
    cmp dx, word [es:bx + 0x8a]
    jbe short L_26f3
L_26bb:
    mov al, byte [bp - 0x20]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x8c]
    mov dx, word [es:bx + 0x8a]
    mov bl, byte [bp - 0x20]
    mov bh, 0
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], ax
    mov word [es:bx + 0x56], dx
L_26f3:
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
    jmp short L_2763
    db 0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0x75,0x81,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04
L_2763:
    mov al, byte [bp - 0x1f]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    jne short L_2780
    jmp near L_2b38
L_2780:
    call 0x1379:0x002a   ; [reloc]
    jmp near L_2b38
    db 0xe9,0xad,0x03,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0x9a,0x2f,0x00,0xf1,0x13,0x83,0xc4,0x02,0x0b,0xd2,0x7f,0x73,0x7c,0x05,0x3b,0x46,0xe4,0x73,0x6c,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x02,0x00,0x26,0xff,0xb7,0x00,0x00,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0x87,0x81,0x9a,0x4d
L_27f5:
    add byte [bx], dh   ; [reloc]
    adc ax, word [bp + di + 0x8c4]
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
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
    jmp near L_2b38
    db 0x6a,0x00,0x6a,0x4d,0x9a,0x20,0x00,0xf8,0x12,0x83,0xc4,0x04,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0xa5,0x81,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0x8b,0x46,0xdc,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0xc6,0x47,0x01,0x08,0x6a,0x00,0xff,0x76,0xe4,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0x9a,0x66,0x00,0xf1,0x13,0x83,0xc4,0x06,0x8b,0x46,0xdc,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xdf,0x8a,0x46,0xdf,0xb4,0x00,0xba,0x0c,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x8b,0x87,0x34,0x42,0x26,0x0b,0x87,0x36,0x42,0x75,0x19,0x8a,0x46,0xdf,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0x80,0xbf,0x1e,0x01,0x10,0x75,0x07,0xc4,0x5e,0x08,0x26,0xc6,0x07,0x01,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0x1d,0x02,0xe9,0x1a,0x02,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0x9a,0x2f,0x00,0xf1,0x13,0x83,0xc4,0x02,0x0b,0xd2,0x7f,0x58,0x7c,0x05,0x3b,0x46,0xe4,0x73,0x51,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0xb4,0x00,0xc1,0xe0,0x02,0xba,0x7a,0x11,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x02,0x00,0x26,0xff,0xb7,0x00,0x00,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0x87,0x81,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0x9d,0x01,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x83,0x3e,0xdf,0x91,0x32,0x72,0x2a,0x1e,0x68,0xb2,0x81,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x05,0x12,0x00,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0x66,0x01,0x6a,0x00,0x6a,0x4e,0x9a,0x20,0x00,0xf8,0x12,0x83,0xc4,0x04,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xff,0xb7,0x10,0x01,0x26,0xff,0xb7,0x0e,0x01,0x9a,0x25,0x00,0x22,0x13,0x83,0xc4,0x04,0x52,0x50,0x1e,0x68,0xcf,0x81,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0x6a,0x00,0x8b,0x46,0xdc,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x47,0x02,0x50,0xff,0x76,0x0a,0xff,0x76,0x08,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xff,0x36,0x9d,0x89,0xff,0x76,0xec,0x8a,0x46,0xe1,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8a,0x5e,0xe1,0x8e,0xc2,0x87,0xd8,0x26,0x02,0x87,0x2c,0x01,0x50,0x9a,0x3e,0x00,0x6f,0x13,0x83,0xc4,0x0e,0x6a,0x00,0xff,0x76,0xe4,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0x9a,0x66,0x00,0xf1,0x13,0x83,0xc4,0x06,0xc4,0x5e,0x08,0x26,0xc6,0x07,0x01,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0xd1,0xe0,0x99,0x52,0x50,0x9a,0x4d,0x00,0xc4,0x12,0x83,0xc4,0x04,0xe9,0x87,0x00,0xe9,0x84,0x00,0x16,0x8d,0x46,0x0c,0x50,0xff,0x76,0x10,0xff,0x76,0x0e,0x9a,0x4d,0x00,0xf1,0x13,0x83,0xc4,0x08,0x88,0x46,0xdb,0x80,0x7e,0xdb,0xff,0x74,0x68,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x88,0x46,0xe0,0xe9,0xfa,0xe0,0x8b,0x46,0x0c,0xba,0x37,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x8e,0x90,0x03,0xd8,0x26,0x8a,0x47,0x1a,0x50,0x8b,0x46,0xdc,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x58,0x26,0x88,0x47,0x02,0xe9,0xc5,0xe0,0x8a,0x46,0xd9,0xb4,0x00,0xf7,0xd8,0x1b,0xc0,0x40,0x88,0x46,0xd9,0xe9,0xb5,0xe0,0xeb,0x03,0xe9,0xb0,0xe0
L_2b38:
    pop di
    pop si
    leave
    retf
    db 0x38,0x2b,0x76,0x23,0x8b,0x27,0x1e,0x29,0xb4,0x2a,0x38,0x2b,0xee,0x2a,0x23,0x2b
L_2b4c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x9e
    push si
    push di
    mov ax, word [bp + 8]
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 0x12], al
    cmp byte [bp + 6], 0xff
    jne short L_2b79
    jmp near L_2e8a
L_2b79:
    cmp byte [bp - 0x12], 0xff
    jne short L_2b82
    jmp near L_2e8a
L_2b82:
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 0x11], al
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x271e]
    mov dx, 0xf
    imul dx
    mov word [bp - 2], 0
    mov word [bp - 4], ax
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x271e]
    mov dx, 0xf
    imul dx
    mov word [bp - 6], 0
    mov word [bp - 8], ax
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_2c5a
L_2be9:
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
    je short L_2c59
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
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2c59
    inc di
L_2c59:
    inc si
L_2c5a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_2be9
    TRR 0x8b, ax, di
    cwd
    push dx
    push ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x0000:0x09c4   ; [reloc]
    add ax, strict word 1
    adc dx, 0
    mov word [bp - 0xe], dx
    mov word [bp - 0x10], ax
    TRR 0x8b, ax, di
    cwd
    push ax
    push dx
    mov dx, word [bp - 0xe]
    mov ax, word [bp - 0x10]
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 6]
    push word [bp - 8]
    push word [bp - 0xe]
    push word [bp - 0x10]
    push word [bp - 2]
    push word [bp - 4]
    push ds
    push 0x81dc
    push ss
    lea ax, [bp - 0x9e]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x14
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    push 0
    push 0xa
    push word [bp - 6]
    push word [bp - 8]
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    sub dx, word [bp - 0xc]
    sbb ax, word [bp - 0xa]
    add word [es:bx + 0x56], dx
    adc word [es:bx + 0x58], ax
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 0xa]
    mov bx, word [bp - 0xc]
    mov es, ax
    add word [es:0x8991], bx
    adc word [es:0x8993], dx
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x58]
    mov dx, word [es:bx + 0x56]
    mov bl, byte [bp - 0x12]
    mov bh, 0
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp ax, word [es:bx + 0x8c]
    jl short L_2d90
    jg short L_2d58
    cmp dx, word [es:bx + 0x8a]
    jbe short L_2d90
L_2d58:
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x8c]
    mov dx, word [es:bx + 0x8a]
    mov bl, byte [bp - 0x12]
    mov bh, 0
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0x58], ax
    mov word [es:bx + 0x56], dx
L_2d90:
    TRR 0x33, di, di
    TRR 0x0b, di, di
    jne short L_2d99
    jmp near L_2e5f
L_2d99:
    TRR 0x33, si, si
    jmp near L_2e50
L_2d9e:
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
    je short L_2e4f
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
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2e4f
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 0xe]
    mov dx, word [bp - 0x10]
    add word [es:bx + 0x10], dx
    adc word [es:bx + 0x12], ax
    TRR 0x8b, ax, si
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
L_2e4f:
    inc si
L_2e50:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_2e5f
    jmp near L_2d9e
L_2e5f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x36
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
L_2e8a:
    pop di
    pop si
    leave
    retf
L_2e8e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov ax, word [bp + 6]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    jne short L_2eb6
    mov al, 0
    jmp near L_2f6a
L_2eb6:
    mov ax, word [bp + 6]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_2ef0
    mov al, 0
    jmp short L_2f6a
L_2ef0:
    mov ax, word [bp + 6]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 4], ax
    mov ax, word [bp + 6]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    mov word [bp - 6], ax
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp short L_2f5b
L_2f34:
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
    mov ax, word [es:bx - 4]
    and ax, 0x1000
    TRR 0x0b, di, ax
    inc si
L_2f5b:
    cmp si, 4
    jl short L_2f34
    TRR 0x0b, di, di
    jne short L_2f68
    mov al, 1
    jmp short L_2f6a
L_2f68:
    mov al, 0
L_2f6a:
    pop di
    pop si
    leave
    retf
