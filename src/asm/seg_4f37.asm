; reconstructed from STRONG.EXE flat seg 4f37 (5454 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, word [bp + 6]
    jmp short L_003e
L_000c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_0023:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [bp - 2]
    jne short L_003e
    cmp dx, word [bp - 4]
    je short L_0023
L_003e:
    TRR 0x8b, ax, si
    dec si
    TRR 0x0b, ax, ax
    jne short L_000c
    pop si
    leave
    retf
L_0048:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x26a8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_007c
    call 0x1342:0x0043   ; [reloc]
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
L_007c:
    pop bp
    retf
L_007e:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x439]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_00b4
    call 0x1322:0x0057   ; [reloc]
    TRR 0x0a, al, al
    je short L_0115
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0115
L_00b4:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0x74
    push 0xeb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x926e]
    push word [es:0x926c]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x76
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xf0
    push 0xe0
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push ds
    push 0x5cf2
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0174
L_0115:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0x74
    push 0xeb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9272]
    push word [es:0x9270]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x76
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xf1
    push 0xe0
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push ds
    push 0x5cf8
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0174:
    pop bp
    retf
L_0176:
    push bp
    TRR 0x8b, bp, sp
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 8
    push 0xdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89af]
    push word [es:0x89ad]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 3
    push cs
    call L_0000
    add sp, 2
    nop
    push cs
    call L_01af
    pop bp
    retf
L_01af:
    push bp
    TRR 0x8b, bp, sp
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_01ca
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_01f2
L_01ca:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 8
    push 0xdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89af]
    push word [es:0x89ad]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp short L_024f
L_01f2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0229
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 8
    push 0xdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89b7]
    push word [es:0x89b5]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp short L_024f
L_0229:
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 8
    push 0xdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89b3]
    push word [es:0x89b1]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_024f:
    pop bp
    retf
L_0251:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x102
    push si
    call 0x1342:0x0043   ; [reloc]
    push 0
    push ds
    push 0x5ce5
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cf]
    push word [es:0x89cd]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0291
    jmp near L_03d0
L_0291:
    push 0xa000
    push 0x8fa4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89f7]
    push word [es:0x89f5]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0xa000
    push 0xe249
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89c3]
    push word [es:0x89c1]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    jmp near L_03c0
L_02d0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:si - 0x6f22], 0xff
    jne short L_02e0
    jmp near L_03bf
L_02e0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xea
    TRR 0x8b, ax, si
    mov dx, 0xd
    imul dx
    add ax, 0x87
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x6f22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_032d
    mov byte [bp - 2], 0x46
    jmp short L_0347
L_032d:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx + 0xeb]
    mov al, byte [es:bx]
    mov byte [bp - 2], al
L_0347:
    push 0xe
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 2]
    cbw
    push ax
    push 3
    push 0x2a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x6f22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push ds
    push 0x5cff
    push ss
    lea ax, [bp - 0x102]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_03bf:
    inc si
L_03c0:
    cmp si, 4
    jg short L_03c8
    jmp near L_02d0
L_03c8:
    push cs
    call L_007e
    push cs
    call L_01af
L_03d0:
    pop si
    leave
    retf
L_03d3:
    push bp
    TRR 0x8b, bp, sp
    call 0x1322:0x0057   ; [reloc]
    TRR 0x0a, al, al
    je short L_040a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_040a
    push 0xa000
    push ds
    push 0x5d05
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x439], 0
    jmp short L_0454
L_040a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x439]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x439], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x439], 0
    je short L_0441
    push 0xa000
    push ds
    push 0x5d2f
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    jmp short L_0450
L_0441:
    push 0xa000
    push ds
    push 0x5d82
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
L_0450:
    push cs
    call L_007e
L_0454:
    pop bp
    retf
L_0456:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x7e
    push si
    push di
    push 0
    push ds
    push 0x5ce5
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cf]
    push word [es:0x89cd]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    mov word [bp - 6], 0xeb
    mov di, 0x3c
    TRR 0x33, si, si
    jmp near L_0615
L_048c:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    jne short L_04a2
    jmp near L_0611
L_04a2:
    push 0xa000
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    mov dx, word [bp - 6]
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x927e]
    push word [es:0x927c]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, word [bp - 6]
    add ax, strict word 6
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42c], ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp - 4]
    cmp byte [es:bx], 0x25
    jne short L_0571
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 2
    push 0xf
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    mov ax, word [bp - 4]
    inc ax
    push word [bp - 2]
    push ax
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 0
    jmp near L_0611
