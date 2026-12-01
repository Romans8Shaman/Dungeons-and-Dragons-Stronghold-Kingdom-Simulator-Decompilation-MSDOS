; reconstructed from STRONG.EXE flat seg 3247 (12152 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x26
    push si
    push di
    cmp word [0x9088], 0x4f
    jae short L_0036
    mov ax, word [0x9088]
    inc word [0x9088]
    mov dx, 0xb0
    imul dx
    mov dx, word [0x908a]
    TRR 0x03, dx, ax
    push word [0x908c]
    push dx
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 0x24], dx
    mov word [bp - 0x26], ax
    jmp short L_0040
L_0036:
    push 0x36
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0040:
    push 0
    push 0xb0
    push word [bp - 0x24]
    push word [bp - 0x26]
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    jmp near L_039a
L_0058:
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0071
    jmp near L_03a2
L_0071:
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    mov word [bp - 0x1a], ax
    mov ax, word [bp - 0x1a]
    shl ax, 2
    mov dx, word [bp - 0x24]
    mov bx, word [bp - 0x26]
    TRR 0x03, bx, ax
    add bx, 0x58
    mov word [bp - 0x20], dx
    mov word [bp - 0x22], bx
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    mov dx, word [bp + 0xc]
    mov bx, word [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [bp - 0x1a]
    shl ax, 2
    mov es, word [bp - 0x24]
    push dx
    push bx
    mov bx, word [bp - 0x26]
    TRR 0x03, bx, ax
    pop ax
    pop dx
    mov word [es:bx + 2], dx
    mov word [es:bx], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 1]
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 3]
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 5]
    mov word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 7]
    mov word [bp - 8], ax
    mov ax, word [bp - 8]
    sub ax, word [bp - 4]
    mov word [bp - 0xc], ax
    cmp word [bp - 0xc], 0
    jge short L_0129
    push 0x33
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0129:
    mov word [bp - 0xe], 0
    mov word [bp - 0x10], 0
    mov word [bp - 0x12], 0
    jmp near L_036b
L_013b:
    push 0x15
    push word [bp - 8]
    push word [bp - 6]
    push word [bp - 4]
    push word [bp - 2]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12d3:0x0039   ; [reloc]
    add sp, 0xe
    mov word [bp - 0x1c], dx
    mov word [bp - 0x1e], ax
    les bx, [bp - 0x1e]
    mov byte [es:bx + 6], 2
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xb]
    les bx, [bp - 0x1e]
    mov word [es:bx + 7], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xd]
    les bx, [bp - 0x1e]
    mov word [es:bx + 9], ax
    les bx, [bp - 0x22]
    mov ax, word [bp - 0x1c]
    mov dx, word [bp - 0x1e]
    mov word [es:bx + 2], ax
    mov word [es:bx], dx
    mov ax, word [bp - 0x1c]
    mov dx, word [bp - 0x1e]
    inc dx
    mov word [bp - 0x20], ax
    mov word [bp - 0x22], dx
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x1c], 1
    jne short L_01c6
    jmp near L_0280
L_01c6:
    mov ax, word [bp - 8]
    mov dx, 0x140
    imul dx
    add ax, 0x140
    mov word [bp - 0xa], ax
    cmp word [bp - 0x12], 0
    jne short L_0236
    TRR 0x33, di, di
    mov ax, word [bp - 2]
    mov word [bp - 0x18], ax
    jmp short L_0220
L_01e4:
    mov ax, word [bp - 6]
    add ax, word [bp - 0xa]
    cmp ax, word [bp - 0x18]
    jae short L_01f9
    push 9
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_01f9:
    mov ax, word [bp - 0x18]
    add ax, word [bp - 0xa]
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    cmp byte [es:bx], 0xfe
    jne short L_021d
    TRR 0x0b, di, di
    jne short L_0216
    mov ax, word [bp - 0x18]
    mov word [bp - 0x14], ax
    jmp short L_021c
L_0216:
    mov ax, word [bp - 0x18]
    mov word [bp - 0x16], ax
L_021c:
    inc di
L_021d:
    inc word [bp - 0x18]
L_0220:
    cmp di, 2
    jb short L_01e4
    mov ax, word [bp - 0x1c]
    mov dx, word [bp - 0x1e]
    add dx, 5
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    jmp short L_0297
L_0236:
    TRR 0x33, di, di
    mov ax, word [bp - 2]
    mov word [bp - 0x18], ax
    jmp short L_0258
L_0240:
    mov ax, word [bp - 6]
    add ax, word [bp - 0xa]
    cmp ax, word [bp - 0x18]
    jae short L_0255
    push 9
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0255:
    inc word [bp - 0x18]
L_0258:
    mov ax, word [bp - 0x18]
    add ax, word [bp - 0xa]
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    cmp byte [es:bx], 0xfe
    jne short L_0240
    les bx, [bp - 0x1e]
    mov al, byte [bp - 0x16]
    sub al, byte [bp - 0x18]
    mov byte [es:bx + 5], al
    mov ax, word [bp - 0x18]
    mov word [bp - 0x16], ax
    jmp short L_0297
    db 0xeb,0x17
L_0280:
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    les bx, [bp - 0x1e]
    mov byte [es:bx + 5], al
L_0297:
    les bx, [bp - 0x1e]
    mov byte [es:bx], 4
    les bx, [bp - 0x1e]
    mov word [es:bx + 3], 0
    mov word [es:bx + 1], 0
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa]
    mov ah, 0
    add word [bp - 4], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa]
    mov ah, 0
    add word [bp - 8], ax
    cmp word [bp - 8], 0xc8
    jae short L_02e1
    jmp near L_0368
L_02e1:
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xa]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 3]
    cwd
    pop bx
    idiv bx
    mov word [bp - 4], dx
    mov ax, word [bp - 4]
    add ax, word [bp - 0xc]
    mov word [bp - 8], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 9]
    mov ah, 0
    add word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 9]
    mov ah, 0
    add word [bp - 6], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 9]
    mov ah, 0
    add word [bp - 0x14], ax
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 9]
    mov ah, 0
    add word [bp - 0x16], ax
L_0368:
    inc word [bp - 0x12]
L_036b:
    TRR 0x8b, ax, si
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    cmp ax, word [bp - 0x12]
    jbe short L_0385
    jmp near L_013b
L_0385:
    mov ax, word [bp - 0x10]
    or ax, word [bp - 0xe]
    je short L_0399
    mov al, byte [bp - 0x16]
    sub al, byte [bp - 0x14]
    les bx, [bp - 0x10]
    mov byte [es:bx], al
L_0399:
    inc si
L_039a:
    cmp si, word [bp + 0xe]
    jae short L_03a2
    jmp near L_0058
L_03a2:
    mov dx, word [bp - 0x24]
    mov ax, word [bp - 0x26]
    pop di
    pop si
    leave
    retf
L_03ac:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    mov si, word [bp + 0xc]
    mov al, byte [bp + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03d1
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x134c:0x008e   ; [reloc]
    add sp, 6
    jmp near L_045f
L_03d1:
    push 0
    push 0
    push word [bp + 6]
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push 0
    push 0xff
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12a6:0x010b   ; [reloc]
    add sp, 8
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    les bx, [bp - 8]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    push cs
    call L_0000
    add sp, 0xa
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    les bx, [bp - 8]
    push word [es:bx + 0x306]
    push word [es:bx + 0x304]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push word [bp - 6]
    push word [bp - 8]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp - 2]
    push word [bp - 4]
    nop
    push cs
    call L_1cae
    add sp, 0xa
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
L_045f:
    pop si
    leave
    retf
L_0462:
    push bp
    TRR 0x8b, bp, sp
    push 0
    push 0x3650
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [0x908c], dx
    mov word [0x908a], ax
    pop bp
    retf
L_047b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov word [0x9088], 0
    mov al, byte [bp + 6]
    push ax
    push 9
    push 0x95d   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push 0x25
    push cs
    call L_03ac
    add sp, 0xa
    mov word [0x9094], dx
    mov word [0x9092], ax
    TRR 0x33, si, si
    jmp near L_0af9
