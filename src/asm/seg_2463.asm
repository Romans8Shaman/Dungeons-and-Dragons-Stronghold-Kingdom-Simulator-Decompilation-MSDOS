; reconstructed from STRONG.EXE flat seg 2463 (12583 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cf]
    push word [es:0x89cd]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0xa000
    push 0x9af
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90a1]
    push word [es:0x909f]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90a5]
    push word [es:0x90a3]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0098
    push 0xa000
    push 0xc51d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89f3]
    push word [es:0x89f1]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9016], 0
L_0098:
    pop bp
    retf
L_009a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push word [bp + 8]
    push word [bp + 6]
    push 0x1410   ; [reloc]
    push 0x8bb1
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push 0x1410   ; [reloc]
    push 0x8bb1
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    jmp short L_00c5
L_00c4:
    dec si
L_00c5:
    TRR 0x0b, si, si
    jle short L_00d6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:si - 0x7450], 0x5c
    jne short L_00c4
L_00d6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:si - 0x744f], 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push 0x1410   ; [reloc]
    push 0x8bb1
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    mov dx, 0x1410   ; [reloc]
    mov ax, 0x8bb1
    pop si
    pop bp
    retf
L_00fe:
    push bp
    TRR 0x8b, bp, sp
    push si
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    cmp si, 3
    jle short L_0129
    les bx, [bp + 6]
    cmp byte [es:bx + si - 1], 0x5c
    jne short L_0129
    les bx, [bp + 6]
    mov byte [es:bx + si - 1], 0
L_0129:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop si
    pop bp
    retf
L_0132:
    push bp
    TRR 0x8b, bp, sp
    push si
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    je short L_0154
    les bx, [bp + 6]
    cmp byte [es:bx + si - 1], 0x5c
    je short L_0163
L_0154:
    les bx, [bp + 6]
    mov byte [es:bx + si], 0x5c
    les bx, [bp + 6]
    mov byte [es:bx + si + 1], 0
L_0163:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop si
    pop bp
    retf
L_016c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x0865   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    jne short L_01c6
    les bx, [bp + 6]
    mov al, byte [es:bx]
    cbw
    push ax
    call 0x0000:0x0e30   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    les bx, [bp + 6]
    cmp byte [es:bx + 1], 0x3a
    jne short L_01c6
    cmp byte [bp - 1], 0x41
    jl short L_01c6
    cmp byte [bp - 1], 0x5a
    jg short L_01c6
    mov al, byte [bp - 1]
    cbw
    push ax
    call 0x0000:0x0e30   ; [reloc]
    add sp, 2
    add ax, strict word 0xffbf
    push ax
    call 0x0000:0x09a2   ; [reloc]
    add sp, 2
L_01c6:
    leave
    retf
L_01c8:
    push bp
    TRR 0x8b, bp, sp
    push 0x44
    push 0x1410   ; [reloc]
    push 0x8c28
    call 0x0000:0x2568   ; [reloc]
    add sp, 6
    push 0x1410   ; [reloc]
    push 0x8c28
    push 0x1410   ; [reloc]
    push 0x8c6c
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push 0x1410   ; [reloc]
    push 0x8c6c
    push cs
    call L_0132
    add sp, 4
    push ds
    push 0x5b0
    push 0x1410   ; [reloc]
    push 0x8c6c
    call 0x0000:0x2cc2   ; [reloc]
    add sp, 8
    push ds
    push 0x5bb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8978]
    push word [es:0x8976]
    push cs
    call L_009a
    add sp, 8
    push dx
    push ax
    push cs
    call L_00fe
    add sp, 4
    push dx
    push ax
    push cs
    call L_016c
    add sp, 4
    pop bp
    retf
L_023c:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x432], 1
    pop bp
    retf
L_024d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x56
    push si
    push di
    mov ax, word [0x4e6]
    mov word [bp - 4], ax
    mov byte [bp - 5], 0
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x5bc
    push ss
    lea ax, [bp - 0x56]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_0291
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0291:
    push di
    call 0x13a0:0x0025   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_02b0
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_02b0:
    cmp byte [bp - 1], 0x31
    jl short L_02c4
    cmp byte [bp - 1], 0x39
    jg short L_02c4
    mov al, byte [bp - 1]
    mov byte [0x8c27], al
    jmp short L_0301
L_02c4:
    cmp byte [bp - 1], 0x41
    jl short L_02d8
    cmp byte [bp - 1], 0x42
    jg short L_02d8
    mov al, byte [bp - 1]
    mov byte [0x8c27], al
    jmp short L_0301
L_02d8:
    cmp byte [bp - 1], 0x61
    jl short L_02f6
    cmp byte [bp - 1], 0x62
    jg short L_02f6
    mov al, byte [bp - 1]
    cbw
    push ax
    call 0x0000:0x0e30   ; [reloc]
    add sp, 2
    mov byte [0x8c27], al
    jmp short L_0301
L_02f6:
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0301:
    push di
    call 0x13a0:0x0025   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0320
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0320:
    cmp byte [bp - 1], 0x31
    jl short L_0334
    cmp byte [bp - 1], 0x39
    jg short L_0334
    mov al, byte [bp - 1]
    mov byte [0x8c26], al
    jmp short L_0371
L_0334:
    cmp byte [bp - 1], 0x41
    jl short L_0348
    cmp byte [bp - 1], 0x42
    jg short L_0348
    mov al, byte [bp - 1]
    mov byte [0x8c26], al
    jmp short L_0371
L_0348:
    cmp byte [bp - 1], 0x61
    jl short L_0366
    cmp byte [bp - 1], 0x62
    jg short L_0366
    mov al, byte [bp - 1]
    cbw
    push ax
    call 0x0000:0x0e30   ; [reloc]
    add sp, 2
    mov byte [0x8c26], al
    jmp short L_0371
L_0366:
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0371:
    push di
    call 0x13a0:0x0025   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0390
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0390:
    cmp byte [bp - 1], 0x30
    jl short L_039c
    cmp byte [bp - 1], 0x39
    jle short L_03a8
L_039c:
    cmp byte [bp - 1], 0x41
    jl short L_03b0
    cmp byte [bp - 1], 0x46
    jg short L_03b0
L_03a8:
    mov al, byte [bp - 1]
    mov byte [0x8c25], al
    jmp short L_03bb
L_03b0:
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_03bb:
    push di
    call 0x13a0:0x0025   ; [reloc]
    add sp, 2
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0x31
    jl short L_03f7
    cmp byte [bp - 2], 0x32
    jg short L_03f7
    cmp byte [bp - 2], 0x31
    jne short L_03e7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x432], 1
    jmp short L_0414
L_03e7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x432], 0
    jmp short L_0414
    db 0xeb,0x1d
L_03f7:
    push cs
    call L_023c
    mov byte [bp - 5], 1
    mov byte [bp - 2], 0x32
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x432], 0
    je short L_0414
    mov byte [bp - 2], 0x31
L_0414:
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    cmp byte [bp - 5], 0
    jne short L_0426
    jmp near L_0575
L_0426:
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x5bc
    push ss
    lea ax, [bp - 0x56]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x1337:0x0061   ; [reloc]
    add sp, 4
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_0458
    push 0x83
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0458:
    push 1
    push 0x1410   ; [reloc]
    push 0x8c27
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    je short L_0473
    mov ax, 1
    jmp short L_0475
L_0473:
    TRR 0x33, ax, ax
L_0475:
    mov byte [bp - 6], al
    push 2
    push ss
    lea ax, [bp - 4]
    push ax
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 2
    je short L_0492
    mov ax, 1
    jmp short L_0494
L_0492:
    TRR 0x33, ax, ax
L_0494:
    or byte [bp - 6], al
    push 1
    push 0x1410   ; [reloc]
    push 0x8c26
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    je short L_04b2
    mov ax, 1
    jmp short L_04b4
L_04b2:
    TRR 0x33, ax, ax
