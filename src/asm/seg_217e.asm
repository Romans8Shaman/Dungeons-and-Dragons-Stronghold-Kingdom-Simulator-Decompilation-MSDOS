; reconstructed from STRONG.EXE flat seg 217e (1972 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 8]
    mov di, word [bp + 6]
    test di, 0xf
    je short L_0015
    inc si
    and di, 0xfff0
L_0015:
    TRR 0x8b, ax, di
    shr ax, 4
    TRR 0x03, si, ax
    TRR 0x8b, dx, si
    TRR 0x33, ax, ax
    pop di
    pop si
    pop bp
    retf
L_0024:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1c
    push si
    push di
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    les bx, [bp + 0x12]
    mov word [es:bx + 0x306], dx
    mov word [es:bx + 0x304], ax
    les bx, [bp + 0x12]
    push word [es:bx + 0x306]
    push word [es:bx + 0x304]
    push cs
    call L_0000
    add sp, 4
    les bx, [bp + 0x12]
    mov word [es:bx + 0x302], dx
    mov word [es:bx + 0x300], ax
    push 0xfa00
    push 0
    les bx, [bp + 0x12]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    les bx, [bp + 0x12]
    mov ax, word [es:bx + 0x302]
    mov dx, word [es:bx + 0x300]
    mov word [bp - 0x14], ax
    mov word [bp - 0x16], dx
    cmp byte [bp + 8], 0
    je short L_0114
    mov al, byte [bp + 6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0114
    cmp word [bp + 0x16], 0
    jne short L_0114
    cmp word [bp + 0x18], 0
    jne short L_0114
    cmp word [bp + 0x1a], 0x140
    ja short L_0114
    cmp byte [bp + 0xa], 8
    jne short L_0114
    mov ax, word [bp + 0x10]
    mov dx, word [bp + 0xe]
    mov word [bp - 0x10], ax
    mov word [bp - 0x12], dx
    cmp word [bp + 0x1c], 0xc8
    jbe short L_00d4
    mov word [bp + 0x1c], 0xc8
L_00d4:
    TRR 0x33, si, si
    jmp short L_010c
L_00d8:
    push 0x140
    push word [bp - 0x14]
    push word [bp - 0x16]
    push word [bp - 0x10]
    push word [bp - 0x12]
    call 0x12a6:0x0133   ; [reloc]
    add sp, 0xa
    mov dx, word [bp - 0x12]
    TRR 0x03, dx, ax
    push word [bp - 0x10]
    push dx
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 0x10], dx
    mov word [bp - 0x12], ax
    add word [bp - 0x16], 0x140
    inc si
L_010c:
    cmp si, word [bp + 0x1c]
    jb short L_00d8
    jmp near L_031d
L_0114:
    mov word [bp - 2], 0
    mov word [bp - 4], 0
    cmp byte [bp + 6], 0
    je short L_0153
    mov ax, word [bp + 0x1a]
    add ax, strict word 0xf
    shr ax, 4
    shl ax, 1
    mov word [bp - 0x18], ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x18]
    pop dx
    imul dx
    TRR 0x8b, di, ax
    cmp byte [bp + 6], 0
    je short L_015c
    test byte [bp + 0xc], 1
    je short L_015c
    add di, word [bp - 0x18]
    jmp short L_015c
    db 0xeb,0x09
L_0153:
    mov ax, word [bp + 0x1a]
    mov word [bp - 0x18], ax
    mov di, word [bp + 0x1a]
L_015c:
    TRR 0x8b, ax, di
    add ax, 0x80
    push 0
    push ax
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    TRR 0x8b, ax, di
    add ax, 0x80
    push 0
    push ax
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0xc], dx
    mov word [bp - 0xe], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_01b0
    push di
    push word [bp - 0x18]
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    push ds
    push 0x31a
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
    call 0x12a6:0x0057   ; [reloc]
L_01b0:
    cmp word [bp + 0x16], 0
    jge short L_01ce
    mov ax, word [bp + 0x16]
    neg ax
    add word [bp - 0x16], ax
    mov ax, word [bp + 0x16]
    add ax, 0x140
    mov word [bp - 0x1a], ax
    mov word [bp - 0x1c], 0
    jmp short L_01d9
L_01ce:
    mov word [bp - 0x1a], 0x140
    mov ax, word [bp + 0x16]
    mov word [bp - 0x1c], ax
