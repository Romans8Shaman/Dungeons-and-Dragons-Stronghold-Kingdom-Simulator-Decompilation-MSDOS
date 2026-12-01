; reconstructed from STRONG.EXE flat seg 5236 (1735 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 8]
    cmp word [bp + 6], 4
    jne short L_0019
    cmp si, word [0x9264]
    jb short L_0019
    cmp si, word [0x9262]
    jb short L_0034
L_0019:
    call 0x12a6:0x0057   ; [reloc]
    push si
    push ds
    push 0x61b1
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12a6:0x0057   ; [reloc]
    mov al, 1
    jmp short L_0036
L_0034:
    mov al, 0
L_0036:
    pop si
    pop bp
    retf
L_0039:
    push bp
    TRR 0x8b, bp, sp
    push si
    jmp short L_00a0
L_003f:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp + 0xc], dx
    mov word [bp + 0xa], ax
    cmp word [bp + 0x10], 0
    jb short L_007b
    ja short L_0076
    cmp word [bp + 0xe], 0xff00
    jbe short L_007b
L_0076:
    mov si, 0xff00
    jmp short L_007e
L_007b:
    mov si, word [bp + 0xe]
L_007e:
    push si
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    add word [bp + 6], si
    add word [bp + 0xa], si
    sub word [bp + 0xe], si
    sbb word [bp + 0x10], 0
L_00a0:
    cmp word [bp + 0x10], 0
    ja short L_003f
    jne short L_00ae
    cmp word [bp + 0xe], 0
    ja short L_003f
L_00ae:
    pop si
    pop bp
    retf
L_00b1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    call 0x0000:0x1412   ; [reloc]
    sub ax, strict word 4
    sbb dx, 0
    push dx
    push ax
    call 0x0000:0x1842   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, word [bp - 2]
    mov word [bp - 6], ax
    mov ax, word [bp - 2]
    inc ax
    mov word [0x9264], ax
    mov es, word [bp - 6]
    mov ax, word [es:0]
    dec ax
    mov es, word [0x9264]
    mov word [es:0], ax
    mov es, word [0x9264]
    mov word [es:2], 0
    mov es, word [0x9264]
    mov ax, word [0x9264]
    mov word [es:8], ax
    mov es, word [0x9264]
    mov ax, word [0x9264]
    add ax, word [es:0]
    mov word [0x9262], ax
    mov ax, word [0x9262]
    mov word [0x9266], ax
    mov byte [0x61b0], 1
    leave
    retf
L_0121:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov si, word [bp + 6]
    TRR 0x0b, si, si
    jne short L_0136
    mov ax, word [0x9264]
    jmp near L_01b5
L_0136:
    mov es, si
    TRR 0x8b, ax, si
    add ax, word [es:0]
    TRR 0x8b, di, ax
    cmp di, word [0x9262]
    jne short L_014b
    TRR 0x33, ax, ax
    jmp short L_01b5
L_014b:
    cmp di, word [0x9264]
    jb short L_0157
    cmp di, word [0x9262]
    jbe short L_01b3
L_0157:
    push di
    mov es, si
    push word [es:0]
    push si
    push ds
    push 0x61c3
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
    call 0x12a6:0x0057   ; [reloc]
    mov word [bp - 2], si
    mov es, word [bp - 2]
    mov ax, word [es:0]
    mov word [bp - 4], ax
    mov es, word [bp - 2]
    mov ax, word [es:2]
    mov word [bp - 6], ax
    mov es, word [bp - 2]
    mov ax, word [es:8]
    mov word [bp - 8], ax
    push word [bp - 8]
    push word [bp - 6]
    push word [bp - 4]
    push word [bp - 2]
    push ds
    push 0x61d0
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xc
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x33, ax, ax
    jmp short L_01b5
L_01b3:
    TRR 0x8b, ax, di
L_01b5:
    pop di
    pop si
    leave
    retf
L_01b9:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    push di
    push cs
    call L_0121
    add sp, 2
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    je short L_01e9
    mov es, si
    cmp word [es:2], 0
    jne short L_01e2
    mov es, si
    mov word [es:8], di
    jmp short L_01e9
L_01e2:
    mov es, si
    mov word [es:2], di
L_01e9:
    pop di
    pop si
    pop bp
    retf
L_01ed:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    add ax, strict word 0x13
    adc dx, 0
    mov cl, 4
    call 0x0000:0x0a93   ; [reloc]
    TRR 0x8b, di, ax
    TRR 0x33, si, si