L_04aa:
    mov al, byte [bp + 6]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d8]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2700]
    push word [es:bx + 0x26fe]
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2702]
    push cs
    call L_03ac
    add sp, 0xa
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x26db], ax
    pop ax
    mov word [es:bx + 0x26d9], ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x2704], 0
    je short L_0592
    mov al, byte [bp + 6]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d8]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2700]
    push word [es:bx + 0x26fe]
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2704]
    push cs
    call L_03ac
    add sp, 0xa
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x26df], ax
    pop ax
    mov word [es:bx + 0x26dd], ax
    jmp short L_05c6
L_0592:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x26db]
    mov dx, word [es:bx + 0x26d9]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x26df], dx
    mov word [es:bx + 0x26dd], ax
L_05c6:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x2706], 0
    je short L_0646
    mov al, byte [bp + 6]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d8]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2700]
    push word [es:bx + 0x26fe]
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2706]
    push cs
    call L_03ac
    add sp, 0xa
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x26e3], ax
    pop ax
    mov word [es:bx + 0x26e1], ax
    jmp short L_067a
L_0646:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x26df]
    mov dx, word [es:bx + 0x26dd]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x26e3], dx
    mov word [es:bx + 0x26e1], ax
L_067a:
    TRR 0x33, di, di
    jmp near L_0755
L_067f:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 1
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x2708], 0
    je short L_0712
    mov al, byte [bp + 6]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d8]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2700]
    push word [es:bx + 0x26fe]
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 1
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x2708]
    push cs
    call L_03ac
    add sp, 0xa
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x26e7], ax
    pop ax
    mov word [es:bx + 0x26e5], ax
    jmp short L_0754
L_0712:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x26db]
    mov dx, word [es:bx + 0x26d9]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x26e7], dx
    mov word [es:bx + 0x26e5], ax
L_0754:
    inc di
L_0755:
    cmp di, 2
    jg short L_075d
    jmp near L_067f
L_075d:
    TRR 0x33, di, di
    jmp near L_08a8
L_0762:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 1
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x272a], 0
    jne short L_0781
    jmp near L_08a7
L_0781:
    cmp byte [bp + 6], 0
    jne short L_078a
    jmp near L_0857
L_078a:
    push 0
    push 0
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 1
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x272a]
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0061   ; [reloc]
    add sp, 4
    push 0
    push 0
    push 0x67
    push 0x72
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
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x2738], ax
    pop ax
    mov word [es:bx + 0x2736], ax
    push 0
    push 0x300
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0034   ; [reloc]
    add sp, 8
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x2750], ax
    pop ax
    mov word [es:bx + 0x274e], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_08a7
L_0857:
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x2738], ax
    pop ax
    mov word [es:bx + 0x2736], ax
    call 0x13ed:0x0020   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x2750], ax
    pop ax
    mov word [es:bx + 0x274e], ax
L_08a7:
    inc di
L_08a8:
    cmp di, 6
    jge short L_08b0
    jmp near L_0762
L_08b0:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x273a]
    or ax, word [es:bx + 0x273c]
    je short L_08cd
    jmp near L_094f
L_08cd:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2736]
    or ax, word [es:bx + 0x2738]
    je short L_094f
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2738]
    mov dx, word [es:bx + 0x2736]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x273c], dx
    mov word [es:bx + 0x273a], ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2750]
    mov dx, word [es:bx + 0x274e]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x2754], dx
    mov word [es:bx + 0x2752], ax
L_094f:
    mov di, 2
    jmp near L_0af0
L_0955:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x273a]
    or ax, word [es:bx + 0x273c]
    je short L_0979
    jmp near L_0a21
L_0979:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2732]
    or ax, word [es:bx + 0x2734]
    jne short L_099d
    jmp near L_0a21
L_099d:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2734]
    mov dx, word [es:bx + 0x2732]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x273c], dx
    mov word [es:bx + 0x273a], ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x274c]
    mov dx, word [es:bx + 0x274a]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x2754], dx
    mov word [es:bx + 0x2752], ax
L_0a21:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2736]
    or ax, word [es:bx + 0x2738]
    je short L_0a45
    jmp near L_0aed
L_0a45:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x272e]
    or ax, word [es:bx + 0x2730]
    jne short L_0a69
    jmp near L_0aed
L_0a69:
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2730]
    mov dx, word [es:bx + 0x272e]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x2738], dx
    mov word [es:bx + 0x2736], ax
    TRR 0x8b, ax, si
    mov dx, 0x95
    imul dx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x2748]
    mov dx, word [es:bx + 0x2746]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x95
    push dx
    imul bx
    TRR 0x8b, dx, di
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x2750], dx
    mov word [es:bx + 0x274e], ax
L_0aed:
    add di, 2
L_0af0:
    cmp di, 6
    jge short L_0af8
    jmp near L_0955
L_0af8:
    inc si
L_0af9:
    cmp si, 0x2a
    jge short L_0b01
    jmp near L_04aa
L_0b01:
    pop di
    pop si
    leave
    retf
L_0b05:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x9096]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b48
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ffe], 0
    push 0
    push 0x41a
    push 0x726   ; [reloc]
    push 0x8fa
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    push 0
    push 0x41a
    push 0x726   ; [reloc]
    push 0x4e0
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
L_0b48:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7eb], 1
    pop bp
    retf
L_0b55:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, word [bp + 6]
    shr ax, 1
    TRR 0x8b, di, ax
    cmp di, 0x69
    jae short L_0b84
    TRR 0x33, si, si
    jmp short L_0b7f
L_0b6a:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov byte [es:bx + di + 0x8fa], 0xff
    inc si
L_0b7f:
    cmp si, 0xa
    jb short L_0b6a
L_0b84:
    pop di
    pop si
    pop bp
    retf
L_0b88:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_0ba5
L_0b90:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x2d,0x00,0x00   ; mov byte ptr es:[bx + 0x2d], 0
    inc si
L_0ba5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_0b90
    pop si
    pop bp
    retf
L_0bb7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x4b8
    push si
    push di
    push cs
    call L_0b88
    mov word [bp - 4], 0
    mov word [bp - 2], 0
    jmp short L_0c45
L_0bd0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    ja short L_0c42
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    jb short L_0c42
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_0c42
    mov bx, word [bp - 4]
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    mov word [ss:bx], ax
    inc word [bp - 4]
L_0c42:
    inc word [bp - 2]
L_0c45:
    mov ax, word [bp - 2]
    cmp ax, word [0x9097]
    jb short L_0bd0
    TRR 0x33, di, di
    TRR 0x33, si, si
    jmp near L_0db3
    db 0xeb,0x01
L_0c57:
    inc di
L_0c58:
    cmp di, word [bp - 4]
    jge short L_0c92
    TRR 0x8b, bx, di
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x26d6], 1
    jne short L_0c57
    jmp short L_0c92
L_0c91:
    inc si
L_0c92:
    cmp si, word [bp - 4]
    jge short L_0cc9
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x26d6], 0
    jne short L_0c91
L_0cc9:
    cmp di, word [bp - 4]
    jge short L_0cfa
    TRR 0x8b, bx, di
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    add ax, strict word 0xf
    mov bx, 0x10
    cwd
    idiv bx
    mov word [bp - 6], ax
    jmp short L_0cff
L_0cfa:
    mov word [bp - 6], 0
L_0cff:
    cmp si, word [bp - 4]
    jge short L_0d30
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    add ax, strict word 0xf
    mov bx, 0x10
    cwd
    idiv bx
    mov word [bp - 8], ax
    jmp short L_0d9b
L_0d30:
    mov word [bp - 8], 0
    jmp short L_0d9b
    db 0xeb,0x62
L_0d39:
    cmp word [bp - 6], 0
    je short L_0d6a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x9096]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    push ax
    push 0
    TRR 0x8b, bx, di
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    push word [ss:bx]
    nop
    push cs
    call L_2301
    add sp, 6
    dec word [bp - 6]
