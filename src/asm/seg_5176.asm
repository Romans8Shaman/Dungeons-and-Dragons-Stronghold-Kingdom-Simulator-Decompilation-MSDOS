; reconstructed from STRONG.EXE flat seg 5176 (2812 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
L_0007:
    call 0x0000:0x0776   ; [reloc]
    TRR 0x33, ax, ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2270   ; [reloc]
    add sp, 6
    TRR 0x8b, si, ax
    call 0x0000:0x07e7   ; [reloc]
    mov word [bp - 2], ax
    cmp si, -1
    jne short L_0032
    cmp word [bp - 2], 0x20
    je short L_0007
L_0032:
    TRR 0x8b, ax, si
    jmp short L_0036
L_0036:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_003b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
L_0042:
    call 0x0000:0x0776   ; [reloc]
    mov ax, 0x41
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x26f8   ; [reloc]
    add sp, 6
    TRR 0x8b, si, ax
    call 0x0000:0x07e7   ; [reloc]
    mov word [bp - 2], ax
    cmp si, -1
    jne short L_006e
    cmp word [bp - 2], 0x20
    je short L_0042
L_006e:
    TRR 0x8b, ax, si
    jmp short L_0072
L_0072:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0077:
    push bp
    TRR 0x8b, bp, sp
    push si
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_003b
    pop cx
    pop cx
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_0091
    mov al, 0
L_008f:
    jmp short L_009c
L_0091:
    push si
    call 0x0000:0x2225   ; [reloc]
    pop cx
    mov al, 1
    jmp short L_008f
L_009c:
    pop si
    pop bp
    retf
L_009f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    mov word [bp - 4], ds
    mov word [bp - 6], 0x5e2c
    push ds
    mov ax, 0x5e30
    push ax
    call 0x0000:0x0c80   ; [reloc]
    pop cx
    pop cx
    push ds
    mov ax, 0x5e3b
    push ax
    push cs
    call L_0000
    pop cx
    pop cx
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_00d0
L_00cb:
    mov al, 0
L_00cd:
    jmp near L_01c7
L_00d0:
    les bx, [bp - 6]
    mov al, byte [bp + 6]
    mov byte [es:bx], al
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2d9b   ; [reloc]
    pop cx
    pop cx
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2d9b   ; [reloc]
    pop cx
    pop cx
    pop dx
    TRR 0x3b, dx, ax
    je short L_010e
    mov ax, 1
    jmp short L_0110
L_010e:
    TRR 0x33, ax, ax
L_0110:
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_011b
    jmp short L_00cb
L_011b:
    les bx, [bp - 6]
    mov al, byte [bp + 8]
    mov byte [es:bx], al
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2d9b   ; [reloc]
    pop cx
    pop cx
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2d9b   ; [reloc]
    pop cx
    pop cx
    pop dx
    TRR 0x3b, dx, ax
    je short L_0159
    mov ax, 1
    jmp short L_015b
L_0159:
    TRR 0x33, ax, ax
L_015b:
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_0167
    jmp near L_00cb
L_0167:
    les bx, [bp - 6]
    mov al, byte [bp + 0xa]
    mov byte [es:bx], al
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2d9b   ; [reloc]
    pop cx
    pop cx
    push ax
    push word [bp - 4]
    push word [bp - 6]
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    push ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2d9b   ; [reloc]
    pop cx
    pop cx
    pop dx
    TRR 0x3b, dx, ax
    je short L_01a5
    mov ax, 1
    jmp short L_01a7
L_01a5:
    TRR 0x33, ax, ax
L_01a7:
    mov byte [bp - 1], al
    push si
    call 0x0000:0x2225   ; [reloc]
    pop cx
    or byte [bp - 1], al
    cmp byte [bp - 1], 0
    je short L_01bd
    jmp near L_00cb
L_01bd:
    call 0x0000:0x13e9   ; [reloc]
    mov al, 1
    jmp near L_00cd
L_01c7:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_01cc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 6]
    mov ax, 1
    push ax
    push ss
    lea ax, [bp - 1]
    push ax
    push si
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    je short L_01f1
L_01ed:
    mov al, 0
L_01ef:
    jmp short L_0219