L_04b4:
    mov byte [bp - 6], al
    push 2
    push ss
    lea ax, [bp - 4]
    push ax
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 2
    je short L_04d1
    mov ax, 1
    jmp short L_04d3
L_04d1:
    TRR 0x33, ax, ax
L_04d3:
    or byte [bp - 6], al
    push 1
    push 0x1410   ; [reloc]
    push 0x8c25
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    je short L_04f1
    mov ax, 1
    jmp short L_04f3
L_04f1:
    TRR 0x33, ax, ax
L_04f3:
    mov byte [bp - 6], al
    push 2
    push ss
    lea ax, [bp - 4]
    push ax
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 2
    je short L_0510
    mov ax, 1
    jmp short L_0512
L_0510:
    TRR 0x33, ax, ax
L_0512:
    or byte [bp - 6], al
    push 1
    push ss
    lea ax, [bp - 2]
    push ax
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    je short L_052f
    mov ax, 1
    jmp short L_0531
L_052f:
    TRR 0x33, ax, ax
L_0531:
    or byte [bp - 6], al
    push 2
    push ss
    lea ax, [bp - 4]
    push ax
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    cmp ax, strict word 2
    je short L_054e
    mov ax, 1
    jmp short L_0550
L_054e:
    TRR 0x33, ax, ax
L_0550:
    or byte [bp - 6], al
    push si
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    or byte [bp - 6], al
    cmp byte [bp - 6], 0
    je short L_0570
    push 0x80
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0570:
    call 0x0000:0x13e9   ; [reloc]
L_0575:
    pop di
    pop si
    leave
    retf
L_0579:
    push bp
    TRR 0x8b, bp, sp
    push 0
    push 0
    push 0
    push 0
    call 0x0403:0x0ab2   ; [reloc]
    add sp, 8
    push 0
    push 0
    push 0
    call 0x0403:0x08e8   ; [reloc]
    add sp, 6
    call 0x13a0:0x0020   ; [reloc]
    push cs
    call L_01c8
    push cs
    call L_024d
    call 0x0000:0x13e9   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    push word [es:bx + 2]
    push word [es:bx]
    call 0x0000:0x0730   ; [reloc]
    add sp, 4
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    push ds
    push 0x5c7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8974]
    push word [es:0x8972]
    call 0x0000:0x2d01   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    jne short L_05fc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x43a], 1
L_05fc:
    push ds
    push 0x5cd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8974]
    push word [es:0x8972]
    call 0x0000:0x2d01   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    jne short L_0632
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x43a], 1
    push 1
    call 0x13ed:0x0025   ; [reloc]
    add sp, 2
    jmp short L_063c
L_0632:
    push 0
    call 0x13ed:0x0025   ; [reloc]
    add sp, 2
L_063c:
    call 0x1337:0x0034   ; [reloc]
    push 0
    call 0x1337:0x002a   ; [reloc]
    add sp, 2
    mov word [0x4e4], ax
    call 0x12f8:0x0025   ; [reloc]
    call 0x12f8:0x005c   ; [reloc]
    call 0x12d3:0x004d   ; [reloc]
    call 0x12de:0x002a   ; [reloc]
    push 0x13
    call 0x12a6:0x002f   ; [reloc]
    add sp, 2
    nop
    push cs
    call L_2d9e
    call 0x134c:0x0084   ; [reloc]
    nop
    push cs
    call L_16ef
    call 0x1337:0x006b   ; [reloc]
    call 0x13a6:0x0020   ; [reloc]
    push 0
    push 0x53
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    pop bp
    retf
L_0693:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    TRR 0x33, di, di
    jmp near L_08d0
L_069d:
    TRR 0x33, si, si
    jmp near L_08c6
L_06a2:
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
    test word [es:bx], 4
    jne short L_06c5
    jmp near L_07cd
L_06c5:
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
    TRR 0x0b, ax, ax
    jne short L_073d
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_073d
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_073d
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
    or word [es:bx], 1
L_073d:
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
    TRR 0x0b, ax, ax
    je short L_0764
    jmp near L_08c5
L_0764:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    je short L_0783
    jmp near L_08c5
L_0783:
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
    TRR 0x0b, ax, ax
    je short L_07aa
    jmp near L_08c5
L_07aa:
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
    or word [es:bx], 2
    jmp near L_08c5
    db 0xe9,0xf8,0x00
L_07cd:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_084d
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
    TRR 0x0b, ax, ax
    jne short L_084d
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
    TRR 0x0b, ax, ax
    jne short L_084d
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
    or word [es:bx], 1
L_084d:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_08c5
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
    TRR 0x0b, ax, ax
    jne short L_08c5
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_08c5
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
    or word [es:bx], 2
L_08c5:
    inc si
L_08c6:
    cmp si, 0x93
    jge short L_08cf
    jmp near L_06a2
L_08cf:
    inc di
L_08d0:
    cmp di, 0x3b
    jge short L_08d8
    jmp near L_069d
L_08d8:
    pop di
    pop si
    pop bp
    retf
L_08dc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa2
    push si
    push di
    mov byte [bp - 0xd], 0
    TRR 0x33, si, si
    jmp short L_093b
L_08ed:
    push 0xa
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0925
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    add al, byte [bp - 0xd]
    dec al
    mov byte [bp - 0xd], al
    cmp byte [bp - 0xd], 0xff
    jge short L_091b
    mov byte [bp - 0xd], 0xff
L_091b:
    cmp byte [bp - 0xd], 1
    jle short L_0925
    mov byte [bp - 0xd], 1
L_0925:
    TRR 0x0b, si, si
    je short L_092f
    cmp si, 0x93
    jne short L_0933
L_092f:
    mov byte [bp - 0xd], 0
L_0933:
    mov al, byte [bp - 0xd]
    mov byte [bp + si - 0xa2], al
    inc si
L_093b:
    cmp si, 0x94
    jl short L_08ed
    mov word [bp - 0xa], 0
    mov word [bp - 8], 0
    push 0
    push 0x4560
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0f]
    push word [es:0x8a0d]
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    push 0
    push 0x4560
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a0b]
    push word [es:0x8a09]
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    TRR 0x33, di, di
    jmp near L_0dfc
L_0988:
    test di, 1
    je short L_0991
    jmp near L_0bc5
L_0991:
    TRR 0x33, si, si
    jmp near L_0bb9
L_0996:
    mov word [bp - 0xa], 0
    TRR 0x0b, si, si
    je short L_09ba
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si - 1]
    cbw
    mov word [bp - 0xa], ax
L_09ba:
    TRR 0x0b, di, di
    je short L_09ec
    mov al, byte [bp + si - 0xa2]
    cbw
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x03, ax, si
    pop bx
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x94]
    cbw
    add word [bp - 0xa], ax
L_09ec:
    mov ax, word [bp - 0xa]
    sar ax, 1
    mov word [bp - 0xa], ax
    TRR 0x0b, si, si
    je short L_0a2f
    mov al, byte [bp + si - 0xa3]
    cmp al, byte [bp + si - 0xa2]
    je short L_0a2f
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 6], ax
    cmp word [bp - 6], 1
    jne short L_0a21
    mov al, byte [bp + si - 0xa3]
    mov byte [bp + si - 0xa2], al
    jmp short L_0a2f
L_0a21:
    cmp word [bp - 6], 2
    jne short L_0a2f
    mov al, byte [bp + si - 0xa2]
    mov byte [bp + si - 0xa3], al
L_0a2f:
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0a42
    jmp near L_0b10
L_0a42:
    TRR 0x0b, si, si
    je short L_0a7c
    mov al, byte [bp + si - 0xa3]
    mov byte [bp - 0xd], al
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    add al, byte [bp - 0xd]
    dec al
    mov byte [bp - 0xd], al
    cmp byte [bp - 0xd], 0xff
    jge short L_0a6b
    mov byte [bp - 0xd], 0xff
L_0a6b:
    cmp byte [bp - 0xd], 1
    jle short L_0a75
    mov byte [bp - 0xd], 1
