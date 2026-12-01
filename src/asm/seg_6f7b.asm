; reconstructed from STRONG.EXE flat seg 6f7b (17997 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x8a
    lea ax, [bp - 0x8a]
    push ss
    push ax
    push ds
    push 0x822c
    mov cx, 0x88
    call 0x0000:0x094f   ; [reloc]
    mov byte [bp - 1], 0
    jmp short L_007e
L_001f:
    cmp byte [bp + 6], 0
    je short L_005f
    push 0
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x8a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    call 0x134c:0x003e   ; [reloc]
    add sp, 6
    mov bl, byte [bp - 1]
    mov bh, 0
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6c6e], dx
    mov word [es:bx - 0x6c70], ax
    jmp short L_007b
L_005f:
    call 0x13ed:0x0020   ; [reloc]
    mov bl, byte [bp - 1]
    mov bh, 0
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6c6e], dx
    mov word [es:bx - 0x6c70], ax
L_007b:
    inc byte [bp - 1]
L_007e:
    cmp byte [bp - 1], 0x22
    jb short L_001f
    leave
    retf
L_0086:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov di, 0xda
    cmp byte [bp + 6], 0
    je short L_00a8
    push 0x1fe
    push 0x1fd
    push di
    nop
    push cs
    call L_3e84
    add sp, 6
    jmp short L_00b1
L_00a8:
    push di
    nop
    push cs
    call L_43f1
    add sp, 2
L_00b1:
    push di
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    add ax, strict word 3
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    add ax, strict word 6
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov di, 0xe3
    cmp byte [bp + 6], 0
    je short L_00f0
    push 0x200
    push 0x1ff
    push di
    nop
    push cs
    call L_3e84
    add sp, 6
    jmp short L_00f9
L_00f0:
    push di
    nop
    push cs
    call L_43f1
    add sp, 2
L_00f9:
    push di
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    add ax, strict word 3
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    add ax, strict word 6
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov di, 0xec
    cmp byte [bp + 6], 0
    je short L_0138
    push 0x20f
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
L_0138:
    TRR 0x33, si, si
    jmp near L_0234
L_013d:
    cmp byte [bp + 6], 0
    je short L_01a0
    push 0x1c
    push 0xa
    push 0x74
    TRR 0x8b, ax, si
    mov dx, 0x64
    imul dx
    add ax, strict word 0x63
    push ax
    push 0x21
    TRR 0x8b, ax, si
    mov dx, 0x64
    imul dx
    add ax, strict word 0x14
    push ax
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    jmp short L_01c3
L_01a0:
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
L_01c3:
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    inc si
L_0234:
    cmp si, 3
    jge short L_023c
    jmp near L_013d
L_023c:
    cmp byte [bp + 6], 0
    je short L_0250
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_0250:
    cmp byte [bp + 6], 0
    je short L_0267
    push 0x210
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
L_0267:
    TRR 0x33, si, si
    jmp near L_02f3
L_026c:
    cmp byte [bp + 6], 0
    je short L_02cf
    push 0x1c
    push 0xa
    push 0x74
    TRR 0x8b, ax, si
    mov dx, 0x64
    imul dx
    add ax, strict word 0x63
    push ax
    push 0x21
    TRR 0x8b, ax, si
    mov dx, 0x64
    imul dx
    add ax, strict word 0x14
    push ax
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    jmp short L_02f2
L_02cf:
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_02f2:
    inc si
L_02f3:
    cmp si, 3
    jge short L_02fb
    jmp near L_026c
L_02fb:
    cmp byte [bp + 6], 0
    je short L_030f
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_030f:
    push di
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov di, 0xef
    cmp byte [bp + 6], 0
    jne short L_0324
    jmp near L_05ed
L_0324:
    push 0x211
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 8
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 7
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 6
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x81
    push 0x63
    push 0x41
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_072c
L_05ed:
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 8
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 7
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 6
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, di
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
L_072c:
    push di
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    add ax, strict word 3
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, di
    add ax, strict word 6
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x33, si, si
    jmp short L_076e
L_0755:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x4dd2], 0
    mov word [es:bx + 0x4dd0], 0
    inc si
L_076e:
    cmp si, 3
    jl short L_0755
    cmp byte [bp + 6], 0
    jne short L_077c
    jmp near L_080e
L_077c:
    push 0xa
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push -7
    push -0xc
    push 0x96
    push 0xde
    push 7
    push 0xc
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90a5], dx
    mov word [es:0x90a3], ax
    push 0x36
    push 0x134
    push 7
    push 0xef
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90a1], dx
    mov word [es:0x909f], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_0834
L_080e:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90a5], dx
    mov word [es:0x90a3], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90a1], dx
    mov word [es:0x909f], ax
L_0834:
    cmp byte [bp + 6], 0
    jne short L_083d
    jmp near L_0a7e