L_0d6a:
    cmp word [bp - 8], 0
    je short L_0d9b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x9096]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    push ax
    push 0
    TRR 0x8b, bx, si
    shl bx, 1
    lea ax, [bp - 0x4b8]
    TRR 0x03, bx, ax
    push word [ss:bx]
    nop
    push cs
    call L_2301
    add sp, 6
    dec word [bp - 8]
L_0d9b:
    cmp word [bp - 6], 0
    jne short L_0d39
    cmp word [bp - 8], 0
    jne short L_0d39
    cmp di, word [bp - 4]
    jge short L_0dad
    inc di
L_0dad:
    cmp si, word [bp - 4]
    jge short L_0db3
    inc si
L_0db3:
    cmp si, word [bp - 4]
    jge short L_0dbb
    jmp near L_0c58
L_0dbb:
    cmp di, word [bp - 4]
    jge short L_0dc3
    jmp near L_0c58
L_0dc3:
    mov word [bp - 2], 0
    jmp short L_0df8
L_0dca:
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2d,0x00   ; mov al, byte ptr es:[bx + 0x2d]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0df5
    push 0
    mov ax, word [bp - 2]
    dec word [bp - 2]
    push ax
    call 0x13d5:0x004d   ; [reloc]
    add sp, 4
L_0df5:
    inc word [bp - 2]
L_0df8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 2]
    jg short L_0dca
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 1
    pop di
    pop si
    leave
    retf
L_0e17:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov di, word [bp + 6]
    cmp byte [0x9096], 0
    je short L_0e91
    TRR 0x33, si, si
    jmp short L_0e82
L_0e2d:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], di
    jne short L_0e81
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x24,0x00,0x02   ; cmp byte ptr es:[bx + 0x24], 2
    je short L_0e81
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x24,0x00,0x02   ; mov byte ptr es:[bx + 0x24], 2
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x06,0x00,0x00,0x00   ; mov word ptr es:[bx + 6], 0
L_0e81:
    inc si
L_0e82:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    ja short L_0e2d
L_0e91:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 8]
    mov word [bp - 2], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xa]
    mov word [bp - 4], ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 5], al
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 6], al
    mov ax, word [0x9097]
    dec ax
    TRR 0x3b, ax, di
    jbe short L_0f35
    mov ax, word [0x9097]
    dec ax
    TRR 0x2b, ax, di
    mov dx, 0x37
    imul dx
    push ax
    TRR 0x8b, ax, di
    inc ax
    mov dx, 0x37
    imul dx
    mov dx, word [0x908e]
    TRR 0x03, dx, ax
    push word [0x9090]
    push dx
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, word [0x908e]
    TRR 0x03, dx, ax
    push word [0x9090]
    push dx
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_0f35:
    cmp byte [0x9096], 0
    je short L_0fb6
    TRR 0x33, si, si
    jmp short L_0fa7
L_0f40:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], di
    jbe short L_0fa6
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0x8f,0x1b,0x00   ; dec word ptr es:[bx + 0x1b]
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    mov dx, 0x37
    imul dx
    mov dx, word [0x9090]
    mov bx, word [0x908e]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    mov cx, 0x34
    push dx
    imul cx
    mov dx, 0x726   ; [reloc]
    push bx
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    db 0x26,0x89,0x97,0x19,0x00   ; mov word ptr es:[bx + 0x19], dx
    db 0x26,0x89,0x87,0x17,0x00   ; mov word ptr es:[bx + 0x17], ax
L_0fa6:
    inc si
L_0fa7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    ja short L_0f40
L_0fb6:
    dec word [0x9097]
    mov al, byte [bp - 5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0fe7
    cmp word [bp - 2], 0
    jne short L_0fcf
    cmp word [bp - 4], 0
    je short L_0fe7
L_0fcf:
    push 0
    push 0
    mov al, byte [bp - 6]
    mov ah, 0
    push ax
    push word [bp - 4]
    push word [bp - 2]
    call 0x1315:0x00a2   ; [reloc]
    add sp, 0xa
L_0fe7:
    call 0x1315:0x007f   ; [reloc]
    pop di
    pop si
    leave
    retf
L_0ff0:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp near L_1094
L_1008:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    test byte [es:bx + 0x33], 2
    je short L_1093
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 6]
    cmp ax, word [bp + 8]
    jne short L_1093
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 4]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x3b, ax, di
    jne short L_1093
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x1a], 0xff
    je short L_1093
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1093
    mov al, 1
    jmp short L_109f
L_1093:
    inc si
L_1094:
    cmp si, word [0x9097]
    jae short L_109d
    jmp near L_1008
L_109d:
    mov al, 0
L_109f:
    pop di
    pop si
    pop bp
    retf
L_10a3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov si, word [bp + 0xa]
    mov di, word [bp + 0xc]
    cmp word [0x9097], 0x258
    jbe short L_10c3
    push 0x26
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_10c3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x648e], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x9210], 2
    jb short L_10f8
    cmp word [0x9097], 0x258
    jb short L_1111
    nop
    push cs
    call L_2d75
    push ax
    push cs
    call L_0e17
    add sp, 2
    dec word [0x9097]
    jmp short L_1111
    db 0xeb,0x19
L_10f8:
    cmp word [0x9097], 0x21c
    jb short L_1111
    nop
    push cs
    call L_2d75
    push ax
    push cs
    call L_0e17
    add sp, 2
    dec word [0x9097]
L_1111:
    push 0
    push 0x37
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    mov dx, word [0x908e]
    TRR 0x03, dx, ax
    push word [0x9090]
    push dx
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 4], si
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 6], di
    cmp si, word [bp + 6]
    jne short L_1188
    cmp di, word [bp + 8]
    jne short L_1188
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], 0
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 0xa], 0
    jmp short L_11ac
L_1188:
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 8], si
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 0xa], di
L_11ac:
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 6]
    mov word [es:bx], ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    mov word [es:bx + 2], ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0xc], 0xff
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [bp + 0xe]
    mov byte [es:bx + 0xd], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 0x12], 0
    mov word [es:bx + 0x10], 0x64
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 0x14], 0
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [bp + 0x10]
    mov byte [es:bx + 0xe], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [bp + 0x12]
    mov byte [es:bx + 0x1a], al
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x31], al
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x32], al
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x2f], 0xff
    je short L_1327
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    mov ah, 0
    push ax
    push 4
    mov al, byte [bp + 0x12]
    push ax
    call 0x12ff:0x003e   ; [reloc]
    add sp, 4
    cbw
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 4], dx
    cmp word [bp - 4], 0
    jg short L_12fd
    mov word [bp - 4], 1
L_12fd:
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [bp - 4]
    mov byte [es:bx + 0x31], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [bp - 4]
    mov byte [es:bx + 0x32], al
L_1327:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1369
    push di
    push si
    push cs
    call L_0ff0
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1386
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x33], 2
    jmp short L_1386
    db 0xeb,0x1d
L_1369:
    cmp si, word [bp + 6]
    jne short L_1386
    cmp di, word [bp + 8]
    jne short L_1386
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov byte [es:bx + 0x33], 2
L_1386:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 0x1000
    jne short L_13fc
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 0x2000
    je short L_13cf
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    or word [es:bx + 0x16], 1
    jmp short L_13fc
L_13cf:
    push 0
    push 0x8000
    call 0x0000:0x0ce1   ; [reloc]
    cwd
    shl ax, 1
    rcl dx, 1
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x0b, ax, ax
    jne short L_13fc
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    or word [es:bx + 0x16], 1
L_13fc:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2719]
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0xf], al
    mov al, byte [bp + 0x12]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    test byte [es:bx + 0x5d], 0x10
    jne short L_1444
    jmp near L_151b
L_1444:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x2719], 5
    jb short L_1460
    jmp near L_151b
L_1460:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_147c
    jmp near L_151b
L_147c:
    jmp near L_1503