L_0a75:
    mov al, byte [bp - 0xd]
    mov byte [bp + si - 0xa2], al
L_0a7c:
    cmp word [bp - 0xa], 0x55
    jle short L_0a96
    push 0x11
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfff8
    mov word [bp - 8], ax
    jmp short L_0b10
L_0a96:
    cmp word [bp - 0xa], 0x40
    jle short L_0ab0
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffc
    mov word [bp - 8], ax
    jmp short L_0b10
L_0ab0:
    cmp word [bp - 0xa], 0x2a
    jle short L_0aca
    push 0xb
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffb
    mov word [bp - 8], ax
    jmp short L_0b10
L_0aca:
    cmp word [bp - 0xa], 0x15
    jle short L_0ae4
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfff8
    mov word [bp - 8], ax
    jmp short L_0b10
L_0ae4:
    cmp word [bp - 0xa], 0
    jle short L_0afe
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffb
    mov word [bp - 8], ax
    jmp short L_0b10
L_0afe:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffe
    mov word [bp - 8], ax
L_0b10:
    cmp word [bp - 0xa], 0x55
    jle short L_0b1d
    mov word [bp - 0xc], 9
    jmp short L_0b56
L_0b1d:
    cmp word [bp - 0xa], 0x40
    jle short L_0b2a
    mov word [bp - 0xc], 0x13
    jmp short L_0b56
L_0b2a:
    cmp word [bp - 0xa], 0x2a
    jle short L_0b37
    mov word [bp - 0xc], 5
    jmp short L_0b56
L_0b37:
    cmp word [bp - 0xa], 0x15
    jle short L_0b44
    mov word [bp - 0xc], 0xf
    jmp short L_0b56
L_0b44:
    cmp word [bp - 0xa], 0
    jle short L_0b51
    mov word [bp - 0xc], 5
    jmp short L_0b56
L_0b51:
    mov word [bp - 0xc], 0xb
L_0b56:
    push word [bp - 0xc]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov dx, word [bp - 0xc]
    sar dx, 1
    TRR 0x2b, ax, dx
    add ax, word [bp - 8]
    inc ax
    add word [bp - 0xa], ax
    cmp word [bp - 0xa], -0x23
    jge short L_0b87
    mov word [bp - 0xa], 0xffdd
    mov ax, word [bp - 8]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 8], ax
L_0b87:
    cmp word [bp - 0xa], 0x7f
    jle short L_0b9f
    mov word [bp - 0xa], 0x7f
    mov ax, word [bp - 8]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    neg ax
    mov word [bp - 8], ax
L_0b9f:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [bp - 0xa]
    mov byte [es:bx + si], al
    inc si
L_0bb9:
    cmp si, 0x94
    jge short L_0bc2
    jmp near L_0996
L_0bc2:
    jmp near L_0dfb
L_0bc5:
    mov si, 0x93
    jmp near L_0df4
L_0bcb:
    mov word [bp - 0xa], 0
    cmp si, 0x93
    je short L_0bf1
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
L_0bf1:
    TRR 0x0b, di, di
    je short L_0c23
    mov al, byte [bp + si - 0xa2]
    cbw
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x03, ax, si
    pop bx
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x94]
    cbw
    add word [bp - 0xa], ax
L_0c23:
    mov ax, word [bp - 0xa]
    sar ax, 1
    mov word [bp - 0xa], ax
    cmp si, 0x93
    je short L_0c68
    mov al, byte [bp + si - 0xa1]
    cmp al, byte [bp + si - 0xa2]
    je short L_0c68
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov word [bp - 6], ax
    cmp word [bp - 6], 1
    jne short L_0c5a
    mov al, byte [bp + si - 0xa1]
    mov byte [bp + si - 0xa2], al
    jmp short L_0c68
L_0c5a:
    cmp word [bp - 6], 2
    jne short L_0c68
    mov al, byte [bp + si - 0xa2]
    mov byte [bp + si - 0xa1], al
L_0c68:
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0c7b
    jmp near L_0d4b
L_0c7b:
    cmp si, 0x93
    je short L_0cb7
    mov al, byte [bp + si - 0xa1]
    mov byte [bp - 0xd], al
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    add al, byte [bp - 0xd]
    dec al
    mov byte [bp - 0xd], al
    cmp byte [bp - 0xd], 0xff
    jge short L_0ca6
    mov byte [bp - 0xd], 0xff
L_0ca6:
    cmp byte [bp - 0xd], 1
    jle short L_0cb0
    mov byte [bp - 0xd], 1
L_0cb0:
    mov al, byte [bp - 0xd]
    mov byte [bp + si - 0xa2], al
L_0cb7:
    cmp word [bp - 0xa], 0x55
    jle short L_0cd1
    push 0x11
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfff8
    mov word [bp - 8], ax
    jmp short L_0d4b
L_0cd1:
    cmp word [bp - 0xa], 0x40
    jle short L_0ceb
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffc
    mov word [bp - 8], ax
    jmp short L_0d4b
L_0ceb:
    cmp word [bp - 0xa], 0x2a
    jle short L_0d05
    push 0xb
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffb
    mov word [bp - 8], ax
    jmp short L_0d4b
L_0d05:
    cmp word [bp - 0xa], 0x15
    jle short L_0d1f
    push 0x10
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfff8
    mov word [bp - 8], ax
    jmp short L_0d4b
L_0d1f:
    cmp word [bp - 0xa], 0
    jle short L_0d39
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffb
    mov word [bp - 8], ax
    jmp short L_0d4b
L_0d39:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0xfffe
    mov word [bp - 8], ax
L_0d4b:
    cmp word [bp - 0xa], 0x55
    jle short L_0d58
    mov word [bp - 0xc], 9
    jmp short L_0d91
L_0d58:
    cmp word [bp - 0xa], 0x40
    jle short L_0d65
    mov word [bp - 0xc], 0x13
    jmp short L_0d91
L_0d65:
    cmp word [bp - 0xa], 0x2a
    jle short L_0d72
    mov word [bp - 0xc], 5
    jmp short L_0d91
L_0d72:
    cmp word [bp - 0xa], 0x15
    jle short L_0d7f
    mov word [bp - 0xc], 0xf
    jmp short L_0d91
L_0d7f:
    cmp word [bp - 0xa], 0
    jle short L_0d8c
    mov word [bp - 0xc], 5
    jmp short L_0d91
L_0d8c:
    mov word [bp - 0xc], 0xb
L_0d91:
    push word [bp - 0xc]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    mov dx, word [bp - 0xc]
    sar dx, 1
    TRR 0x2b, ax, dx
    add ax, word [bp - 8]
    inc ax
    add word [bp - 0xa], ax
    cmp word [bp - 0xa], -0x7f
    jge short L_0dc2
    mov word [bp - 0xa], 0xff81
    mov ax, word [bp - 8]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 8], ax
L_0dc2:
    cmp word [bp - 0xa], 0x7f
    jle short L_0dda
    mov word [bp - 0xa], 0x7f
    mov ax, word [bp - 8]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    neg ax
    mov word [bp - 8], ax
L_0dda:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [bp - 0xa]
    mov byte [es:bx + si], al
    dec si
L_0df4:
    TRR 0x0b, si, si
    jl short L_0dfb
    jmp near L_0bcb
L_0dfb:
    inc di
L_0dfc:
    cmp di, 0x3c
    jge short L_0e04
    jmp near L_0988
L_0e04:
    TRR 0x33, di, di
    jmp near L_0efe
L_0e09:
    TRR 0x33, si, si
    jmp near L_0ef4
L_0e0e:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si], 0
    jge short L_0e3e
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov byte [es:bx + si], 0
L_0e3e:
    cmp si, 0x93
    jne short L_0e47
    jmp near L_0ef3
L_0e47:
    cmp di, 0x3c
    jne short L_0e4f
    jmp near L_0ef3
L_0e4f:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    push ax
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
    pop dx
    TRR 0x2b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    push ax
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
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    pop dx
    TRR 0x2b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x3b, dx, ax
    jge short L_0ef3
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
    or word [es:bx], 4