L_01d9:
    mov ax, word [bp - 0x1a]
    add ax, word [bp - 0x1c]
    cmp ax, word [bp + 0x1a]
    jbe short L_01ed
    mov ax, word [bp + 0x1a]
    sub ax, word [bp - 0x1c]
    mov word [bp - 0x1a], ax
L_01ed:
    cmp word [bp - 0x1a], 0
    jne short L_01f6
    jmp near L_031d
L_01f6:
    TRR 0x33, si, si
    jmp near L_02ef
L_01fb:
    mov dx, word [bp + 0x10]
    mov ax, word [bp + 0xe]
    mov cx, word [bp - 2]
    mov bx, word [bp - 4]
    call 0x0000:0x0ad4   ; [reloc]
    mov word [bp - 0x10], dx
    mov word [bp - 0x12], ax
    mov al, byte [bp + 8]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0235
    push di
    push word [bp - 0x10]
    push word [bp - 0x12]
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov word [bp - 6], di
    jmp short L_024d
L_0235:
    push di
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp - 0x10]
    push word [bp - 0x12]
    call 0x12a6:0x0133   ; [reloc]
    add sp, 0xa
    mov word [bp - 6], ax
L_024d:
    mov ax, word [bp - 6]
    add word [bp - 4], ax
    adc word [bp - 2], 0
    TRR 0x8b, ax, si
    sub ax, word [bp + 0x18]
    jge short L_0261
    jmp near L_02ee
L_0261:
    cmp byte [bp + 6], 0
    je short L_02ce
    cmp word [bp - 0x1c], 0
    jne short L_028f
    push word [bp - 0x18]
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    push word [bp - 0x1a]
    push word [bp - 0x14]
    push word [bp - 0x16]
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12a6:0x005c   ; [reloc]
    add sp, 0xe
    jmp short L_02e9
L_028f:
    push word [bp - 0x18]
    mov al, byte [bp + 0xa]
    mov ah, 0
    push ax
    push word [bp + 0x1a]
    push word [bp - 0xc]
    push word [bp - 0xe]
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12a6:0x005c   ; [reloc]
    add sp, 0xe
    push word [bp - 0x1a]
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0x1c]
    push word [bp - 0xc]
    push ax
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    jmp short L_02e9
    db 0xeb,0x1b
L_02ce:
    push word [bp - 0x1a]
    mov ax, word [bp - 0xa]
    add ax, word [bp - 0x1c]
    push word [bp - 8]
    push ax
    push word [bp - 0x14]
    push word [bp - 0x16]
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_02e9:
    add word [bp - 0x16], 0x140
L_02ee:
    inc si
L_02ef:
    cmp si, word [bp + 0x1c]
    jae short L_0301
    TRR 0x8b, ax, si
    sub ax, word [bp + 0x18]
    cmp ax, 0xc7
    jg short L_0301
    jmp near L_01fb
L_0301:
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push word [bp - 0xc]
    push word [bp - 0xe]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_031d:
    pop di
    pop si
    leave
    retf
L_0321:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x346
    push si
    push di
    mov ax, word [0x304]
    mov dx, word [0x302]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [0x308]
    mov dx, word [0x306]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    mov ax, word [0x30c]
    mov dx, word [0x30a]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    mov ax, word [0x310]
    mov dx, word [0x30e]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov ax, word [0x314]
    mov dx, word [0x312]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    mov ax, word [0x318]
    mov dx, word [0x316]
    mov word [bp - 0x16], ax
    mov word [bp - 0x18], dx
    push word [bp + 6]
    call 0x1337:0x002a   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_0393
    push 0x16
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0393:
    push 0
    push 0x308
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0x2c], dx
    mov word [bp - 0x2e], ax
    push 0x308
    push 0
    push word [bp - 0x2c]
    push word [bp - 0x2e]
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 0
    push 4
    push ss
    lea ax, [bp - 0x20]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_03d2
    jmp near L_073e
L_03d2:
    mov ax, word [bp - 0x1e]
    mov dx, word [bp - 0x20]
    cmp ax, word [bp - 2]
    je short L_03e0
    jmp near L_073e
L_03e0:
    cmp dx, word [bp - 4]
    je short L_03e8
    jmp near L_073e
