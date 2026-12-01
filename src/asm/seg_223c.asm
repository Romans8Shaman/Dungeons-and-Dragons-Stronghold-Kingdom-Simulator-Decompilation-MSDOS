; reconstructed from STRONG.EXE flat seg 223c (5191 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1c
    push si
    push di
    mov di, word [bp + 0xa]
    mov ax, word [bp + 0xe]
    TRR 0x2b, ax, di
    inc ax
    shr ax, 7
    push ax
    mov ax, word [bp + 0xe]
    TRR 0x2b, ax, di
    pop dx
    TRR 0x03, ax, dx
    add ax, strict word 2
    mov dx, word [bp + 0x10]
    sub dx, word [bp + 0xc]
    inc dx
    imul dx
    mov word [bp - 0x1a], 0
    mov word [bp - 0x1c], ax
    mov ax, word [bp - 0x1a]
    mov dx, word [bp - 0x1c]
    add dx, word [bp + 0x12]
    adc ax, strict word 0
    add dx, -1
    adc ax, strict word 0xffff
    push ax
    push dx
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0x12], dx
    mov word [bp - 0x14], ax
    mov ax, word [bp - 0x12]
    mov dx, word [bp - 0x14]
    add dx, word [bp + 0x12]
    add dx, -0xa
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp + 0xc]
    mov dx, 0x140
    imul dx
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    mov ax, word [bp + 8]
    mov bx, word [bp + 6]
    TRR 0x03, bx, dx
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], bx
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    add dx, 9
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov ax, word [bp - 0xe]
    mov dx, word [bp - 0x10]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    mov ax, word [bp + 0xe]
    TRR 0x2b, ax, di
    inc ax
    mov word [bp - 0x18], ax
    mov ax, word [bp + 0x10]
    sub ax, word [bp + 0xc]
    inc ax
    TRR 0x8b, si, ax
    jmp short L_00cd
L_00ae:
    push word [bp - 0x18]
    push word [bp - 0xe]
    push word [bp - 0x10]
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x12a6:0x0115   ; [reloc]
    add sp, 0xa
    add word [bp - 0x10], ax
    add word [bp - 0xc], 0x140
L_00cd:
    TRR 0x8b, ax, si
    dec si
    TRR 0x0b, ax, ax
    jne short L_00ae
    mov ax, word [bp - 0x10]
    TRR 0x33, dx, dx
    sub ax, word [bp - 8]
    sbb dx, 0
    mov word [bp - 0x16], ax
    mov ax, word [bp - 0x16]
    TRR 0x33, dx, dx
    cmp dx, word [bp - 0x1a]
    jl short L_00fd
    jg short L_00f3
    cmp ax, word [bp - 0x1c]
    jbe short L_00fd
L_00f3:
    push 5
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_00fd:
    mov ax, word [bp - 0x16]
    les bx, [bp - 4]
    mov word [es:bx + 3], 0
    mov word [es:bx + 1], ax
    les bx, [bp - 4]
    mov ax, word [bp - 0x18]
    mov word [es:bx + 5], ax
    les bx, [bp - 4]
    mov ax, word [bp + 0x10]
    sub ax, word [bp + 0xc]
    inc ax
    mov word [es:bx + 7], ax
    les bx, [bp - 4]
    mov byte [es:bx], 1
    mov ax, word [bp - 0x16]
    add ax, word [bp + 0x12]
    dec ax
    push 0
    push ax
    push word [bp - 0x12]
    push word [bp - 0x14]
    call 0x1337:0x0048   ; [reloc]
    add sp, 8
    pop di
    pop si
    leave
    retf
L_0148:
    push bp
    TRR 0x8b, bp, sp
    push 0xa
    push word [bp + 0x10]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 0xe
    pop bp
    retf
L_0168:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push 0xf
    push word [bp + 0x10]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 0xe
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    les bx, [bp - 4]
    mov ax, word [bp + 0x12]
    mov word [es:bx + 1], ax
    les bx, [bp - 4]
    mov ax, word [bp + 0x14]
    mov word [es:bx + 3], ax
    les bx, [bp - 4]
    mov byte [es:bx], 2
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_01b2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_0236
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_01e1
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_01e1:
    les bx, [bp + 6]
    cmp byte [es:bx], 1
    je short L_01f4
    push 0x1a
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_01f4:
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 9
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp + 6]
    mov si, word [es:bx + 7]
    jmp short L_022f
L_020c:
    les bx, [bp + 6]
    push word [es:bx + 5]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp - 2]
    push word [bp - 4]
    call 0x12a6:0x012e   ; [reloc]
    add sp, 0xa
    add word [bp - 4], ax
    add word [bp + 0xa], 0x140
L_022f:
    TRR 0x8b, ax, si
    dec si
    TRR 0x0b, ax, ax
    jne short L_020c
L_0236:
    pop si
    leave
    retf
L_0239:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov al, byte [bp + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_025e
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_01b2
    add sp, 8
    jmp short L_02a6
L_025e:
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_02a6
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 9
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp + 6]
    mov si, word [es:bx + 7]
    jmp short L_02a2
L_027e:
    les bx, [bp + 6]
    push word [es:bx + 5]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp - 2]
    push word [bp - 4]
    call 0x12a6:0x0110   ; [reloc]
    add sp, 0xa
    add word [bp - 4], ax
    add word [bp + 0xa], 0x140
    dec si
L_02a2:
    TRR 0x0b, si, si
    jne short L_027e
L_02a6:
    pop si
    leave
    retf
L_02a9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x162
    push si
    push di
    mov di, word [bp + 0xc]
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_02c0
    jmp near L_04be