L_0ef3:
    inc si
L_0ef4:
    cmp si, 0x94
    jge short L_0efd
    jmp near L_0e0e
L_0efd:
    inc di
L_0efe:
    cmp di, 0x3c
    jge short L_0f06
    jmp near L_0e09
L_0f06:
    push cs
    call L_0693
    nop
    push cs
    call L_2883
    push cs
    call L_0693
    TRR 0x33, di, di
    jmp near L_1337
L_0f18:
    TRR 0x33, si, si
    jmp near L_132d
L_0f1d:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si], 0
    jne short L_0f39
    jmp near L_132c
L_0f39:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si + 1], 0
    jne short L_0f56
    jmp near L_132c
L_0f56:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x94], 0
    jne short L_0f7b
    jmp near L_132c
L_0f7b:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x94], 0
    jne short L_0fa0
    jmp near L_132c
L_0fa0:
    push di
    push si
    nop
    push cs
    call L_23b5
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0fb3
    jmp near L_132c
L_0fb3:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    mov word [bp - 0xa], ax
    cmp word [bp - 0xa], 0x6a
    jle short L_1039
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    cmp ax, strict word 2
    je short L_0ff2
    cmp ax, strict word 3
    je short L_0ff2
    jmp near L_132c
    db 0xe9,0x3d,0x03,0xe9,0x3a,0x03
L_0ff2:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_1003
    jmp near L_132c
L_1003:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x67
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
    db 0xe9,0xf6,0x02,0xe9,0xf3,0x02
L_1039:
    cmp word [bp - 0xa], 0x55
    jg short L_1042
    jmp near L_112c
L_1042:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    cmp ax, strict word 1
    je short L_1061
    cmp ax, strict word 3
    jne short L_105b
    jmp near L_10e5
L_105b:
    jmp near L_132c
    db 0xe9,0xcb,0x02
L_1061:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_1072
    jmp near L_132c
L_1072:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_10b2
    push 6
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x3d
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
L_10b2:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x67
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
    db 0xe9,0x47,0x02
L_10e5:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_10f6
    jmp near L_132c
L_10f6:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x67
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
    db 0xe9,0x03,0x02,0xe9,0x00,0x02
L_112c:
    cmp word [bp - 0xa], 0x3f
    jle short L_11a1
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    cmp ax, strict word 3
    je short L_1149
    jmp near L_132c
    db 0xe9,0xe3,0x01
L_1149:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_115a
    jmp near L_132c
L_115a:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    jne short L_116b
    jmp near L_132c
L_116b:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x67
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
    db 0xe9,0x8e,0x01,0xe9,0x8b,0x01
L_11a1:
    cmp word [bp - 0xa], 0x2a
    jg short L_11aa
    jmp near L_1240
L_11aa:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    cmp ax, strict word 1
    je short L_11c6
    cmp ax, strict word 3
    je short L_11f9
    jmp near L_132c
    db 0xe9,0x66,0x01
L_11c6:
    push 6
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x3d
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
    db 0xe9,0x33,0x01
L_11f9:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_120a
    jmp near L_132c
L_120a:
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x67
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp near L_132c
    db 0xe9,0xef,0x00,0xe9,0xec,0x00
L_1240:
    cmp word [bp - 0xa], 0x15
    jle short L_1296
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_125c
    jmp near L_132c
L_125c:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x8f,0x16   ; jmp word ptr cs:[bx + 0x168f]
    db 0x6a,0x06,0x9a,0x5c,0x00,0x37,0x13,0x83,0xc4,0x02,0xb4,0x00,0x05,0x3d,0x00,0x50,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x58,0x26,0x89,0x07,0xe9,0x99,0x00,0xe9,0x96,0x00
L_1296:
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    cmp ax, strict word 2
    je short L_12b0
    cmp ax, strict word 3
    je short L_12df
    jmp short L_132c
    db 0xeb,0x7c
L_12b0:
    push 6
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x3d
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp short L_132c
L_12df:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_132c
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_132c
    push 9
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, strict word 0x67
    push ax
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
    pop ax
    mov word [es:bx], ax
    jmp short L_132c
L_132c:
    inc si
L_132d:
    cmp si, 0x93
    jge short L_1336
    jmp near L_0f1d
L_1336:
    inc di
L_1337:
    cmp di, 0x3b
    jge short L_133f
    jmp near L_0f18
L_133f:
    mov di, 1
    jmp near L_167e
L_1345:
    mov si, 1
    jmp near L_1674
L_134b:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_135e
    jmp near L_1673
L_135e:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si - 1], 0
    jne short L_137b
    jmp near L_1673
L_137b:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x93], 0
    jne short L_13a0
    jmp near L_1673
L_13a0:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si], 0
    jne short L_13bc
    jmp near L_1673
L_13bc:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x94], 0
    jne short L_13e1
    jmp near L_1673
L_13e1:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si + 1], 0
    jne short L_13fe
    jmp near L_1673
L_13fe:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x95], 0
    jne short L_1423
    jmp near L_1673
L_1423:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    pop ax
    cmp al, byte [es:bx + si + 1]
    jle short L_1457
    jmp near L_1673
L_1457:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    pop ax
    cmp al, byte [es:bx + si - 1]
    jle short L_148b
    jmp near L_1673
L_148b:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx + si - 0x94]
    jle short L_14c7
    jmp near L_1673
L_14c7:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx + si - 0x93]
    jle short L_1504
    jmp near L_1673
L_1504:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx + si + 0x94]
    jle short L_1540
    jmp near L_1673
L_1540:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    cmp al, byte [es:bx + si + 0x95]
    jle short L_157d
    jmp near L_1673
L_157d:
    push di
    push si
    nop
    push cs
    call L_23b5
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1590
    jmp near L_1673
L_1590:
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    nop
    push cs
    call L_23b5
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_15a6
    jmp near L_1673
L_15a6:
    push di
    push si
    call 0x12ef:0x0061   ; [reloc]
    add sp, 4
    cmp al, 2
    je short L_15b7
    jmp near L_1673
L_15b7:
    TRR 0x8b, ax, si
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0xf0]
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    jae short L_1673
    push di
    push si
    call 0x12ef:0x0061   ; [reloc]
    add sp, 4
    cmp al, 3
    jae short L_1673
    push 5
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, 0x92
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx - 0x78], ax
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
    mov word [es:bx], 0
L_1673:
    inc si
L_1674:
    cmp si, 0x92
    jge short L_167d
    jmp near L_134b
L_167d:
    inc di
L_167e:
    cmp di, 0x3a
    jge short L_1686
    jmp near L_1345
L_1686:
    nop
    push cs
    call L_2d36
    pop di
    pop si
    leave
    retf
    db 0x63,0x12,0x63,0x12,0x63,0x12,0x63,0x12
L_1697:
    push bp
    TRR 0x8b, bp, sp
    TRR 0x33, cx, cx
    jmp short L_16e7
L_169e:
    TRR 0x8b, ax, cx
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    TRR 0x8a, al, cl
    mov byte [es:bx], al
    TRR 0x8b, ax, cx
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 1], 0xff
    TRR 0x8b, ax, cx
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 2], 0xff
    inc cx
L_16e7:
    cmp cx, 0xf8
    jl short L_169e
    pop bp
    retf
L_16ef:
    push bp
    TRR 0x8b, bp, sp
    push 0
    push 0x2a30
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8997], dx
    mov word [es:0x8995], ax
    push 0
    push 0x2a30
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8997]
    push word [es:0x8995]
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    push cs
    call L_1697
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8999], 0xf8
    push 0
    push 0x4560
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a0f], dx
    mov word [es:0x8a0d], ax
    push 0
    push 0x4560
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a0b], dx
    mov word [es:0x8a09], ax
    push 0
    push 0x22b0
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a07], dx
    mov word [es:0x8a05], ax
    push 0
    push 0x80e8
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x9090], dx
    mov word [es:0x908e], ax
    push 0
    push 0x6541
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x91ea], dx
    mov word [es:0x91e8], ax
    nop
    push cs
    call L_17e8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e6], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x909b], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9016], 0xff
    pop bp
    retf