L_03e8:
    mov byte [bp - 0x2a], 0
    push 0
    push 4
    push ss
    lea ax, [bp - 0x24]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    push 0
    push 4
    push ss
    lea ax, [bp - 0x20]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    mov ax, word [bp - 0x1e]
    mov dx, word [bp - 0x20]
    cmp ax, word [bp - 0x16]
    jne short L_0426
    cmp dx, word [bp - 0x18]
    jne short L_0426
    mov byte [bp - 0x29], 0
    jmp short L_0445
L_0426:
    mov ax, word [bp - 0x1e]
    mov dx, word [bp - 0x20]
    cmp ax, word [bp - 6]
    je short L_0434
    jmp near L_073e
L_0434:
    cmp dx, word [bp - 8]
    je short L_043c
    jmp near L_073e
L_043c:
    mov byte [bp - 0x29], 1
    jmp short L_0445
    db 0xe9,0xf9,0x02
L_0445:
    push 0
    push 4
    push ss
    lea ax, [bp - 0x20]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_045e
    jmp near L_073e
L_045e:
    mov ax, word [bp - 0x1e]
    mov dx, word [bp - 0x20]
    cmp ax, word [bp - 0xa]
    je short L_046c
    jmp near L_04ec
L_046c:
    cmp dx, word [bp - 0xc]
    jne short L_04ec
    mov byte [bp - 0x2a], 1
    push 0
    push 4
    push ss
    lea ax, [bp - 0x28]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_048e
    jmp near L_073e
L_048e:
    push word [bp - 0x26]
    push word [bp - 0x28]
    call 0x12a6:0x0052   ; [reloc]
    add sp, 4
    mov word [bp - 0x26], dx
    mov word [bp - 0x28], ax
    cmp word [bp - 0x26], 0
    je short L_04ab
    jmp near L_073e
L_04ab:
    cmp word [bp - 0x28], 0x14
    je short L_04b4
    jmp near L_073e
L_04b4:
    push 0
    push 0x14
    push ss
    lea ax, [bp - 0x46]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_04cd
    jmp near L_073e
L_04cd:
    push word [bp - 0x46]
    call 0x12a6:0x004d   ; [reloc]
    add sp, 2
    mov word [bp - 0x30], ax
    push word [bp - 0x44]
    call 0x12a6:0x004d   ; [reloc]
    add sp, 2
    mov word [bp - 0x32], ax
    jmp near L_0445
L_04ec:
    mov ax, word [bp - 0x1e]
    mov dx, word [bp - 0x20]
    cmp ax, word [bp - 0x12]
    je short L_04fa
    jmp near L_0605
L_04fa:
    cmp dx, word [bp - 0x14]
    je short L_0502
    jmp near L_0605
L_0502:
    push 0
    push 4
    push ss
    lea ax, [bp - 0x28]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    push word [bp - 0x26]
    push word [bp - 0x28]
    call 0x12a6:0x0052   ; [reloc]
    add sp, 4
    mov word [bp - 0x26], dx
    mov word [bp - 0x28], ax
    mov ax, word [bp - 0x26]
    mov dx, word [bp - 0x28]
    mov word [bp - 0x22], ax
    mov word [bp - 0x24], dx
    mov ax, word [bp - 0x24]
    and ax, strict word 1
    or ax, strict word 0
    je short L_0547
    add word [bp - 0x24], 1
    adc word [bp - 0x22], 0
L_0547:
    cmp word [bp - 0x22], 0
    jl short L_059e
    jne short L_0556
    cmp word [bp - 0x24], 0x300
    jb short L_059e
L_0556:
    push 0
    push 0x300
    push ss
    lea ax, [bp - 0x346]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    cmp word [bp - 0x22], 0
    jl short L_05c1
    jg short L_0579
    cmp word [bp - 0x24], 0x300
    jbe short L_05c1
L_0579:
    push di
    call 0x1337:0x0098   ; [reloc]
    add sp, 2
    cwd
    add ax, word [bp - 0x24]
    adc dx, word [bp - 0x22]
    add ax, 0xfd00
    adc dx, -1
    push dx
    push ax
    push di
    call 0x1337:0x003e   ; [reloc]
    add sp, 6
    jmp short L_05c1
    db 0xeb,0x23
L_059e:
    cmp word [bp - 0x22], 0
    jl short L_05c1
    jg short L_05ac
    cmp word [bp - 0x24], 0
    jbe short L_05c1
L_05ac:
    push word [bp - 0x22]
    push word [bp - 0x24]
    push ss
    lea ax, [bp - 0x346]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
L_05c1:
    TRR 0x33, si, si
    jmp short L_05d5
