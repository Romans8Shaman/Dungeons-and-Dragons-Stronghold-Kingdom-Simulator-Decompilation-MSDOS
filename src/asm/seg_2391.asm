; reconstructed from STRONG.EXE flat seg 2391 (1736 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    les bx, [bp + 6]
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    les bx, [bp + 6]
    mov word [es:bx], ax
    les bx, [bp + 0xa]
    mov ax, word [bp - 2]
    mov word [es:bx], ax
    leave
    retf
L_0026:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x0b, si, si
    jge short L_0036
    mov ax, 0xffff
    jmp short L_0041
L_0036:
    TRR 0x0b, si, si
    jle short L_003f
    mov ax, 1
    jmp short L_0041
L_003f:
    TRR 0x33, ax, ax
L_0041:
    pop si
    pop bp
    retf
L_0044:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x22
    push si
    push di
    mov di, word [bp + 8]
    mov si, word [bp + 0x10]
    les bx, [bp + 0x14]
    mov ax, word [es:bx]
    mov word [bp - 0x1a], ax
    les bx, [bp + 0x14]
    mov ax, word [es:bx + 2]
    mov word [bp - 0x1c], ax
    les bx, [bp + 0x14]
    mov ax, word [es:bx + 4]
    mov word [bp - 0x1e], ax
    les bx, [bp + 0x14]
    mov ax, word [es:bx + 6]
    mov word [bp - 0x20], ax
    les bx, [bp + 0x14]
    mov ax, word [es:bx + 8]
    mov word [bp - 0x22], ax
    mov ax, word [bp + 6]
    cmp ax, word [bp - 0x1a]
    jl short L_00f6
    mov ax, word [bp + 6]
    cmp ax, word [bp - 0x1e]
    jg short L_00f6
    cmp di, word [bp - 0x1c]
    jl short L_00f6
    cmp di, word [bp - 0x20]
    jg short L_00f6
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x1a]
    jl short L_00f6
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x1e]
    jg short L_00f6
    mov ax, word [bp + 0xc]
    cmp ax, word [bp - 0x1c]
    jl short L_00f6
    mov ax, word [bp + 0xc]
    cmp ax, word [bp - 0x20]
    jg short L_00f6
    mov ax, word [bp + 0xe]
    cmp ax, word [bp - 0x1a]
    jl short L_00f6
    mov ax, word [bp + 0xe]
    cmp ax, word [bp - 0x1e]
    jg short L_00f6
    cmp si, word [bp - 0x1c]
    jl short L_00f6
    cmp si, word [bp - 0x20]
    jg short L_00f6
    push word [bp - 0x22]
    push word [bp + 0x12]
    push si
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    push word [bp + 6]
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    jmp near L_03c0
L_00f6:
    cmp di, word [bp + 0xc]
    jle short L_0119
    mov word [bp - 0xc], di
    mov di, word [bp + 0xc]
    mov ax, word [bp - 0xc]
    mov word [bp + 0xc], ax
    mov ax, word [bp + 6]
    mov word [bp - 0xc], ax
    mov ax, word [bp + 0xa]
    mov word [bp + 6], ax
    mov ax, word [bp - 0xc]
    mov word [bp + 0xa], ax
L_0119:
    TRR 0x3b, di, si
    jle short L_0137
    mov word [bp - 0xc], di
    TRR 0x8b, di, si
    mov si, word [bp - 0xc]
    mov ax, word [bp + 6]
    mov word [bp - 0xc], ax
    mov ax, word [bp + 0xe]
    mov word [bp + 6], ax
    mov ax, word [bp - 0xc]
    mov word [bp + 0xe], ax
L_0137:
    cmp word [bp + 0xc], si
    jle short L_015a
    mov ax, word [bp + 0xc]
    mov word [bp - 0xc], ax
    mov word [bp + 0xc], si
    mov si, word [bp - 0xc]
    mov ax, word [bp + 0xa]
    mov word [bp - 0xc], ax
    mov ax, word [bp + 0xe]
    mov word [bp + 0xa], ax
    mov ax, word [bp - 0xc]
    mov word [bp + 0xe], ax
L_015a:
    cmp di, word [bp - 0x20]
    jle short L_0162
    jmp near L_03c0
L_0162:
    cmp si, word [bp - 0x1c]
    jge short L_016a
    jmp near L_03c0
