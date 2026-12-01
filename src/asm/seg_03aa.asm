; reconstructed from STRONG.EXE flat seg 03aa (1426 bytes)
bits 16
%include "tasm.inc"
org 0
    db 0x04,0x90,0x47,0xe2,0xf2,0x07,0x1f,0x5f,0x5e,0x5d,0xcb
L_000b:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    TRR 0x8b, bx, si
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    TRR 0x8b, dx, di
    add dx, 7
    mov es, ax
    cmp word [es:bx + 0x34c], dx
    jbe short L_0055
    TRR 0x8b, bx, si
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    TRR 0x8b, dx, di
    add dx, 0x39
    mov es, ax
    cmp word [es:bx + 0x34c], dx
    ja short L_0055
    cmp si, 9
    jl short L_0055
    cmp si, 0xc8
    jg short L_0055
    mov al, 1
    jmp short L_0057
L_0055:
    mov al, 0
L_0057:
    pop di
    pop si
    pop bp
    retf
L_005b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    mov di, word [bp + 6]
    mov cx, word [bp + 8]
    TRR 0x33, si, si
    jmp near L_014c
L_006e:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x15,0x00   ; mov ax, word ptr es:[bx + 0x15]
    db 0x26,0x8b,0x97,0x13,0x00   ; mov dx, word ptr es:[bx + 0x13]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x12,0x00   ; mov al, byte ptr es:[bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    les bx, [bp - 0xc]
    sub ax, word [es:bx + 0x17]
    sub ax, strict word 0xc
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    les bx, [bp - 0xc]
    add ax, word [es:bx + 0x17]
    sub ax, strict word 0xc
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x28,0x00   ; mov ax, word ptr es:[bx + 0x28]
    sub ax, strict word 7
    mov word [bp - 8], ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x28,0x00   ; mov ax, word ptr es:[bx + 0x28]
    les bx, [bp - 0xc]
    sub ax, word [es:bx + 0xd]
    sub ax, strict word 7
    mov word [bp - 6], ax
    cmp di, word [bp - 2]
    jl short L_014b
    cmp di, word [bp - 4]
    jg short L_014b
    TRR 0x8b, ax, cx
    cmp ax, word [bp - 6]
    jl short L_014b
    TRR 0x8b, ax, cx
    cmp ax, word [bp - 8]
    jg short L_014b
    TRR 0x8b, ax, si
    jmp short L_0161
L_014b:
    inc si
L_014c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_015e
    jmp near L_006e
L_015e:
    mov ax, 0xffff
L_0161:
    pop di
    pop si
    leave
    retf
L_0165:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x4e0]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_017f
    mov al, 0
    jmp near L_0264
L_017f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xc
    jae short L_018f
    jmp near L_0228
L_018f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xde
    jbe short L_01a0
    jmp near L_0228
L_01a0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 7
    jb short L_0228
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0x96
    ja short L_0228
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_01cd
    mov al, 3
    jmp near L_0264
L_01cd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 7
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe4]
    sub ax, strict word 0xc
    push ax
    push cs
    call L_005b
    add sp, 4
    mov word [bp - 2], ax
    cmp word [bp - 2], -1
    je short L_01fb
    mov al, 2
    jmp short L_0264
L_01fb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 7
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe4]
    sub ax, strict word 0xc
    push ax
    push cs
    call L_000b
    add sp, 4
    TRR 0x0a, al, al
    je short L_0224
    mov al, 1
    jmp short L_0264
L_0224:
    mov al, 3
    jmp short L_0264
L_0228:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0xef
    jb short L_0262
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x134
    ja short L_0262
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 7
    jb short L_0262
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0x36
    ja short L_0262
    mov al, 3
    jmp short L_0264
L_0262:
    mov al, 0
L_0264:
    leave
    retf
L_0266:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov ax, word [bp + 0xa]
    mov dx, 0x140
    imul dx
    mov dx, word [bp + 8]
    TRR 0x03, dx, ax
    mov ax, word [bp + 6]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    TRR 0x33, si, si
    TRR 0x33, di, di
    mov ax, 0x13f
    sub ax, word [bp + 8]
    inc ax
    mov word [bp - 2], ax
    mov ax, 0xc7
    sub ax, word [bp + 0xa]
    inc ax
    mov word [bp - 4], ax
    cmp word [bp - 2], 0x11
    jbe short L_02a7
    mov word [bp - 2], 0x11
L_02a7:
    cmp word [bp - 4], 0x11
    jbe short L_02b2
    mov word [bp - 4], 0x11
L_02b2:
    mov word [bp - 6], 0
    jmp short L_02e0