L_02c0:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02e0
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_02e0:
    les bx, [bp + 6]
    cmp byte [es:bx], 1
    je short L_02f3
    push 0x1a
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_02f3:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp - 0x1c], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 2]
    mov word [bp - 0x1e], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    mov word [bp - 0x20], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 6]
    mov word [bp - 0x22], ax
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x1c]
    jl short L_036e
    cmp di, word [bp - 0x1e]
    jl short L_036e
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    cmp ax, word [bp - 0x20]
    jg short L_036e
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, word [es:bx + 7]
    dec ax
    cmp ax, word [bp - 0x22]
    jg short L_036e
    mov al, byte [bp + 0x12]
    push ax
    les bx, [bp + 0xe]
    push word [es:bx + 8]
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    mov dx, word [bp + 0xa]
    TRR 0x03, dx, ax
    push dx
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0239
    add sp, 0xa
    jmp near L_04be
L_036e:
    mov al, byte [bp + 0x12]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0383
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x133
    jmp short L_038d
L_0383:
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x129
L_038d:
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    cmp ax, word [bp - 0x1c]
    jge short L_03a0
    jmp near L_04be
L_03a0:
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x20]
    jle short L_03ab
    jmp near L_04be
L_03ab:
    mov ax, word [bp - 0x1c]
    cmp ax, word [bp + 0xa]
    jle short L_03c4
    mov ax, word [bp - 0x1c]
    mov word [bp - 6], ax
    mov ax, word [bp - 0x1c]
    sub ax, word [bp + 0xa]
    mov word [bp - 0xe], ax
    jmp short L_03cf
L_03c4:
    mov ax, word [bp + 0xa]
    mov word [bp - 6], ax
    mov word [bp - 0xe], 0
L_03cf:
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    cmp ax, word [bp - 0x20]
    jg short L_03ef
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    mov word [bp - 0xa], ax
    jmp short L_03f5
L_03ef:
    mov ax, word [bp - 0x20]
    mov word [bp - 0xa], ax
L_03f5:
    mov ax, word [bp - 0xa]
    sub ax, word [bp - 6]
    inc ax
    mov word [bp - 0x10], ax
    cmp word [bp - 0x1e], di
    jle short L_040c
    mov ax, word [bp - 0x1e]
    mov word [bp - 8], ax
    jmp short L_040f
L_040c:
    mov word [bp - 8], di
L_040f:
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, word [es:bx + 7]
    dec ax
    cmp ax, word [bp - 0x22]
    jg short L_042d
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, word [es:bx + 7]
    dec ax
    mov word [bp - 0xc], ax
    jmp short L_0433
L_042d:
    mov ax, word [bp - 0x22]
    mov word [bp - 0xc], ax
L_0433:
    mov ax, word [bp - 0xc]
    TRR 0x2b, ax, di
    inc ax
    mov word [bp - 0x12], ax
    mov ax, word [bp - 8]
    mov dx, 0x140
    imul dx
    mov dx, word [bp - 6]
    TRR 0x03, dx, ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 8]
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 9
    mov word [bp - 0x18], ax
    mov word [bp - 0x1a], dx
    TRR 0x33, si, si
    jmp short L_04b0
L_0469:
    les bx, [bp + 6]
    push word [es:bx + 5]
    push ss
    lea ax, [bp - 0x162]
    push ax
    push word [bp - 0x18]
    push word [bp - 0x1a]
    call far [bp - 4]
    add sp, 0xa
    add word [bp - 0x1a], ax
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, word [bp - 0x1e]
    jl short L_04af
    push word [bp - 0x10]
    lea ax, [bp - 0x162]
    mov dx, word [bp - 0xe]
    TRR 0x03, dx, ax
    push ss
    push dx
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x038e:0x01a6   ; [reloc]
    add sp, 0xa
    add word [bp - 0x16], 0x140
L_04af:
    inc si
L_04b0:
    cmp si, word [bp - 0x12]
    jge short L_04be
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, word [bp - 0x22]
    jle short L_0469
L_04be:
    pop di
    pop si
    leave
    retf
L_04c2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x15e
    push si
    push di
    mov di, word [bp + 0xc]
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_04d9
    jmp near L_06b8
L_04d9:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_04f9
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_04f9:
    les bx, [bp + 6]
    cmp byte [es:bx], 1
    je short L_050c
    push 0x1a
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_050c:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp - 0x18], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 2]
    mov word [bp - 0x1a], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    mov word [bp - 0x1c], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 6]
    mov word [bp - 0x1e], ax
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x18]
    jl short L_0585
    cmp di, word [bp - 0x1a]
    jl short L_0585
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    cmp ax, word [bp - 0x1c]
    jg short L_0585
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, word [es:bx + 7]
    dec ax
    cmp ax, word [bp - 0x1e]
    jg short L_0585
    push 0
    les bx, [bp + 0xe]
    push word [es:bx + 8]
    TRR 0x8b, ax, di
    mov dx, 0x140
    imul dx
    mov dx, word [bp + 0xa]
    TRR 0x03, dx, ax
    push dx
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0239
    add sp, 0xa
    jmp near L_06b8
L_0585:
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    cmp ax, word [bp - 0x18]
    jge short L_0598
    jmp near L_06b8
L_0598:
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x1c]
    jle short L_05a3
    jmp near L_06b8
L_05a3:
    mov ax, word [bp - 0x18]
    cmp ax, word [bp + 0xa]
    jle short L_05bc
    mov ax, word [bp - 0x18]
    mov word [bp - 2], ax
    mov ax, word [bp - 0x18]
    sub ax, word [bp + 0xa]
    mov word [bp - 0xa], ax
    jmp short L_05c7
L_05bc:
    mov ax, word [bp + 0xa]
    mov word [bp - 2], ax
    mov word [bp - 0xa], 0