L_083d:
    push 0xe
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + 0x664a]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a1], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + 0x6f21]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a2], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + 0x7416]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a3], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + 0x5ecf]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a4], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + 0x6f1f]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a5], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + 0x664c]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a6], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx - 0x6cc2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a7], al
    les bx, [bp - 8]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx - 0x6c92]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x89a8], al
    push 0
    push 8
    push 0x1410   ; [reloc]
    push 0x89a1
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90ce], dx
    mov word [es:0x90cc], ax
    push 0x78
    push 0x13a
    push 0x40
    push 0xea
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89fb], dx
    mov word [es:0x89f9], ax
    push 0xb0
    push 0xe4
    push 0x9e
    push 0xd0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a13], dx
    mov word [es:0x8a11], ax
    push 0xc4
    push 0xc6
    push 0xb4
    push 0xb3
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89cb], dx
    mov word [es:0x89c9], ax
    push 0xc4
    push 0xe2
    push 0xb4
    push 0xcf
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89c7], dx
    mov word [es:0x89c5], ax
    push 0xc4
    push 0x39
    push 0xb5
    push 0x26
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89c3], dx
    mov word [es:0x89c1], ax
    push 0xc4
    push 0x18
    push 0xb5
    push 9
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89bf], dx
    mov word [es:0x89bd], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_0b03
L_0a7e:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90ce], dx
    mov word [es:0x90cc], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89fb], dx
    mov word [es:0x89f9], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a13], dx
    mov word [es:0x8a11], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89cb], dx
    mov word [es:0x89c9], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89c7], dx
    mov word [es:0x89c5], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89c3], dx
    mov word [es:0x89c1], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89bf], dx
    mov word [es:0x89bd], ax
L_0b03:
    cmp byte [bp + 6], 0
    jne short L_0b0c
    jmp near L_0bd5
L_0b0c:
    push 0x7f
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x80
    push 0x10b
    push 0x74
    push 0xf5
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x893a], dx
    mov word [es:0x8938], ax
    push 0x85
    push 0x13a
    push 0x72
    push 0x124
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89f7], dx
    mov word [es:0x89f5], ax
    push 0xc6
    push 0xe4
    push 0x9d
    push 0xdd
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89f3], dx
    mov word [es:0x89f1], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_0c0e
L_0bd5:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x893a], dx
    mov word [es:0x8938], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89f7], dx
    mov word [es:0x89f5], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89f3], dx
    mov word [es:0x89f1], ax
L_0c0e:
    cmp byte [bp + 6], 0
    jne short L_0c17
    jmp near L_0de1
L_0c17:
    push 0
    push 0
    push 0xf
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90d2], dx
    mov word [es:0x90d0], ax
    push 0x71
    push 0x13a
    push 0x39
    push 0xe6
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89ff], dx
    mov word [es:0x89fd], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89cf], dx
    mov word [es:0x89cd], ax
    push 0xc7
    push 0xcf
    push 0x9c
    push 0x1d
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a03], dx
    mov word [es:0x8a01], ax
    push 0xc4
    push 0x1c
    push 0xb5
    push 9
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89bb], dx
    mov word [es:0x89b9], ax
    push 0x32
    push 0xed
    push 8
    push 0xdf
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89ab], dx
    mov word [es:0x89a9], ax
    push 0xab
    push 0x1c
    push 0x9c
    push 6
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90aa], dx
    mov word [es:0x90a8], ax
    push 0xc6
    push 0xe5
    push 0x9d
    push 0xd0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9019], dx
    mov word [es:0x9017], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_0e79
L_0de1:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90d2], dx
    mov word [es:0x90d0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89ff], dx
    mov word [es:0x89fd], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89cf], dx
    mov word [es:0x89cd], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a03], dx
    mov word [es:0x8a01], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89bb], dx
    mov word [es:0x89b9], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89ab], dx
    mov word [es:0x89a9], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90aa], dx
    mov word [es:0x90a8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9019], dx
    mov word [es:0x9017], ax
L_0e79:
    cmp byte [bp + 6], 0
    jne short L_0e82
    jmp near L_0f4c
L_0e82:
    push 0
    push 0
    push 0xc
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp near L_0f34
L_0e9b:
    push 0x37
    TRR 0x8b, ax, si
    mov dx, 0xe
    imul dx
    add ax, strict word 0xd
    push ax
    push 0x2e
    TRR 0x8b, ax, si
    mov dx, 0xe
    imul dx
    push ax
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7489], dx
    mov word [es:bx - 0x748b], ax
    push 4
    push 6
    push 0x18
    TRR 0x8b, ax, si
    mov dx, 0xe
    imul dx
    add ax, strict word 0xd
    push ax
    push 0x10
    TRR 0x8b, ax, si
    mov dx, 0xe
    imul dx
    push ax
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7499], dx
    mov word [es:bx - 0x749b], ax
    inc si
L_0f34:
    cmp si, 4
    jge short L_0f3c
    jmp near L_0e9b
L_0f3c:
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_0f88
L_0f4c:
    TRR 0x33, si, si
    jmp short L_0f83