L_01f1:
    mov ax, 1
    push ax
    push ss
    lea ax, [bp - 2]
    push ax
    push si
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    je short L_020a
    jmp short L_01ed
L_020a:
    cmp byte [bp - 2], 0xa
    jne short L_0212
    jmp short L_0214
L_0212:
    jmp short L_01f1
L_0214:
    mov al, byte [bp - 1]
    jmp short L_01ef
L_0219:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_021e:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 0xa]
    and al, 0xff
    TRR 0x8a, dl, al
    TRR 0x8a, al, dl
    cbw
    TRR 0x8b, bx, ax
    test byte [bx - 0x7ae7], 0xe
    je short L_0238
L_0234:
    mov al, 1
L_0236:
    jmp short L_029d
L_0238:
    cmp dl, 0x3a
    je short L_0297
    cmp dl, 0x2e
    je short L_0297
    cmp dl, 0x5c
    je short L_0297
    cmp dl, 0x7d
    je short L_0297
    cmp dl, 0x21
    je short L_0297
    cmp dl, 0x40
    je short L_0297
    cmp dl, 0x23
    je short L_0297
    cmp dl, 0x24
    je short L_0297
    cmp dl, 0x25
    je short L_0297
    cmp dl, 0x5e
    je short L_0297
    cmp dl, 0x26
    je short L_0297
    cmp dl, 0x28
    je short L_0297
    cmp dl, 0x29
    je short L_0297
    cmp dl, 0x2d
    je short L_0297
    cmp dl, 0x5f
    je short L_0297
    cmp dl, 0x7b
    je short L_0297
    cmp dl, 0x7d
    je short L_0297
    cmp dl, 0x7e
    je short L_0297
    cmp dl, 0x60
    jne short L_0299
L_0297:
    jmp short L_0234
L_0299:
    mov al, 0
    jmp short L_0236
L_029d:
    pop bp
    retf
L_029f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    TRR 0x33, si, si
    les bx, [bp + 6]
    mov byte [es:bx], 0
L_02af:
    call 0x12a6:0x0057   ; [reloc]
    mov word [bp - 2], ax
    cmp word [bp - 2], 0x11b
    jne short L_02d3
    push ds
    mov ax, 0x5e4f
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
L_02d3:
    cmp word [bp - 2], 0x1c0d
    jne short L_02dc
    jmp short L_0340
L_02dc:
    cmp word [bp - 2], 0xe08
    jne short L_02fd
    TRR 0x0b, si, si
    jle short L_02fd
    push ds
    mov ax, 0x5e51
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    dec si
    les bx, [bp + 6]
    mov byte [es:bx + si], 0
    jmp short L_0340
L_02fd:
    cmp si, 0x40
    jg short L_033d
    push word [bp - 2]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_021e
    add sp, 6
    TRR 0x0a, al, al
    je short L_033d
    mov ax, word [bp - 2]
    and ax, 0xff
    push ax
    push ds
    mov ax, 0x5e55
    push ax
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    mov al, byte [bp - 2]
    and al, 0xff
    mov byte [es:bx + si], al
    inc si
    les bx, [bp + 6]
    mov byte [es:bx + si], 0
L_033d:
    jmp near L_02af
L_0340:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0345:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x52
    push si
L_034c:
    push ds
    mov ax, 0x5e58
    push ax
    push cs
    call L_003b
    pop cx
    pop cx
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jl short L_035f
    jmp short L_03c7
L_035f:
    push ds
    mov ax, 0x5e6c
    push ax
    call 0x0000:0x0c80   ; [reloc]
    pop cx
    pop cx
    push ds
    mov ax, 0x5e77
    push ax
    push cs
    call L_0000
    pop cx
    pop cx
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jl short L_0394
    push si
    call 0x0000:0x2225   ; [reloc]
    pop cx
    push ds
    mov ax, 0x5e8d
    push ax
    call 0x0000:0x0e5c   ; [reloc]
    pop cx
    pop cx
L_038f:
    mov al, 0
L_0391:
    jmp near L_0465