L_05c7:
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    cmp ax, word [bp - 0x1c]
    jg short L_05e7
    les bx, [bp + 6]
    mov ax, word [bp + 0xa]
    add ax, word [es:bx + 5]
    dec ax
    mov word [bp - 6], ax
    jmp short L_05ed
L_05e7:
    mov ax, word [bp - 0x1c]
    mov word [bp - 6], ax
L_05ed:
    mov ax, word [bp - 6]
    sub ax, word [bp - 2]
    inc ax
    mov word [bp - 0xc], ax
    cmp word [bp - 0x1a], di
    jle short L_0604
    mov ax, word [bp - 0x1a]
    mov word [bp - 4], ax
    jmp short L_0607
L_0604:
    mov word [bp - 4], di
L_0607:
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, word [es:bx + 7]
    dec ax
    cmp ax, word [bp - 0x1e]
    jg short L_0625
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, word [es:bx + 7]
    dec ax
    mov word [bp - 8], ax
    jmp short L_062b
L_0625:
    mov ax, word [bp - 0x1e]
    mov word [bp - 8], ax
L_062b:
    mov ax, word [bp - 8]
    TRR 0x2b, ax, di
    inc ax
    mov word [bp - 0xe], ax
    mov ax, word [bp - 4]
    mov dx, 0x140
    imul dx
    mov dx, word [bp - 2]
    TRR 0x03, dx, ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 8]
    mov word [bp - 0x10], ax
    mov word [bp - 0x12], dx
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 9
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
    TRR 0x33, si, si
    jmp short L_06aa
L_0661:
    les bx, [bp + 6]
    push word [es:bx + 5]
    push ss
    lea ax, [bp - 0x15e]
    push ax
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x12a6:0x0133   ; [reloc]
    add sp, 0xa
    add word [bp - 0x16], ax
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, word [bp - 0x1a]
    jl short L_06a9
    push word [bp - 0xc]
    push ss
    lea ax, [bp - 0x15e]
    mov dx, word [bp - 0xa]
    TRR 0x03, dx, ax
    push dx
    push word [bp - 0x10]
    push word [bp - 0x12]
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    add word [bp - 0x12], 0x140
L_06a9:
    inc si
L_06aa:
    cmp si, word [bp - 0xe]
    jge short L_06b8
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, word [bp - 0x1e]
    jle short L_0661
L_06b8:
    pop di
    pop si
    leave
    retf
L_06bc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x15c
    push si
    push di
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_06d0
    jmp near L_0875
L_06d0:
    mov al, byte [bp + 0x12]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06dc
    jmp near L_0875
L_06dc:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_06fc
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_06fc:
    les bx, [bp + 6]
    cmp byte [es:bx], 1
    je short L_070f
    push 0x1a
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_070f:
    cmp byte [bp + 0x12], 0x10
    jb short L_0735
    mov al, byte [bp + 0x14]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_02a9
    add sp, 0xe
    jmp near L_0875
L_0735:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp - 0xe], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 2]
    mov word [bp - 0x10], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    mov word [bp - 0x12], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 6]
    mov word [bp - 0x14], ax
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0xe]
    jl short L_0771
    mov ax, word [bp + 0xa]
    mov word [bp - 0xc], ax
    mov word [bp - 8], 0
    jmp short L_0780
L_0771:
    mov ax, word [bp - 0xe]
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0xe]
    sub ax, word [bp + 0xa]
    mov word [bp - 8], ax
L_0780:
    mov ax, word [bp - 0x12]
    sub ax, word [bp - 0xc]
    inc ax
    mov word [bp - 0xa], ax
    cmp word [bp - 0xa], 0
    jg short L_0793
    jmp near L_0875
L_0793:
    mov ax, word [bp + 0xc]
    mov dx, 0x140
    imul dx
    add word [bp - 0xc], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 8]
    mov dx, word [bp - 0xc]
    mov word [bp - 0x16], ax
    mov word [bp - 0x18], dx
    mov si, 1
    mov al, byte [bp + 0x14]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07c6
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x133
    jmp short L_07d0
L_07c6:
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x129
L_07d0:
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 9
    mov word [bp - 0x1a], ax
    mov word [bp - 0x1c], dx
    mov di, word [bp + 0xc]
    mov word [bp - 6], 0
    jmp short L_0861
L_07e9:
    les bx, [bp + 6]
    push word [es:bx + 5]
    push ss
    lea ax, [bp - 0x15c]
    push ax
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    call far [bp - 4]
    add sp, 0xa
    add word [bp - 0x1c], ax
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx + 0x470], si
    je short L_084d
    cmp di, word [bp - 0x10]
    jb short L_0847
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    push word [bx + 0x470]
    push word [bp - 0xa]
    les bx, [bp + 6]
    push word [es:bx + 5]
    push word [bp - 8]
    push ss
    lea ax, [bp - 0x15c]
    push ax
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x12a6:0x013d   ; [reloc]
    add sp, 0x10
L_0847:
    add word [bp - 0x18], 0x140
    inc di
L_084d:
    cmp si, 0x8000
    jne short L_0858
    mov si, 1
    jmp short L_085e
L_0858:
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x8b, si, ax
L_085e:
    inc word [bp - 6]
L_0861:
    les bx, [bp + 6]
    mov ax, word [es:bx + 7]
    cmp ax, word [bp - 6]
    jbe short L_0875
    cmp di, word [bp - 0x14]
    ja short L_0875
    jmp near L_07e9
L_0875:
    pop di
    pop si
    leave
    retf
L_0879:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 0xa]
    jmp short L_08b0