L_0f50:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7489], dx
    mov word [es:bx - 0x748b], ax
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7499], dx
    mov word [es:bx - 0x749b], ax
    inc si
L_0f83:
    cmp si, 4
    jl short L_0f50
L_0f88:
    cmp byte [bp + 6], 0
    jne short L_0f91
    jmp near L_1c76
L_0f91:
    push 0
    push 0
    push 0x5d
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_0ff7
L_0fa9:
    push 0
    push 0
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0x24
    push ax
    push 0x3f
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0xa
    push ax
    push 8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x74f5], dx
    mov word [es:bx - 0x74f7], ax
    inc si
L_0ff7:
    cmp si, 6
    jl short L_0fa9
    TRR 0x33, si, si
    jmp short L_104f
L_1000:
    push 0
    push 0
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0x24
    push ax
    push 0x8c
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0xa
    push ax
    push 0x55
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x74dd], dx
    mov word [es:bx - 0x74df], ax
    inc si
L_104f:
    cmp si, 6
    jl short L_1000
    TRR 0x33, si, si
    jmp short L_10a8
L_1058:
    push 0
    push 0
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0x24
    push ax
    push 0xd6
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0xa
    push ax
    push 0x9f
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x74c5], dx
    mov word [es:bx - 0x74c7], ax
    inc si
L_10a8:
    cmp si, 6
    jl short L_1058
    TRR 0x33, si, si
    jmp short L_1101
L_10b1:
    push 0
    push 0
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0x24
    push ax
    push 0x11c
    TRR 0x8b, ax, si
    shl ax, 5
    add ax, strict word 0xa
    push ax
    push 0xe5
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x74ad], dx
    mov word [es:bx - 0x74af], ax
    inc si
L_1101:
    cmp si, 5
    jl short L_10b1
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x5e
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_117e
L_112c:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x68
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7555], dx
    mov word [es:bx - 0x7557], ax
    inc si
L_117e:
    cmp si, 3
    jl short L_112c
    TRR 0x33, si, si
    jmp short L_11da
L_1187:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xd5
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x6d
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7549], dx
    mov word [es:bx - 0x754b], ax
    inc si
L_11da:
    cmp si, 3
    jl short L_1187
    TRR 0x33, si, si
    jmp short L_1237
L_11e3:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x13f
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0xd7
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x753d], dx
    mov word [es:bx - 0x753f], ax
    inc si
L_1237:
    cmp si, 3
    jl short L_11e3
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x5f
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_12b4
L_1262:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x68
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7531], dx
    mov word [es:bx - 0x7533], ax
    inc si
L_12b4:
    cmp si, 3
    jl short L_1262
    TRR 0x33, si, si
    jmp short L_1310
L_12bd:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xd5
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x6d
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7525], dx
    mov word [es:bx - 0x7527], ax
    inc si
L_1310:
    cmp si, 3
    jl short L_12bd
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x60
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_138d
L_133b:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x68
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7519], dx
    mov word [es:bx - 0x751b], ax
    inc si
L_138d:
    cmp si, 3
    jl short L_133b
    TRR 0x33, si, si
    jmp short L_13e9
L_1396:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xd5
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x6d
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x750d], dx
    mov word [es:bx - 0x750f], ax
    inc si
L_13e9:
    cmp si, 3
    jl short L_1396
    TRR 0x33, si, si
    jmp short L_1446
L_13f2:
    push -0x3c
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x13f
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0xd7
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7501], dx
    mov word [es:bx - 0x7503], ax
    inc si
L_1446:
    cmp si, 3
    jl short L_13f2
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x213
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_14c4
L_1472:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x67
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x75d5], dx
    mov word [es:bx - 0x75d7], ax
    inc si
L_14c4:
    cmp si, 3
    jl short L_1472
    TRR 0x33, si, si
    jmp short L_1520
L_14cd:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xce
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x68
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x75c9], dx
    mov word [es:bx - 0x75cb], ax
    inc si
L_1520:
    cmp si, 3
    jl short L_14cd
    TRR 0x33, si, si
    jmp short L_157d
L_1529:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x137
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0xd1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x75bd], dx
    mov word [es:bx - 0x75bf], ax
    inc si
L_157d:
    cmp si, 3
    jl short L_1529
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x214
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_15fb
L_15a9:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x67
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x75b1], dx
    mov word [es:bx - 0x75b3], ax
    inc si
L_15fb:
    cmp si, 3
    jl short L_15a9
    TRR 0x33, si, si
    jmp short L_1657
L_1604:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xce
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x68
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x75a5], dx
    mov word [es:bx - 0x75a7], ax
    inc si
L_1657:
    cmp si, 3
    jl short L_1604
    TRR 0x33, si, si
    jmp short L_16b4
L_1660:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x137
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0xd1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7599], dx
    mov word [es:bx - 0x759b], ax
    inc si
L_16b4:
    cmp si, 3
    jl short L_1660
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x215
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_1732
L_16e0:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x67
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x758d], dx
    mov word [es:bx - 0x758f], ax
    inc si