L_020c:
    push si
    push cs
    call L_0121
    add sp, 2
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jne short L_0221
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp near L_02a0
L_0221:
    cmp si, word [0x9266]
    jb short L_022d
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_02a0
L_022d:
    mov es, si
    mov ax, word [es:2]
    mov word [bp - 4], ax
    mov es, si
    mov ax, word [es:0]
    mov word [bp - 2], ax
    cmp word [bp - 4], 0
    jne short L_020c
    cmp di, word [bp - 2]
    ja short L_020c
    mov es, si
    mov word [es:0], di
    mov es, si
    mov ax, word [es:8]
    mov es, si
    mov word [es:2], ax
    cmp di, word [bp - 2]
    jae short L_0296
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov dx, word [bp - 2]
    TRR 0x2b, dx, di
    mov es, ax
    mov word [es:0], dx
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:2], 0
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:8], si
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    push ax
    push cs
    call L_01b9
    add sp, 2
L_0296:
    TRR 0x8b, dx, si
    mov ax, 4
    jmp short L_02a0
    db 0xe9,0x6c,0xff
L_02a0:
    pop di
    pop si
    leave
    retf
L_02a4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 4
    TRR 0x0a, al, al
    je short L_02c4
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp near L_04e8
L_02c4:
    mov dx, word [bp + 0xc]
    mov ax, word [bp + 0xa]
    add ax, strict word 0x13
    adc dx, 0
    mov cl, 4
    call 0x0000:0x0a93   ; [reloc]
    TRR 0x8b, di, ax
    mov ax, word [bp + 8]
    mov word [bp - 8], ax
    mov es, word [bp - 8]
    mov ax, word [es:0]
    mov word [bp - 0xa], ax
    cmp di, word [bp - 0xa]
    jne short L_02f7
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_04e8
L_02f7:
    cmp di, word [bp - 0xa]
    jae short L_0378
    mov ax, word [bp - 8]
    add ax, word [bp - 0xa]
    mov es, ax
    cmp word [es:2], 0
    jne short L_032c
    mov ax, word [bp - 8]
    add ax, word [bp - 0xa]
    mov dx, word [bp - 0xa]
    TRR 0x2b, dx, di
    mov es, ax
    add dx, word [es:0]
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:0], dx
    jmp short L_033d
L_032c:
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov dx, word [bp - 0xa]
    TRR 0x2b, dx, di
    mov es, ax
    mov word [es:0], dx
L_033d:
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:2], 0
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov dx, word [bp - 8]
    mov es, ax
    mov word [es:8], dx
    mov es, word [bp - 8]
    mov word [es:0], di
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    push ax
    push cs
    call L_01b9
    add sp, 2
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_04e8
L_0378:
    mov ax, word [bp - 8]
    add ax, word [bp - 0xa]
    mov es, ax
    mov ax, word [es:0]
    mov word [bp - 0xc], ax
    mov ax, word [bp - 8]
    add ax, word [bp - 0xa]
    mov es, ax
    cmp word [es:2], 0
    jne short L_0406
    mov ax, word [bp - 0xa]
    add ax, word [bp - 0xc]
    TRR 0x3b, ax, di
    jb short L_0406
    mov es, word [bp - 8]
    mov word [es:0], di
    mov ax, word [bp - 0xa]
    add ax, word [bp - 0xc]
    TRR 0x3b, ax, di
    jbe short L_03f3
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov dx, word [bp - 0xa]
    add dx, word [bp - 0xc]
    TRR 0x2b, dx, di
    mov es, ax
    mov word [es:0], dx
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:2], 0
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    mov dx, word [bp - 8]
    mov es, ax
    mov word [es:8], dx
    mov ax, word [bp - 8]
    TRR 0x03, ax, di
    push ax
    push cs
    call L_01b9
    add sp, 2
    jmp short L_03fd
L_03f3:
    push word [bp - 8]
    push cs
    call L_01b9
    add sp, 2
L_03fd:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_04e8
L_0406:
    TRR 0x33, si, si
L_0408:
    push si
    push cs
    call L_0121
    add sp, 2
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jne short L_041d
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp near L_04e8
L_041d:
    cmp si, word [0x9266]
    jb short L_042a
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp near L_04e8
L_042a:
    mov es, si
    mov ax, word [es:2]
    mov word [bp - 6], ax
    mov es, si
    mov ax, word [es:0]
    mov word [bp - 4], ax
    cmp word [bp - 6], 0
    jne short L_0408
    cmp di, word [bp - 4]
    ja short L_0408
    mov es, si
    mov word [es:0], di
    mov es, si
    mov ax, word [es:8]
    mov es, si
    mov word [es:2], ax
    cmp di, word [bp - 4]
    jae short L_0495
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov dx, word [bp - 4]
    TRR 0x2b, dx, di
    mov es, ax
    mov word [es:0], dx
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:2], 0
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov es, ax
    mov word [es:8], si
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    push ax
    push cs
    call L_01b9
    add sp, 2
    jmp short L_049d