L_016a:
    mov ax, word [bp + 6]
    cmp ax, word [bp - 0x1a]
    jge short L_0185
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x1a]
    jge short L_0185
    mov ax, word [bp + 0xe]
    cmp ax, word [bp - 0x1a]
    jge short L_0185
    jmp near L_03c0
L_0185:
    mov ax, word [bp + 6]
    cmp ax, word [bp - 0x1e]
    jle short L_01a0
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x1e]
    jle short L_01a0
    mov ax, word [bp + 0xe]
    cmp ax, word [bp - 0x1e]
    jle short L_01a0
    jmp near L_03c0
L_01a0:
    cmp di, 0xc8
    jl short L_01bf
    push word [bp - 0x20]
    push si
    push word [bp - 0x1c]
    push di
    push ds
    push 0x49e
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xc
    call 0x12a6:0x0057   ; [reloc]
L_01bf:
    mov ax, word [bp + 6]
    mov word [bp - 6], ax
    TRR 0x3b, di, si
    je short L_020a
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 6]
    TRR 0x8b, bx, si
    TRR 0x2b, bx, di
    cwd
    idiv bx
    mov word [bp - 0x14], ax
    TRR 0x8b, bx, si
    TRR 0x2b, bx, di
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 6]
    cwd
    idiv bx
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0x16], ax
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 6]
    push ax
    push cs
    call L_0026
    add sp, 2
    mov word [bp - 0x18], ax
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    sar ax, 1
    mov word [bp - 8], ax
L_020a:
    mov ax, word [bp + 6]
    mov word [bp - 2], ax
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    sar ax, 1
    mov word [bp - 4], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    push ax
    push cs
    call L_0026
    add sp, 2
    mov word [bp - 0x12], ax
    cmp di, word [bp + 0xc]
    je short L_025b
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    mov bx, word [bp + 0xc]
    TRR 0x2b, bx, di
    cwd
    idiv bx
    mov word [bp - 0xe], ax
    mov bx, word [bp + 0xc]
    TRR 0x2b, bx, di
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    cwd
    idiv bx
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0x10], ax
    jmp short L_0265
L_025b:
    mov word [bp - 0xe], 0
    mov word [bp - 0x10], 0
L_0265:
    mov word [bp - 0xa], di
    jmp short L_02dd
L_026a:
    mov ax, word [bp - 0xa]
    cmp ax, word [bp - 0x1c]
    jl short L_0294
    mov ax, word [bp - 0xa]
    cmp ax, word [bp - 0x20]
    jg short L_0294
    push word [bp + 0x16]
    push word [bp + 0x14]
    push word [bp + 0x12]
    push word [bp - 0xa]
    push word [bp - 6]
    push word [bp - 2]
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_0294:
    mov ax, word [bp - 0xe]
    add word [bp - 2], ax
    mov ax, word [bp - 0x10]
    add word [bp - 4], ax
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    cmp ax, word [bp - 4]
    jg short L_02b8
    mov ax, word [bp - 0x12]
    add word [bp - 2], ax
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    sub word [bp - 4], ax
L_02b8:
    mov ax, word [bp - 0x14]
    add word [bp - 6], ax
    mov ax, word [bp - 0x16]
    add word [bp - 8], ax
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    cmp ax, word [bp - 8]
    jg short L_02da
    mov ax, word [bp - 0x18]
    add word [bp - 6], ax
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    sub word [bp - 8], ax
L_02da:
    inc word [bp - 0xa]
L_02dd:
    mov ax, word [bp - 0xa]
    cmp ax, word [bp + 0xc]
    jl short L_026a
    mov ax, word [bp + 0xa]
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    sub ax, word [bp + 0xc]
    sar ax, 1
    mov word [bp - 4], ax
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 0xa]
    push ax
    push cs
    call L_0026
    add sp, 2
    mov word [bp - 0x12], ax
    cmp word [bp + 0xc], si
    je short L_0336
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 0xa]
    TRR 0x8b, bx, si
    sub bx, word [bp + 0xc]
    cwd
    idiv bx
    mov word [bp - 0xe], ax
    TRR 0x8b, bx, si
    sub bx, word [bp + 0xc]
    mov ax, word [bp + 0xe]
    sub ax, word [bp + 0xa]
    cwd
    idiv bx
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0x10], ax
    jmp short L_0340
L_0336:
    mov word [bp - 0xe], 0
    mov word [bp - 0x10], 0
L_0340:
    mov ax, word [bp + 0xc]
    mov word [bp - 0xa], ax
    jmp short L_03bb