L_1732:
    cmp si, 3
    jl short L_16e0
    TRR 0x33, si, si
    jmp short L_178e
L_173b:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xce
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x68
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7581], dx
    mov word [es:bx - 0x7583], ax
    inc si
L_178e:
    cmp si, 3
    jl short L_173b
    TRR 0x33, si, si
    jmp short L_17eb
L_1797:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x137
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0xd1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7575], dx
    mov word [es:bx - 0x7577], ax
    inc si
L_17eb:
    cmp si, 3
    jl short L_1797
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x216
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_1869
L_1817:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0x67
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 1
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7569], dx
    mov word [es:bx - 0x756b], ax
    inc si
L_1869:
    cmp si, 3
    jl short L_1817
    TRR 0x33, si, si
    jmp short L_18c5
L_1872:
    push -0x3c
    push -4
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x49
    push ax
    push 0xce
    TRR 0x8b, ax, si
    mov dx, 0x3d
    imul dx
    add ax, strict word 0x11
    push ax
    push 0x68
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x755d], dx
    mov word [es:bx - 0x755f], ax
    inc si
L_18c5:
    cmp si, 2
    jl short L_1872
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x217
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_1943
L_18f1:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0x21
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 6
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e60], dx
    mov word [es:bx - 0x6e62], ax
    inc si
L_1943:
    cmp si, 7
    jl short L_18f1
    TRR 0x33, si, si
    jmp short L_199e
L_194c:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0x3e
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0x23
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e44], dx
    mov word [es:bx - 0x6e46], ax
    inc si
L_199e:
    cmp si, 7
    jl short L_194c
    TRR 0x33, si, si
    jmp short L_19f9
L_19a7:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0x58
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0x4c
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6ea4], dx
    mov word [es:bx - 0x6ea6], ax
    inc si
L_19f9:
    cmp si, 7
    jl short L_19a7
    TRR 0x33, si, si
    jmp short L_1a54
L_1a02:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0x72
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0x66
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e88], dx
    mov word [es:bx - 0x6e8a], ax
    inc si
L_1a54:
    cmp si, 7
    jl short L_1a02
    TRR 0x33, si, si
    jmp short L_1ab1
L_1a5d:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0x8c
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0x80
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e6c], dx
    mov word [es:bx - 0x6e6e], ax
    inc si
L_1ab1:
    cmp si, 3
    jl short L_1a5d
    TRR 0x33, si, si
    jmp short L_1b0e
L_1aba:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0xa3
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0x9a
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6ec0], dx
    mov word [es:bx - 0x6ec2], ax
    inc si
L_1b0e:
    cmp si, 7
    jl short L_1aba
    TRR 0x33, si, si
    jmp short L_1b6b
L_1b17:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0xb9
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0xb8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6edc], dx
    mov word [es:bx - 0x6ede], ax
    inc si
L_1b6b:
    cmp si, 7
    jl short L_1b17
    TRR 0x33, si, si
    jmp short L_1bc8
L_1b74:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0xdf
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0xcf
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6efc], dx
    mov word [es:bx - 0x6efe], ax
    inc si
L_1bc8:
    cmp si, 7
    jl short L_1b74
    push 0
    push 0
    push 0x13
    push 0xfb
    push 8
    push 0xeb
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9120], dx
    mov word [es:0x911e], ax
    TRR 0x33, si, si
    jmp short L_1c60
L_1c0c:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 0x13
    push ax
    push 0x11e
    TRR 0x8b, ax, si
    mov dx, 0x1b
    imul dx
    add ax, strict word 8
    push ax
    push 0x10b
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6f10], dx
    mov word [es:bx - 0x6f12], ax
    inc si
L_1c60:
    cmp si, 5
    jl short L_1c0c
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_1db1
L_1c76:
    TRR 0x33, si, si
    jmp short L_1c94
L_1c7a:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x74f5], dx
    mov word [es:bx - 0x74f7], ax
    inc si
L_1c94:
    cmp si, 0x17
    jl short L_1c7a
    TRR 0x33, si, si
    jmp short L_1cb7
L_1c9d:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7555], dx
    mov word [es:bx - 0x7557], ax
    inc si
L_1cb7:
    cmp si, 0x18
    jl short L_1c9d
    TRR 0x33, si, si
    jmp short L_1cda
L_1cc0:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x75d5], dx
    mov word [es:bx - 0x75d7], ax
    inc si
L_1cda:
    cmp si, 0x20
    jl short L_1cc0
    TRR 0x33, si, si
    jmp short L_1cfd
L_1ce3:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e60], dx
    mov word [es:bx - 0x6e62], ax
    inc si
L_1cfd:
    cmp si, 0xe
    jl short L_1ce3
    TRR 0x33, si, si
    jmp short L_1d20
L_1d06:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6ea4], dx
    mov word [es:bx - 0x6ea6], ax
    inc si
L_1d20:
    cmp si, 0x11
    jl short L_1d06
    TRR 0x33, si, si
    jmp short L_1d43