L_147f:
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    mov dx, word [0x908e]
    TRR 0x03, dx, ax
    push word [0x9090]
    push dx
    nop
    push cs
    call L_25dd
    add sp, 4
    mov ah, 0
    mov word [bp - 4], ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x31]
    add al, byte [bp - 4]
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x31], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x32]
    add al, byte [bp - 4]
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0x32], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    inc byte [es:bx + 0xf]
L_1503:
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0xf], 5
    jae short L_151b
    jmp near L_147f
L_151b:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_1578
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    shl ax, 2
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    push ax
    mov ax, word [0x9097]
    mov bx, 0x37
    push dx
    imul bx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    pop dx
    mov word [es:bx + 0x12], dx
    mov word [es:bx + 0x10], ax
    jmp short L_15d9
L_1578:
    mov al, byte [bp + 0xe]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271c]
    mov ah, 0
    mov dx, 0x94
    imul dx
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    shl ax, 2
    pop bx
    TRR 0x03, bx, ax
    mov ax, 0x11b1   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    push ax
    mov ax, word [0x9097]
    mov bx, 0x37
    push dx
    imul bx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    pop dx
    mov word [es:bx + 0x12], dx
    mov word [es:bx + 0x10], ax
L_15d9:
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x10]
    or ax, word [es:bx + 0x12]
    jne short L_160b
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 0x12], 0
    mov word [es:bx + 0x10], 0x64
L_160b:
    mov ax, word [0x9097]
    mov word [bp - 2], ax
    inc word [0x9097]
    call 0x1315:0x007f   ; [reloc]
    cmp byte [0x9096], 0
    je short L_168e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    ja short L_168e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    jb short L_168e
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_168e
    push 0
    push 0
    push word [bp - 2]
    nop
    push cs
    call L_2301
    add sp, 6
L_168e:
    mov ax, word [bp - 2]
    mov dx, 0x37
    imul dx
    mov dx, word [0x9090]
    push ax
    mov ax, word [0x908e]
    pop bx
    TRR 0x03, ax, bx
    pop di
    pop si
    leave
    retf
L_16a5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov di, word [bp + 6]
    cmp byte [bp + 0xa], 0xff
    jne short L_16b9
    jmp near L_1aaa
L_16b9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x648e], 1
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, word [0x9090]
    mov bx, word [0x908e]
    TRR 0x03, bx, ax
    mov word [bp - 4], dx
    mov word [bp - 6], bx
    les bx, [bp - 6]
    mov byte [es:bx + 0xc], 0xff
    les bx, [bp - 6]
    mov al, byte [bp + 8]
    mov byte [es:bx + 0xd], al
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2719]
    les bx, [bp - 6]
    mov byte [es:bx + 0xf], al
    les bx, [bp - 6]
    mov word [es:bx + 0x12], 0
    mov word [es:bx + 0x10], 0x64
    les bx, [bp - 6]
    mov word [es:bx + 0x14], 0
    les bx, [bp - 6]
    mov word [es:bx + 0x16], 0
    les bx, [bp - 6]
    mov al, byte [bp + 0xa]
    mov byte [es:bx + 0x1a], al
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    les bx, [bp - 6]
    mov byte [es:bx + 0x31], al
    mov al, byte [bp + 8]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    les bx, [bp - 6]
    mov byte [es:bx + 0x32], al
    push 0
    push 0x8000
    call 0x0000:0x0ce1   ; [reloc]
    cwd
    shl ax, 1
    rcl dx, 1
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    TRR 0x0b, ax, ax
    jne short L_1791
    les bx, [bp - 6]
    or word [es:bx + 0x16], 1
L_1791:
    call 0x1315:0x007f   ; [reloc]
    cmp byte [0x9096], 0
    jne short L_17a0
    jmp near L_1aaa
L_17a0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    jbe short L_17c3
    jmp near L_1aaa
L_17c3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    cmp ax, word [es:bx]
    jae short L_17e4
    jmp near L_1aaa
L_17e4:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    je short L_1804
    jmp near L_1aaa
L_1804:
    TRR 0x33, si, si
    jmp near L_1a98
L_1809:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], di
    je short L_1821
    jmp near L_1a97
L_1821:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0c,0x00,0xff   ; mov byte ptr es:[bx + 0xc], 0xff
    les bx, [bp - 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    add ax, 0x26d6
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x1f,0x00,0x5d,0x09   ; mov word ptr es:[bx + 0x1f], 0x95d [reloc]
    pop ax
    db 0x26,0x89,0x87,0x1d,0x00   ; mov word ptr es:[bx + 0x1d], ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 6]
    mov bl, byte [es:bx + 0x31]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x21,0x00   ; mov byte ptr es:[bx + 0x21], al
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 6]
    mov bl, byte [es:bx + 0x32]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x22,0x00   ; mov byte ptr es:[bx + 0x22], al
    les bx, [bp - 6]
    test word [es:bx + 0x16], 1
    je short L_18a7
    mov byte [bp - 1], 1
    jmp short L_18ab
L_18a7:
    mov byte [bp - 1], 0
L_18ab:
    les bx, [bp - 6]
    cmp byte [es:bx + 0xf], 0xa
    jb short L_18fd
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0xc
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    pop ax
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xd]
    mov dx, word [es:bx + 0xb]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x34
    push dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    db 0x26,0x89,0x97,0x15,0x00   ; mov word ptr es:[bx + 0x15], dx
    db 0x26,0x89,0x87,0x13,0x00   ; mov word ptr es:[bx + 0x13], ax
    jmp near L_1993
L_18fd:
    les bx, [bp - 6]
    cmp byte [es:bx + 0xf], 4
    jb short L_194e
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0xc
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    pop ax
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 9]
    mov dx, word [es:bx + 7]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x34
    push dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    db 0x26,0x89,0x97,0x15,0x00   ; mov word ptr es:[bx + 0x15], dx
    db 0x26,0x89,0x87,0x13,0x00   ; mov word ptr es:[bx + 0x13], ax
    jmp short L_1993
L_194e:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0xc
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    pop ax
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 5]
    mov dx, word [es:bx + 3]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0x34
    push dx
    imul bx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    db 0x26,0x89,0x97,0x15,0x00   ; mov word ptr es:[bx + 0x15], dx
    db 0x26,0x89,0x87,0x13,0x00   ; mov word ptr es:[bx + 0x13], ax
L_1993:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0xff   ; mov byte ptr es:[bx + 0xe], 0xff
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x2f,0x00   ; mov byte ptr es:[bx + 0x2f], al
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x13,0x00   ; les bx, ptr es:[bx + 0x13]
    mov ax, word [es:bx + 0x68]
    or ax, word [es:bx + 0x6a]
    je short L_1a2d
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x13,0x00   ; les bx, ptr es:[bx + 0x13]
    mov ax, word [es:bx + 0x58]
    or ax, word [es:bx + 0x5a]
    je short L_1a2d
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x11,0x00   ; mov byte ptr es:[bx + 0x11], al
    jmp short L_1a74
L_1a2d:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x13,0x00   ; les bx, ptr es:[bx + 0x13]
    mov ax, word [es:bx + 0x68]
    or ax, word [es:bx + 0x6a]
    je short L_1a60
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x11,0x00,0x01   ; mov byte ptr es:[bx + 0x11], 1
    jmp short L_1a74
L_1a60:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x11,0x00,0x00   ; mov byte ptr es:[bx + 0x11], 0
L_1a74:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_1a97:
    inc si
L_1a98:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_1aaa
    jmp near L_1809
L_1aaa:
    pop di
    pop si
    leave
    retf
L_1aae:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    cmp word [0x9097], 0x258
    jbe short L_1ac8
    push 0x26
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1ac8:
    cmp word [0x9097], 0x258
    jne short L_1ad3
    jmp near L_1c12