L_17e8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1c
    push si
    push di
    lea ax, [bp - 0x1c]
    push ss
    push ax
    push ds
    push 0x4e8
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    mov word [0x8f20], 0
    mov byte [bp - 0xd], 8
    jmp near L_1b8d
L_180e:
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    mov bx, word [0x8f20]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov word [es:bx - 0x7116], ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1c]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x30
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
    mov word [bp - 2], ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1b]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x30
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
    mov word [bp - 4], ax
    mov al, byte [bp - 0xd]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x729]
    mov ah, 0
    push ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1b]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x38
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, ax
    mov word [es:bx - 0x70f2], dx
    mov al, byte [bp - 0xd]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x728]
    mov ah, 0
    push ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1c]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x38
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, ax
    mov word [es:bx - 0x7104], dx
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1c]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
    mov word [bp - 0x12], ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1b]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov bx, 0x10
    cwd
    idiv bx
    mov word [bp - 0x10], ax
    mov ax, 0x75
    sub ax, word [bp - 0x12]
    mov word [bp - 8], ax
    mov ax, 0x75
    sub ax, word [bp - 0x10]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], 0
    jmp short L_194a
L_193b:
    mov ax, word [bp - 2]
    sub word [bp - 8], ax
    mov ax, word [bp - 4]
    sub word [bp - 0xa], ax
    dec word [bp - 0xc]
L_194a:
    mov ax, word [bp - 4]
    neg ax
    add ax, word [bp - 0xa]
    add ax, word [bp - 0x10]
    add ax, word [bp - 4]
    cmp ax, strict word 0xc
    jge short L_193b
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    mov bx, word [bp - 0xc]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov word [es:bx - 0x73ed], ax
    mov ax, 0x75
    sub ax, word [bp - 0x12]
    mov word [bp - 6], ax
    mov ax, 0x75
    sub ax, word [bp - 0x10]
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp short L_1991
L_1987:
    mov ax, word [bp - 2]
    add word [bp - 6], ax
    add di, word [bp - 4]
    inc si
L_1991:
    mov ax, word [bp - 4]
    TRR 0x03, ax, di
    add ax, word [bp - 0x10]
    cmp ax, 0xde
    jle short L_1987
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov word [es:bx - 0x73ff], si
    jmp near L_1b64
L_19b3:
    cmp word [bp - 0xc], -1
    jle short L_19bc
    jmp near L_1a92
L_19bc:
    cmp word [0x8f20], 0x1b0
    jl short L_19ce
    push 7
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_19ce:
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov dx, word [bp - 0xa]
    add dx, word [bp - 0x10]
    mov es, ax
    mov word [es:bx + 0x1440], dx
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x1440]
    add ax, word [bp - 4]
    mov bx, word [0x8f20]
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    mov word [es:bx + 0xd80], ax
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov dx, word [bp - 8]
    add dx, word [bp - 0x12]
    mov es, ax
    mov word [es:bx + 0xa20], dx
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    add ax, word [bp - 2]
    mov bx, word [0x8f20]
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    mov word [es:bx + 0x6c0], ax
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov dx, word [bp - 0xc]
    mov es, ax
    mov word [es:bx + 0x360], dx
    cmp word [bp - 0xc], -1
    jge short L_1a6d
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
    jmp short L_1a7f
L_1a6d:
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0xc7,0x87,0x00,0x00,0x01,0x00   ; mov word ptr es:[bx], 1
L_1a7f:
    inc word [0x8f20]
    mov ax, word [bp - 2]
    add word [bp - 8], ax
    mov ax, word [bp - 4]
    add word [bp - 0xa], ax
    inc word [bp - 0xc]
L_1a92:
    TRR 0x0b, si, si
    jge short L_1a99
    jmp near L_1b64
L_1a99:
    cmp word [0x8f20], 0x1b0
    jl short L_1aab
    push 7
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1aab:
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    TRR 0x8b, dx, di
    add dx, word [bp - 0x10]
    mov es, ax
    mov word [es:bx + 0x1440], dx
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x1440]
    add ax, word [bp - 4]
    mov bx, word [0x8f20]
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    mov word [es:bx + 0xd80], ax
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov dx, word [bp - 6]
    add dx, word [bp - 0x12]
    mov es, ax
    mov word [es:bx + 0xa20], dx
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    add ax, word [bp - 2]
    mov bx, word [0x8f20]
    shl bx, 1
    mov dx, 0x539   ; [reloc]
    mov es, dx
    mov word [es:bx + 0x6c0], ax
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x360], si
    TRR 0x0b, si, si
    jle short L_1b44
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0xc7,0x87,0x00,0x00,0x02,0x00   ; mov word ptr es:[bx], 2
    jmp short L_1b56
L_1b44:
    mov bx, word [0x8f20]
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    db 0x26,0xc7,0x87,0x00,0x00,0x01,0x00   ; mov word ptr es:[bx], 1
L_1b56:
    inc word [0x8f20]
    mov ax, word [bp - 2]
    sub word [bp - 6], ax
    sub di, word [bp - 4]
    dec si
L_1b64:
    cmp word [bp - 0xc], -1
    jg short L_1b6d
    jmp near L_19b3
L_1b6d:
    TRR 0x0b, si, si
    jl short L_1b74
    jmp near L_19b3
L_1b74:
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    mov bx, word [0x8f20]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov word [es:bx - 0x7128], ax
    dec byte [bp - 0xd]
L_1b8d:
    cmp byte [bp - 0xd], 0
    jl short L_1b96
    jmp near L_180e
L_1b96:
    cmp word [0x8f20], 0x1b0
    je short L_1bb3
    push word [0x8f20]
    push ds
    push 0x5d2
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12bb:0x007a   ; [reloc]
L_1bb3:
    mov word [0x8ed6], 0
    mov byte [bp - 0xd], 2
    jmp near L_1ef4
L_1bc0:
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    mov bx, word [0x8ed6]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov word [es:bx - 0x7334], ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1c]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x30
    imul dx
    mov bx, 0x30
    cwd
    idiv bx
    mov word [bp - 2], ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1b]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x30
    imul dx
    mov bx, 0x30
    cwd
    idiv bx
    mov word [bp - 4], ax
    mov al, byte [bp - 0xd]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x74c]
    mov ah, 0
    push ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1b]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x3c
    imul dx
    mov bx, 0x30
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, ax
    mov word [es:bx - 0x7328], dx
    mov al, byte [bp - 0xd]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x74b]
    mov ah, 0
    push ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1c]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x3c
    imul dx
    mov bx, 0x30
    cwd
    idiv bx
    pop dx
    TRR 0x03, dx, ax
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    TRR 0x8b, bx, ax
    mov word [es:bx - 0x732e], dx
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1c]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov bx, 0x30
    cwd
    idiv bx
    mov word [bp - 0x12], ax
    mov al, byte [bp - 0xd]
    cbw
    lea dx, [bp - 0x1b]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov bx, 0x30
    cwd
    idiv bx
    mov word [bp - 0x10], ax
    mov ax, 0x111
    sub ax, word [bp - 0x12]
    mov word [bp - 6], ax
    mov ax, 0x111
    sub ax, word [bp - 0x10]
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp short L_1cf3
L_1ce9:
    mov ax, word [bp - 2]
    sub word [bp - 6], ax
    sub di, word [bp - 4]
    dec si
L_1cf3:
    mov ax, word [bp - 4]
    neg ax
    TRR 0x03, ax, di
    add ax, word [bp - 0x10]
    add ax, word [bp - 4]
    cmp ax, 0xef
    jge short L_1ce9
    jmp near L_1dd3