L_02b9:
    push word [bp - 2]
    mov ax, word [bp - 0xa]
    TRR 0x03, ax, si
    push word [bp - 8]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0
    push 0x124a   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    add si, 0x140
    add di, 0x11
    inc word [bp - 6]
L_02e0:
    mov ax, word [bp - 6]
    cmp ax, word [bp - 4]
    jb short L_02b9
    pop di
    pop si
    leave
    retf
L_02ec:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov ax, word [bp + 0xe]
    mov dx, 0x140
    imul dx
    mov dx, word [bp + 0xc]
    TRR 0x03, dx, ax
    mov ax, word [bp + 6]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    TRR 0x33, si, si
    TRR 0x33, di, di
    mov ax, 0x13f
    sub ax, word [bp + 0xc]
    inc ax
    mov word [bp - 2], ax
    mov ax, 0xc7
    sub ax, word [bp + 0xe]
    inc ax
    mov word [bp - 4], ax
    cmp word [bp - 2], 0x11
    jbe short L_032d
    mov word [bp - 2], 0x11
L_032d:
    cmp word [bp - 4], 0x11
    jbe short L_0338
    mov word [bp - 4], 0x11
L_0338:
    mov word [bp - 6], 0
    jmp short L_0366
L_033f:
    push word [bp - 2]
    mov ax, word [bp + 8]
    TRR 0x03, ax, di
    push word [bp + 0xa]
    push ax
    mov ax, word [bp - 0xa]
    TRR 0x03, ax, si
    push word [bp - 8]
    push ax
    call 0x038e:0x01a6   ; [reloc]
    add sp, 0xa
    add si, 0x140
    add di, 0x11
    inc word [bp - 6]
L_0366:
    mov ax, word [bp - 6]
    cmp ax, word [bp - 4]
    jb short L_033f
    pop di
    pop si
    leave
    retf
L_0372:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    test byte [bp + 0xa], 2
    je short L_03a0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b8c]
    mov word [0x938e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b8a]
    mov word [0x938c], ax
    mov byte [0x78e2], 1
    jmp near L_058e
L_03a0:
    cmp byte [0x78e1], 0
    je short L_03aa
    jmp near L_058e
L_03aa:
    mov byte [0x78e1], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b8c]
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b8a]
    mov word [bp - 6], ax
    mov ax, word [bp + 6]
    sar ax, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x8b8c], ax
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp + 8]
    mov es, ax
    mov word [es:0x8b8a], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8b8c], 0
    jge short L_03fb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8b8c], 0
L_03fb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8b8c], 0x13f
    jle short L_0415
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8b8c], 0x13f
L_0415:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8b8a], 0
    jge short L_042e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8b8a], 0
L_042e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8b8a], 0xc7
    jle short L_0448
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8b8a], 0xc7
L_0448:
    push cs
    call L_0165
    mov byte [bp - 1], al
    cmp byte [0x78e0], 0
    je short L_048b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b8c]
    cmp ax, word [bp - 4]
    jne short L_048b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b8a]
    cmp ax, word [bp - 6]
    jne short L_048b
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x4de]
    jne short L_048b
    mov byte [0x78e1], 0
    jmp near L_058e
L_048b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x4b8], 1
    cmp byte [0x78e0], 0
    je short L_04f2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x4de]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 4]
    mov es, ax
    sub dx, word [es:bx + 0x4ce]
    TRR 0x8b, si, dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x4de]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 6]
    mov es, ax
    sub dx, word [es:bx + 0x4d6]
    TRR 0x8b, di, dx
    TRR 0x0b, si, si
    jge short L_04da
    TRR 0x33, si, si
L_04da:
    TRR 0x0b, di, di
    jge short L_04e0
    TRR 0x33, di, di
L_04e0:
    push di
    push si
    push 0x124a   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push 0xa000
    push cs
    call L_02ec
    add sp, 0xa
L_04f2:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x4de], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x4de]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8b8c]
    mov es, ax
    sub dx, word [es:bx + 0x4ce]
    TRR 0x8b, si, dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x4de]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8b8a]
    mov es, ax
    sub dx, word [es:bx + 0x4d6]
    TRR 0x8b, di, dx
    TRR 0x0b, si, si
    jge short L_054a
    TRR 0x33, si, si
L_054a:
    TRR 0x0b, di, di
    jge short L_0550
    TRR 0x33, di, di
L_0550:
    push di
    push si
    push 0xa000
    push cs
    call L_0266
    add sp, 6
    push di
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x4de]
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7470]
    push word [es:bx - 0x7472]
    push 0xa000
    push cs
    call L_02ec
    add sp, 0xa
    mov byte [0x78e0], 1
    mov byte [0x78e1], 0
L_058e:
    pop di
    pop si
    leave
    retf