L_0571:
    les bx, [bp - 4]
    cmp byte [es:bx], 0x40
    jne short L_05c2
    push 0xf
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    mov ax, word [bp - 4]
    inc ax
    push word [bp - 2]
    push ax
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0611
L_05c2:
    push 0xf
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    push ss
    lea ax, [bp - 0x7e]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
L_0611:
    add di, 0xe
    inc si
L_0615:
    cmp si, word [bp + 0xa]
    jge short L_061d
    jmp near L_048c
L_061d:
    cmp byte [0x5cef], 0xff
    je short L_0630
    mov al, byte [0x5cef]
    push ax
    nop
    push cs
    call L_0634
    add sp, 2
L_0630:
    pop di
    pop si
    leave
    retf
L_0634:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x5daf
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    shr ax, 1
    mov dx, 0x10e
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x9c
    push 0xed
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x5daf
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push word [es:bx + 0x58]
    push word [es:bx + 0x56]
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    shr ax, 1
    mov dx, 0x10e
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xa7
    push 0xed
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov al, byte [bp + 6]
    push ax
    call 0x13f1:0x0034   ; [reloc]
    add sp, 2
    TRR 0x0b, ax, dx
    jne short L_072a
    jmp near L_0811
L_072a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x5db4
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    shr ax, 1
    mov dx, 0x10e
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb2
    push 0xed
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x5db4
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov al, byte [bp + 6]
    push ax
    call 0x13f1:0x0034   ; [reloc]
    add sp, 2
    push dx
    push ax
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    shr ax, 1
    mov dx, 0x10e
    TRR 0x2b, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xbd
    push 0xed
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp + 6]
    push ax
    call 0x13f1:0x0034   ; [reloc]
    add sp, 2
    push dx
    push ax
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0811:
    leave
    retf
L_0813:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    push 0xa000
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9282]
    push word [es:0x9280]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    TRR 0x8b, ax, si
    add ax, strict word 6
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42c], ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0x25
    jne short L_08cb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 2
    push 8
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    mov ax, word [bp + 0xa]
    inc ax
    push word [bp + 0xc]
    push ax
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 0
    jmp near L_0960
L_08cb:
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0x40
    jne short L_091c
    push 8
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    mov ax, word [bp + 0xa]
    inc ax
    push word [bp + 0xc]
    push ax
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0960
L_091c:
    push 8
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1f]
    push word [es:0x8a1d]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0960:
    push 3
    push cs
    call L_0000
    add sp, 2
    push 0xa000
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x927e]
    push word [es:0x927c]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    TRR 0x8b, ax, si
    add ax, strict word 6
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42c], ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0x25
    jne short L_0a13
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 2
    push 8
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    mov ax, word [bp + 0xa]
    inc ax
    push word [bp + 0xc]
    push ax
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 0
    jmp near L_0aa8
L_0a13:
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0x40
    jne short L_0a64
    push 8
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    mov ax, word [bp + 0xa]
    inc ax
    push word [bp + 0xc]
    push ax
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    jmp short L_0aa8
L_0a64:
    push 8
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push 3
    push 0x45
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a1b]
    push word [es:0x8a19]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0aa8:
    pop di
    pop si
    leave
    retf
L_0aac:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, word [bp + 0xa]
    cmp si, 0xfa
    jge short L_0aec
    mov word [bp - 2], 0xeb
    TRR 0x8b, ax, si
    mov dx, 0xe
    imul dx
    add ax, strict word 0x3c
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    push word [bp - 4]
    push word [bp - 2]
    push cs
    call L_0813
    add sp, 8
L_0aec:
    pop si
    leave
    retf
L_0aef:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896c], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x897b], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x15f], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    jne short L_0b3a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897e], 3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897c], 0xb0
    jmp short L_0ba3
L_0b3a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0x7f
    jb short L_0b7b
    cmp byte [0x5ce4], 0
    je short L_0b7b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    add ax, 0xff04
    mov dx, 0x44
    imul dx
    add ax, strict word 0xa
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x897e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897c], 0xb0
    jmp short L_0ba3
L_0b7b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897e], 0xe7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0xe
    imul dx
    add ax, strict word 0x2b
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x897c], ax
L_0ba3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    je short L_0bca
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_0bca:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x897c]
    add ax, strict word 9
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x897e]
    add ax, strict word 0xd
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x897c]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x897e]
    push 0xa000
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x436], dx
    mov word [es:0x434], ax
    push 0xa000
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
    push word [es:0x8b77]
    push word [es:0x8b75]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0c74
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x897e]
    call 0x12bb:0x002a   ; [reloc]
    add sp, 2
    push ax
    push 1
    push 0
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_0c74:
    pop bp
    retf