L_0348:
    mov ax, word [bp - 0xa]
    cmp ax, word [bp - 0x1c]
    jl short L_0372
    mov ax, word [bp - 0xa]
    cmp ax, word [bp - 0x20]
    jg short L_0372
    push word [bp + 0x16]
    push word [bp + 0x14]
    push word [bp + 0x12]
    push word [bp - 0xa]
    push word [bp - 6]
    push word [bp - 2]
    call 0x12a6:0x009d   ; [reloc]
    add sp, 0xc
L_0372:
    mov ax, word [bp - 0xe]
    add word [bp - 2], ax
    mov ax, word [bp - 0x10]
    add word [bp - 4], ax
    TRR 0x8b, ax, si
    sub ax, word [bp + 0xc]
    cmp ax, word [bp - 4]
    jg short L_0396
    mov ax, word [bp - 0x12]
    add word [bp - 2], ax
    TRR 0x8b, ax, si
    sub ax, word [bp + 0xc]
    sub word [bp - 4], ax
L_0396:
    mov ax, word [bp - 0x14]
    add word [bp - 6], ax
    mov ax, word [bp - 0x16]
    add word [bp - 8], ax
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    cmp ax, word [bp - 8]
    jg short L_03b8
    mov ax, word [bp - 0x18]
    add word [bp - 6], ax
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    sub word [bp - 8], ax
L_03b8:
    inc word [bp - 0xa]
L_03bb:
    cmp word [bp - 0xa], si
    jle short L_0348
L_03c0:
    pop di
    pop si
    leave
    retf
L_03c4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, word [bp + 0xa]
    jle short L_03e3
    mov word [bp - 2], si
    mov si, word [bp + 0xa]
    mov ax, word [bp - 2]
    mov word [bp + 0xa], ax
L_03e3:
    cmp di, word [bp + 0xc]
    jle short L_03f4
    mov word [bp - 2], di
    mov di, word [bp + 0xc]
    mov ax, word [bp - 2]
    mov word [bp + 0xc], ax
L_03f4:
    les bx, [bp + 0x10]
    cmp word [es:bx], si
    jle short L_0402
    les bx, [bp + 0x10]
    mov si, word [es:bx]
L_0402:
    les bx, [bp + 0x10]
    cmp word [es:bx + 2], di
    jle short L_0412
    les bx, [bp + 0x10]
    mov di, word [es:bx + 2]
L_0412:
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 4]
    cmp ax, word [bp + 0xa]
    jge short L_0428
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 4]
    mov word [bp + 0xa], ax
L_0428:
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 6]
    cmp ax, word [bp + 0xc]
    jge short L_043e
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 6]
    mov word [bp + 0xc], ax
L_043e:
    cmp word [bp + 0xa], si
    jl short L_0462
    cmp word [bp + 0xc], di
    jl short L_0462
    les bx, [bp + 0x10]
    push word [es:bx + 8]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    push si
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_0462:
    pop di
    pop si
    leave
    retf
L_0466:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    les bx, [bp + 0x10]
    mov ax, word [es:bx]
    mov word [bp - 4], ax
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 2]
    mov word [bp - 6], ax
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 4]
    mov word [bp - 8], ax
    les bx, [bp + 0x10]
    mov ax, word [es:bx + 6]
    mov word [bp - 0xa], ax
    mov byte [bp - 0xd], 0
    cmp si, word [bp - 4]
    jge short L_04ac
    mov al, byte [bp - 0xd]
    inc al
    mov byte [bp - 0xd], al
L_04ac:
    cmp si, word [bp - 8]
    jle short L_04b9
    mov al, byte [bp - 0xd]
    add al, 4
    mov byte [bp - 0xd], al
L_04b9:
    cmp di, word [bp - 6]
    jge short L_04c6
    mov al, byte [bp - 0xd]
    add al, 2
    mov byte [bp - 0xd], al
L_04c6:
    cmp di, word [bp - 0xa]
    jle short L_04d3
    mov al, byte [bp - 0xd]
    add al, 8
    mov byte [bp - 0xd], al
L_04d3:
    mov byte [bp - 0xe], 0
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 4]
    jge short L_04e7
    mov al, byte [bp - 0xe]
    inc al
    mov byte [bp - 0xe], al
L_04e7:
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 8]
    jle short L_04f7
    mov al, byte [bp - 0xe]
    add al, 4
    mov byte [bp - 0xe], al