L_1d29:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6ec0], dx
    mov word [es:bx - 0x6ec2], ax
    inc si
L_1d43:
    cmp si, 7
    jl short L_1d29
    TRR 0x33, si, si
    jmp short L_1d66
L_1d4c:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6edc], dx
    mov word [es:bx - 0x6ede], ax
    inc si
L_1d66:
    cmp si, 7
    jl short L_1d4c
    TRR 0x33, si, si
    jmp short L_1d89
L_1d6f:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6efc], dx
    mov word [es:bx - 0x6efe], ax
    inc si
L_1d89:
    cmp si, 8
    jl short L_1d6f
    TRR 0x33, si, si
    jmp short L_1dac
L_1d92:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6f10], dx
    mov word [es:bx - 0x6f12], ax
    inc si
L_1dac:
    cmp si, 5
    jl short L_1d92
L_1db1:
    cmp byte [bp + 6], 0
    je short L_1dcb
    push 0
    push 0
    push 0x23
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
L_1dcb:
    TRR 0x33, si, si
    jmp short L_1e3f
L_1dcf:
    cmp byte [bp + 6], 0
    je short L_1e25
    push 7
    push 0xb
    push 0xe
    TRR 0x8b, ax, si
    mov dx, 0x16
    imul dx
    add ax, strict word 0x15
    push ax
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x16
    imul dx
    push ax
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e12], dx
    mov word [es:bx - 0x6e14], ax
    jmp short L_1e3e
L_1e25:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6e12], dx
    mov word [es:bx - 0x6e14], ax
L_1e3e:
    inc si
L_1e3f:
    cmp si, 4
    jl short L_1dcf
    cmp byte [bp + 6], 0
    je short L_1eb3
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 8
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90ca], dx
    mov word [es:0x90c8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1ec6
L_1eb3:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90ca], dx
    mov word [es:0x90c8], ax
L_1ec6:
    cmp byte [bp + 6], 0
    je short L_1f27
    push 0
    push 0
    push 6
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90c6], dx
    mov word [es:0x90c4], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1f3a
L_1f27:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90c6], dx
    mov word [es:0x90c4], ax
L_1f3a:
    cmp byte [bp + 6], 0
    je short L_1f9b
    push 0
    push 0
    push 0x8c
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x1b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90c2], dx
    mov word [es:0x90c0], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1fae
L_1f9b:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90c2], dx
    mov word [es:0x90c0], ax
L_1fae:
    cmp byte [bp + 6], 0
    je short L_2032
    push 0
    push 0
    push 0x19b
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8984], 0
    mov word [es:0x8982], 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12c4:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8984]
    push word [es:0x8982]
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x937e], dx
    mov word [es:0x937c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2045
L_2032:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x937e], dx
    mov word [es:0x937c], ax
L_2045:
    cmp byte [bp + 6], 0
    jne short L_204e
    jmp near L_2187
L_204e:
    push 0
    push 0
    push 0x4e
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push -3
    push -8
    push 0xc2
    push 0xe2
    push 3
    push 8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8b87], dx
    mov word [es:0x8b85], ax
    push 0xff63
    push 0xff23
    push 0xc6
    push 0xe5
    push 0x9d
    push 0xdd
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92a6], dx
    mov word [es:0x92a4], ax
    push 0xff3d
    push 0xff30
    push 0xc7
    push 0xdf
    push 0xc3
    push 0xd0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92a2], dx
    mov word [es:0x92a0], ax
    push -0x75
    push -8
    push 0xc2
    push 0xe2
    push 0x75
    push 8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x929e], dx
    mov word [es:0x929c], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9286], dx
    mov word [es:0x9284], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_21e6
L_2187:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8b87], dx
    mov word [es:0x8b85], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92a6], dx
    mov word [es:0x92a4], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92a2], dx
    mov word [es:0x92a0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x929e], dx
    mov word [es:0x929c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9286], dx
    mov word [es:0x9284], ax
L_21e6:
    cmp byte [bp + 6], 0
    je short L_2246
    push 0
    push 0
    push 0x21f
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0xa
    push 0x10
    push 5
    push 8
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x926a], dx
    mov word [es:0x9268], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2259
L_2246:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x926a], dx
    mov word [es:0x9268], ax
L_2259:
    cmp byte [bp + 6], 0
    jne short L_2262
    jmp near L_23d6
L_2262:
    push 0
    push 0
    push 0x8b
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x83
    push 0x39
    push 0x79
    push 0x10
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x926e], dx
    mov word [es:0x926c], ax
    push 0x90
    push 0x39
    push 0x86
    push 0x10
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9272], dx
    mov word [es:0x9270], ax
    push 0x83
    push 0x12c
    push 0x79
    push 0xea
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9276], dx
    mov word [es:0x9274], ax
    push 0x90
    push 0x12c
    push 0x86
    push 0xea
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x927a], dx
    mov word [es:0x9278], ax
    push 0x83
    push 0xe6
    push 0x79
    push 0x99
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x927e], dx
    mov word [es:0x927c], ax
    push 0x90
    push 0xe6
    push 0x86
    push 0x99
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9282], dx
    mov word [es:0x9280], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2448