L_0882:
    les bx, [bp + 6]
    cmp byte [es:bx], 0
    je short L_08ad
    push 0x100
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    cmp al, byte [bp + 0xe]
    ja short L_08a6
    les bx, [bp + 6]
    mov al, byte [bp + 0xc]
    mov byte [es:bx], al
    jmp short L_08ad
L_08a6:
    les bx, [bp + 6]
    mov byte [es:bx], 0
L_08ad:
    inc word [bp + 6]
L_08b0:
    TRR 0x8b, ax, si
    dec si
    TRR 0x0b, ax, ax
    jne short L_0882
    pop si
    pop bp
    retf
L_08ba:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 0xa]
    jmp short L_08e3
L_08c3:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x50a]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    les bx, [bp + 6]
    mov byte [es:bx], al
    inc word [bp + 6]
L_08e3:
    TRR 0x8b, ax, si
    dec si
    TRR 0x0b, ax, ax
    jne short L_08c3
    pop si
    pop bp
    retf
L_08ed:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x15c
    push si
    push di
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_0901
    jmp near L_0bee
L_0901:
    mov al, byte [bp + 0x12]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_090d
    jmp near L_0bee
L_090d:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_092d
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_092d:
    les bx, [bp + 6]
    cmp byte [es:bx], 2
    je short L_0940
    push 0x1a
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0940:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp - 0xe], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 2]
    mov word [bp - 0x10], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    mov word [bp - 0x12], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 6]
    mov word [bp - 0x14], ax
    mov al, byte [bp + 0x14]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0984
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    imul word [es:bx + 1]
    sar ax, 4
    sub word [bp + 0xa], ax
    jmp short L_09a5
L_0984:
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    mov dx, word [es:bx + 0xa]
    dec dx
    les bx, [bp + 6]
    sub dx, word [es:bx + 1]
    imul dx
    shr ax, 4
    mov dx, word [bp + 0xa]
    TRR 0x2b, dx, ax
    mov word [bp + 0xa], dx
L_09a5:
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    imul word [es:bx + 3]
    sar ax, 4
    sub word [bp + 0xc], ax
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0xe]
    jl short L_09cc
    mov ax, word [bp + 0xa]
    mov word [bp - 0xc], ax
    mov word [bp - 8], 0
    jmp short L_09ea
L_09cc:
    mov ax, word [bp - 0xe]
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0xe]
    sub ax, word [bp + 0xa]
    mov word [bp - 8], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xa]
    cmp ax, word [bp - 8]
    ja short L_09ea
    jmp near L_0bee
L_09ea:
    mov ax, word [bp - 0x12]
    sub ax, word [bp - 0xc]
    inc ax
    mov word [bp - 0xa], ax
    cmp word [bp - 0xa], 0
    jg short L_09fd
    jmp near L_0bee
L_09fd:
    mov ax, word [bp + 0xc]
    mov dx, 0x140
    imul dx
    add word [bp - 0xc], ax
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 8]
    mov dx, word [bp - 0xc]
    mov word [bp - 0x16], ax
    mov word [bp - 0x18], dx
    mov si, 1
    mov al, byte [bp + 0x14]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a30
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x133
    jmp short L_0a3a
L_0a30:
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x129
L_0a3a:
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 0xe
    mov word [bp - 0x1a], ax
    mov word [bp - 0x1c], dx
    cmp byte [bp + 0x16], 0xff
    jne short L_0a52
    jmp near L_0b3a
L_0a52:
    mov di, word [bp + 0xc]
    mov word [bp - 6], 0
    jmp near L_0b20
L_0a5d:
    les bx, [bp + 6]
    push word [es:bx + 0xa]
    push ss
    lea ax, [bp - 0x15c]
    push ax
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    call far [bp - 4]
    add sp, 0xa
    add word [bp - 0x1c], ax
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx + 0x470], si
    jne short L_0a8b
    jmp near L_0b0c
L_0a8b:
    cmp di, word [bp - 0x10]
    jb short L_0b06
    mov al, byte [bp + 0x1a]
    mov ah, 0
    push ax
    push 0x529   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    mov al, byte [bp + 0x18]
    mov ah, 0
    push ax
    mov al, byte [bp + 0x16]
    mov ah, 0
    push ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xa]
    sub ax, word [bp - 8]
    push ax
    lea ax, [bp - 0x15c]
    mov dx, word [bp - 8]
    TRR 0x03, dx, ax
    push ss
    push dx
    call 0x12a6:0x0138   ; [reloc]
    add sp, 0x10
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xa]
    sub al, byte [bp - 8]
    mov dl, byte [bp + 0x1a]
    TRR 0x02, dl, al
    mov byte [bp + 0x1a], dl
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    push word [bx + 0x470]
    push word [bp - 0xa]
    les bx, [bp + 6]
    push word [es:bx + 0xa]
    push word [bp - 8]
    push ss
    lea ax, [bp - 0x15c]
    push ax
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x12a6:0x013d   ; [reloc]
    add sp, 0x10
L_0b06:
    add word [bp - 0x18], 0x140
    inc di
L_0b0c:
    cmp si, 0x8000
    jne short L_0b17
    mov si, 1
    jmp short L_0b1d
L_0b17:
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x8b, si, ax
L_0b1d:
    inc word [bp - 6]
L_0b20:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xc]
    cmp ax, word [bp - 6]
    ja short L_0b2f
    jmp near L_0bee
L_0b2f:
    cmp di, word [bp - 0x14]
    ja short L_0b37
    jmp near L_0a5d
L_0b37:
    jmp near L_0bee
L_0b3a:
    mov di, word [bp + 0xc]
    mov word [bp - 6], 0
    jmp near L_0bda