L_1d08:
    cmp word [0x8ed6], 0x24
    jl short L_1d19
    push 8
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1d19:
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, di
    add dx, word [bp - 0x10]
    mov es, ax
    mov word [es:bx - 0x7172], dx
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7172]
    add ax, word [bp - 4]
    mov bx, word [0x8ed6]
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:bx - 0x7202], ax
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 6]
    add dx, word [bp - 0x12]
    mov es, ax
    mov word [es:bx - 0x724a], dx
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x724a]
    add ax, word [bp - 2]
    mov bx, word [0x8ed6]
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:bx - 0x7292], ax
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:bx - 0x72da], si
    cmp si, -1
    jge short L_1db3
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:bx - 0x7322], 0
    jmp short L_1dc5
L_1db3:
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:bx - 0x7322], 1
L_1dc5:
    inc word [0x8ed6]
    mov ax, word [bp - 2]
    add word [bp - 6], ax
    add di, word [bp - 4]
    inc si
L_1dd3:
    cmp si, -1
    jg short L_1ddb
    jmp near L_1d08
L_1ddb:
    mov ax, 0x111
    sub ax, word [bp - 0x12]
    mov word [bp - 6], ax
    mov ax, 0x111
    sub ax, word [bp - 0x10]
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp short L_1dfa
L_1df0:
    mov ax, word [bp - 2]
    add word [bp - 6], ax
    add di, word [bp - 4]
    inc si
L_1dfa:
    mov ax, word [bp - 4]
    TRR 0x03, ax, di
    add ax, word [bp - 0x10]
    cmp ax, 0x134
    jle short L_1df0
    jmp near L_1ed4
L_1e0a:
    cmp word [0x8ed6], 0x24
    jl short L_1e1b
    push 8
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1e1b:
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, dx, di
    add dx, word [bp - 0x10]
    mov es, ax
    mov word [es:bx - 0x7172], dx
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7172]
    add ax, word [bp - 4]
    mov bx, word [0x8ed6]
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:bx - 0x7202], ax
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 6]
    add dx, word [bp - 0x12]
    mov es, ax
    mov word [es:bx - 0x724a], dx
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x724a]
    add ax, word [bp - 2]
    mov bx, word [0x8ed6]
    shl bx, 1
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:bx - 0x7292], ax
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:bx - 0x72da], si
    TRR 0x0b, si, si
    jle short L_1eb4
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:bx - 0x7322], 2
    jmp short L_1ec6
L_1eb4:
    mov bx, word [0x8ed6]
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:bx - 0x7322], 1
L_1ec6:
    inc word [0x8ed6]
    mov ax, word [bp - 2]
    sub word [bp - 6], ax
    sub di, word [bp - 4]
    dec si
L_1ed4:
    TRR 0x0b, si, si
    jl short L_1edb
    jmp near L_1e0a
L_1edb:
    mov al, byte [bp - 0xd]
    cbw
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    mov bx, word [0x8ed6]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov word [es:bx - 0x733a], ax
    dec byte [bp - 0xd]
L_1ef4:
    cmp byte [bp - 0xd], 0
    jl short L_1efd
    jmp near L_1bc0
L_1efd:
    cmp word [0x8ed6], 0x24
    je short L_1f19
    push word [0x8ed6]
    push ds
    push 0x5e5
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12bb:0x007a   ; [reloc]
L_1f19:
    pop di
    pop si
    leave
    retf
L_1f1d:
    push bp
    TRR 0x8b, bp, sp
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
    cmp byte [es:bx + si], 0
    je short L_1fa3
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    cmp byte [es:bx + si + 1], 0
    je short L_1fa3
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x94], 0
    je short L_1fa3
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a07]
    add ax, word [es:0x8a05]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x94], 0
    je short L_1fa3
    mov al, 1
    jmp short L_1fa5
L_1fa3:
    mov al, 0
L_1fa5:
    pop di
    pop si
    pop bp
    retf
L_1fa9:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x9097], 0
    pop bp
    retf
L_1fba:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_1fdf
L_1fc2:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    inc si
L_1fdf:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_1fc2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e6], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7e3]
    or ax, word [es:0x7e5]
    je short L_2020
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7e5]
    push word [es:0x7e3]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_2020:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7e7]
    or ax, word [es:0x7e9]
    je short L_2047
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7e9]
    push word [es:0x7e7]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_2047:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x1d05]
    or ax, word [es:0x1d07]
    je short L_206e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x1d07]
    push word [es:0x1d05]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_206e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x1d07], 0
    mov word [es:0x1d05], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x7e5], 0
    mov word [es:0x7e3], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x7e9], 0
    mov word [es:0x7e7], 0
    call 0x1337:0x006b   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    je short L_20d3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_20d3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x436], 0
    mov word [es:0x434], 0
    call 0x12de:0x0039   ; [reloc]
    pop si
    pop bp
    retf
L_20ee:
    push bp
    TRR 0x8b, bp, sp
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    push cs
    call L_1fba
    pop bp
    retf
L_2101:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x304
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8999], 0xf8
    push cs
    call L_1697
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push cs
    call L_20ee
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e6], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e5], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e3], 5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e4], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x91df], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x906f], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x906e], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x906d], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x906b], 0
    mov word [es:0x9069], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9210], 0
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x744], dl
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_21d9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x744], 0
    mov byte [0x8bb0], 0x14
    jmp short L_21e6
L_21d9:
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [0x8bb0], al
L_21e6:
    push cs
    call L_08dc
    call 0x1315:0x002a   ; [reloc]
    push cs
    call L_1fa9
    call 0x1379:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899f], 0x48
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899d], 0x1e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4756], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x4a14], 0
    mov word [es:0x4a12], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x9067], 0
    push 2
    push 0
    push 0x1410   ; [reloc]
    push 0x92cd
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x92cc], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x6a86], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x6a88], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x92ca], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8993], 0
    mov word [es:0x8991], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8990], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x693a], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x92c8], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x909d], 3
    jb short L_22c7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x91e6], 2
L_22c7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x91e4], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x92c6], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x91e2], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push ss
    lea ax, [bp - 0x304]
    push ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x13c2:0x002f   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2337
    push ss
    lea ax, [bp - 0x304]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
L_2337:
    call 0x1356:0x004d   ; [reloc]
    leave
    retf
L_233e:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, 0x94
    jge short L_235c
    TRR 0x0b, si, si
    jl short L_235c
    cmp di, 0x3c
    jge short L_235c
    TRR 0x0b, di, di
    jge short L_2360
L_235c:
    mov al, 0
    jmp short L_2376
L_2360:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
L_2376:
    pop di
    pop si
    pop bp
    retf
L_237a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, 0x94
    jge short L_23b1
    TRR 0x0b, si, si
    jl short L_23b1
    cmp di, 0x3c
    jge short L_23b1
    TRR 0x0b, di, di
    jl short L_23b1
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [bp + 0xa]
    mov byte [es:bx + si], al
L_23b1:
    pop di
    pop si
    pop bp
    retf
L_23b5:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, 0x94
    jge short L_23d3
    TRR 0x0b, si, si
    jl short L_23d3
    cmp di, 0x3c
    jge short L_23d3
    TRR 0x0b, di, di
    jge short L_23d7
L_23d3:
    mov al, 0
    jmp short L_23f5
L_23d7:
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
    mov al, byte [es:bx]
    and al, 3
L_23f5:
    pop di
    pop si
    pop bp
    retf
L_23f9:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    push di
    push si
    push cs
    call L_233e
    add sp, 4
    mov ah, 0
    push ax
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_233e
    add sp, 4
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    TRR 0x03, ax, dx
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_233e
    add sp, 4
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    TRR 0x03, ax, dx
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_233e
    add sp, 4
    mov ah, 0
    TRR 0x8b, dx, ax
    pop ax
    TRR 0x03, ax, dx
    pop di
    pop si
    pop bp
    retf
L_2452:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov byte [bp - 1], 0
    jmp short L_24b7