L_23d6:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x926e], dx
    mov word [es:0x926c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9272], dx
    mov word [es:0x9270], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9276], dx
    mov word [es:0x9274], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x927a], dx
    mov word [es:0x9278], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x927e], dx
    mov word [es:0x927c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9282], dx
    mov word [es:0x9280], ax
L_2448:
    cmp byte [bp + 6], 0
    jne short L_2451
    jmp near L_2518
L_2451:
    push 0
    push 0
    push 0xb3
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x59
    push 0x6c
    push 0x2f
    push 0x5e
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89b7], dx
    mov word [es:0x89b5], ax
    push 0x59
    push 0x80
    push 0x2f
    push 0x72
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89b3], dx
    mov word [es:0x89b1], ax
    push 0x32
    push 0xed
    push 8
    push 0xdf
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89af], dx
    mov word [es:0x89ad], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2551
L_2518:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89b7], dx
    mov word [es:0x89b5], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89b3], dx
    mov word [es:0x89b1], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x89af], dx
    mov word [es:0x89ad], ax
L_2551:
    cmp byte [bp + 6], 0
    jne short L_255a
    jmp near L_27f2
L_255a:
    push 0
    push 0
    push 0x9e
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92d6], dx
    mov word [es:0x92d4], ax
    push 0x50
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92ee], dx
    mov word [es:0x92ec], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x9f
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92fe], dx
    mov word [es:0x92fc], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0xdc
    push 0x9f
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x930e], dx
    mov word [es:0x930c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0xa0
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x931e], dx
    mov word [es:0x931c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x118
    push 0xa0
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x932e], dx
    mov word [es:0x932c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0xa1
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92d2], dx
    mov word [es:0x92d0], ax
    push 0xc7
    push 0x13f
    push 0x90
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92ea], dx
    mov word [es:0x92e8], ax
    push 0xa
    push 0x2f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92e6], dx
    mov word [es:0x92e4], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_289d
L_27f2:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92d6], dx
    mov word [es:0x92d4], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92ee], dx
    mov word [es:0x92ec], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92fe], dx
    mov word [es:0x92fc], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x930e], dx
    mov word [es:0x930c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x931e], dx
    mov word [es:0x931c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x932e], dx
    mov word [es:0x932c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92d2], dx
    mov word [es:0x92d0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92ea], dx
    mov word [es:0x92e8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92e6], dx
    mov word [es:0x92e4], ax
L_289d:
    cmp byte [bp + 6], 0
    jne short L_28a6
    jmp near L_2a8c
L_28a6:
    push 0
    push 0
    push 0x19c
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92da], dx
    mov word [es:0x92d8], ax
    push 0x50
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92f2], dx
    mov word [es:0x92f0], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x19e
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9302], dx
    mov word [es:0x9300], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0xdc
    push 0x19e
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9312], dx
    mov word [es:0x9310], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x19d
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9322], dx
    mov word [es:0x9320], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x118
    push 0x19d
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9332], dx
    mov word [es:0x9330], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2afe
L_2a8c:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92da], dx
    mov word [es:0x92d8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92f2], dx
    mov word [es:0x92f0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9302], dx
    mov word [es:0x9300], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9312], dx
    mov word [es:0x9310], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9322], dx
    mov word [es:0x9320], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9332], dx
    mov word [es:0x9330], ax
L_2afe:
    cmp byte [bp + 6], 0
    jne short L_2b07
    jmp near L_2ced
L_2b07:
    push 0
    push 0
    push 0x1a6
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92de], dx
    mov word [es:0x92dc], ax
    push 0x71
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92f6], dx
    mov word [es:0x92f4], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x1a5
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9306], dx
    mov word [es:0x9304], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0xdc
    push 0x1a5
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9316], dx
    mov word [es:0x9314], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x1a4
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9326], dx
    mov word [es:0x9324], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x118
    push 0x1a4
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9336], dx
    mov word [es:0x9334], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2d5f
L_2ced:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92de], dx
    mov word [es:0x92dc], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92f6], dx
    mov word [es:0x92f4], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9306], dx
    mov word [es:0x9304], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9316], dx
    mov word [es:0x9314], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9326], dx
    mov word [es:0x9324], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9336], dx
    mov word [es:0x9334], ax
L_2d5f:
    cmp byte [bp + 6], 0
    jne short L_2d68
    jmp near L_2f4e
L_2d68:
    push 0
    push 0
    push 0x1b5
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92e2], dx
    mov word [es:0x92e0], ax
    push 0x71
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92fa], dx
    mov word [es:0x92f8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x1b6
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x930a], dx
    mov word [es:0x9308], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0xdc
    push 0x1b6
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0xdb
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x931a], dx
    mov word [es:0x9318], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x1b7
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x932a], dx
    mov word [es:0x9328], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x118
    push 0x1b7
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0x8f
    push 0x117
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x933a], dx
    mov word [es:0x9338], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2fc0