L_0394:
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x5ea3
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    push ss
    lea ax, [bp - 0x52]
    push ax
    push cs
    call L_029f
    pop cx
    pop cx
    push ss
    lea ax, [bp - 0x52]
    push ax
    call 0x12e3:0x0048   ; [reloc]
    pop cx
    pop cx
    push dx
    push ax
    call 0x12e3:0x0039   ; [reloc]
    pop cx
    pop cx
    jmp short L_034c
L_03c7:
    push si
    push cs
    call L_01cc
    pop cx
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_03db
    jmp near L_045b
L_03db:
    cmp byte [bp - 1], 0x31
    jl short L_03e7
    cmp byte [bp - 1], 0x39
    jle short L_03f5
L_03e7:
    cmp byte [bp - 1], 0x41
    jl short L_03f3
    cmp byte [bp - 1], 0x42
    jle short L_03f5
L_03f3:
    jmp short L_045b
L_03f5:
    push si
    push cs
    call L_01cc
    pop cx
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0408
    jmp short L_045b
L_0408:
    cmp byte [bp - 1], 0x31
    jl short L_0414
    cmp byte [bp - 1], 0x39
    jle short L_0422
L_0414:
    cmp byte [bp - 1], 0x41
    jl short L_0420
    cmp byte [bp - 1], 0x42
    jle short L_0422
L_0420:
    jmp short L_045b
L_0422:
    push si
    push cs
    call L_01cc
    pop cx
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0435
    jmp short L_045b
L_0435:
    cmp byte [bp - 1], 0x30
    jl short L_0441
    cmp byte [bp - 1], 0x39
    jle short L_044f
L_0441:
    cmp byte [bp - 1], 0x41
    jl short L_044d
    cmp byte [bp - 1], 0x46
    jle short L_044f
L_044d:
    jmp short L_045b
L_044f:
    push si
    call 0x0000:0x2225   ; [reloc]
    pop cx
    mov al, 1
    jmp near L_0391
L_045b:
    push si
    call 0x0000:0x2225   ; [reloc]
    pop cx
    jmp near L_038f
L_0465:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_046a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    nop
    push cs
    call L_0a81
    mov ax, 0x50
    push ax
    push ds
    mov ax, 0x9212
    push ax
    call 0x0000:0x2568   ; [reloc]
    add sp, 6
    push cs
    call L_0345
    TRR 0x0a, al, al
    je short L_04fa
    jmp short L_0496
L_0491:
    call 0x12a6:0x0057   ; [reloc]
L_0496:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0491
L_049f:
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x5ebd
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    call 0x12a6:0x0057   ; [reloc]
    mov word [bp - 6], ax
    mov ax, word [bp - 6]
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_04d8
    push ds
    mov ax, 0x5efe
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
L_04d8:
    mov ax, word [bp - 6]
    and ax, 0xff
    cmp ax, strict word 0x20
    jne short L_04e5
    jmp short L_04fa
L_04e5:
    mov ax, word [bp - 6]
    and ax, 0xff
    cmp ax, strict word 0xd
    jne short L_04f8
    call 0x0000:0x13e9   ; [reloc]
    jmp near L_0a7c
L_04f8:
    jmp short L_049f
L_04fa:
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x5f00
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    push ds
    mov ax, 0x5f3f
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    mov word [bp - 6], 0x33
    mov byte [bp - 1], 0x30
    mov byte [bp - 2], 0x33
L_0524:
    jmp short L_052b
L_0526:
    call 0x12a6:0x0057   ; [reloc]
L_052b:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0526
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_055d
    push ds
    mov ax, 0x5f70
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp near L_0996
L_055d:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_0594
    call 0x12a6:0x0098   ; [reloc]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_057e
    cmp byte [bp - 3], 0x80
    jne short L_0585
L_057e:
    mov word [bp - 6], 0x31
    jmp short L_058a
L_0585:
    mov word [bp - 6], 0x34
L_058a:
    mov byte [bp - 2], 0x33
    jmp near L_0999
    db 0xe9,0x02,0x04
L_0594:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    je short L_05a1
    jmp near L_063a
L_05a1:
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x5f72
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_05b2:
    mov byte [bp - 1], 0x37
    jmp short L_05bd
L_05b8:
    call 0x12a6:0x0057   ; [reloc]