L_0c76:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x26a8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0cdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0cdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 9
    jb short L_0cdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x18
    ja short L_0cdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb5
    jb short L_0cdf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb5
    ja short L_0cd3
    mov ax, 1
    jmp short L_0cd5
L_0cd3:
    TRR 0x33, ax, ax
L_0cd5:
    or ax, strict word 0xe
    je short L_0cdf
    mov al, 0
    jmp near L_0f27
L_0cdf:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    je short L_0cef
    jmp near L_0d96
L_0cef:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xeb
    jae short L_0d00
    jmp near L_0d96
L_0d00:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0x3c
    jae short L_0d10
    jmp near L_0d96
L_0d10:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x138
    ja short L_0d96
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 0x3c
    mov bx, 0xe
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 0x3c
    mov bx, 0xe
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 4], dx
    mov ax, word [bp - 2]
    cmp ax, word [bp + 0xa]
    jae short L_0d96
    cmp word [bp - 4], 0xb
    ja short L_0d96
    mov ax, word [bp - 2]
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    je short L_0d96
    push word [bp - 2]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0aac
    add sp, 6
    mov al, byte [bp - 2]
    inc al
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8980], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    jmp near L_0f27
L_0d96:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    je short L_0da6
    jmp near L_0e28
L_0da6:
    cmp byte [0x5ce4], 0
    je short L_0e28
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x10
    jb short L_0e28
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb3
    jb short L_0e28
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xbe
    ja short L_0e28
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe4]
    sub ax, strict word 0x10
    mov bx, 0x44
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 6], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe4]
    sub ax, strict word 0x10
    mov bx, 0x44
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 8], dx
    cmp word [bp - 6], 3
    jae short L_0e28
    cmp word [bp - 8], 0x42
    ja short L_0e28
    mov al, byte [bp - 6]
    add al, 0xfc
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8980], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    jmp near L_0f27
L_0e28:
    cmp byte [0x5cf0], 0
    je short L_0ead
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0ead
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xc
    jb short L_0ead
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xde
    ja short L_0ead
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 7
    jb short L_0ead
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0x96
    ja short L_0ead
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0ead
    push cs
    call L_0251
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 7
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe4]
    sub ax, strict word 0xc
    shr ax, 1
    push ax
    call 0x130c:0x002a   ; [reloc]
    add sp, 6
    mov al, 0xfe
    jmp short L_0f27
L_0ead:
    cmp byte [0x5cf0], 0
    je short L_0f25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0f25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xef
    jb short L_0f25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x134
    ja short L_0f25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 7
    jb short L_0f25
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0x36
    ja short L_0f25
    push cs
    call L_0251
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 7
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe4]
    sub ax, 0xef
    shr ax, 1
    push ax
    call 0x130c:0x002f   ; [reloc]
    add sp, 6
    mov al, 0xfe
    jmp short L_0f27
L_0f25:
    mov al, 0xff
L_0f27:
    leave
    retf
L_0f29:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov byte [0x91fc], 0
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    je short L_0f6b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x26a8], 0
    je short L_0f5a
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x13ac:0x002f   ; [reloc]
    add sp, 4
    jmp short L_0f6b
L_0f5a:
    push 0xa000
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
L_0f6b:
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0456
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 1
    jmp short L_0f92
L_0f88:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
L_0f92:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp + 0xa]
    jg short L_0fc2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    shl ax, 2
    mov es, word [bp + 8]
    add ax, word [bp + 6]
    TRR 0x8b, bx, ax
    mov ax, word [es:bx - 4]
    or ax, word [es:bx - 2]
    je short L_0f88
L_0fc2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp + 0xa]
    jle short L_0fdd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0
L_0fdd:
    call 0x13d0:0x0034   ; [reloc]
    cmp byte [0x5cf1], 0
    je short L_0ffc
    push 0
    mov al, byte [0x5cf1]
    push ax
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov byte [0x5cf1], 0
L_0ffc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 1
L_1007:
    call 0x132e:0x0043   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    cmp ax, 0x4838
    jne short L_1018
    jmp near L_110e
L_1018:
    ja short L_106a
    cmp ax, 0x1675
    jne short L_1022
    jmp near L_10f1
L_1022:
    ja short L_1047
    cmp ax, 0x1372
    jne short L_102c
    jmp near L_10b7
L_102c:
    ja short L_103d
    cmp ax, 0x11b
    jne short L_1036
    jmp near L_1343
L_1036:
    cmp ax, 0x1352
    je short L_10b7
    jmp short L_1007