L_2f4e:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92e2], dx
    mov word [es:0x92e0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x92fa], dx
    mov word [es:0x92f8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x930a], dx
    mov word [es:0x9308], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x931a], dx
    mov word [es:0x9318], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x932a], dx
    mov word [es:0x9328], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x933a], dx
    mov word [es:0x9338], ax
L_2fc0:
    cmp byte [bp + 6], 0
    jne short L_2fc9
    jmp near L_3860
L_2fc9:
    push 0
    push 0
    push 0x131
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f4a], dx
    mov word [es:0x8f48], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f26], dx
    mov word [es:0x8f24], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x131
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f4e], dx
    mov word [es:0x8f4c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x148
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f52], dx
    mov word [es:0x8f50], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f2a], dx
    mov word [es:0x8f28], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x148
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f56], dx
    mov word [es:0x8f54], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x14b
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f5a], dx
    mov word [es:0x8f58], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f2e], dx
    mov word [es:0x8f2c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x14b
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f5e], dx
    mov word [es:0x8f5c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x133
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f62], dx
    mov word [es:0x8f60], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f32], dx
    mov word [es:0x8f30], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x133
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f66], dx
    mov word [es:0x8f64], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x149
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f6a], dx
    mov word [es:0x8f68], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f36], dx
    mov word [es:0x8f34], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x149
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f6e], dx
    mov word [es:0x8f6c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x14c
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f72], dx
    mov word [es:0x8f70], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f3a], dx
    mov word [es:0x8f38], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x14c
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f76], dx
    mov word [es:0x8f74], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x132
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f7a], dx
    mov word [es:0x8f78], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f3e], dx
    mov word [es:0x8f3c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x132
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f7e], dx
    mov word [es:0x8f7c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x14a
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f82], dx
    mov word [es:0x8f80], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f42], dx
    mov word [es:0x8f40], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x14a
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f86], dx
    mov word [es:0x8f84], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x14d
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f8a], dx
    mov word [es:0x8f88], ax
    push 0
    push 0x90
    mov ax, word [bp - 8]
    add ax, 0x1e0
    push word [bp - 6]
    push ax
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f46], dx
    mov word [es:0x8f44], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0x140
    push 0x14d
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0x3b
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f8e], dx
    mov word [es:0x8f8c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_3a61
L_3860:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f4a], dx
    mov word [es:0x8f48], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f26], dx
    mov word [es:0x8f24], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f4e], dx
    mov word [es:0x8f4c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f52], dx
    mov word [es:0x8f50], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f2a], dx
    mov word [es:0x8f28], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f56], dx
    mov word [es:0x8f54], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f5a], dx
    mov word [es:0x8f58], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f2e], dx
    mov word [es:0x8f2c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f5e], dx
    mov word [es:0x8f5c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f62], dx
    mov word [es:0x8f60], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f32], dx
    mov word [es:0x8f30], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f66], dx
    mov word [es:0x8f64], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f6a], dx
    mov word [es:0x8f68], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f36], dx
    mov word [es:0x8f34], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f6e], dx
    mov word [es:0x8f6c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f72], dx
    mov word [es:0x8f70], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f3a], dx
    mov word [es:0x8f38], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f76], dx
    mov word [es:0x8f74], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f7a], dx
    mov word [es:0x8f78], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f3e], dx
    mov word [es:0x8f3c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f7e], dx
    mov word [es:0x8f7c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f82], dx
    mov word [es:0x8f80], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f42], dx
    mov word [es:0x8f40], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f86], dx
    mov word [es:0x8f84], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f8a], dx
    mov word [es:0x8f88], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f46], dx
    mov word [es:0x8f44], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f8e], dx
    mov word [es:0x8f8c], ax
L_3a61:
    mov al, byte [bp + 6]
    push ax
    call 0x134c:0x0043   ; [reloc]
    add sp, 2
    mov al, byte [bp + 6]
    push ax
    call 0x134c:0x0048   ; [reloc]
    add sp, 2
    mov al, byte [bp + 6]
    push ax
    call 0x1322:0x002f   ; [reloc]
    add sp, 2
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_0000
    add sp, 2
    cmp byte [bp + 6], 0
    je short L_3abf
    push 0
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:0x67e]
    push word [es:0x67c]
    call 0x134c:0x003e   ; [reloc]
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9386], dx
    mov word [es:0x9384], ax
    jmp short L_3ad2
L_3abf:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9386], dx
    mov word [es:0x9384], ax
L_3ad2:
    cmp byte [bp + 6], 0
    je short L_3af6
    push 0
    push ds
    push 0x8417
    call 0x134c:0x003e   ; [reloc]
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9382], dx
    mov word [es:0x9380], ax
    jmp short L_3b09
L_3af6:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9382], dx
    mov word [es:0x9380], ax