L_2466:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dl, byte [bp + 0xa]
    mov dh, 0
    xor dx, 2
    TRR 0x3b, ax, dx
    je short L_24b4
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_23b5
    add sp, 4
    TRR 0x0a, al, al
    je short L_24b4
    mov al, 0
    jmp short L_24bf
L_24b4:
    inc byte [bp - 1]
L_24b7:
    cmp byte [bp - 1], 4
    jb short L_2466
    mov al, 1
L_24bf:
    pop di
    pop si
    leave
    retf
L_24c3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    mov di, word [bp + 6]
    push word [bp + 8]
    push di
    push cs
    call L_23f9
    add sp, 4
    add ax, strict word 0x14
    mov word [bp - 0xa], ax
    mov ax, word [bp - 0xa]
    mov word [bp - 0xc], ax
    mov byte [bp - 4], 0xff
    mov byte [bp - 3], 0xff
    mov byte [bp - 5], 0xff
    mov byte [bp - 6], 0xff
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov byte [bp - 1], al
L_2508:
    mov al, byte [bp - 1]
    sub al, byte [bp + 0xa]
    and al, 3
    mov byte [bp - 7], al
    cmp byte [bp - 7], 2
    jne short L_251c
    jmp near L_25d1
L_251c:
    les bx, [bp + 0x10]
    cmp byte [es:bx], 2
    jb short L_2533
    les bx, [bp + 0xc]
    mov al, byte [es:bx]
    cmp al, byte [bp - 7]
    jne short L_2533
    jmp near L_25d1
L_2533:
    mov al, byte [bp - 1]
    mov byte [bp - 6], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    mov dx, word [bp + 8]
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_23f9
    add sp, 4
    TRR 0x8b, si, ax
    cmp si, word [bp - 0xa]
    ja short L_257f
    mov al, byte [bp - 1]
    mov byte [bp - 3], al
    mov word [bp - 0xa], si
L_257f:
    mov al, byte [bp - 1]
    push ax
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    mov dx, word [bp + 8]
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_2452
    add sp, 6
    TRR 0x0a, al, al
    je short L_25d1
    mov al, byte [bp - 1]
    mov byte [bp - 5], al
    cmp si, word [bp - 0xc]
    ja short L_25d1
    mov al, byte [bp - 1]
    mov byte [bp - 4], al
    mov word [bp - 0xc], si
L_25d1:
    mov al, byte [bp - 1]
    inc al
    and al, 3
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cmp al, byte [bp - 2]
    je short L_25e6
    jmp near L_2508
L_25e6:
    cmp byte [bp - 4], 0xff
    je short L_25f4
    mov al, byte [bp - 4]
    mov byte [bp - 1], al
    jmp short L_2616
L_25f4:
    cmp byte [bp - 5], 0xff
    je short L_2602
    mov al, byte [bp - 5]
    mov byte [bp - 1], al
    jmp short L_2616
L_2602:
    cmp byte [bp - 3], 0xff
    je short L_2610
    mov al, byte [bp - 3]
    mov byte [bp - 1], al
    jmp short L_2616
L_2610:
    mov al, byte [bp - 6]
    mov byte [bp - 1], al
L_2616:
    mov al, byte [bp - 1]
    sub al, byte [bp + 0xa]
    and al, 3
    mov byte [bp - 7], al
    cmp byte [bp - 7], 0
    je short L_264a
    les bx, [bp + 0xc]
    mov al, byte [es:bx]
    cmp al, byte [bp - 7]
    je short L_2644
    les bx, [bp + 0x10]
    mov byte [es:bx], 0
    les bx, [bp + 0xc]
    mov al, byte [bp - 7]
    mov byte [es:bx], al
    jmp short L_264a
L_2644:
    les bx, [bp + 0x10]
    inc byte [es:bx]
L_264a:
    mov al, byte [bp - 1]
    pop di
    pop si
    leave
    retf
L_2651:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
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
    test word [es:bx], 4
    jne short L_267f
    jmp near L_2787
L_267f:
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
    TRR 0x0b, ax, ax
    jne short L_26f7
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_26f7
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_26f7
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
    or word [es:bx], 1
L_26f7:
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
    TRR 0x0b, ax, ax
    je short L_271e
    jmp near L_287f
L_271e:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    je short L_273d
    jmp near L_287f
L_273d:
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
    TRR 0x0b, ax, ax
    je short L_2764
    jmp near L_287f
L_2764:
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
    or word [es:bx], 2
    jmp near L_287f
    db 0xe9,0xf8,0x00
L_2787:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2807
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
    TRR 0x0b, ax, ax
    jne short L_2807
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
    TRR 0x0b, ax, ax
    jne short L_2807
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
    or word [es:bx], 1
L_2807:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_287f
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
    TRR 0x0b, ax, ax
    jne short L_287f
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_287f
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
    or word [es:bx], 2
L_287f:
    pop di
    pop si
    pop bp
    retf
L_2883:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x22
    push si
    push di
    lea ax, [bp - 0x22]
    push ss
    push ax
    push ds
    push 0x4f2
    mov cx, 0x10
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 8]
    push ss
    push ax
    push ds
    push 0x502
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    mov word [bp - 0x10], 0
    jmp near L_2d25
L_28b5:
    push 0x93
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, si, ax
    push 0x3b
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, di, ax
    mov byte [bp - 9], 0x64
    push di
    push si
    push cs
    call L_233e
    add sp, 4
    mov byte [bp - 0xa], al
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 9]
    jae short L_28f0
    mov al, byte [bp - 0xa]
    mov byte [bp - 9], al
L_28f0:
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_233e
    add sp, 4
    mov byte [bp - 0xa], al
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 9]
    jae short L_290d
    mov al, byte [bp - 0xa]
    mov byte [bp - 9], al
L_290d:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_233e
    add sp, 4
    mov byte [bp - 0xa], al
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 9]
    jae short L_292a
    mov al, byte [bp - 0xa]
    mov byte [bp - 9], al
L_292a:
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_233e
    add sp, 4
    mov byte [bp - 0xa], al
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 9]
    jae short L_294a
    mov al, byte [bp - 0xa]
    mov byte [bp - 9], al
L_294a:
    mov al, byte [bp - 9]
    push ax
    push di
    push si
    push cs
    call L_237a
    add sp, 6
    mov al, byte [bp - 9]
    push ax
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_237a
    add sp, 6
    mov al, byte [bp - 9]
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_237a
    add sp, 6
    mov al, byte [bp - 9]
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_237a
    add sp, 6
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_29cc
    push di
    push si
    push cs
    call L_2651
    add sp, 4
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_2651
    add sp, 4
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_2651
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_2651
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_2651
    add sp, 4
L_29cc:
    mov byte [bp - 0xc], 0
    mov byte [bp - 0xd], 0
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 0x11], al
L_29e1:
    cmp si, 0x93
    jl short L_29ea
    jmp near L_2d22
L_29ea:
    TRR 0x0b, si, si
    jge short L_29f1
    jmp near L_2d22
L_29f1:
    cmp di, 0x3b
    jl short L_29f9
    jmp near L_2d22
L_29f9:
    TRR 0x0b, di, di
    jge short L_2a00
    jmp near L_2d22
L_2a00:
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2a82
    TRR 0x8b, ax, di
    mov dx, 0x94
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a05]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + si + 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2a82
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
    TRR 0x0b, ax, ax
    jne short L_2a82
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
    TRR 0x0b, ax, ax
    jne short L_2a82
    jmp near L_2d22
L_2a82:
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
    jne short L_2aa9
    jmp near L_2d22
L_2aa9:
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
    je short L_2ae6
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
    or word [es:bx], 3
L_2ae6:
    push ss
    lea ax, [bp - 0xd]
    push ax
    push ss
    lea ax, [bp - 0xc]
    push ax
    mov al, byte [bp - 0x11]
    push ax
    push di
    push si
    push cs
    call L_24c3
    add sp, 0xe
    mov byte [bp - 0x12], al
    cmp byte [bp - 0x12], 0xff
    jne short L_2b09
    jmp near L_2d22