L_04f7:
    mov ax, word [bp + 0xc]
    cmp ax, word [bp - 6]
    jge short L_0507
    mov al, byte [bp - 0xe]
    add al, 2
    mov byte [bp - 0xe], al
L_0507:
    mov ax, word [bp + 0xc]
    cmp ax, word [bp - 0xa]
    jle short L_0517
    mov al, byte [bp - 0xe]
    add al, 8
    mov byte [bp - 0xe], al
L_0517:
    mov al, byte [bp - 0xd]
    or al, byte [bp - 0xe]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov byte [bp - 0xb], al
    mov al, byte [bp - 0xd]
    and al, byte [bp - 0xe]
    mov byte [bp - 0xc], al
    jmp near L_068c
L_0533:
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0568
    mov al, byte [bp - 0xd]
    mov ah, 0
    mov word [bp - 2], ax
    mov al, byte [bp - 0xe]
    mov byte [bp - 0xd], al
    mov al, byte [bp - 2]
    mov byte [bp - 0xe], al
    mov word [bp - 2], si
    mov si, word [bp + 0xa]
    mov ax, word [bp - 2]
    mov word [bp + 0xa], ax
    mov word [bp - 2], di
    mov di, word [bp + 0xc]
    mov ax, word [bp - 2]
    mov word [bp + 0xc], ax
L_0568:
    test byte [bp - 0xd], 1
    je short L_059e
    mov ax, word [bp + 0xa]
    TRR 0x2b, ax, si
    cwd
    push dx
    push ax
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    cwd
    push ax
    mov ax, word [bp - 4]
    TRR 0x2b, ax, si
    push dx
    cwd
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    mov si, word [bp - 4]
    jmp near L_063b
L_059e:
    test byte [bp - 0xd], 2
    je short L_05d3
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    cwd
    push dx
    push ax
    mov ax, word [bp + 0xa]
    TRR 0x2b, ax, si
    cwd
    push ax
    mov ax, word [bp - 6]
    TRR 0x2b, ax, di
    push dx
    cwd
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    mov di, word [bp - 6]
    jmp short L_063b
L_05d3:
    test byte [bp - 0xd], 4
    je short L_0608
    mov ax, word [bp + 0xa]
    TRR 0x2b, ax, si
    cwd
    push dx
    push ax
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    cwd
    push ax
    mov ax, word [bp - 8]
    TRR 0x2b, ax, si
    push dx
    cwd
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    mov si, word [bp - 8]
    jmp short L_063b
L_0608:
    test byte [bp - 0xd], 8
    je short L_063b
    mov ax, word [bp + 0xc]
    TRR 0x2b, ax, di
    cwd
    push dx
    push ax
    mov ax, word [bp + 0xa]
    TRR 0x2b, ax, si
    cwd
    push ax
    mov ax, word [bp - 0xa]
    TRR 0x2b, ax, di
    push dx
    cwd
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    mov di, word [bp - 0xa]
L_063b:
    mov byte [bp - 0xd], 0
    cmp si, word [bp - 4]
    jge short L_064c
    mov al, byte [bp - 0xd]
    inc al
    mov byte [bp - 0xd], al
L_064c:
    cmp si, word [bp - 8]
    jle short L_0659
    mov al, byte [bp - 0xd]
    add al, 4
    mov byte [bp - 0xd], al
L_0659:
    cmp di, word [bp - 6]
    jge short L_0666
    mov al, byte [bp - 0xd]
    add al, 2
    mov byte [bp - 0xd], al
L_0666:
    cmp di, word [bp - 0xa]
    jle short L_0673
    mov al, byte [bp - 0xd]
    add al, 8
    mov byte [bp - 0xd], al
L_0673:
    mov al, byte [bp - 0xd]
    or al, byte [bp - 0xe]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov byte [bp - 0xb], al
    mov al, byte [bp - 0xd]
    and al, byte [bp - 0xe]
    mov byte [bp - 0xc], al
L_068c:
    mov al, byte [bp - 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06a1
    mov al, byte [bp - 0xb]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06a1
    jmp near L_0533
L_06a1:
    cmp byte [bp - 0xb], 0
    je short L_06c4
    les bx, [bp + 0x10]
    push word [es:bx + 8]
    mov al, byte [bp + 0xe]
    mov ah, 0
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    push si
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
L_06c4:
    pop di
    pop si
    leave
    retf