L_1ad3:
    push 0x37
    mov ax, word [bp + 6]
    mov dx, 0x37
    imul dx
    mov dx, word [0x908e]
    TRR 0x03, dx, ax
    push word [0x9090]
    push dx
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    mov dx, word [0x908e]
    TRR 0x03, dx, ax
    push word [0x9090]
    push dx
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov ax, word [bp + 6]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    sar ax, 1
    push ax
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 0xe], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    push ax
    mov ax, word [bp + 6]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    pop ax
    sub byte [es:bx + 0xe], al
    mov ax, word [0x9097]
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    TRR 0x8b, di, ax
    mov ax, word [0x9097]
    mov word [bp - 2], ax
    inc word [0x9097]
    call 0x1315:0x007f   ; [reloc]
    cmp byte [0x9096], 0
    jne short L_1b82
    jmp near L_1c12
L_1b82:
    mov byte [bp - 3], 0
    TRR 0x33, si, si
    jmp short L_1bfc
L_1b8a:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    cmp ax, word [bp + 6]
    jne short L_1bfb
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1bee
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 2]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x1b,0x00   ; mov word ptr es:[bx + 0x1b], ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    push ax
    mov ax, word [bp - 2]
    mov bx, 0x37
    push dx
    imul bx
    mov dx, word [0x9090]
    mov bx, word [0x908e]
    TRR 0x03, bx, ax
    pop es
    TRR 0x8b, ax, bx
    pop bx
    db 0x26,0x89,0x97,0x19,0x00   ; mov word ptr es:[bx + 0x19], dx
    db 0x26,0x89,0x87,0x17,0x00   ; mov word ptr es:[bx + 0x17], ax
    dec di
L_1bee:
    mov al, byte [bp - 3]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov byte [bp - 3], al
L_1bfb:
    inc si
L_1bfc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_1c12
    TRR 0x0b, di, di
    je short L_1c12
    jmp near L_1b8a
L_1c12:
    pop di
    pop si
    leave
    retf
L_1c16:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    inc ax
    push 0
    push ax
    push word [0x1d07]
    push word [0x1d05]
    call 0x1337:0x0048   ; [reloc]
    add sp, 8
    mov word [0x1d07], dx
    mov word [0x1d05], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [0x1d07]
    push word [0x1d05]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    les bx, [0x1d05]
    mov al, byte [es:bx]
    cbw
    push ax
    call 0x0000:0x0e30   ; [reloc]
    add sp, 2
    les bx, [0x1d05]
    mov byte [es:bx], al
    mov dx, word [0x1d07]
    mov ax, word [0x1d05]
    pop bp
    retf
L_1c79:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    les bx, [bp + 6]
    mov al, byte [es:bx]
    cbw
    push ax
    call 0x0000:0x0e30   ; [reloc]
    add sp, 2
    les bx, [bp + 6]
    mov byte [es:bx], al
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    pop bp
    retf
L_1cae:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    TRR 0x33, di, di
    jmp near L_1d7b
L_1cbb:
    TRR 0x8b, ax, di
    mov dx, 0x1e
    imul dx
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x58]
    or ax, word [es:bx + 0x5a]
    jne short L_1ce5
    jmp near L_1d7a
L_1ce5:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x5a]
    mov dx, word [es:bx + 0x58]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    mov byte [bp - 1], 1
    jmp short L_1d72
L_1d03:
    les bx, [bp - 6]
    mov ax, word [es:bx + 3]
    mov dx, word [es:bx + 1]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    les bx, [bp - 6]
    mov word [es:bx + 3], 0
    mov word [es:bx + 1], 0
    cmp byte [bp - 1], 0
    je short L_1d54
    push word [bp - 4]
    push word [bp - 6]
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov es, word [bp + 8]
    push ax
    push dx
    push bx
    mov bx, word [bp + 6]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0x5a], ax
    pop ax
    mov word [es:bx + 0x58], ax
    jmp short L_1d62
L_1d54:
    push word [bp - 4]
    push word [bp - 6]
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
L_1d62:
    mov byte [bp - 1], 0
    mov ax, word [bp - 8]
    mov dx, word [bp - 0xa]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
L_1d72:
    mov ax, word [bp - 6]
    or ax, word [bp - 4]
    jne short L_1d03
L_1d7a:
    inc di
L_1d7b:
    cmp di, word [bp + 0xe]
    jge short L_1d83
    jmp near L_1cbb
L_1d83:
    pop di
    pop si
    leave
    retf
L_1d87:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 0xe], 0x726   ; [reloc]
    mov word [bp - 0x10], ax
    les bx, [bp - 0x10]
    cmp word [es:bx + 2], 0x14
    jl short L_1db8
    les bx, [bp - 0x10]
    cmp byte [es:bx + 0x25], 1
    jne short L_1dcb
L_1db8:
    les bx, [bp - 0x10]
    cmp word [es:bx], 0xd2
    jg short L_1dcb
    les bx, [bp - 0x10]
    cmp word [es:bx], 0
    jge short L_1dd0
L_1dcb:
    mov al, 1
    jmp near L_1f57
L_1dd0:
    les bx, [bp - 0x10]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    les bx, [bp - 0x10]
    mov ax, word [es:bx + 2]
    sar ax, 1
    mov word [bp - 2], ax
    cmp word [bp - 2], 0
    jge short L_1e16
    mov word [bp - 2], 0
L_1e16:
    cmp word [bp - 2], 9
    jl short L_1e21
    mov word [bp - 2], 8
L_1e21:
    les bx, [bp - 0xc]
    push es
    mov es, word [bp - 0xe]
    push bx
    mov bx, word [bp - 0x10]
    mov ax, word [es:bx]
    pop bx
    pop es
    sub ax, word [es:bx + 0x17]
    sar ax, 1
    mov word [bp - 4], ax
    les bx, [bp - 0xc]
    push es
    mov es, word [bp - 0xe]
    push bx
    mov bx, word [bp - 0x10]
    mov ax, word [es:bx]
    pop bx
    pop es
    add ax, word [es:bx + 0x17]
    sar ax, 1
    TRR 0x8b, di, ax
    cmp word [bp - 4], 0
    jge short L_1e5d
    mov word [bp - 4], 0
L_1e5d:
    TRR 0x0b, di, di
    jge short L_1e63
    TRR 0x33, di, di
L_1e63:
    cmp word [bp - 4], 0x69
    jl short L_1e6e
    mov word [bp - 4], 0x68
L_1e6e:
    cmp di, 0x69
    jl short L_1e76
    mov di, 0x68
L_1e76:
    cmp di, word [bp - 4]
    jge short L_1e85
    push 0x25
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_1e85:
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1ef5
    mov si, word [bp - 4]
    jmp short L_1ebf
L_1e97:
    mov al, byte [bp + 6]
    mov ah, 0
    inc ax
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x8fa]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    je short L_1ebe
    mov al, 0
    jmp near L_1f57
L_1ebe:
    inc si
L_1ebf:
    TRR 0x3b, si, di
    jle short L_1e97
    mov si, word [bp - 4]
    jmp short L_1eef
L_1ec8:
    mov al, byte [bp + 6]
    mov ah, 0
    inc ax
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x963]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    je short L_1eee
    mov al, 0
    jmp short L_1f57
L_1eee:
    inc si
L_1eef:
    TRR 0x3b, si, di
    jle short L_1ec8
    jmp short L_1f55
L_1ef5:
    mov si, word [bp - 4]
    jmp short L_1f21
L_1efa:
    mov al, byte [bp + 6]
    mov ah, 0
    inc ax
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x4e0]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    je short L_1f20
    mov al, 0
    jmp short L_1f57
L_1f20:
    inc si
L_1f21:
    TRR 0x3b, si, di
    jle short L_1efa
    mov si, word [bp - 4]
    jmp short L_1f51
L_1f2a:
    mov al, byte [bp + 6]
    mov ah, 0
    inc ax
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + si + 0x549]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    je short L_1f50
    mov al, 0
    jmp short L_1f57
L_1f50:
    inc si
L_1f51:
    TRR 0x3b, si, di
    jle short L_1f2a
L_1f55:
    mov al, 1
L_1f57:
    pop di
    pop si
    leave
    retf