L_103d:
    cmp ax, 0x1655
    jne short L_1045
    jmp near L_10f1
L_1045:
    jmp short L_1007
L_1047:
    cmp ax, 0x2368
    jne short L_104f
    jmp near L_10d4
L_104f:
    ja short L_1060
    cmp ax, 0x1c0d
    jne short L_1059
    jmp near L_1302
L_1059:
    cmp ax, 0x2348
    je short L_10d4
    jmp short L_1007
L_1060:
    cmp ax, 0x4800
    jne short L_1068
    jmp near L_110e
L_1068:
    jmp short L_1007
L_106a:
    cmp ax, 0x5100
    jne short L_1072
    jmp near L_1376
L_1072:
    ja short L_109c
    cmp ax, 0x5000
    jne short L_107c
    jmp near L_11ee
L_107c:
    ja short L_1091
    cmp ax, 0x4900
    jne short L_1086
    jmp near L_135b
L_1086:
    cmp ax, 0x4939
    jne short L_108e
    jmp near L_135b
L_108e:
    jmp near L_1007
L_1091:
    cmp ax, 0x5032
    jne short L_1099
    jmp near L_11ee
L_1099:
    jmp near L_1007
L_109c:
    cmp ax, 0x5133
    jne short L_10a4
    jmp near L_1376
L_10a4:
    cmp ax, strict word 0xfffe
    jne short L_10ac
    jmp near L_1348
L_10ac:
    cmp ax, strict word 0xffff
    jne short L_10b4
    jmp near L_12d1
L_10b4:
    jmp near L_1007
L_10b7:
    cmp byte [0x5ce4], 0
    jne short L_10c1
    jmp near L_1007
L_10c1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 0xfc
    jmp near L_1395
    db 0xe9,0x33,0xff
L_10d4:
    cmp byte [0x5ce4], 0
    jne short L_10de
    jmp near L_1007
L_10de:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 0xfd
    jmp near L_1395
    db 0xe9,0x16,0xff
L_10f1:
    cmp byte [0x5ce4], 0
    jne short L_10fb
    jmp near L_1007
L_10fb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 0xfe
    jmp near L_1395
    db 0xe9,0xf9,0xfe
L_110e:
    cmp byte [0x5ce4], 0
    je short L_115a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0xfc
    jne short L_1132
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 0xa]
    mov es, ax
    mov byte [es:0x8980], dl
    jmp near L_11b7
L_1132:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 1
    ja short L_114c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0xfe
    jmp short L_11b7
L_114c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8980]
    jmp short L_11b7
    db 0xeb,0x5d
L_115a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x26a8], 1
    jb short L_1191
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 1
    ja short L_1183
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 0xa]
    mov es, ax
    mov byte [es:0x8980], dl
    jmp short L_11b7
L_1183:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8980]
    jmp short L_11b7
    db 0xeb,0x26
L_1191:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    jne short L_11ad
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 0xa]
    mov es, ax
    mov byte [es:0x8980], dl
    jmp short L_11b7
L_11ad:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8980]
L_11b7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_11e7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    shl ax, 2
    mov es, word [bp + 8]
    add ax, word [bp + 6]
    TRR 0x8b, bx, ax
    mov ax, word [es:bx - 4]
    or ax, word [es:bx - 2]
    jne short L_11e7
    jmp near L_110e
L_11e7:
    push cs
    call L_0aef
    jmp near L_1007
L_11ee:
    cmp byte [0x5ce4], 0
    je short L_123b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0xfe
    jne short L_1210
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 1
    jmp near L_129a
L_1210:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp + 0xa]
    jne short L_122d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0xfc
    jmp short L_129a
L_122d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
    jmp short L_129a
    db 0xeb,0x5f
L_123b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x26a8], 1
    jb short L_1273
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp + 0xa]
    jl short L_1265
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 1
    jmp short L_129a
L_1265:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
    jmp short L_129a
    db 0xeb,0x27
L_1273:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp + 0xa]
    jl short L_1290
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0
    jmp short L_129a
L_1290:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
L_129a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_12ca
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    shl ax, 2
    mov es, word [bp + 8]
    add ax, word [bp + 6]
    TRR 0x8b, bx, ax
    mov ax, word [es:bx - 4]
    or ax, word [es:bx - 2]
    jne short L_12ca
    jmp near L_11ee
L_12ca:
    push cs
    call L_0aef
    jmp near L_1007
L_12d1:
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0c76
    add sp, 6
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_12ed
    jmp near L_1007
L_12ed:
    push cs
    call L_0048
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, byte [bp - 1]
    jmp near L_1395