L_05bd:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_05b8
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_05ee
    push ds
    mov ax, 0x5fae
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_0631
L_05ee:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_0605
    mov word [bp - 6], 0x32
    mov byte [bp - 2], 0x32
    jmp short L_0634
    db 0xeb,0x2c
L_0605:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_061c
    mov word [bp - 6], 0x35
    mov byte [bp - 2], 0x35
    jmp short L_0634
    db 0xeb,0x15
L_061c:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x33
    jne short L_0631
    mov word [bp - 6], 0x36
    mov byte [bp - 2], 0x36
    jmp short L_0634
L_0631:
    jmp near L_05b2
L_0634:
    jmp near L_0999
    db 0xe9,0x5c,0x03
L_063a:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x33
    je short L_0647
    jmp near L_06c8
L_0647:
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x5fb0
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_0658:
    jmp short L_065f
L_065a:
    call 0x12a6:0x0057   ; [reloc]
L_065f:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_065a
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_0690
    push ds
    mov ax, 0x5fde
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_06c0
L_0690:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_06a7
    mov word [bp - 6], 0x37
    mov byte [bp - 2], 0x37
    jmp short L_06c2
    db 0xeb,0x19
L_06a7:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_06c0
    mov word [bp - 6], 0x38
    mov byte [bp - 2], 0x38
    mov byte [bp - 1], 0x35
    jmp short L_06c2
L_06c0:
    jmp short L_0658
L_06c2:
    jmp near L_0999
    db 0xe9,0xce,0x02
L_06c8:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x34
    jne short L_074f
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x5fe0
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_06e3:
    jmp short L_06ea
L_06e5:
    call 0x12a6:0x0057   ; [reloc]
L_06ea:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_06e5
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_071b
    push ds
    mov ax, 0x5ffe
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_0747
L_071b:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_0732
    mov word [bp - 6], 0x39
    mov byte [bp - 2], 0x39
    jmp short L_0749
    db 0xeb,0x15
L_0732:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_0747
    mov word [bp - 6], 0x41
    mov byte [bp - 2], 0x41
    jmp short L_0749
L_0747:
    jmp short L_06e3
L_0749:
    jmp near L_0999
    db 0xe9,0x47,0x02
L_074f:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x35
    je short L_075c
    jmp near L_0984
L_075c:
    mov byte [bp - 2], 0x42
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x6000
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    push ds
    mov ax, 0x6047
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_077d:
    jmp short L_0784
L_077f:
    call 0x12a6:0x0057   ; [reloc]
L_0784:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_077f
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_07b6
    push ds
    mov ax, 0x606f
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp near L_097d
L_07b6:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_07e9
    call 0x12a6:0x0098   ; [reloc]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07d7
    cmp byte [bp - 3], 0x80
    jne short L_07de
L_07d7:
    mov word [bp - 6], 0x31
    jmp short L_07e3
L_07de:
    mov word [bp - 6], 0x34
L_07e3:
    jmp near L_0980
    db 0xe9,0x94,0x01
L_07e9:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_086c
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x6071
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_0804:
    mov byte [bp - 1], 0x37
    jmp short L_080f
L_080a:
    call 0x12a6:0x0057   ; [reloc]
L_080f:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_080a
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_0840
    push ds
    mov ax, 0x6097
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_0864
L_0840:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_0853
    mov word [bp - 6], 0x32
    jmp short L_0866
    db 0xeb,0x11
L_0853:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_0864
    mov word [bp - 6], 0x35
    jmp short L_0866
L_0864:
    jmp short L_0804
L_0866:
    jmp near L_0980
    db 0xe9,0x11,0x01
L_086c:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x33
    jne short L_08ef
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x6099
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_0887:
    jmp short L_088e
L_0889:
    call 0x12a6:0x0057   ; [reloc]
L_088e:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0889
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_08bf
    push ds
    mov ax, 0x60c7
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_08e7
L_08bf:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_08d2
    mov word [bp - 6], 0x37
    jmp short L_08e9
    db 0xeb,0x15
L_08d2:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_08e7
    mov word [bp - 6], 0x38
    mov byte [bp - 1], 0x35
    jmp short L_08e9