L_1f5b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp + 6]
    cmp byte [es:bx + 0x11], 0
    je short L_1fbc
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x12]
    mov dx, word [es:bx + 0x10]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp + 6]
    push word [es:bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    les bx, [bp - 8]
    mov bx, word [es:bx + 0xd]
    add bx, 0x96
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    sub ax, word [es:bx + 0x34c]
    add ax, strict word 0x16
    mov word [bp - 0xa], ax
    jmp short L_1ff9
L_1fbc:
    les bx, [bp - 4]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp + 6]
    push word [es:bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    les bx, [bp - 8]
    mov bx, word [es:bx + 0xd]
    add bx, 0x96
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    sub ax, word [es:bx + 0x34c]
    sub ax, strict word 3
    mov word [bp - 0xa], ax
L_1ff9:
    mov al, byte [bp - 0xa]
    leave
    retf
L_1ffe:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    lea ax, [bp - 0xc]
    push ss
    push ax
    push ds
    push 0x1d09
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    mov al, byte [bp + 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2023
    jmp near L_20c7
L_2023:
    cmp word [bp + 0xa], 0
    jge short L_2047
    les bx, [bp + 6]
    mov word [es:bx], 0
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    les bx, [bp + 6]
    mov word [es:bx + 2], ax
    jmp near L_20c7
L_2047:
    cmp word [bp + 0xa], 0
    jle short L_206a
    les bx, [bp + 6]
    mov word [es:bx], 0xd2
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    les bx, [bp + 6]
    mov word [es:bx + 2], ax
    jmp short L_20c7
L_206a:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov ax, word [es:bx]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899f]
    add ax, strict word 2
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_2089
    TRR 0x33, di, di
L_2089:
    cmp di, 3
    jle short L_2091
    mov di, 3
L_2091:
    TRR 0x8b, bx, di
    shl bx, 1
    lea ax, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [ss:bx]
    les bx, [bp + 6]
    mov word [es:bx], ax
    cmp byte [bp + 0xe], 0
    je short L_20be
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    les bx, [bp + 6]
    mov word [es:bx + 2], ax
    jmp short L_20c7
L_20be:
    les bx, [bp + 6]
    mov word [es:bx + 2], 0x20
L_20c7:
    les bx, [bp + 6]
    mov di, word [es:bx]
    cmp di, 0x69
    jle short L_20d9
    mov word [bp - 4], 0xffff
    jmp short L_20de
L_20d9:
    mov word [bp - 4], 1
L_20de:
    push word [bp + 8]
    push word [bp + 6]
    call 0x1408:0x0025   ; [reloc]
    add sp, 4
    jmp near L_2171
L_20ef:
    cmp word [bp - 4], 0
    jge short L_2112
    les bx, [bp + 6]
    cmp word [es:bx], 0
    jne short L_2108
    les bx, [bp + 6]
    mov word [es:bx], 0xd2
    jmp short L_212c
L_2108:
    les bx, [bp + 6]
    dec word [es:bx]
    jmp short L_212c
    db 0xeb,0x1a
L_2112:
    les bx, [bp + 6]
    cmp word [es:bx], 0xd2
    jne short L_2126
    les bx, [bp + 6]
    mov word [es:bx], 0
    jmp short L_212c
L_2126:
    les bx, [bp + 6]
    inc word [es:bx]
L_212c:
    les bx, [bp + 6]
    cmp word [es:bx], di
    jne short L_2139
    mov al, 0
    jmp near L_22fd
L_2139:
    cmp word [bp + 0xa], 0
    jne short L_2145
    cmp byte [bp + 0xe], 0
    je short L_215a
L_2145:
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    les bx, [bp + 6]
    mov word [es:bx + 2], ax
    jmp short L_2163
L_215a:
    les bx, [bp + 6]
    mov word [es:bx + 2], 0x20
L_2163:
    push word [bp + 8]
    push word [bp + 6]
    call 0x1408:0x0025   ; [reloc]
    add sp, 4
L_2171:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2193
    les bx, [bp + 6]
    push word [es:bx]
    call 0x1408:0x002f   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_2193
    jmp near L_20ef
L_2193:
    push word [bp + 8]
    push word [bp + 6]
    call 0x1408:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_21a8
    jmp near L_20ef
L_21a8:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x20
    jne short L_21c8
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_1f5b
    add sp, 4
    mov ah, 0
    les bx, [bp + 6]
    mov word [es:bx + 2], ax
L_21c8:
    mov word [bp - 2], 0
    jmp short L_21d2
L_21cf:
    inc word [bp - 2]
L_21d2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_21ff
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    les bx, [bp + 6]
    cmp ax, word [es:bx + 2]
    jl short L_21cf
L_21ff:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 2]
    jle short L_2249
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    sub ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    add ax, strict word 0x34
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_2249:
    les bx, [bp + 6]
    mov byte [es:bx + 0x2d], 1
    push 0x34
    push word [bp + 8]
    push word [bp + 6]
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov ax, word [bp - 2]
    inc ax
    push ax
    call 0x12ff:0x00c5   ; [reloc]
    add sp, 2
    mov ax, word [bp - 2]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    mov al, byte [bp - 2]
    inc al
    push ax
    call 0x1408:0x0020   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8ffe]
    TRR 0x33, si, si
    jmp short L_22ec
L_22a8:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0c,0x00,0xff   ; cmp byte ptr es:[bx + 0xc], 0xff
    je short L_22eb
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    cmp ax, word [bp - 2]
    jl short L_22eb
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x87,0x0c,0x00   ; inc byte ptr es:[bx + 0xc]
L_22eb:
    inc si
L_22ec:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_22a8
    mov al, 1
L_22fd:
    pop di
    pop si
    leave
    retf
L_2301:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x3c
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp byte [0x9096], 0
    jne short L_2319
    jmp near L_2432
L_2319:
    mov word [bp - 6], 0
    jmp near L_241f
L_2321:
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2d,0x00   ; mov al, byte ptr es:[bx + 0x2d]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_233e
    jmp near L_241c
L_233e:
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], si
    je short L_2357
    jmp near L_241c
L_2357:
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    je short L_2372
    jmp near L_241c
L_2372:
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x2d,0x00,0x01   ; mov byte ptr es:[bx + 0x2d], 1
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_23c1
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1408:0x002f   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    jne short L_23d2
L_23c1:
    mov al, byte [bp - 6]
    push ax
    push cs
    call L_1d87
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2417
L_23d2:
    push 0x34
    mov ax, word [bp - 6]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push ss
    lea ax, [bp - 0x3c]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0x30], 0xff
    push 0
    push word [bp - 6]
    call 0x13d5:0x004d   ; [reloc]
    add sp, 4
    mov al, byte [bp + 0xa]
    push ax
    push 1
    push di
    push ss
    lea ax, [bp - 0x3c]
    push ax
    push cs
    call L_1ffe
    add sp, 0xa
    jmp near L_25d9
L_2417:
    mov al, 1
    jmp near L_25d9
L_241c:
    inc word [bp - 6]
L_241f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 6]
    jle short L_2432
    jmp near L_2321
L_2432:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8ffe], 0x18
    jb short L_2444
    mov al, 0
    jmp near L_25d9
L_2444:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, word [0x9090]
    mov bx, word [0x908e]
    TRR 0x03, bx, ax
    mov word [bp - 2], dx
    mov word [bp - 4], bx
    push 0x34
    push 0
    push ss
    lea ax, [bp - 0x3c]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov byte [bp - 0x30], 0xff
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    mov word [bp - 0x23], ax
    mov word [bp - 0x25], dx
    mov word [bp - 0x21], si
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    add ax, 0x26d6
    mov word [bp - 0x1d], 0x95d   ; [reloc]
    mov word [bp - 0x1f], ax
    nop
    push cs
    call L_288b
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_24b1
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x32]
    les bx, [bp - 4]
    mov byte [es:bx + 0x31], al
L_24b1:
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x32]
    mov byte [bp - 0x1a], al
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x31]
    mov byte [bp - 0x1b], al
    les bx, [bp - 4]
    test word [es:bx + 0x16], 1
    je short L_24d6
    mov byte [bp - 7], 1
    jmp short L_24da