L_0b45:
    les bx, [bp + 6]
    push word [es:bx + 0xa]
    push ss
    lea ax, [bp - 0x15c]
    push ax
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    call far [bp - 4]
    add sp, 0xa
    add word [bp - 0x1c], ax
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx + 0x470], si
    je short L_0bc6
    cmp di, word [bp - 0x10]
    jb short L_0bc0
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xa]
    sub ax, word [bp - 8]
    push ax
    lea ax, [bp - 0x15c]
    mov dx, word [bp - 8]
    TRR 0x03, dx, ax
    push ss
    push dx
    push cs
    call L_08ba
    add sp, 6
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    push word [bx + 0x470]
    push word [bp - 0xa]
    les bx, [bp + 6]
    push word [es:bx + 0xa]
    push word [bp - 8]
    push ss
    lea ax, [bp - 0x15c]
    push ax
    push word [bp - 0x16]
    push word [bp - 0x18]
    call 0x12a6:0x013d   ; [reloc]
    add sp, 0x10
L_0bc0:
    add word [bp - 0x18], 0x140
    inc di
L_0bc6:
    cmp si, 0x8000
    jne short L_0bd1
    mov si, 1
    jmp short L_0bd7
L_0bd1:
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x8b, si, ax
L_0bd7:
    inc word [bp - 6]
L_0bda:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xc]
    cmp ax, word [bp - 6]
    jbe short L_0bee
    cmp di, word [bp - 0x14]
    ja short L_0bee
    jmp near L_0b45
L_0bee:
    pop di
    pop si
    leave
    retf
L_0bf2:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 0xa]
    mov di, word [bp + 0xc]
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_0c08
    jmp near L_0db3
L_0c08:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0c28
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_0c28:
    les bx, [bp + 6]
    cmp byte [es:bx], 1
    jne short L_0c76
    cmp byte [bp + 0x12], 0x10
    jne short L_0c53
    mov al, byte [bp + 0x14]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    push di
    push si
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_02a9
    add sp, 0xe
    jmp near L_0db3
L_0c53:
    mov al, byte [bp + 0x14]
    push ax
    mov al, byte [bp + 0x12]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    push di
    push si
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_06bc
    add sp, 0x10
    jmp near L_0db3
    db 0xe9,0x3d,0x01
L_0c76:
    les bx, [bp + 6]
    cmp byte [es:bx], 2
    je short L_0c93
    push ds
    push 0x492
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
    call 0x12a6:0x0057   ; [reloc]
    jmp near L_0db3
L_0c93:
    mov al, byte [bp + 0x14]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0c9f
    jmp near L_0d21
L_0c9f:
    cmp byte [bp + 0x12], 0x10
    jne short L_0cd7
    mov al, byte [bp + 0x14]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    sub ax, word [es:bx + 3]
    push ax
    les bx, [bp + 6]
    TRR 0x8b, ax, si
    sub ax, word [es:bx + 1]
    push ax
    mov ax, word [bp + 6]
    add ax, strict word 5
    push word [bp + 8]
    push ax
    push cs
    call L_02a9
    add sp, 0xe
    jmp near L_0db3
L_0cd7:
    mov al, byte [bp + 0x14]
    push ax
    mov al, byte [bp + 0x12]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    imul word [es:bx + 3]
    sar ax, 4
    TRR 0x8b, dx, di
    TRR 0x2b, dx, ax
    push dx
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    imul word [es:bx + 1]
    sar ax, 4
    TRR 0x8b, dx, si
    TRR 0x2b, dx, ax
    push dx
    mov ax, word [bp + 6]
    add ax, strict word 5
    push word [bp + 8]
    push ax
    push cs
    call L_06bc
    add sp, 0x10
    jmp near L_0db3
L_0d21:
    cmp byte [bp + 0x12], 0x10
    jne short L_0d62
    mov al, byte [bp + 0x14]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    sub ax, word [es:bx + 3]
    push ax
    les bx, [bp + 6]
    TRR 0x8b, ax, si
    add ax, word [es:bx + 1]
    les bx, [bp + 6]
    mov dx, word [es:bx + 0xa]
    dec dx
    TRR 0x2b, ax, dx
    push ax
    mov ax, word [bp + 6]
    add ax, strict word 5
    push word [bp + 8]
    push ax
    push cs
    call L_02a9
    add sp, 0xe
    jmp short L_0db3
L_0d62:
    mov al, byte [bp + 0x14]
    push ax
    mov al, byte [bp + 0x12]
    push ax
    push word [bp + 0x10]
    push word [bp + 0xe]
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    imul word [es:bx + 3]
    sar ax, 4
    TRR 0x8b, dx, di
    TRR 0x2b, dx, ax
    push dx
    mov al, byte [bp + 0x12]
    mov ah, 0
    les bx, [bp + 6]
    mov dx, word [es:bx + 0xa]
    dec dx
    les bx, [bp + 6]
    sub dx, word [es:bx + 1]
    imul dx
    shr ax, 4
    TRR 0x8b, dx, si
    TRR 0x2b, dx, ax
    push dx
    mov ax, word [bp + 6]
    add ax, strict word 5
    push word [bp + 8]
    push ax
    push cs
    call L_06bc
    add sp, 0x10
L_0db3:
    pop di
    pop si
    pop bp
    retf
L_0db7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    mov word [bp - 8], 0
    mov ax, word [bp + 0x10]
    cmp ax, word [bp + 0xc]
    jge short L_0df2
    mov ax, word [bp + 0xc]
    mov word [bp - 4], ax
    mov ax, word [bp + 0x10]
    mov word [bp + 0xc], ax
    mov ax, word [bp - 4]
    mov word [bp + 0x10], ax
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov word [bp - 4], ax
    mov al, byte [bp + 0x12]
    mov byte [bp + 0xe], al
    mov al, byte [bp - 4]
    mov byte [bp + 0x12], al