L_08e7:
    jmp short L_0887
L_08e9:
    jmp near L_0980
    db 0xe9,0x8e,0x00
L_08ef:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x34
    jne short L_096c
    call 0x0000:0x13e9   ; [reloc]
    push ds
    mov ax, 0x60c9
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_090a:
    jmp short L_0911
L_090c:
    call 0x12a6:0x0057   ; [reloc]
L_0911:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_090c
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_0942
    push ds
    mov ax, 0x60e7
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_0966
L_0942:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_0955
    mov word [bp - 6], 0x39
    jmp short L_0968
    db 0xeb,0x11
L_0955:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_0966
    mov word [bp - 6], 0x41
    jmp short L_0968
L_0966:
    jmp short L_090a
L_0968:
    jmp short L_0980
    db 0xeb,0x11
L_096c:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x35
    jne short L_097d
    mov word [bp - 6], 0x33
    jmp short L_0980
L_097d:
    jmp near L_077d
L_0980:
    jmp short L_0999
    db 0xeb,0x12
L_0984:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x36
    jne short L_0996
    mov word [bp - 6], 0x33
    jmp near L_058a
L_0996:
    jmp near L_0524
L_0999:
    cmp byte [bp - 1], 0x30
    jne short L_09a2
    jmp near L_0a54
L_09a2:
    call 0x0000:0x13e9   ; [reloc]
    mov al, byte [bp - 1]
    cbw
    push ax
    push ds
    mov ax, 0x60e9
    push ax
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    push ds
    mov ax, 0x611f
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
L_09c5:
    jmp short L_09cc
L_09c7:
    call 0x12a6:0x0057   ; [reloc]
L_09cc:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_09c7
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x1b
    jne short L_09fd
    push ds
    mov ax, 0x6156
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    TRR 0x33, ax, ax
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
    jmp short L_0a51
L_09fd:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x31
    jne short L_0a0b
    jmp short L_0a54
    db 0xeb,0x46
L_0a0b:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x32
    jne short L_0a1d
    mov byte [bp - 1], 0x32
    jmp short L_0a54
    db 0xeb,0x34
L_0a1d:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x33
    jne short L_0a2f
    mov byte [bp - 1], 0x35
    jmp short L_0a54
    db 0xeb,0x22
L_0a2f:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x34
    jne short L_0a41
    mov byte [bp - 1], 0x37
    jmp short L_0a54
    db 0xeb,0x10
L_0a41:
    TRR 0x8b, ax, si
    and ax, 0xff
    cmp ax, strict word 0x35
    jne short L_0a51
    mov byte [bp - 1], 0x41
    jmp short L_0a54
L_0a51:
    jmp near L_09c5
L_0a54:
    call 0x0000:0x13e9   ; [reloc]
    mov al, byte [bp - 1]
    push ax
    mov al, byte [bp - 2]
    push ax
    mov al, byte [bp - 6]
    push ax
    push cs
    call L_009f
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a7c
    mov ax, 0x83
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
L_0a7c:
    pop si
    TRR 0x8b, sp, bp
    pop bp
    retf
L_0a81:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x56
    mov es, word [0x7b]
    mov ax, word [es:2]
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    sub ax, word [0x7b]
    inc ax
    TRR 0x33, dx, dx
    mov cl, 4
    call 0x0000:0x0a72   ; [reloc]
    add ax, 0x100
    adc dx, 0
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    cmp word [bp - 4], 8
    jl short L_0ac0
    jne short L_0abe
    cmp word [bp - 6], 0xed28
    jb short L_0ac0
L_0abe:
    jmp short L_0af8
L_0ac0:
    push word [bp - 4]
    push word [bp - 6]
    push ss
    lea ax, [bp - 0x56]
    push ax
    call 0x1356:0x0043   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ds
    mov ax, 0x6158
    push ax
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
    push ds
    mov ax, 0x618b
    push ax
    call 0x0000:0x2747   ; [reloc]
    pop cx
    pop cx
    mov ax, 0x84
    push ax
    call 0x0000:0x08fd   ; [reloc]
    pop cx
L_0af8:
    TRR 0x8b, sp, bp
    pop bp
    retf