L_24d6:
    mov byte [bp - 7], 0
L_24da:
    les bx, [bp - 4]
    cmp byte [es:bx + 0xf], 0xa
    jb short L_2503
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0xc
    imul dx
    les bx, [bp - 0x1f]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0xd]
    mov dx, word [es:bx + 0xb]
    mov word [bp - 0x27], ax
    mov word [bp - 0x29], dx
    jmp short L_2549
L_2503:
    les bx, [bp - 4]
    cmp byte [es:bx + 0xf], 4
    jb short L_252c
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0xc
    imul dx
    les bx, [bp - 0x1f]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 9]
    mov dx, word [es:bx + 7]
    mov word [bp - 0x27], ax
    mov word [bp - 0x29], dx
    jmp short L_2549
L_252c:
    mov al, byte [bp - 7]
    mov ah, 0
    mov dx, 0xc
    imul dx
    les bx, [bp - 0x1f]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 5]
    mov dx, word [es:bx + 3]
    mov word [bp - 0x27], ax
    mov word [bp - 0x29], dx
L_2549:
    mov byte [bp - 0x2e], 0xff
    les bx, [bp - 0x1f]
    mov al, byte [es:bx]
    mov byte [bp - 0xd], al
    les bx, [bp - 0x29]
    mov ax, word [es:bx + 0x68]
    or ax, word [es:bx + 0x6a]
    je short L_257f
    les bx, [bp - 0x29]
    mov ax, word [es:bx + 0x58]
    or ax, word [es:bx + 0x5a]
    je short L_257f
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 0x2b], al
    jmp short L_2590
L_257f:
    les bx, [bp - 0x29]
    mov ax, word [es:bx + 0x68]
    or ax, word [es:bx + 0x6a]
    je short L_2590
    mov byte [bp - 0x2b], 1
L_2590:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    mov byte [bp - 0x38], al
    cmp byte [bp - 0x38], 0
    jle short L_25ad
    mov byte [bp - 0x2d], 0
    jmp short L_25c6
L_25ad:
    cmp byte [bp - 0x38], 0
    jge short L_25b9
    mov byte [bp - 0x2d], 1
    jmp short L_25c6
L_25b9:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov byte [bp - 0x2d], al
L_25c6:
    mov al, byte [bp + 0xa]
    push ax
    push 0
    push di
    push ss
    lea ax, [bp - 0x3c]
    push ax
    push cs
    call L_1ffe
    add sp, 0xa
L_25d9:
    pop di
    pop si
    leave
    retf
L_25dd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271c]
    mov byte [bp - 3], al
    cmp byte [bp - 3], 0xff
    jne short L_260a
    mov byte [bp - 3], 0
L_260a:
    mov al, byte [bp - 3]
    mov ah, 0
    dec ax
    TRR 0x8b, bx, ax
    cmp bx, 5
    ja short L_261e
    shl bx, 1
    db 0x2e,0xff,0xa7,0xb0,0x26   ; jmp word ptr cs:[bx + 0x26b0]
L_261e:
    mov byte [bp - 4], 2
    mov byte [bp - 5], 8
    jmp short L_2662
    db 0xc6,0x46,0xfb,0x04,0xc6,0x46,0xfc,0x01,0xeb,0x30,0xc6,0x46,0xfb,0x06,0xc6,0x46,0xfc,0x01,0xeb,0x26,0xc6,0x46,0xfb,0x04,0xc6,0x46,0xfc,0x02,0xeb,0x1c,0xc6,0x46,0xfb,0x08,0xc6,0x46,0xfc,0x03,0xeb,0x12,0xc6,0x46,0xfb,0x06,0xc6,0x46,0xfc,0x01,0xeb,0x08,0xc6,0x46,0xfb,0x06,0xc6,0x46,0xfc,0x01
L_2662:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xf], 9
    ja short L_2698
    mov al, byte [bp - 5]
    push ax
    push 1
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    mov ah, 0
    push ax
    push 4
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x1a]
    push ax
    call 0x12ff:0x003e   ; [reloc]
    add sp, 4
    cbw
    pop dx
    TRR 0x03, dx, ax
    mov word [bp - 2], dx
    jmp short L_26a0
L_2698:
    mov al, byte [bp - 4]
    mov ah, 0
    mov word [bp - 2], ax
L_26a0:
    cmp word [bp - 2], 1
    jge short L_26ab
    mov word [bp - 2], 1
L_26ab:
    mov al, byte [bp - 2]
    leave
    retf
    db 0x28,0x26,0x32,0x26,0x3c,0x26,0x46,0x26,0x50,0x26,0x5a,0x26
L_26bc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271c]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_270d
    mov byte [bp - 1], 0
L_270d:
    TRR 0x33, si, si
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 6
    jbe short L_271e
    jmp near L_2843
L_271e:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x7d,0x28   ; jmp word ptr cs:[bx + 0x287d]
    db 0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x10,0x72,0x06,0xbe,0x0a,0x00,0xe9,0x0e,0x01,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x0d,0x73,0x03,0xe9,0x01,0x01,0xbe,0x05,0x00,0xe9,0xfb,0x00,0xe9,0xf8,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2a,0x10,0x72,0x06,0xbe,0x0a,0x00,0xe9,0xe8,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2a,0x0d,0x73,0x03,0xe9,0xdb,0x00,0xbe,0x05,0x00,0xe9,0xd5,0x00,0xe9,0xd2,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2b,0x10,0x72,0x06,0xbe,0x0a,0x00,0xe9,0xc2,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2b,0x0d,0x73,0x03,0xe9,0xb5,0x00,0xbe,0x05,0x00,0xe9,0xaf,0x00,0xe9,0xac,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2c,0x10,0x72,0x06,0xbe,0x0a,0x00,0xe9,0x9c,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2c,0x0d,0x73,0x03,0xe9,0x8f,0x00,0xbe,0x05,0x00,0xe9,0x89,0x00,0xe9,0x86,0x00,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x10,0x72,0x05,0xbe,0x0a,0x00,0xeb,0x77,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x0d,0x72,0x6d,0xbe,0x05,0x00,0xeb,0x68,0xeb,0x66,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x0d,0x72,0x0f,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2a,0x10,0x72,0x05,0xbe,0x0a,0x00,0xeb,0x4d,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x0d,0x72,0x43,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2a,0x0d,0x72,0x39,0xbe,0x05,0x00,0xeb,0x34,0xeb,0x32,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x0d,0x72,0x0f,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2c,0x0d,0x72,0x05,0xbe,0x0a,0x00,0xeb,0x19,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x29,0x0d,0x73,0x0a,0xc4,0x5e,0xfa,0x26,0x80,0x7f,0x2c,0x0d,0x72,0x05,0xbe,0x05,0x00,0xeb,0x00
L_2843:
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    je short L_2874
    push 0
    push 0x64
    TRR 0x8b, ax, si
    cwd
    add ax, strict word 0x64
    adc dx, 0
    push ax
    push dx
    mov dx, word [bp + 0xc]
    mov ax, word [bp + 0xa]
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp + 0xc], dx
    mov word [bp + 0xa], ax
L_2874:
    mov dx, word [bp + 0xc]
    mov ax, word [bp + 0xa]
    pop si
    leave
    retf
    db 0x25,0x27,0x4b,0x27,0x71,0x27,0x97,0x27,0xbd,0x27,0xdd,0x27,0x11,0x28
L_288b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    TRR 0x33, si, si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    mov byte [bp - 1], 0
    jmp short L_28e4
L_28af:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    shl dx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov bx, 0x128
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    pop ax
    TRR 0x03, bx, ax
    mov ax, word [es:bx - 4]
    and ax, 0x3000
    TRR 0x0b, si, ax
    inc byte [bp - 1]
L_28e4:
    cmp byte [bp - 1], 4
    jb short L_28af
    cmp si, 0x3000
    jne short L_28f4
    mov al, 1
    jmp short L_28f6