L_0df2:
    mov ax, word [bp + 0x10]
    sub ax, word [bp + 0xc]
    sar ax, 1
    mov word [bp - 6], ax
    cmp word [bp - 6], 0
    jne short L_0e0f
    mov word [bp - 8], 0
    mov word [bp - 0xa], 0
    jmp short L_0e3c
L_0e0f:
    mov al, byte [bp + 0x12]
    mov ah, 0
    mov dl, byte [bp + 0xe]
    mov dh, 0
    TRR 0x2b, ax, dx
    cwd
    idiv word [bp - 6]
    mov word [bp - 8], ax
    mov al, byte [bp + 0x12]
    mov ah, 0
    mov dl, byte [bp + 0xe]
    mov dh, 0
    TRR 0x2b, ax, dx
    cwd
    idiv word [bp - 6]
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
L_0e3c:
    mov al, byte [bp + 0x12]
    mov ah, 0
    mov dl, byte [bp + 0xe]
    mov dh, 0
    TRR 0x2b, ax, dx
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0xc], ax
    mov ax, word [bp - 6]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    sar ax, 1
    TRR 0x8b, si, ax
    mov di, word [bp + 0xc]
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov word [bp - 2], ax
    mov di, word [bp + 0xc]
    jmp short L_0eb5
L_0e70:
    push 0
    mov al, byte [bp - 2]
    push ax
    push word [bp + 0x16]
    push word [bp + 0x14]
    push di
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_06bc
    add sp, 0x10
    mov ax, word [bp - 8]
    add word [bp - 2], ax
    add si, word [bp - 0xa]
    mov ax, word [bp - 6]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    TRR 0x3b, ax, si
    jg short L_0eb2
    mov ax, word [bp - 6]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    TRR 0x2b, si, ax
    mov ax, word [bp - 0xc]
    add word [bp - 2], ax
L_0eb2:
    add di, 2
L_0eb5:
    cmp di, word [bp + 0x10]
    jle short L_0e70
    pop di
    pop si
    leave
    retf