L_1302:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    jbe short L_1329
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    dec ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0aac
    add sp, 6
L_1329:
    push cs
    call L_0048
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    jmp short L_1395
L_1343:
    mov byte [0x91fc], 1
L_1348:
    push cs
    call L_0048
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 0
    jmp short L_1395
L_135b:
    test byte [bp + 0x10], 1
    jne short L_1364
    jmp near L_1007
L_1364:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 1
    jmp short L_1395
    db 0xe9,0x91,0xfc
L_1376:
    test byte [bp + 0x10], 2
    jne short L_137f
    jmp near L_1007
L_137f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, byte [bp + 0xa]
    jmp short L_1395
    db 0xe9,0x75,0xfc,0xe9,0x72,0xfc
L_1395:
    pop si
    leave
    retf
L_1398:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x34
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0xc]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    cmp word [bp + 0xa], 0xa
    jge short L_13d1
    push 0
    push word [bp - 0xa]
    push word [bp - 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0f29
    add sp, 0xc
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    jmp near L_1525
L_13d1:
    mov word [bp - 0x32], ds
    mov word [bp - 0x34], 0x5db9
    mov word [bp - 0xe], ds
    mov word [bp - 0x10], 0x5dc2
    les bx, [bp + 0x10]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1403
    mov byte [bp - 2], 0
    mov byte [bp - 4], 0
    mov byte [bp - 3], 9
    mov byte [bp - 6], 2
    mov byte [bp - 7], 0xa
    jmp short L_145d
L_1403:
    les bx, [bp + 0x10]
    mov al, byte [es:bx]
    mov ah, 0
    shl ax, 3
    add ax, strict word 8
    cmp ax, word [bp + 0xa]
    jge short L_1436
    mov byte [bp - 2], 1
    les bx, [bp + 0x10]
    mov al, byte [es:bx]
    shl al, 3
    inc al
    mov byte [bp - 4], al
    mov byte [bp - 3], 8
    mov byte [bp - 6], 3
    mov byte [bp - 7], 0xa
    jmp short L_145d
L_1436:
    mov byte [bp - 2], 1
    les bx, [bp + 0x10]
    mov al, byte [es:bx]
    shl al, 3
    inc al
    mov byte [bp - 4], al
    mov al, byte [bp + 0xa]
    sub al, byte [bp - 4]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    inc al
    mov byte [bp - 7], al
    mov byte [bp - 6], 1
L_145d:
    mov byte [bp - 5], 0
    jmp short L_149c
L_1463:
    mov al, byte [bp - 4]
    mov ah, 0
    mov dl, byte [bp - 5]
    mov dh, 0
    TRR 0x03, ax, dx
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bl, byte [bp - 2]
    mov bh, 0
    mov cl, byte [bp - 5]
    mov ch, 0
    TRR 0x03, bx, cx
    shl bx, 2
    lea cx, [bp - 0x34]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 5]
L_149c:
    mov al, byte [bp - 5]
    cmp al, byte [bp - 3]
    jb short L_1463
    mov al, byte [bp - 6]
    push ax
    push word [bp - 0xa]
    push word [bp - 0xc]
    mov al, byte [bp - 7]
    mov ah, 0
    push ax
    push ss
    lea ax, [bp - 0x34]
    push ax
    push cs
    call L_0f29
    add sp, 0xc
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_14d0
    mov al, 0
    jmp short L_1525
L_14d0:
    cmp byte [bp - 1], 0xfe
    jne short L_14da
    mov al, 0xfe
    jmp short L_1525
L_14da:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dl, byte [bp - 2]
    mov dh, 0
    inc dx
    TRR 0x3b, ax, dx
    jl short L_150a
    mov al, byte [bp - 2]
    mov ah, 0
    mov dl, byte [bp - 3]
    mov dh, 0
    TRR 0x03, ax, dx
    inc ax
    mov dl, byte [bp - 1]
    mov dh, 0
    TRR 0x3b, ax, dx
    jle short L_150a
    mov al, byte [bp - 4]
    add al, byte [bp - 1]
    sub al, byte [bp - 2]
    jmp short L_1525
L_150a:
    cmp byte [bp - 1], 1
    jne short L_1519
    les bx, [bp + 0x10]
    dec byte [es:bx]
    jmp near L_13d1
L_1519:
    les bx, [bp + 0x10]
    inc byte [es:bx]
    jmp near L_13d1
    db 0xe9,0xac,0xfe
L_1525:
    leave
    retf
L_1527:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 1], 0
    push ss
    lea ax, [bp - 1]
    push ax
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_1398
    add sp, 0xe
    leave
    retf