L_3b09:
    cmp byte [bp + 6], 0
    je short L_3b8c
    push 0
    push 0
    push 0x1a1
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x935a], dx
    mov word [es:0x9358], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9376], dx
    mov word [es:0x9374], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_3bb2
L_3b8c:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x935a], dx
    mov word [es:0x9358], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9376], dx
    mov word [es:0x9374], ax
L_3bb2:
    cmp byte [bp + 6], 0
    je short L_3c35
    push 0
    push 0
    push 0x21e
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x933e], dx
    mov word [es:0x933c], ax
    push 0x90
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x935e], dx
    mov word [es:0x935c], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_3c5b
L_3c35:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x933e], dx
    mov word [es:0x933c], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x935e], dx
    mov word [es:0x935c], ax
L_3c5b:
    cmp byte [bp + 6], 0
    jne short L_3c64
    jmp near L_3dd7
L_3c64:
    push 0
    push 0
    push 0x21b
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9342], dx
    mov word [es:0x9340], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9362], dx
    mov word [es:0x9360], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x21c
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9346], dx
    mov word [es:0x9344], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9366], dx
    mov word [es:0x9364], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x21d
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0x300
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x934a], dx
    mov word [es:0x9348], ax
    push 0xc7
    push 0x13f
    push 0
    push 0
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x936a], dx
    mov word [es:0x9368], ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_3e49
L_3dd7:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9342], dx
    mov word [es:0x9340], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9362], dx
    mov word [es:0x9360], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9346], dx
    mov word [es:0x9344], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9366], dx
    mov word [es:0x9364], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x934a], dx
    mov word [es:0x9348], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x936a], dx
    mov word [es:0x9368], ax
L_3e49:
    cmp byte [bp + 6], 0
    je short L_3e6d
    push 0
    push ds
    push 0x8422
    call 0x134c:0x003e   ; [reloc]
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90b2], dx
    mov word [es:0x90b0], ax
    jmp short L_3e80
L_3e6d:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90b2], dx
    mov word [es:0x90b0], ax
L_3e80:
    pop di
    pop si
    leave
    retf
L_3e84:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, word [bp + 6]
    push word [bp + 8]
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e36], ax
    pop ax
    mov word [es:bx + 0x4e34], ax
    push -1
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e2a], ax
    pop ax
    mov word [es:bx + 0x4e28], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e1e], ax
    pop ax
    mov word [es:bx + 0x4e1c], ax
    push -1
    push 0x1a
    push 0x81
    push 0x63
    push 0x41
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e12], ax
    pop ax
    mov word [es:bx + 0x4e10], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e06], ax
    pop ax
    mov word [es:bx + 0x4e04], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dfa], ax
    pop ax
    mov word [es:bx + 0x4df8], ax
    push -1
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dee], ax
    pop ax
    mov word [es:bx + 0x4dec], ax
    push -1
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4de2], ax
    pop ax
    mov word [es:bx + 0x4de0], ax
    push -1
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push word [bp + 0xa]
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4296], ax
    pop ax
    mov word [es:bx + 0x4294], ax
    push -1
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x428a], ax
    pop ax
    mov word [es:bx + 0x4288], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x427e], ax
    pop ax
    mov word [es:bx + 0x427c], ax
    push -1
    push 0x1a
    push 0x81
    push 0x63
    push 0x41
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4272], ax
    pop ax
    mov word [es:bx + 0x4270], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4266], ax
    pop ax
    mov word [es:bx + 0x4264], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x425a], ax
    pop ax
    mov word [es:bx + 0x4258], ax
    push -1
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x424e], ax
    pop ax
    mov word [es:bx + 0x424c], ax
    push -1
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4242], ax
    pop ax
    mov word [es:bx + 0x4240], ax
    push -1
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    pop si
    leave
    retf
L_43f1:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e36], ax
    pop ax
    mov word [es:bx + 0x4e34], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e2a], ax
    pop ax
    mov word [es:bx + 0x4e28], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e1e], ax
    pop ax
    mov word [es:bx + 0x4e1c], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e12], ax
    pop ax
    mov word [es:bx + 0x4e10], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4e06], ax
    pop ax
    mov word [es:bx + 0x4e04], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dfa], ax
    pop ax
    mov word [es:bx + 0x4df8], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dee], ax
    pop ax
    mov word [es:bx + 0x4dec], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4de2], ax
    pop ax
    mov word [es:bx + 0x4de0], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4296], ax
    pop ax
    mov word [es:bx + 0x4294], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x428a], ax
    pop ax
    mov word [es:bx + 0x4288], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x427e], ax
    pop ax
    mov word [es:bx + 0x427c], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4272], ax
    pop ax
    mov word [es:bx + 0x4270], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4266], ax
    pop ax
    mov word [es:bx + 0x4264], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x425a], ax
    pop ax
    mov word [es:bx + 0x4258], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x424e], ax
    pop ax
    mov word [es:bx + 0x424c], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4242], ax
    pop ax
    mov word [es:bx + 0x4240], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    pop si
    pop bp
    retf