L_05c5:
    mov al, byte [bp + si - 0x346]
    mov ah, 0
    sar ax, 2
    les bx, [bp - 0x2e]
    mov byte [es:bx + si], al
    inc si
L_05d5:
    TRR 0x33, ax, ax
    push ax
    cmp word [bp - 0x26], 0
    jg short L_05ef
    jne short L_05e7
    cmp word [bp - 0x28], 0x300
    ja short L_05ef
L_05e7:
    mov dx, word [bp - 0x26]
    mov ax, word [bp - 0x28]
    jmp short L_05f4
L_05ef:
    TRR 0x33, dx, dx
    mov ax, 0x300
L_05f4:
    pop bx
    TRR 0x3b, bx, dx
    jl short L_05c5
    je short L_05fe
    jmp near L_0445
L_05fe:
    TRR 0x3b, si, ax
    jb short L_05c5
    jmp near L_0445
L_0605:
    mov ax, word [bp - 0x1e]
    mov dx, word [bp - 0x20]
    cmp ax, word [bp - 0xe]
    je short L_0613
    jmp near L_06e4
L_0613:
    cmp dx, word [bp - 0x10]
    je short L_061b
    jmp near L_06e4
L_061b:
    mov al, byte [bp - 0x2a]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0627
    jmp near L_073e
L_0627:
    push 0
    push 4
    push ss
    lea ax, [bp - 0x28]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    push word [bp - 0x26]
    push word [bp - 0x28]
    call 0x12a6:0x0052   ; [reloc]
    add sp, 4
    mov word [bp - 0x26], dx
    mov word [bp - 0x28], ax
    mov ax, word [bp - 0x26]
    mov dx, word [bp - 0x28]
    mov word [bp - 0x22], ax
    mov word [bp - 0x24], dx
    mov ax, word [bp - 0x24]
    and ax, strict word 1
    or ax, strict word 0
    je short L_066c
    add word [bp - 0x24], 1
    adc word [bp - 0x22], 0
L_066c:
    push word [bp - 0x22]
    push word [bp - 0x24]
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0x1a], dx
    mov word [bp - 0x1c], ax
    push word [bp - 0x22]
    push word [bp - 0x24]
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    push di
    call 0x1337:0x002f   ; [reloc]
    add sp, 2
    push word [bp - 0x32]
    push word [bp - 0x30]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp - 0x2c]
    push word [bp - 0x2e]
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    mov al, byte [bp - 0x3d]
    push ax
    mov al, byte [bp - 0x3e]
    push ax
    mov al, byte [bp - 0x3c]
    push ax
    mov al, byte [bp - 0x29]
    push ax
    push cs
    call L_0024
    add sp, 0x18
    push word [bp - 0x1a]
    push word [bp - 0x1c]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov dx, word [bp - 0x2c]
    mov ax, word [bp - 0x2e]
    jmp near L_07b0
L_06e4:
    push 0
    push 4
    push ss
    lea ax, [bp - 0x24]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    push word [bp - 0x22]
    push word [bp - 0x24]
    call 0x12a6:0x0052   ; [reloc]
    add sp, 4
    mov word [bp - 0x22], dx
    mov word [bp - 0x24], ax
    mov ax, word [bp - 0x24]
    and ax, strict word 1
    or ax, strict word 0
    je short L_071d
    add word [bp - 0x24], 1
    adc word [bp - 0x22], 0
L_071d:
    push di
    call 0x1337:0x0098   ; [reloc]
    add sp, 2
    cwd
    add ax, word [bp - 0x24]
    adc dx, word [bp - 0x22]
    push dx
    push ax
    push di
    call 0x1337:0x003e   ; [reloc]
    add sp, 6
    jmp near L_0445
    db 0xe9,0x07,0xfd
L_073e:
    les bx, [bp - 0x2e]
    mov ax, word [es:bx + 0x304]
    or ax, word [es:bx + 0x306]
    je short L_0762
    les bx, [bp - 0x2e]
    push word [es:bx + 0x306]
    push word [es:bx + 0x304]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_0762:
    push di
    call 0x1337:0x002f   ; [reloc]
    add sp, 2
    push word [bp - 0x2c]
    push word [bp - 0x2e]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov bx, word [bp + 6]
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push word [bp + 6]
    push ds
    push 0x32b
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
    call 0x12a6:0x0057   ; [reloc]
    push 0xd
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
L_07b0:
    pop di
    pop si
    leave
    retf