L_0ebe:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov ax, word [bp + 0x18]
    sar ax, 1
    TRR 0x8b, cx, ax
    mov si, word [bp + 8]
    mov di, 1
    mov ax, word [bp + 6]
    mov dx, word [bp + 0xa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov word [bp - 8], 0
    mov word [bp - 0xa], 0
    mov word [bp - 6], 0
    jmp short L_0f6e
L_0ef0:
    test word [bp + 0x16], di
    je short L_0f5a
    mov ax, word [bp - 8]
    cmp ax, word [bp + 0x10]
    jb short L_0f40
    les bx, [bp + 0xc]
    add bx, word [bp - 6]
    cmp byte [es:bx], 0
    je short L_0f32
    cmp si, word [bp + 0x20]
    jl short L_0f32
    cmp si, word [bp + 0x22]
    jg short L_0f32
    TRR 0x8b, ax, si
    mov dx, 0x140
    imul dx
    les bx, [bp - 4]
    TRR 0x03, bx, ax
    push es
    mov es, word [bp + 0xe]
    push bx
    mov bx, word [bp + 0xc]
    add bx, word [bp - 6]
    mov al, byte [es:bx]
    pop bx
    pop es
    mov byte [es:bx], al
L_0f32:
    inc word [bp - 4]
    inc word [bp - 0xa]
    mov ax, word [bp - 0xa]
    cmp ax, word [bp + 0x14]
    jae short L_0f79
L_0f40:
    inc word [bp - 8]
    mov ax, word [bp + 0x1c]
    TRR 0x03, cx, ax
    add si, word [bp + 0x1a]
    TRR 0x8b, ax, cx
    cmp ax, word [bp + 0x18]
    jl short L_0f5a
    add si, word [bp + 0x1e]
    mov ax, word [bp + 0x18]
    TRR 0x2b, cx, ax
L_0f5a:
    cmp di, 0x8000
    jne short L_0f65
    mov di, 1
    jmp short L_0f6b
L_0f65:
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x8b, di, ax
L_0f6b:
    inc word [bp - 6]
L_0f6e:
    mov ax, word [bp - 6]
    cmp ax, word [bp + 0x12]
    jae short L_0f79
    jmp near L_0ef0
L_0f79:
    pop di
    pop si
    leave
    retf
L_0f7d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x166
    push si
    push di
    mov ax, word [bp + 0xa]
    cmp ax, word [bp + 0x10]
    jle short L_0fc6
    mov ax, word [bp + 0xa]
    mov word [bp - 8], ax
    mov ax, word [bp + 0x10]
    mov word [bp + 0xa], ax
    mov ax, word [bp - 8]
    mov word [bp + 0x10], ax
    mov ax, word [bp + 0xc]
    mov word [bp - 8], ax
    mov ax, word [bp + 0x12]
    mov word [bp + 0xc], ax
    mov ax, word [bp - 8]
    mov word [bp + 0x12], ax
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov word [bp - 8], ax
    mov al, byte [bp + 0x14]
    mov byte [bp + 0xe], al
    mov al, byte [bp - 8]
    mov byte [bp + 0x14], al
L_0fc6:
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_0fd1
    jmp near L_11ec
L_0fd1:
    mov al, byte [bp + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0fdd
    jmp near L_11ec
L_0fdd:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0ffd
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
L_0ffd:
    les bx, [bp + 6]
    cmp byte [es:bx], 1
    je short L_1010
    push 0x1a
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1010:
    les bx, [bp + 0x16]
    mov ax, word [es:bx]
    mov word [bp - 0x12], ax
    les bx, [bp + 0x16]
    mov ax, word [es:bx + 2]
    mov word [bp - 0x14], ax
    les bx, [bp + 0x16]
    mov ax, word [es:bx + 4]
    mov word [bp - 0x16], ax
    les bx, [bp + 0x16]
    mov ax, word [es:bx + 6]
    mov word [bp - 0x18], ax
    mov ax, word [bp + 0xa]
    cmp ax, word [bp - 0x12]
    jl short L_104c
    mov ax, word [bp + 0xa]
    mov word [bp - 0x10], ax
    mov word [bp - 0xa], 0
    jmp short L_105b
L_104c:
    mov ax, word [bp - 0x12]
    mov word [bp - 0x10], ax
    mov ax, word [bp - 0x12]
    sub ax, word [bp + 0xa]
    mov word [bp - 0xa], ax
L_105b:
    mov ax, word [bp - 0x16]
    cmp ax, word [bp + 0x10]
    jge short L_106f
    mov ax, word [bp - 0x16]
    sub ax, word [bp - 0x10]
    inc ax
    mov word [bp - 0xe], ax
    jmp short L_1079
L_106f:
    mov ax, word [bp + 0x10]
    sub ax, word [bp - 0x10]
    inc ax
    mov word [bp - 0xe], ax
L_1079:
    cmp word [bp - 0xe], 0
    jg short L_1082
    jmp near L_11ec
L_1082:
    mov al, byte [bp + 0xe]
    cmp al, byte [bp + 0x14]
    jbe short L_108f
    mov al, byte [bp + 0xe]
    jmp short L_1092
L_108f:
    mov al, byte [bp + 0x14]
L_1092:
    mov byte [bp - 5], al
    mov al, byte [bp - 5]
    mov ah, 0
    les bx, [bp + 6]
    push ax
    mov ax, word [es:bx + 7]
    pop dx
    imul dx
    shr ax, 4
    mov dx, word [bp + 0xc]
    TRR 0x2b, dx, ax
    mov word [bp + 0xc], dx
    mov al, byte [bp - 5]
    mov ah, 0
    les bx, [bp + 6]
    push ax
    mov ax, word [es:bx + 7]
    pop dx
    imul dx
    shr ax, 4
    mov dx, word [bp + 0x12]
    TRR 0x2b, dx, ax
    mov word [bp + 0x12], dx
    mov si, 1
    mov al, byte [bp + 0x1a]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_10e3
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x133
    jmp short L_10ed
L_10e3:
    mov word [bp - 2], 0x12a6   ; [reloc]
    mov word [bp - 4], 0x129
L_10ed:
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add dx, 9
    mov word [bp - 0x24], ax
    mov word [bp - 0x26], dx
    mov ax, word [bp + 0x10]
    sub ax, word [bp + 0xa]
    mov word [bp - 0x20], ax
    mov ax, word [bp + 0x12]
    sub ax, word [bp + 0xc]
    mov word [bp - 0x22], ax
    cmp word [bp - 0x20], 0
    jne short L_1120
    mov word [bp - 0x1a], 0
    mov word [bp - 0x1c], 0
    jmp short L_113b
L_1120:
    mov ax, word [bp - 0x22]
    cwd
    idiv word [bp - 0x20]
    mov word [bp - 0x1a], ax
    mov ax, word [bp - 0x22]
    cwd
    idiv word [bp - 0x20]
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0x1c], ax
L_113b:
    push word [bp - 0x22]
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0x1e], ax
    mov di, word [bp + 0xc]
    mov word [bp - 0xc], 0
    jmp near L_11d8
L_1154:
    les bx, [bp + 6]
    push word [es:bx + 5]
    push ss
    lea ax, [bp - 0x166]
    push ax
    push word [bp - 0x24]
    push word [bp - 0x26]
    call far [bp - 4]
    add sp, 0xa
    add word [bp - 0x26], ax
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    test word [bx + 0x470], si
    je short L_11c4
    push word [bp - 0x18]
    push word [bp - 0x14]
    push word [bp - 0x1e]
    push word [bp - 0x1c]
    push word [bp - 0x1a]
    push word [bp - 0x20]
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 1
    TRR 0x8b, bx, ax
    push word [bx + 0x470]
    push word [bp - 0xe]
    les bx, [bp + 6]
    push word [es:bx + 5]
    push word [bp - 0xa]
    push ss
    lea ax, [bp - 0x166]
    push ax
    push word [bp - 0x10]
    push di
    les bx, [bp + 0x16]
    push word [es:bx + 8]
    push cs
    call L_0ebe
    add sp, 0x1e
    inc di
L_11c4:
    cmp si, 0x8000
    jne short L_11cf
    mov si, 1
    jmp short L_11d5
L_11cf:
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x8b, si, ax
L_11d5:
    inc word [bp - 0xc]
L_11d8:
    les bx, [bp + 6]
    mov ax, word [es:bx + 7]
    cmp ax, word [bp - 0xc]
    jbe short L_11ec
    cmp di, word [bp - 0x18]
    jg short L_11ec
    jmp near L_1154
L_11ec:
    pop di
    pop si
    leave
    retf
L_11f0:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    cwd
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    push ax
    mov ax, word [es:0x899f]
    shl ax, 8
    push dx
    cwd
    pop bx
    pop cx
    TRR 0x03, cx, ax
    TRR 0x13, bx, dx
    push bx
    push cx
    call 0x0000:0x0730   ; [reloc]
    add sp, 4
    TRR 0x33, si, si
    jmp short L_1237
L_1221:
    push 0x100
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov dx, 0x529   ; [reloc]
    mov es, dx
    db 0x26,0x88,0x84,0x00,0x00   ; mov byte ptr es:[si], al
    inc si