L_28f4:
    mov al, 0
L_28f6:
    pop di
    pop si
    leave
    retf
L_28fa:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x8ffe]
    jae short L_295f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x897e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x28,0x00   ; mov ax, word ptr es:[bx + 0x28]
    sub ax, strict word 0x10
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x897c], ax
L_295f:
    pop bp
    retf
L_2961:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov byte [bp - 1], 0xff
    mov si, 0x7fff
    mov di, 0x7fff
    TRR 0x33, cx, cx
    jmp short L_29e2
L_2977:
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    jb short L_29b6
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    jne short L_29e1
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x28,0x00   ; cmp word ptr es:[bx + 0x28], di
    jae short L_29e1
L_29b6:
    TRR 0x8a, al, cl
    mov byte [bp - 1], al
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x26,0x00   ; mov si, word ptr es:[bx + 0x26]
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x28,0x00   ; mov di, word ptr es:[bx + 0x28]
L_29e1:
    inc cx
L_29e2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, cx
    jg short L_2977
    cmp byte [bp - 1], 0xff
    je short L_2a08
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x896e], dl
    mov al, 1
    jmp short L_2a0a
L_2a08:
    mov al, 0
L_2a0a:
    pop di
    pop si
    leave
    retf
L_2a0e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov byte [bp - 1], 0xff
    TRR 0x33, si, si
    TRR 0x33, di, di
    TRR 0x33, cx, cx
    jmp short L_2a8d
L_2a22:
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    ja short L_2a61
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    jne short L_2a8c
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x28,0x00   ; cmp word ptr es:[bx + 0x28], di
    jbe short L_2a8c
L_2a61:
    TRR 0x8a, al, cl
    mov byte [bp - 1], al
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x26,0x00   ; mov si, word ptr es:[bx + 0x26]
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x28,0x00   ; mov di, word ptr es:[bx + 0x28]
L_2a8c:
    inc cx
L_2a8d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, cx
    jg short L_2a22
    cmp byte [bp - 1], 0xff
    je short L_2ab3
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x896e], dl
    mov al, 1
    jmp short L_2ab5
L_2ab3:
    mov al, 0
L_2ab5:
    pop di
    pop si
    leave
    retf
L_2ab9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov byte [bp - 1], 0xff
    mov si, 0x7fff
    mov di, 0x7fff
    TRR 0x33, cx, cx
    jmp near L_2be9
L_2ad0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    TRR 0x3b, ax, cx
    jne short L_2ae2
    jmp near L_2be8
L_2ae2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    push ax
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x26,0x00   ; cmp ax, word ptr es:[bx + 0x26]
    jb short L_2b7e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    push ax
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x26,0x00   ; cmp ax, word ptr es:[bx + 0x26]
    je short L_2b4b
    jmp near L_2be8
L_2b4b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x28,0x00   ; mov ax, word ptr es:[bx + 0x28]
    push ax
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x28,0x00   ; cmp ax, word ptr es:[bx + 0x28]
    jae short L_2be8
L_2b7e:
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    jb short L_2bbd
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    jne short L_2be8
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x28,0x00   ; cmp word ptr es:[bx + 0x28], di
    jae short L_2be8
L_2bbd:
    TRR 0x8a, al, cl
    mov byte [bp - 1], al
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x26,0x00   ; mov si, word ptr es:[bx + 0x26]
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x28,0x00   ; mov di, word ptr es:[bx + 0x28]
L_2be8:
    inc cx
L_2be9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, cx
    jle short L_2bfb
    jmp near L_2ad0
L_2bfb:
    cmp byte [bp - 1], 0xff
    je short L_2c12
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x896e], dl
    mov al, 1
    jmp short L_2c14
L_2c12:
    mov al, 0
L_2c14:
    pop di
    pop si
    leave
    retf
L_2c18:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov byte [bp - 1], 0xff
    TRR 0x33, si, si
    TRR 0x33, di, di
    TRR 0x33, cx, cx
    jmp near L_2d46
L_2c2d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    TRR 0x3b, ax, cx
    jne short L_2c3f
    jmp near L_2d45
L_2c3f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    push ax
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x26,0x00   ; cmp ax, word ptr es:[bx + 0x26]
    ja short L_2cdb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x26,0x00   ; mov ax, word ptr es:[bx + 0x26]
    push ax
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x26,0x00   ; cmp ax, word ptr es:[bx + 0x26]
    je short L_2ca8
    jmp near L_2d45
L_2ca8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x896e]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x28,0x00   ; mov ax, word ptr es:[bx + 0x28]
    push ax
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x28,0x00   ; cmp ax, word ptr es:[bx + 0x28]
    jbe short L_2d45
L_2cdb:
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    ja short L_2d1a
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xb7,0x26,0x00   ; cmp word ptr es:[bx + 0x26], si
    jne short L_2d45
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x28,0x00   ; cmp word ptr es:[bx + 0x28], di
    jbe short L_2d45
L_2d1a:
    TRR 0x8a, al, cl
    mov byte [bp - 1], al
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x26,0x00   ; mov si, word ptr es:[bx + 0x26]
    TRR 0x8b, ax, cx
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x28,0x00   ; mov di, word ptr es:[bx + 0x28]
L_2d45:
    inc cx
L_2d46:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, cx
    jle short L_2d58
    jmp near L_2c2d
L_2d58:
    cmp byte [bp - 1], 0xff
    je short L_2d6f
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x896e], dl
    mov al, 1
    jmp short L_2d71
L_2d6f:
    mov al, 0
L_2d71:
    pop di
    pop si
    leave
    retf
L_2d75:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov word [bp - 2], 0
    mov byte [bp - 6], 0xff
    mov word [bp - 4], 0
    mov byte [bp - 7], 0xff
    mov byte [bp - 5], 0
    jmp near L_2e4e
L_2d96:
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2df2
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x45]
    cmp ax, word [bp - 2]
    jbe short L_2df2
    mov al, byte [bp - 5]
    mov byte [bp - 6], al
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x45]
    mov word [bp - 2], ax
L_2df2:
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_2e4b
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x45]
    cmp ax, word [bp - 4]
    jbe short L_2e4b
    mov al, byte [bp - 5]
    mov byte [bp - 7], al
    mov al, byte [bp - 5]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x45]
    mov word [bp - 4], ax
L_2e4b:
    inc byte [bp - 5]
L_2e4e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    cmp al, byte [bp - 5]
    jbe short L_2e5f
    jmp near L_2d96
L_2e5f:
    cmp byte [bp - 7], 0xff
    je short L_2ed4
    cmp word [bp - 4], 0xf
    jb short L_2ed4
    push word [0x9097]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, di, ax
    TRR 0x8b, si, di
L_2e7d:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp - 7]
    jne short L_2ec7
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2ec7
    TRR 0x8b, ax, si
    jmp near L_2f74
L_2ec7:
    inc si
    cmp si, word [0x9097]
    jb short L_2ed0
    TRR 0x33, si, si
L_2ed0:
    TRR 0x3b, si, di
    jne short L_2e7d
L_2ed4:
    cmp byte [bp - 6], 0xff
    jne short L_2edd
    jmp near L_2f66
L_2edd:
    cmp word [bp - 2], 0x1e
    jae short L_2ee6
    jmp near L_2f66
L_2ee6:
    push word [0x9097]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, di, ax
    TRR 0x8b, si, di
L_2ef8:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1a]
    cmp al, byte [bp - 6]
    jne short L_2f59
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2f59
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    les bx, [0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x33]
    mov ah, 0
    test ax, 3
    jne short L_2f59
    TRR 0x8b, ax, si
    jmp short L_2f74
L_2f59:
    inc si
    cmp si, word [0x9097]
    jb short L_2f62
    TRR 0x33, si, si
L_2f62:
    TRR 0x3b, si, di
    jne short L_2ef8
L_2f66:
    push word [0x9097]
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
L_2f74:
    pop di
    pop si
    leave
    retf