L_0495:
    push si
    push cs
    call L_01b9
    add sp, 2
L_049d:
    cmp word [bp - 0xa], di
    jae short L_04a7
    mov ax, word [bp - 0xa]
    jmp short L_04a9
L_04a7:
    TRR 0x8b, ax, di
L_04a9:
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    TRR 0x33, dx, dx
    mov cl, 4
    call 0x0000:0x0a72   ; [reloc]
    add ax, strict word 0xfffc
    adc dx, -1
    push dx
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push si
    push 4
    push cs
    call L_0039
    add sp, 0xc
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_0600
    add sp, 4
    TRR 0x8b, dx, si
    mov ax, 4
    jmp short L_04e8
    db 0xe9,0x20,0xff
L_04e8:
    pop di
    pop si
    leave
    retf
L_04ec:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    add ax, strict word 0x13
    adc dx, 0
    mov cl, 4
    call 0x0000:0x0a93   ; [reloc]
    mov word [bp - 2], ax
    TRR 0x33, si, si
    TRR 0x33, di, di
L_050e:
    push si
    push cs
    call L_0121
    add sp, 2
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    je short L_0542
    mov es, si
    mov ax, word [es:2]
    mov word [bp - 6], ax
    mov es, si
    mov ax, word [es:0]
    mov word [bp - 8], ax
    cmp word [bp - 6], 0
    jne short L_050e
    mov ax, word [bp - 2]
    cmp ax, word [bp - 8]
    ja short L_050e
    TRR 0x8b, di, si
    jmp short L_050e
    db 0xeb,0xcc
L_0542:
    TRR 0x0b, di, di
    jne short L_054c
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_05a6
L_054c:
    mov es, di
    mov ax, word [es:0]
    mov word [bp - 4], ax
    mov es, di
    mov ax, word [es:8]
    mov word [bp - 0xa], ax
    mov ax, word [bp - 2]
    cmp ax, word [bp - 4]
    jae short L_057d
    mov es, di
    mov ax, word [bp - 4]
    sub ax, word [bp - 2]
    mov word [es:0], ax
    mov word [bp - 0xa], di
    mov ax, word [bp - 4]
    sub ax, word [bp - 2]
    TRR 0x03, di, ax
L_057d:
    mov es, di
    mov ax, word [bp - 2]
    mov word [es:0], ax
    mov es, di
    mov ax, word [bp - 0xa]
    mov word [es:2], ax
    push di
    push cs
    call L_01b9
    add sp, 2
    cmp di, word [0x9266]
    jae short L_05a1
    mov word [0x9266], di
L_05a1:
    TRR 0x8b, dx, di
    mov ax, 4
L_05a6:
    pop di
    pop si
    leave
    retf
L_05aa:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    TRR 0x33, si, si
L_05b4:
    push si
    push cs
    call L_0121
    add sp, 2
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    je short L_05fc
    mov es, si
    mov ax, word [es:0]
    mov word [bp - 2], ax
    mov es, si
    mov di, word [es:2]
    mov es, si
    mov ax, word [es:8]
    mov word [bp - 4], ax
    TRR 0x0b, di, di
    jne short L_05b4
    push word [bp - 4]
    push di
    push word [bp - 2]
    push si
    push ds
    push 0x61d9
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xc
    call 0x12a6:0x0057   ; [reloc]
    jmp short L_05b4
    db 0xeb,0xb8
L_05fc:
    pop di
    pop si
    leave
    retf
L_0600:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 4
    TRR 0x0a, al, al
    je short L_061c
    jmp near L_06c3
L_061c:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, si, dx
    mov es, si
    mov di, word [es:0]
    mov es, si
    mov ax, word [es:2]
    mov word [bp - 2], ax
    cmp word [bp - 2], 0
    jne short L_065b
    push word [bp + 8]
    push word [bp + 6]
    push ds
    push 0x61ec
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
    call 0x12a6:0x0057   ; [reloc]
    jmp short L_06c3
L_065b:
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, word [0x9262]
    jae short L_067e
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov es, ax
    cmp word [es:2], 0
    jne short L_067e
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    mov es, ax
    add di, word [es:0]
L_067e:
    cmp word [bp - 2], si
    je short L_06a2
    mov es, word [bp - 2]
    cmp word [es:2], 0
    jne short L_06a2
    mov es, word [bp - 2]
    add di, word [es:0]
    mov si, word [bp - 2]
    mov es, si
    mov ax, word [es:8]
    mov word [bp - 2], ax
L_06a2:
    mov es, si
    mov ax, word [bp - 2]
    mov word [es:8], ax
    mov es, si
    mov word [es:2], 0
    mov es, si
    mov word [es:0], di
    push si
    push cs
    call L_01b9
    add sp, 2
L_06c3:
    pop di
    pop si
    leave
    retf