L_1237:
    cmp si, 0x100
    jl short L_1221
    pop si
    pop bp
    retf
L_1240:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1a
    push si
    push di
    mov si, word [bp + 0xe]
    mov word [bp - 0x1a], 4
    mov al, byte [bp + 0x12]
    mov ah, 0
    mov dx, 0x38
    imul dx
    sar ax, 4
    add word [bp + 0x10], ax
    mov al, byte [bp + 0x18]
    mov ah, 0
    mov dx, 0x38
    imul dx
    sar ax, 4
    add word [bp + 0x16], ax
    push word [bp + 0x1c]
    push word [bp + 0x1a]
    push 0x35
    push word [bp + 0x16]
    push word [bp + 0x14]
    push word [bp + 0x10]
    push si
    call 0x12da:0x002a   ; [reloc]
    add sp, 0xe
    mov word [bp - 0xa], 0
    mov ax, word [bp + 0x16]
    cmp ax, word [bp + 0x10]
    jge short L_12c9
    mov word [bp - 8], si
    mov si, word [bp + 0x14]
    mov ax, word [bp - 8]
    mov word [bp + 0x14], ax
    mov ax, word [bp + 0x10]
    mov word [bp - 8], ax
    mov ax, word [bp + 0x16]
    mov word [bp + 0x10], ax
    mov ax, word [bp - 8]
    mov word [bp + 0x16], ax
    mov al, byte [bp + 0x12]
    mov ah, 0
    mov word [bp - 8], ax
    mov al, byte [bp + 0x18]
    mov byte [bp + 0x12], al
    mov al, byte [bp - 8]
    mov byte [bp + 0x18], al
L_12c9:
    mov ax, word [bp + 0x16]
    sub ax, word [bp + 0x10]
    cwd
    idiv word [bp - 0x1a]
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jne short L_12e5
    mov word [bp - 0xa], 0
    mov word [bp - 0xc], 0
    jmp short L_1310
L_12e5:
    mov al, byte [bp + 0x18]
    mov ah, 0
    mov dl, byte [bp + 0x12]
    mov dh, 0
    TRR 0x2b, ax, dx
    cwd
    idiv di
    mov word [bp - 0xa], ax
    mov al, byte [bp + 0x18]
    mov ah, 0
    mov dl, byte [bp + 0x12]
    mov dh, 0
    TRR 0x2b, ax, dx
    cwd
    idiv di
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0xc], ax
L_1310:
    mov al, byte [bp + 0x18]
    mov ah, 0
    mov dl, byte [bp + 0x12]
    mov dh, 0
    TRR 0x2b, ax, dx
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0xe], ax
    TRR 0x8b, ax, di
    sar ax, 1
    mov word [bp - 0x10], ax
    TRR 0x0b, di, di
    jne short L_133f
    mov word [bp - 0x12], 0
    mov word [bp - 0x14], 0
    jmp short L_135c
L_133f:
    mov ax, word [bp + 0x14]
    TRR 0x2b, ax, si
    cwd
    idiv di
    mov word [bp - 0x12], ax
    mov ax, word [bp + 0x14]
    TRR 0x2b, ax, si
    cwd
    idiv di
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0x14], ax
L_135c:
    mov ax, word [bp + 0x14]
    TRR 0x2b, ax, si
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0x16], ax
    TRR 0x8b, ax, di
    sar ax, 1
    mov word [bp - 0x18], ax
    mov ax, word [bp + 0x10]
    mov word [bp - 4], ax
    mov al, byte [bp + 0x12]
    mov ah, 0
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    shl ax, 2
    mov word [bp - 2], ax
    mov ax, word [bp + 0x10]
    mov word [bp - 4], ax
    jmp near L_1438
L_1393:
    and word [bp - 2], 0xff
    mov bx, word [bp - 2]
    inc word [bp - 2]
    mov ax, 0x529   ; [reloc]
    mov es, ax
    db 0x26,0x8a,0x87,0x00,0x00   ; mov al, byte ptr es:[bx]
    mov ah, 0
    and ax, strict word 7
    mov dl, byte [bp + 0x1e]
    mov dh, 0
    TRR 0x3b, ax, dx
    jge short L_13de
    push 0
    mov al, byte [bp - 6]
    push ax
    push word [bp + 0x1c]
    push word [bp + 0x1a]
    mov ax, word [bp - 4]
    add ax, strict word 0xfffe
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfff9
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_06bc
    add sp, 0x10
    jmp short L_1404
L_13de:
    push 0
    mov al, byte [bp - 6]
    push ax
    push word [bp + 0x1c]
    push word [bp + 0x1a]
    mov ax, word [bp - 4]
    add ax, strict word 0xfffe
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xfff9
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_06bc
    add sp, 0x10
L_1404:
    mov ax, word [bp - 0xa]
    add word [bp - 6], ax
    mov ax, word [bp - 0xc]
    add word [bp - 0x10], ax
    cmp word [bp - 0x10], di
    jl short L_141e
    sub word [bp - 0x10], di
    mov ax, word [bp - 0xe]
    add word [bp - 6], ax
L_141e:
    add si, word [bp - 0x12]
    mov ax, word [bp - 0x14]
    add word [bp - 0x18], ax
    cmp word [bp - 0x18], di
    jl short L_1432
    sub word [bp - 0x18], di
    add si, word [bp - 0x16]
L_1432:
    mov ax, word [bp - 0x1a]
    add word [bp - 4], ax
L_1438:
    mov ax, word [bp - 4]
    cmp ax, word [bp + 0x16]
    jg short L_1443
    jmp near L_1393
L_1443:
    pop di
    pop si
    leave
    retf