L_2b09:
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dl, byte [bp - 0x12]
    mov dh, 0
    xor dx, 2
    TRR 0x3b, ax, dx
    jne short L_2b1d
    jmp near L_2d22
L_2b1d:
    mov al, byte [bp - 0x11]
    mov ah, 0
    shl ax, 2
    mov dl, byte [bp - 0x12]
    mov dh, 0
    TRR 0x03, ax, dx
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2b3f
    jmp near L_2d22
L_2b3f:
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
    and word [es:bx], 0xfffb
    mov al, byte [bp - 0x11]
    mov ah, 0
    shl ax, 2
    mov dl, byte [bp - 0x12]
    mov dh, 0
    TRR 0x03, ax, dx
    lea dx, [bp - 0x22]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    push ax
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
    pop ax
    or word [es:bx], ax
    mov al, byte [bp - 0x11]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    sar ax, 1
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 0x11]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    and ax, strict word 1
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_233e
    add sp, 4
    mov byte [bp - 0xa], al
    mov al, byte [bp - 0x11]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 7]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    sar ax, 1
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 0x11]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 7]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    and ax, strict word 1
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_233e
    add sp, 4
    mov byte [bp - 0xb], al
    mov al, byte [bp - 0xa]
    cmp al, byte [bp - 9]
    jae short L_2c21
    mov al, byte [bp - 0xa]
    mov byte [bp - 9], al
L_2c21:
    mov al, byte [bp - 0xb]
    cmp al, byte [bp - 9]
    jae short L_2c2f
    mov al, byte [bp - 0xb]
    mov byte [bp - 9], al
L_2c2f:
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    sar ax, 1
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 8]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    and ax, strict word 1
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_237a
    add sp, 6
    mov al, byte [bp - 9]
    push ax
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 7]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    sar ax, 1
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp - 0x12]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 7]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
    and ax, strict word 1
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    push cs
    call L_237a
    add sp, 6
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2cf1
    push di
    push si
    push cs
    call L_2651
    add sp, 4
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_2651
    add sp, 4
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_2651
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_2651
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_2651
    add sp, 4
L_2cf1:
    mov al, byte [bp - 0x12]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x03, si, ax
    mov al, byte [bp - 0x12]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x03, di, ax
    mov al, byte [bp - 0x12]
    mov byte [bp - 0x11], al
    jmp near L_29e1
L_2d22:
    inc word [bp - 0x10]
L_2d25:
    mov al, byte [0x8bb0]
    mov ah, 0
    cmp ax, word [bp - 0x10]
    jle short L_2d32
    jmp near L_28b5
L_2d32:
    pop di
    pop si
    leave
    retf
L_2d36:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    TRR 0x33, di, di
    jmp short L_2d94
L_2d42:
    TRR 0x33, si, si
    jmp short L_2d8e
L_2d46:
    mov byte [bp - 1], 0
    jmp short L_2d87
L_2d4c:
    mov al, byte [bp - 1]
    push ax
    push si
    push di
    call 0x136f:0x0048   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_2d84
    mov ax, 0x10
    mov cl, byte [bp - 1]
    shl ax, cl
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    or word [es:bx], ax
L_2d84:
    inc byte [bp - 1]
L_2d87:
    cmp byte [bp - 1], 4
    jb short L_2d4c
    inc si
L_2d8e:
    cmp si, 0x3c
    jl short L_2d46
    inc di
L_2d94:
    cmp di, 0x94
    jl short L_2d42
    pop di
    pop si
    leave
    retf
L_2d9e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    lea ax, [bp - 0x14]
    push ss
    push ax
    push ds
    push 0x50e
    mov cx, 0xb
    call 0x0000:0x094f   ; [reloc]
    mov ax, word [0x50a]
    or ax, word [0x50c]
    jne short L_2dd4
    push 0
    push 0x100
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [0x50c], dx
    mov word [0x50a], ax
L_2dd4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [0x50a]
    mov byte [es:bx], 0
    mov si, 1
    jmp near L_2e8d
L_2e0b:
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, ax, si
    les bx, [bp - 4]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x8b, di, ax
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, bx, si
    mov es, word [bp - 2]
    add bx, word [bp - 4]
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x3b, ax, di
    jbe short L_2e47
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, bx, si
    mov es, word [bp - 2]
    add bx, word [bp - 4]
    mov al, byte [es:bx + 1]
    mov ah, 0
    TRR 0x8b, di, ax
L_2e47:
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, bx, si
    mov es, word [bp - 2]
    add bx, word [bp - 4]
    mov al, byte [es:bx + 2]
    mov ah, 0
    TRR 0x3b, ax, di
    jbe short L_2e71
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, bx, si
    mov es, word [bp - 2]
    add bx, word [bp - 4]
    mov al, byte [es:bx + 2]
    mov ah, 0
    TRR 0x8b, di, ax
L_2e71:
    TRR 0x8b, ax, di
    mov dx, 0xb
    imul dx
    shr ax, 6
    lea dx, [bp - 0x14]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    les bx, [0x50a]
    mov byte [es:bx + si], al
    inc si
L_2e8d:
    cmp si, 0x100
    jge short L_2e96
    jmp near L_2e0b
L_2e96:
    pop di
    pop si
    leave
    retf
L_2e9a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_2ede
    TRR 0x33, si, si
    TRR 0x33, di, di
    jmp short L_2ece
L_2ead:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0x20
    je short L_2ecd
    les bx, [bp + 6]
    mov al, byte [es:bx + si]
    cbw
    push ax
    call 0x0000:0x0e04   ; [reloc]
    add sp, 2
    les bx, [bp + 6]
    mov byte [es:bx + di], al
    inc di
L_2ecd:
    inc si
L_2ece:
    les bx, [bp + 6]
    cmp byte [es:bx + si], 0
    jne short L_2ead
    les bx, [bp + 6]
    mov byte [es:bx + di], 0
L_2ede:
    pop di
    pop si
    pop bp
    retf
L_2ee2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x5a
    cmp byte [0x519], 0
    je short L_2ef2
    jmp near L_3125
L_2ef2:
    push 0x19
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 1], al
    mov byte [bp - 2], 0
L_2f03:
    cmp byte [bp - 2], 4
    jb short L_2f2a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4756], 0
    je short L_2f20
    push 0
    call 0x1347:0x0025   ; [reloc]
    add sp, 2
L_2f20:
    push 0
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_2f2a:
    call 0x132e:0x0025   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xc
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x6b1
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x2f
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x51a]
    mov ah, 0
    push ax
    push ds
    push 0x6cd
    push ss
    lea ax, [bp - 0x5a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x43
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x8b, bx, ax
    mov al, byte [bx + 0x533]
    mov ah, 0
    push ax
    push ds
    push 0x6ed
    push ss
    lea ax, [bp - 0x5a]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x57
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x712
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov word [bp - 8], 0
    mov word [bp - 0xa], 0
    push 0
    push 2
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    les bx, [bx + 0x54c]
    mov al, byte [es:bx]
    les bx, [bp - 6]
    mov byte [es:bx], al
    les bx, [bp - 6]
    mov byte [es:bx + 1], 0
    push word [bp - 4]
    push word [bp - 6]
    push 6
    push 0
    push 0
    call 0x132e:0x002f   ; [reloc]
    add sp, 0xa
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_2e9a
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91fc], 0
    je short L_30d9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4756], 0
    je short L_30cf
    push 0
    call 0x1347:0x0025   ; [reloc]
    add sp, 2
L_30cf:
    push 0
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_30d9:
    mov ax, word [bp - 0xa]
    or ax, word [bp - 8]
    je short L_3115
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x54e]
    push word [bx + 0x54c]
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x0000:0x2d5a   ; [reloc]
    add sp, 8
    xor ax, ax
    jne short L_3115
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    jmp short L_311b
L_3115:
    inc byte [bp - 2]
    jmp near L_2f03
L_311b:
    call 0x132e:0x0025   ; [reloc]
    mov byte [0x519], 1
L_3125:
    leave
    retf
