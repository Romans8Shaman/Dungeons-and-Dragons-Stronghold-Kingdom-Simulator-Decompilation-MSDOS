; reconstructed from STRONG.EXE flat seg 73f0 (16332 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1f]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0024
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
    jmp near L_036a
L_0024:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    sar ax, 1
    mov word [bp - 4], ax
    cmp word [bp - 4], 0
    jge short L_0074
    mov word [bp - 4], 0
L_0074:
    cmp word [bp - 4], 9
    jle short L_007f
    mov word [bp - 4], 9
L_007f:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_00d6
    mov byte [bp - 0xb], 1
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1e]
    cbw
    les bx, [bp - 0x14]
    add ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    dec ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1f]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x1e]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x03, ax, dx
    mov word [bp - 0xa], ax
    jmp short L_0121
L_00d6:
    mov byte [bp - 0xb], 0xff
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1e]
    cbw
    neg ax
    les bx, [bp - 0x14]
    sub ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    inc ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1f]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x1e]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
L_0121:
    cmp word [bp - 8], 0
    jge short L_012c
    mov word [bp - 8], 0
L_012c:
    cmp word [bp - 0xa], 0
    jge short L_0137
    mov word [bp - 0xa], 0
L_0137:
    cmp word [bp - 8], 0x69
    jl short L_0142
    mov word [bp - 8], 0x68
L_0142:
    cmp word [bp - 0xa], 0x69
    jl short L_014d
    mov word [bp - 0xa], 0x68
L_014d:
    mov di, word [bp - 8]
    jmp near L_0359
L_0153:
    mov word [bp - 6], 0
    jmp near L_033d
L_015b:
    mov byte [bp - 0xc], 0xff
    jmp near L_031c
L_0162:
    mov al, byte [bp - 0xc]
    cbw
    push ax
    mov ax, word [bp - 6]
    pop dx
    imul dx
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    TRR 0x0b, si, si
    jge short L_017b
    jmp near L_0314
L_017b:
    cmp si, 0xa
    jl short L_0183
    jmp near L_0314
L_0183:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x8fa], 0
    jne short L_019c
    jmp near L_0255
L_019c:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x8ffe]
    jbe short L_01be
    jmp near L_0255
L_01be:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_0255
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0255
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x007a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_0255
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    jmp near L_036a
L_0255:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x4e0], 0
    jne short L_026e
    jmp near L_0314
L_026e:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x8ffe]
    jbe short L_0290
    jmp near L_0314
L_0290:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_0314
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0314
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    jmp short L_036a
L_0314:
    mov al, byte [bp - 0xc]
    add al, 2
    mov byte [bp - 0xc], al
L_031c:
    cmp byte [bp - 0xc], 1
    jg short L_032b
    cmp word [bp - 6], 0
    je short L_032b
    jmp near L_0162
L_032b:
    cmp byte [bp - 0xc], 0xff
    jne short L_033a
    cmp word [bp - 6], 0
    jne short L_033a
    jmp near L_0162
L_033a:
    inc word [bp - 6]
L_033d:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x20]
    cbw
    sar ax, 1
    cmp ax, word [bp - 6]
    jl short L_0353
    jmp near L_015b
L_0353:
    mov al, byte [bp - 0xb]
    cbw
    TRR 0x03, di, ax
L_0359:
    cmp di, word [bp - 0xa]
    je short L_0361
    jmp near L_0153
L_0361:
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
L_036a:
    pop di
    pop si
    leave
    retf
L_036e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1c]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0392
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
    jmp near L_06d8
L_0392:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    mov byte [bp - 1], al
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    sar ax, 1
    mov word [bp - 4], ax
    cmp word [bp - 4], 0
    jge short L_03e2
    mov word [bp - 4], 0
L_03e2:
    cmp word [bp - 4], 9
    jle short L_03ed
    mov word [bp - 4], 9
L_03ed:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0444
    mov byte [bp - 0xb], 1
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1b]
    cbw
    les bx, [bp - 0x14]
    add ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    dec ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1c]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x1b]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x03, ax, dx
    mov word [bp - 0xa], ax
    jmp short L_048f
L_0444:
    mov byte [bp - 0xb], 0xff
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1b]
    cbw
    neg ax
    les bx, [bp - 0x14]
    sub ax, word [es:bx + 0x17]
    les bx, [bp + 6]
    add ax, word [es:bx]
    sar ax, 1
    inc ax
    mov word [bp - 8], ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1c]
    cbw
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    push ax
    mov al, byte [es:bx + 0x1b]
    cbw
    pop dx
    TRR 0x2b, dx, ax
    sar dx, 1
    mov ax, word [bp - 8]
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
L_048f:
    cmp word [bp - 8], 0
    jge short L_049a
    mov word [bp - 8], 0
L_049a:
    cmp word [bp - 0xa], 0
    jge short L_04a5
    mov word [bp - 0xa], 0
L_04a5:
    cmp word [bp - 8], 0x69
    jl short L_04b0
    mov word [bp - 8], 0x68
L_04b0:
    cmp word [bp - 0xa], 0x69
    jl short L_04bb
    mov word [bp - 0xa], 0x68
L_04bb:
    mov di, word [bp - 8]
    jmp near L_06c7
L_04c1:
    mov word [bp - 6], 0
    jmp near L_06ab
L_04c9:
    mov byte [bp - 0xc], 0xff
    jmp near L_068a
L_04d0:
    mov al, byte [bp - 0xc]
    cbw
    push ax
    mov ax, word [bp - 6]
    pop dx
    imul dx
    mov dx, word [bp - 4]
    TRR 0x03, dx, ax
    TRR 0x8b, si, dx
    TRR 0x0b, si, si
    jge short L_04e9
    jmp near L_0682
L_04e9:
    cmp si, 0xa
    jl short L_04f1
    jmp near L_0682
L_04f1:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x8fa], 0
    jne short L_050a
    jmp near L_05c3
L_050a:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x8ffe]
    jbe short L_052c
    jmp near L_05c3
L_052c:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_05c3
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_05c3
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x8fa]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12ff:0x007a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_05c3
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    jmp near L_06d8
L_05c3:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + di + 0x4e0], 0
    jne short L_05dc
    jmp near L_0682
L_05dc:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x8ffe]
    jbe short L_05fe
    jmp near L_0682
L_05fe:
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x2f
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    cmp al, byte [bp - 1]
    je short L_0682
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0682
    TRR 0x8b, ax, si
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + di + 0x4e0]
    les bx, [bp + 0xa]
    mov byte [es:bx], al
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    jmp short L_06d8
L_0682:
    mov al, byte [bp - 0xc]
    add al, 2
    mov byte [bp - 0xc], al
L_068a:
    cmp byte [bp - 0xc], 1
    jg short L_0699
    cmp word [bp - 6], 0
    je short L_0699
    jmp near L_04d0
L_0699:
    cmp byte [bp - 0xc], 0xff
    jne short L_06a8
    cmp word [bp - 6], 0
    jne short L_06a8
    jmp near L_04d0
L_06a8:
    inc word [bp - 6]
L_06ab:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x1d]
    cbw
    sar ax, 1
    cmp ax, word [bp - 6]
    jl short L_06c1
    jmp near L_04c9
L_06c1:
    mov al, byte [bp - 0xb]
    cbw
    TRR 0x03, di, ax
L_06c7:
    cmp di, word [bp - 0xa]
    je short L_06cf
    jmp near L_04c1
L_06cf:
    les bx, [bp + 0xa]
    mov byte [es:bx], 0
    mov al, 0
L_06d8:
    pop di
    pop si
    leave
    retf
L_06dc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 2]
    sar ax, 1
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_0724
    TRR 0x33, di, di
L_0724:
    cmp di, 8
    jl short L_072c
    mov di, 7
L_072c:
    les bx, [bp - 0xc]
    push es
    mov es, word [bp + 8]
    push bx
    mov bx, word [bp + 6]
    mov ax, word [es:bx]
    pop bx
    pop es
    sub ax, word [es:bx + 0x17]
    sar ax, 1
    mov word [bp - 2], ax
    les bx, [bp - 0xc]
    push es
    mov es, word [bp + 8]
    push bx
    mov bx, word [bp + 6]
    mov ax, word [es:bx]
    pop bx
    pop es
    add ax, word [es:bx + 0x17]
    sar ax, 1
    mov word [bp - 4], ax
    cmp word [bp - 2], 0
    jge short L_0769
    mov word [bp - 2], 0
L_0769:
    cmp word [bp - 4], 0
    jge short L_0774
    mov word [bp - 4], 0
L_0774:
    cmp word [bp - 2], 0x69
    jl short L_077f
    mov word [bp - 2], 0x68
L_077f:
    cmp word [bp - 4], 0x69
    jl short L_078a
    mov word [bp - 4], 0x68
L_078a:
    mov ax, word [bp - 4]
    cmp ax, word [bp - 2]
    jge short L_079c
    push 0x1e
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_079c:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07ea
    mov si, word [bp - 2]
    jmp short L_07e3
L_07ae:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x8fa], 0
    je short L_07c8
    mov al, 1
    jmp short L_0845
L_07c8:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x963], 0
    je short L_07e2
    mov al, 1
    jmp short L_0845
L_07e2:
    inc si
L_07e3:
    cmp si, word [bp - 4]
    jle short L_07ae
    jmp short L_0843
L_07ea:
    mov si, word [bp - 2]
    jmp short L_083e
L_07ef:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x4e0], 0
    je short L_0809
    mov al, 1
    jmp short L_0845
L_0809:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x549], 0
    je short L_0823
    mov al, 1
    jmp short L_0845
L_0823:
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + si + 0x5b2], 0
    je short L_083d
    mov al, 1
    jmp short L_0845
L_083d:
    inc si
L_083e:
    cmp si, word [bp - 4]
    jle short L_07ef
L_0843:
    mov al, 0
L_0845:
    pop di
    pop si
    leave
    retf
L_0849:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x0b, si, si
    jl short L_085a
    cmp si, 0xd2
    jle short L_085e
L_085a:
    mov al, 0
    jmp short L_0871
L_085e:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    neg ax
    TRR 0x1b, ax, ax
    inc ax
L_0871:
    pop si
    pop bp
    retf
L_0874:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa8
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x24]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_088b
    jmp near L_170f
L_088b:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xe], 0xff
    je short L_0898
    jmp near L_170f
L_0898:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x200
    je short L_0914
    push 0xc
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0914
    les bx, [bp + 6]
    and word [es:bx + 0x2b], 0xfdff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x8436
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00cf   ; [reloc]
    add sp, 4
    call 0x1315:0x0075   ; [reloc]
L_0914:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x100
    jne short L_0922
    jmp near L_09ba
L_0922:
    push 0x40
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0951
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x2000
    je short L_09ba
    push 0x20
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09ba
L_0951:
    les bx, [bp + 6]
    and word [es:bx + 0x2b], 0xfeff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x8451
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    mov byte [es:bx + 0x30], 0
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0066   ; [reloc]
    add sp, 4
    call 0x1315:0x0075   ; [reloc]
L_09ba:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0xbc0
    je short L_09e0
    les bx, [bp + 6]
    mov byte [es:bx + 4], 0
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
    jmp near L_170f
L_09e0:
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jl short L_0a38
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jle short L_0a38
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_1711
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a38
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0xff
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    TRR 0x0b, ax, ax
    je short L_0a1f
    jmp near L_170f
L_0a1f:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    jmp near L_170f
    db 0xe9,0xd7,0x0c
L_0a38:
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_1711
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0a4d
    jmp near L_0b0e
L_0a4d:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x25], 2
    jne short L_0a5a
    jmp near L_170f
L_0a5a:
    les bx, [bp + 6]
    mov al, byte [es:bx + 5]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0a82
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0a82
    push 4
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0aa9
L_0a82:
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jl short L_0aa9
    les bx, [bp + 6]
    cmp byte [es:bx + 0x25], 1
    jne short L_0aa9
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0aa9
    jmp near L_170f
L_0aa9:
    les bx, [bp + 6]
    mov byte [es:bx + 0x25], 1
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    les bx, [bp + 6]
    mov byte [es:bx + 5], al
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    les bx, [bp + 6]
    cmp word [es:bx], 0x2a
    jge short L_0aeb
    les bx, [bp + 6]
    mov byte [es:bx + 4], 0xff
    jmp near L_170f
L_0aeb:
    les bx, [bp + 6]
    cmp word [es:bx], 0xb4
    jle short L_0b00
    les bx, [bp + 6]
    mov byte [es:bx + 4], 1
    jmp near L_170f
L_0b00:
    les bx, [bp + 6]
    mov byte [es:bx + 5], 1
    jmp near L_170f
    db 0xe9,0x01,0x0c
L_0b0e:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x11], 0
    jne short L_0b1b
    jmp near L_0dd6
L_0b1b:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x00a2   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0b30
    jmp near L_0dd6
L_0b30:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x400
    jne short L_0b42
    jmp near L_0bc2
L_0b42:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jg short L_0bc2
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 8
    TRR 0x0a, al, al
    je short L_0bc2
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_0bc2
    mov al, byte [bp - 3]
    mov ah, 0
    dec ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0034   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_0bc2
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 1
    jmp near L_170f
L_0bc2:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jg short L_0c3d
    push 3
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0039   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_0c3d
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_036e
    add sp, 8
    TRR 0x0a, al, al
    je short L_0c3d
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_0c3d
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 0
    jmp near L_170f
L_0c3d:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x200
    je short L_0cb4
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jg short L_0cb4
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0075   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    je short L_0cb4
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_0cb4
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 4
    jmp near L_170f
L_0cb4:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 1
    je short L_0d2b
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jg short L_0d2b
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0075   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    je short L_0d2b
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_0d2b
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 5
    jmp near L_170f
L_0d2b:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jle short L_0d3f
    les bx, [bp + 6]
    cmp word [es:bx], 0xaa
    jg short L_0d58
L_0d3f:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jl short L_0d4c
    jmp near L_170f
L_0d4c:
    les bx, [bp + 6]
    cmp word [es:bx], 0x34
    jl short L_0d58
    jmp near L_170f
L_0d58:
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0d6b
    jmp near L_170f
L_0d6b:
    push ss
    lea ax, [bp - 2]
    push ax
    push ss
    lea ax, [bp - 8]
    push ax
    push ss
    lea ax, [bp - 6]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0093   ; [reloc]
    add sp, 0x10
    TRR 0x0a, al, al
    je short L_0d98
    les bx, [bp + 6]
    mov al, byte [bp - 8]
    mov byte [es:bx + 5], al
    jmp short L_0da0
L_0d98:
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0
L_0da0:
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    neg al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x10,0x00,0x01   ; mov byte ptr es:[bx + 0x10], 1
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    jmp near L_170f
    db 0xe9,0x39,0x09
L_0dd6:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0de6
    jmp near L_170f
L_0de6:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x00a2   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0dfb
    jmp near L_170f
L_0dfb:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x25]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0e0b
    jmp near L_170f
L_0e0b:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xe], 0xff
    je short L_0e18
    jmp near L_170f
L_0e18:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 1
    je short L_0e7a
    push 2
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0039   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_0e7a
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0061   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    je short L_0e7a
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 3
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 6
    jmp near L_170f
L_0e7a:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 1
    je short L_0ef6
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 2
    jb short L_0ef6
    push 2
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0039   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_0ef6
    mov al, byte [bp + 0xa]
    push ax
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0070   ; [reloc]
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_0ef6
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 3
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    or word [es:bx + 0x2b], 0x18
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 0
    jmp near L_170f
L_0ef6:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x400
    jne short L_0f08
    jmp near L_0f88
L_0f08:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jg short L_0f88
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 8
    TRR 0x0a, al, al
    je short L_0f88
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_0f88
    mov al, byte [bp - 3]
    mov ah, 0
    dec ax
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0034   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_0f88
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 1
    jmp near L_170f
L_0f88:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jle short L_0f95
    jmp near L_11c3
L_0f95:
    push 3
    push word [bp + 8]
    push word [bp + 6]
    call 0x1389:0x0039   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    jne short L_0fac
    jmp near L_11c3
L_0fac:
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_036e
    add sp, 8
    TRR 0x0a, al, al
    je short L_1009
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_1009
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 0
    jmp near L_170f
L_1009:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 1
    jne short L_101b
    jmp near L_10be
L_101b:
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0075   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    jne short L_1035
    jmp near L_10be
L_1035:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_10be
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x400
    je short L_1073
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_10be
L_1073:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0xffcc
    push 0x726   ; [reloc]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x006b   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    je short L_10be
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 2
    jmp near L_170f
L_10be:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x200
    je short L_114a
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0075   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    je short L_114a
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x400
    je short L_1103
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_114a
L_1103:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jg short L_114a
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 4
    jmp near L_170f
L_114a:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 1
    jne short L_115c
    jmp near L_170f
L_115c:
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0075   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    jne short L_1176
    jmp near L_170f
L_1176:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jle short L_1198
    jmp near L_170f
L_1198:
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 2
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 5
    jmp near L_170f
    db 0xe9,0x4c,0x05
L_11c3:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jg short L_1233
    push 0x20
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1233
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x4000
    je short L_1233
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 4
    je short L_1233
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0x18], 0
    je short L_1233
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 4
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    push word [bp + 8]
    push word [bp + 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x32
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_170f
L_1233:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jle short L_1240
    jmp near L_12f2
L_1240:
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1253
    jmp near L_12f2
L_1253:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x40
    jne short L_1265
    jmp near L_12f2
L_1265:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 5
    jne short L_1272
    jmp near L_12f2
L_1272:
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 8
    TRR 0x0a, al, al
    je short L_12f2
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x1d
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx]
    test word [es:bx + 0x3e], 0x80
    je short L_12f2
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1e
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 5
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    jmp near L_170f
L_12f2:
    les bx, [bp + 6]
    cmp word [es:bx + 2], 0x14
    jle short L_12ff
    jmp near L_13e9
L_12ff:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x100
    jne short L_1311
    jmp near L_13e9
L_1311:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 6
    jne short L_131e
    jmp near L_13e9
L_131e:
    push ss
    lea ax, [bp - 3]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0000
    add sp, 8
    TRR 0x0a, al, al
    jne short L_1337
    jmp near L_13e9
L_1337:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0xffcc
    push 0x726   ; [reloc]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x00a7   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    jne short L_135d
    jmp near L_13e9
L_135d:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0xf7,0xff,0x00,0x08   ; test word ptr es:[bx - 9], 0x800
    jne short L_13e9
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x1d
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx]
    test word [es:bx + 0x3c], 4
    je short L_13e9
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1f
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    mov al, byte [bp - 3]
    add al, 0xff
    mov byte [es:bx + 0xc], al
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 6
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    les bx, [bp + 6]
    mov byte [es:bx + 0xd], 3
    jmp near L_170f
L_13e9:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x200
    jne short L_13fb
    jmp near L_14a4
L_13fb:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    add ax, strict word 3
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0x22]
    mov dh, 0
    TRR 0x3b, ax, dx
    jle short L_1417
    jmp near L_14a4
L_1417:
    push 0x40
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_14a4
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    add al, 3
    les bx, [bp + 6]
    mov byte [es:bx + 0x21], al
    push word [bp + 8]
    push word [bp + 6]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x4a
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    push ax
    push ss
    lea ax, [bp - 0xa8]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x846c
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xe
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp near L_170f
L_14a4:
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_14bc
    les bx, [bp + 6]
    mov al, byte [es:bx + 5]
    cbw
    TRR 0x0b, ax, ax
    je short L_14cf
L_14bc:
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_14cf
    jmp near L_170f
L_14cf:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 4
    jne short L_14dc
    jmp near L_170f
L_14dc:
    push 0xc
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1545
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_152f
    les bx, [bp + 6]
    mov al, byte [es:bx + 5]
    cbw
    TRR 0x0b, ax, ax
    jne short L_152f
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 5], al
    jmp near L_16d3
L_152f:
    les bx, [bp + 6]
    mov byte [es:bx + 4], 0
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0
    jmp near L_16d3
    db 0xe9,0x8e,0x01
L_1545:
    push ss
    lea ax, [bp - 2]
    push ax
    push ss
    lea ax, [bp - 8]
    push ax
    push ss
    lea ax, [bp - 6]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0093   ; [reloc]
    add sp, 0x10
    TRR 0x0a, al, al
    jne short L_1569
    jmp near L_1690
L_1569:
    les bx, [bp + 6]
    mov al, byte [bp - 8]
    mov byte [es:bx + 5], al
    cmp word [bp - 2], 0x6e
    jb short L_157c
    jmp near L_1635
L_157c:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x10
    jne short L_158e
    jmp near L_1635
L_158e:
    cmp word [bp - 2], 0x30
    jae short L_1607
    les bx, [bp + 6]
    cmp word [es:bx + 0x26], 0x14
    jb short L_15d9
    les bx, [bp + 6]
    cmp word [es:bx + 0x26], 0xbe
    ja short L_15d9
    cmp word [bp - 6], 0
    jne short L_15c7
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    jmp near L_16d3
L_15c7:
    les bx, [bp + 6]
    mov al, byte [bp - 6]
    neg al
    mov byte [es:bx + 4], al
    jmp near L_16d3
    db 0xe9,0xfa,0x00
L_15d9:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 5], al
    jmp near L_16d3
    db 0xe9,0xcc,0x00
L_1607:
    cmp word [bp - 6], 0
    jl short L_1617
    les bx, [bp + 6]
    mov byte [es:bx + 0xf], 0
    jmp short L_161f
L_1617:
    les bx, [bp + 6]
    mov byte [es:bx + 0xf], 1
L_161f:
    les bx, [bp + 6]
    mov byte [es:bx + 4], 0
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0
    jmp near L_16d3
    db 0xe9,0x9e,0x00
L_1635:
    cmp word [bp - 2], 6
    jae short L_1665
    cmp word [bp - 6], 0
    jl short L_164b
    les bx, [bp + 6]
    mov byte [es:bx + 0xf], 0
    jmp short L_1653
L_164b:
    les bx, [bp + 6]
    mov byte [es:bx + 0xf], 1
L_1653:
    les bx, [bp + 6]
    mov byte [es:bx + 4], 0
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0
    jmp short L_16d3
L_1665:
    cmp word [bp - 6], 0
    jne short L_1682
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    jmp short L_16d3
L_1682:
    les bx, [bp + 6]
    mov al, byte [bp - 6]
    mov byte [es:bx + 4], al
    jmp short L_16d3
    db 0xeb,0x43
L_1690:
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_16cb
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_16c3
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    les bx, [bp + 6]
    mov byte [es:bx + 4], al
    jmp short L_16cb
L_16c3:
    les bx, [bp + 6]
    mov byte [es:bx + 4], 0
L_16cb:
    les bx, [bp + 6]
    mov byte [es:bx + 5], 0
L_16d3:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jle short L_16e7
    les bx, [bp + 6]
    cmp byte [es:bx + 0xf], 0
    jne short L_16fd
L_16e7:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jge short L_1707
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_1707
L_16fd:
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 1
    jmp short L_170f
L_1707:
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
L_170f:
    leave
    retf
L_1711:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    cmp byte [es:bx + 0x25], 2
    jae short L_174f
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 4
    jne short L_174a
    les bx, [bp + 6]
    cmp byte [es:bx + 0x25], 1
    je short L_174a
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2a], 2
    jne short L_174f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8ff4], 0
    je short L_174f
L_174a:
    mov ax, 1
    jmp short L_1751
L_174f:
    TRR 0x33, ax, ax
L_1751:
    pop bp
    retf
L_1753:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    les bx, [bp + 8]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    les bx, [bp + 8]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    les bx, [bp + 8]
    mov ax, word [es:bx + 2]
    sar ax, 1
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_179b
    TRR 0x33, di, di
L_179b:
    cmp di, 8
    jl short L_17a3
    mov di, 7
L_17a3:
    les bx, [bp - 0xa]
    push es
    mov es, word [bp + 0xa]
    push bx
    mov bx, word [bp + 8]
    mov ax, word [es:bx]
    pop bx
    pop es
    sub ax, word [es:bx + 0x17]
    sar ax, 1
    TRR 0x8b, si, ax
    les bx, [bp - 0xa]
    push es
    mov es, word [bp + 0xa]
    push bx
    mov bx, word [bp + 8]
    mov ax, word [es:bx]
    pop bx
    pop es
    add ax, word [es:bx + 0x17]
    sar ax, 1
    mov word [bp - 2], ax
    TRR 0x0b, si, si
    jge short L_17da
    TRR 0x33, si, si
L_17da:
    cmp word [bp - 2], 0
    jge short L_17e5
    mov word [bp - 2], 0
L_17e5:
    cmp si, 0x69
    jl short L_17ed
    mov si, 0x68
L_17ed:
    cmp word [bp - 2], 0x69
    jl short L_17f8
    mov word [bp - 2], 0x68
L_17f8:
    les bx, [bp + 8]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1851
    mov ax, word [bp - 2]
    TRR 0x2b, ax, si
    inc ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    TRR 0x03, ax, si
    add ax, 0x8fa
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, word [bp - 2]
    TRR 0x2b, ax, si
    inc ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    TRR 0x03, ax, si
    add ax, 0x963
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    jmp short L_18c0
L_1851:
    mov ax, word [bp - 2]
    TRR 0x2b, ax, si
    inc ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    TRR 0x03, ax, si
    add ax, 0x4e0
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, word [bp - 2]
    TRR 0x2b, ax, si
    inc ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    TRR 0x03, ax, si
    add ax, 0x549
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, word [bp - 2]
    TRR 0x2b, ax, si
    inc ax
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x69
    imul dx
    TRR 0x03, ax, si
    add ax, 0x5b2
    push 0x726   ; [reloc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
L_18c0:
    pop di
    pop si
    leave
    retf
L_18c4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    les bx, [bp + 6]
    push word [es:bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov di, word [es:bx + 0x1a6]
    les bx, [bp + 6]
    cmp byte [es:bx + 0x24], 1
    je short L_1906
    jmp near L_1a32
L_1906:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 2
    je short L_191c
    mov byte [bp - 1], 0x12
    jmp near L_1ca7
L_191c:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_192c
    jmp near L_19e6
L_192c:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jle short L_195c
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jge short L_1944
    TRR 0x33, si, si
    jmp short L_197f
L_1944:
    les bx, [bp + 6]
    mov al, byte [es:bx + 5]
    cbw
    TRR 0x0b, ax, ax
    jne short L_1955
    mov si, 1
    jmp short L_197f
L_1955:
    mov si, 2
    jmp short L_197f
    db 0xeb,0x23
L_195c:
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jge short L_196b
    mov si, 5
    jmp short L_197f
L_196b:
    les bx, [bp + 6]
    mov al, byte [es:bx + 5]
    cbw
    TRR 0x0b, ax, ax
    jne short L_197c
    mov si, 4
    jmp short L_197f
L_197c:
    mov si, 3
L_197f:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x23]
    mov ah, 0
    TRR 0x03, ax, si
    mov bx, 6
    cwd
    idiv bx
    TRR 0x8b, bx, dx
    cmp bx, 5
    jbe short L_199a
    jmp near L_1ca7
L_199a:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xfd,0x1d   ; jmp word ptr cs:[bx + 0x1dfd]
    db 0xc6,0x46,0xfe,0x00,0xc6,0x46,0xff,0x02,0xe9,0xfb,0x02,0xc6,0x46,0xfe,0x00,0xc6,0x46,0xff,0x00,0xe9,0xf0,0x02,0xc6,0x46,0xfe,0x00,0xc6,0x46,0xff,0x01,0xe9,0xe5,0x02,0xc6,0x46,0xfe,0x01,0xc6,0x46,0xff,0x01,0xe9,0xda,0x02,0xc6,0x46,0xfe,0x01,0xc6,0x46,0xff,0x00,0xe9,0xcf,0x02,0xc6,0x46,0xfe,0x01,0xc6,0x46,0xff,0x02,0xe9,0xc4,0x02,0xe9,0xc1,0x02
L_19e6:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x23]
    mov ah, 0
    and ax, strict word 3
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_19fc
    jmp near L_1ca7
L_19fc:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xf5,0x1d   ; jmp word ptr cs:[bx + 0x1df5]
    db 0xc6,0x46,0xfe,0x00,0xc6,0x46,0xff,0x04,0xe9,0x99,0x02,0xc6,0x46,0xfe,0x01,0xc6,0x46,0xff,0x05,0xe9,0x8e,0x02,0xc6,0x46,0xfe,0x01,0xc6,0x46,0xff,0x04,0xe9,0x83,0x02,0xc6,0x46,0xfe,0x00,0xc6,0x46,0xff,0x05,0xe9,0x78,0x02,0xe9,0x75,0x02
L_1a32:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x24], 2
    jne short L_1a70
    les bx, [bp - 6]
    mov ax, word [es:bx + 0xa0]
    or ax, word [es:bx + 0xa2]
    je short L_1a52
    mov byte [bp - 1], 0x12
    jmp near L_1ca7
L_1a52:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1a66
    mov byte [bp - 1], 0
    jmp near L_1ca7
L_1a66:
    mov byte [bp - 1], 4
    jmp near L_1ca7
    db 0xe9,0x37,0x02
L_1a70:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jle short L_1ac2
    mov byte [bp - 2], 0
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jle short L_1a8f
    mov byte [bp - 1], 1
    jmp near L_1b77
L_1a8f:
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jge short L_1aa0
    mov byte [bp - 1], 2
    jmp near L_1b77
L_1aa0:
    cmp di, 7
    jle short L_1aac
    mov byte [bp - 1], 2
    jmp near L_1b77
L_1aac:
    cmp di, -7
    jge short L_1ab8
    mov byte [bp - 1], 1
    jmp near L_1b77
L_1ab8:
    mov byte [bp - 1], 0
    jmp near L_1b77
    db 0xe9,0xb5,0x00
L_1ac2:
    les bx, [bp + 6]
    cmp byte [es:bx + 4], 0
    jge short L_1b10
    mov byte [bp - 2], 1
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jle short L_1ae1
    mov byte [bp - 1], 1
    jmp near L_1b77
L_1ae1:
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jge short L_1af2
    mov byte [bp - 1], 2
    jmp near L_1b77
L_1af2:
    cmp di, 7
    jle short L_1afd
    mov byte [bp - 1], 1
    jmp short L_1b77
L_1afd:
    cmp di, -7
    jge short L_1b08
    mov byte [bp - 1], 2
    jmp short L_1b77
L_1b08:
    mov byte [bp - 1], 0
    jmp short L_1b77
    db 0xeb,0x67
L_1b10:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    mov byte [bp - 2], al
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jle short L_1b2a
    mov byte [bp - 1], 1
    jmp short L_1b77
L_1b2a:
    les bx, [bp + 6]
    cmp byte [es:bx + 5], 0
    jge short L_1b3a
    mov byte [bp - 1], 2
    jmp short L_1b77
L_1b3a:
    les bx, [bp + 6]
    test word [es:bx + 0x2b], 0x100
    jne short L_1b4b
    mov byte [bp - 1], 1
    jmp short L_1b77
L_1b4b:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1b67
    cmp ax, strict word 1
    je short L_1b6d
    cmp ax, strict word 2
    je short L_1b73
    jmp short L_1b77
L_1b67:
    mov byte [bp - 1], 0
    jmp short L_1b77
L_1b6d:
    mov byte [bp - 1], 2
    jmp short L_1b77
L_1b73:
    mov byte [bp - 1], 1
L_1b77:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x11], 0
    je short L_1bc7
    mov byte [bp - 1], 4
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 2
    jne short L_1b95
    mov byte [bp - 1], 0xf
    jmp short L_1ba3
L_1b95:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 1
    jne short L_1ba3
    mov byte [bp - 1], 5
L_1ba3:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x58]
    or ax, word [es:bx + 0x5a]
    je short L_1bbd
    jmp near L_1ca7
L_1bbd:
    mov byte [bp - 1], 4
    jmp near L_1ca7
    db 0xe9,0xe0,0x00
L_1bc7:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 2
    jne short L_1c19
    les bx, [bp + 6]
    cmp byte [es:bx + 0xd], 1
    jne short L_1bef
    les bx, [bp - 6]
    mov ax, word [es:bx + 0x74]
    or ax, word [es:bx + 0x76]
    je short L_1bef
    mov byte [bp - 1], 7
    jmp near L_1ca7
L_1bef:
    les bx, [bp + 6]
    cmp byte [es:bx + 0xd], 2
    jne short L_1c0f
    les bx, [bp - 6]
    mov ax, word [es:bx + 0xa8]
    or ax, word [es:bx + 0xaa]
    je short L_1c0f
    mov byte [bp - 1], 0x14
    jmp near L_1ca7
L_1c0f:
    mov byte [bp - 1], 3
    jmp near L_1ca7
    db 0xe9,0x8e,0x00
L_1c19:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 3
    jne short L_1c3e
    les bx, [bp - 6]
    mov ax, word [es:bx + 0x74]
    or ax, word [es:bx + 0x76]
    jne short L_1c36
    mov byte [bp - 1], 3
    jmp short L_1ca7
L_1c36:
    mov byte [bp - 1], 7
    jmp short L_1ca7
    db 0xeb,0x69
L_1c3e:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 1
    jne short L_1c5f
    les bx, [bp - 6]
    mov ax, word [es:bx + 0x9c]
    or ax, word [es:bx + 0x9e]
    je short L_1ca7
    mov byte [bp - 1], 0x11
    jmp short L_1ca7
    db 0xeb,0x48
L_1c5f:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 4
    jne short L_1c80
    les bx, [bp - 6]
    mov ax, word [es:bx + 0xa4]
    or ax, word [es:bx + 0xa6]
    je short L_1ca7
    mov byte [bp - 1], 0x13
    jmp short L_1ca7
    db 0xeb,0x27
L_1c80:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 5
    je short L_1c94
    les bx, [bp + 6]
    cmp byte [es:bx + 0x10], 6
    jne short L_1ca7
L_1c94:
    les bx, [bp - 6]
    mov ax, word [es:bx + 0xac]
    or ax, word [es:bx + 0xae]
    je short L_1ca7
    mov byte [bp - 1], 0x15
L_1ca7:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 0x58]
    or ax, word [es:bx + 0x5a]
    jne short L_1cd2
    les bx, [bp + 6]
    cmp byte [es:bx + 0x11], 0
    je short L_1cce
    mov byte [bp - 1], 4
    jmp short L_1cd2
L_1cce:
    mov byte [bp - 1], 0
L_1cd2:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1d12
    cmp byte [bp - 1], 0x12
    je short L_1d12
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x10]
    cbw
    TRR 0x0b, ax, ax
    jne short L_1d12
    les bx, [bp + 6]
    mov al, byte [es:bx + 5]
    cbw
    TRR 0x0b, ax, ax
    jne short L_1d12
    les bx, [bp + 6]
    mov al, byte [es:bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_1d12
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
L_1d12:
    les bx, [bp + 6]
    mov al, byte [bp - 2]
    mov byte [es:bx + 0xf], al
    les bx, [bp + 6]
    mov al, byte [bp - 1]
    mov byte [es:bx + 0x12], al
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    les bx, [bp - 0xa]
    cmp byte [es:bx + 0x1a], 0xff
    je short L_1d4d
    jmp near L_1dcc
L_1d4d:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    les bx, [bp + 6]
    mov dx, word [es:bx + 6]
    inc dx
    TRR 0x3b, ax, dx
    jle short L_1d65
    jmp near L_1dee
L_1d65:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 4
    je short L_1da5
    les bx, [bp + 6]
    cmp byte [es:bx + 0xe], 0xff
    jne short L_1d99
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 1
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    jmp short L_1dad
L_1d99:
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
    jmp short L_1dad
    db 0xeb,0x08
L_1da5:
    les bx, [bp + 6]
    mov byte [es:bx + 0x10], 0
L_1dad:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    les bx, [bp + 6]
    cmp ax, word [es:bx + 6]
    jg short L_1dee
    les bx, [bp + 6]
    mov word [es:bx + 6], 0
    jmp short L_1dee
    db 0xeb,0x22
L_1dcc:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    les bx, [bp + 6]
    cmp ax, word [es:bx + 6]
    jg short L_1dee
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    les bx, [bp + 6]
    mov word [es:bx + 6], ax
L_1dee:
    mov al, byte [bp - 1]
    pop di
    pop si
    leave
    retf
    db 0x03,0x1a,0x0e,0x1a,0x19,0x1a,0x24,0x1a,0xa1,0x19,0xac,0x19,0xb7,0x19,0xc2,0x19,0xcd,0x19,0xd8,0x19
L_1e09:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x30
    push si
    push di
    lea ax, [bp - 0x30]
    push ss
    push ax
    push ds
    push 0x842c
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff5], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8ff7]
    mov word [bp - 0x28], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x2b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1e68
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1e68:
    push word [bp - 0x28]
    push 0x8cc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7e5]
    push word [es:0x7e3]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push word [bp - 0x28]
    push 0x618c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7e9]
    push word [es:0x7e7]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x2c
    push ss
    lea ax, [bp - 0x30]
    push ax
    call 0x136f:0x0020   ; [reloc]
    add sp, 4
    push 2
    push 0
    push ss
    lea ax, [bp - 0x12]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 0x20], 0
    jmp short L_1ef7
L_1ed3:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2f,0x00   ; mov al, byte ptr es:[bx + 0x2f]
    mov ah, 0
    lea dx, [bp - 0x12]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 1
    inc word [bp - 0x20]
L_1ef7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 0x20]
    jg short L_1ed3
    cmp byte [bp - 0x12], 0
    je short L_1f20
    cmp byte [bp - 0x11], 0
    je short L_1f20
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff4], 1
    jmp short L_1f2b
L_1f20:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff4], 0
L_1f2b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x2d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_1f5a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_1f5a:
    mov word [bp - 0x20], 0
    jmp near L_29b9
L_1f62:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x15,0x00   ; mov ax, word ptr es:[bx + 0x15]
    db 0x26,0x8b,0x97,0x13,0x00   ; mov dx, word ptr es:[bx + 0x13]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push 0
    push cs
    call L_1753
    add sp, 6
    mov al, byte [bp - 0x20]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_0874
    add sp, 6
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    mov word [bp - 0x22], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    mov word [bp - 0x24], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_18c4
    add sp, 4
    mov byte [bp - 0x19], al
    mov al, byte [bp - 0x19]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x06,0x00   ; mov al, byte ptr es:[bx + 6]
    push ax
    mov al, byte [bp - 0x19]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    push word [es:bx + 0x5a]
    push word [es:bx + 0x58]
    call 0x1337:0x0025   ; [reloc]
    add sp, 6
    mov word [bp - 0x14], dx
    mov word [bp - 0x16], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jle short L_2083
    les bx, [bp - 0x16]
    mov al, byte [es:bx + 5]
    cbw
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x01,0x87,0x00,0x00   ; add word ptr es:[bx], ax
    jmp short L_20b8
L_2083:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jge short L_20b8
    les bx, [bp - 0x16]
    mov al, byte [es:bx + 5]
    cbw
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x29,0x87,0x00,0x00   ; sub word ptr es:[bx], ax
L_20b8:
    mov byte [bp - 0x1b], 1
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x05,0x00,0x00   ; cmp byte ptr es:[bx + 5], 0
    jle short L_20f0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    mov bx, word [es:bx + 0x11]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x01,0x87,0x02,0x00   ; add word ptr es:[bx + 2], ax
    jmp short L_2128
L_20f0:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x05,0x00,0x00   ; cmp byte ptr es:[bx + 5], 0
    jge short L_2124
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    mov bx, word [es:bx + 0x11]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x29,0x87,0x02,0x00   ; sub word ptr es:[bx + 2], ax
    jmp short L_2128
L_2124:
    mov byte [bp - 0x1b], 0
L_2128:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x02,0x00,0x14   ; cmp word ptr es:[bx + 2], 0x14
    jle short L_21a5
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x05,0x00,0x00   ; cmp byte ptr es:[bx + 5], 0
    jle short L_2173
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    mov bx, word [es:bx + 0x11]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x01,0x87,0x02,0x00   ; add word ptr es:[bx + 2], ax
    jmp short L_21a5
L_2173:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x05,0x00,0x00   ; cmp byte ptr es:[bx + 5], 0
    jge short L_21a5
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    mov bx, word [es:bx + 0x11]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x29,0x87,0x02,0x00   ; sub word ptr es:[bx + 2], ax
L_21a5:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x00,0x00,0x00   ; cmp word ptr es:[bx], 0
    jl short L_2229
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xbf,0x00,0x00,0xd2,0x00   ; cmp word ptr es:[bx], 0xd2
    jg short L_2229
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x02,0x00,0x00   ; cmp word ptr es:[bx + 2], 0
    jl short L_2229
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2224
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push cs
    call L_0849
    add sp, 2
    TRR 0x0a, al, al
    jne short L_2229
L_2224:
    mov ax, 1
    jmp short L_222b
L_2229:
    TRR 0x33, ax, ax
L_222b:
    mov byte [bp - 0x1d], al
    cmp byte [bp - 0x1d], 0
    je short L_2250
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x02,0x00,0x14   ; cmp word ptr es:[bx + 2], 0x14
    jg short L_2250
    mov ax, 1
    jmp short L_2252
L_2250:
    TRR 0x33, ax, ax
L_2252:
    mov byte [bp - 0x1e], al
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x11,0x00,0x00   ; cmp byte ptr es:[bx + 0x11], 0
    je short L_22b4
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x34c]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x03,0x87,0x02,0x00   ; add ax, word ptr es:[bx + 2]
    add ax, strict word 0xffea
    mov word [bp - 0x26], ax
    jmp short L_22fa
L_22b4:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x34c]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x03,0x87,0x02,0x00   ; add ax, word ptr es:[bx + 2]
    add ax, strict word 3
    mov word [bp - 0x26], ax
L_22fa:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x26]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x28,0x00   ; mov word ptr es:[bx + 0x28], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x10,0x00,0x05   ; cmp byte ptr es:[bx + 0x10], 5
    jne short L_234a
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0c,0x00,0xff   ; cmp byte ptr es:[bx + 0xc], 0xff
    je short L_234a
    push word [bp - 0x20]
    call 0x13d5:0x002a   ; [reloc]
    add sp, 2
L_234a:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_1711
    add sp, 4
    TRR 0x0a, al, al
    je short L_23e2
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x02,0x00,0x00   ; cmp word ptr es:[bx + 2], 0
    jl short L_23e2
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x00,0x00,0x00   ; cmp word ptr es:[bx], 0
    jl short L_23ca
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xbf,0x00,0x00,0xd2,0x00   ; cmp word ptr es:[bx], 0xd2
    jg short L_23ca
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x28,0x00   ; mov ax, word ptr es:[bx + 0x28]
    les bx, [bp - 0x16]
    sub ax, word [es:bx + 9]
    cmp ax, 0x96
    jb short L_23e2
L_23ca:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x25,0x00,0x02   ; mov byte ptr es:[bx + 0x25], 2
    jmp near L_2982
L_23e2:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_23ff
    jmp near L_25ea
L_23ff:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push cs
    call L_0849
    add sp, 2
    TRR 0x0a, al, al
    jne short L_2421
    jmp near L_25ea
L_2421:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x22]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x24]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x02,0x00   ; mov word ptr es:[bx + 2], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_248c
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    dec al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x04,0x00   ; mov byte ptr es:[bx + 4], al
    jmp short L_24b8
L_248c:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    neg al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x04,0x00   ; mov byte ptr es:[bx + 4], al
L_24b8:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_1711
    add sp, 4
    TRR 0x0a, al, al
    je short L_24f4
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x05,0x00   ; mov byte ptr es:[bx + 5], al
    jmp short L_2516
L_24f4:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    dec al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x05,0x00   ; mov byte ptr es:[bx + 5], al
L_2516:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2544
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x05,0x00,0x00   ; mov byte ptr es:[bx + 5], 0
L_2544:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jle short L_2572
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0f,0x00,0x00   ; cmp byte ptr es:[bx + 0xf], 0
    jne short L_25a2
L_2572:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jge short L_25b7
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_25b7
L_25a2:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x10,0x00,0x01   ; mov byte ptr es:[bx + 0x10], 1
L_25b7:
    mov byte [bp - 0x1b], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x06,0x00,0x00,0x00   ; mov word ptr es:[bx + 6], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_18c4
    add sp, 4
    jmp near L_2982
L_25ea:
    mov al, byte [bp - 0x1d]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2638
    mov al, byte [bp - 0x1e]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_25ff
    jmp near L_27cf
L_25ff:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x05,0x00,0x00   ; cmp byte ptr es:[bx + 5], 0
    jge short L_2619
    jmp near L_27cf
L_2619:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_1711
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2638
    jmp near L_27cf
L_2638:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x25,0x00,0x02   ; cmp byte ptr es:[bx + 0x25], 2
    jne short L_2652
    jmp near L_2982
L_2652:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x22]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x24]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x02,0x00   ; mov word ptr es:[bx + 2], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xc0,0x0b   ; test word ptr es:[bx + 0x2b], 0xbc0
    je short L_269b
    jmp near L_2726
L_269b:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    je short L_26e0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    neg al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x04,0x00   ; mov byte ptr es:[bx + 4], al
    jmp short L_2704
L_26e0:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x04,0x00   ; mov byte ptr es:[bx + 4], al
L_2704:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    dec al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x05,0x00   ; mov byte ptr es:[bx + 5], al
L_2726:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jle short L_2754
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0f,0x00,0x00   ; cmp byte ptr es:[bx + 0xf], 0
    jne short L_2784
L_2754:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jge short L_2799
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2799
L_2784:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x10,0x00,0x01   ; mov byte ptr es:[bx + 0x10], 1
L_2799:
    mov byte [bp - 0x1b], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x06,0x00,0x00,0x00   ; mov word ptr es:[bx + 6], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_18c4
    add sp, 4
    jmp near L_2982
    db 0xe9,0xb3,0x01
L_27cf:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_06dc
    add sp, 4
    TRR 0x0a, al, al
    jne short L_27ec
    jmp near L_2982
L_27ec:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x22]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x24]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x02,0x00   ; mov word ptr es:[bx + 2], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x11,0x00,0x00   ; cmp byte ptr es:[bx + 0x11], 0
    je short L_2870
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2870
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    shl al, 1
    dec al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x04,0x00   ; mov byte ptr es:[bx + 4], al
    jmp short L_28ca
L_2870:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x11,0x00,0x00   ; cmp byte ptr es:[bx + 0x11], 0
    je short L_28b5
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    neg al
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x04,0x00   ; mov byte ptr es:[bx + 4], al
    jmp short L_28ca
L_28b5:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x04,0x00,0x00   ; mov byte ptr es:[bx + 4], 0
L_28ca:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x05,0x00,0x00   ; mov byte ptr es:[bx + 5], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x06,0x00,0x00,0x00   ; mov word ptr es:[bx + 6], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jle short L_2923
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0f,0x00,0x00   ; cmp byte ptr es:[bx + 0xf], 0
    jne short L_2953
L_2923:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x04,0x00,0x00   ; cmp byte ptr es:[bx + 4], 0
    jge short L_2968
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_2968
L_2953:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x10,0x00,0x01   ; mov byte ptr es:[bx + 0x10], 1
L_2968:
    mov byte [bp - 0x1b], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_18c4
    add sp, 4
L_2982:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    mov al, byte [bp - 0x20]
    inc al
    push ax
    push cs
    call L_1753
    add sp, 6
    cmp byte [bp - 0x1b], 0
    je short L_29b6
    push word [bp - 0x20]
    call 0x12ff:0x0089   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_29b6
    dec word [bp - 0x20]
L_29b6:
    inc word [bp - 0x20]
L_29b9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 0x20]
    jle short L_29cc
    jmp near L_1f62
L_29cc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x2e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_29fb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_29fb:
    mov word [bp - 0x20], 0
    jmp near L_3bde
L_2a03:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x15,0x00   ; mov ax, word ptr es:[bx + 0x15]
    db 0x26,0x8b,0x97,0x13,0x00   ; mov dx, word ptr es:[bx + 0x13]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x06,0x00   ; mov ax, word ptr es:[bx + 6]
    mov word [bp - 0x18], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x12,0x00   ; mov al, byte ptr es:[bx + 0x12]
    mov byte [bp - 0x19], al
    mov al, byte [bp - 0x19]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x37
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2a99
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_2a99:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x06,0x00   ; mov al, byte ptr es:[bx + 6]
    push ax
    mov al, byte [bp - 0x19]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    push word [es:bx + 0x5a]
    push word [es:bx + 0x58]
    call 0x1337:0x0025   ; [reloc]
    add sp, 6
    mov word [bp - 0x14], dx
    mov word [bp - 0x16], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x38
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_2b00
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_2b00:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, strict word 0xc
    TRR 0x8b, si, ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x11,0x00,0x00   ; cmp byte ptr es:[bx + 0x11], 0
    je short L_2b95
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x34c]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x03,0x87,0x02,0x00   ; add ax, word ptr es:[bx + 2]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx + 0x52]
    cbw
    pop dx
    TRR 0x03, dx, ax
    add dx, -0x16
    mov word [bp - 0x26], dx
    jmp short L_2bdb
L_2b95:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x12ff:0x0039   ; [reloc]
    add sp, 2
    shl ax, 1
    mov dx, 0x6b3   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x34c]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x03,0x87,0x02,0x00   ; add ax, word ptr es:[bx + 2]
    add ax, strict word 3
    mov word [bp - 0x26], ax
L_2bdb:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x89,0xb7,0x26,0x00   ; mov word ptr es:[bx + 0x26], si
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, word [bp - 0x26]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x28,0x00   ; mov word ptr es:[bx + 0x28], ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x00,0x08   ; test word ptr es:[bx + 0x2b], 0x800
    je short L_2c5a
    push 0
    push 0
    push 0xff
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x26]
    push si
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x003e   ; [reloc]
    add sp, 0x16
    jmp near L_300d
L_2c5a:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x24,0x00   ; mov al, byte ptr es:[bx + 0x24]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_2c77
    jmp near L_2d44
L_2c77:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x32
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x26]
    push si
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x33
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x64,0x00   ; test word ptr es:[bx + 0x2b], 0x64
    jne short L_2cdc
    jmp near L_300d
L_2cdc:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    les bx, [bp - 0x10]
    mov ax, word [bp - 0x26]
    sub ax, word [es:bx + 0xd]
    push ax
    push si
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x23,0x00   ; mov al, byte ptr es:[bx + 0x23]
    db 0x26,0xfe,0x8f,0x23,0x00   ; dec byte ptr es:[bx + 0x23]
    mov ah, 0
    and ax, strict word 3
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x7499]
    push word [es:bx - 0x749b]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_300d
    db 0xe9,0xc9,0x02
L_2d44:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x24,0x00,0x01   ; cmp byte ptr es:[bx + 0x24], 1
    je short L_2d5e
    jmp near L_2ec6
L_2d5e:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x40], 2
    je short L_2dee
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x26]
    push si
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x06,0x00   ; mov ax, word ptr es:[bx + 6]
    inc ax
    pop dx
    TRR 0x3b, dx, ax
    jle short L_2dd3
    jmp near L_300d
L_2dd3:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x24,0x00,0x00   ; mov byte ptr es:[bx + 0x24], 0
    jmp near L_300d
    db 0xe9,0x1f,0x02
L_2dee:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x26]
    push si
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    les bx, [bp - 0x10]
    mov ax, word [bp - 0x26]
    sub ax, word [es:bx + 0xd]
    push ax
    push si
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x23,0x00   ; mov al, byte ptr es:[bx + 0x23]
    mov ah, 0
    and ax, strict word 3
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x7499]
    push word [es:bx - 0x749b]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x23,0x00,0x00   ; cmp byte ptr es:[bx + 0x23], 0
    je short L_2eab
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x8f,0x23,0x00   ; dec byte ptr es:[bx + 0x23]
    jmp near L_300d
L_2eab:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x24,0x00,0x00   ; mov byte ptr es:[bx + 0x24], 0
    jmp near L_300d
    db 0xe9,0x47,0x01
L_2ec6:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x24,0x00,0x02   ; cmp byte ptr es:[bx + 0x24], 2
    je short L_2ee0
    jmp near L_300d
L_2ee0:
    cmp byte [bp - 0x19], 0x12
    jne short L_2ee9
    jmp near L_2f97
L_2ee9:
    push 0x100
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x23,0x00   ; mov al, byte ptr es:[bx + 0x23]
    mov ah, 0
    mov dx, 0x19
    imul dx
    push ax
    push 1
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x26]
    push si
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x003e   ; [reloc]
    add sp, 0x16
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x23,0x00,0x00   ; cmp byte ptr es:[bx + 0x23], 0
    je short L_2f73
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x8f,0x23,0x00   ; dec byte ptr es:[bx + 0x23]
    jmp near L_300d
L_2f73:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x25,0x00,0x02   ; mov byte ptr es:[bx + 0x25], 2
    push word [bp - 0x20]
    call 0x13d5:0x0025   ; [reloc]
    add sp, 2
    jmp short L_300d
    db 0xeb,0x76
L_2f97:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x26]
    push si
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x06,0x00   ; mov ax, word ptr es:[bx + 6]
    inc ax
    pop dx
    TRR 0x3b, dx, ax
    jg short L_300d
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x25,0x00,0x02   ; mov byte ptr es:[bx + 0x25], 2
    push word [bp - 0x20]
    call 0x13d5:0x0025   ; [reloc]
    add sp, 2
L_300d:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x30,0x00,0x00   ; cmp byte ptr es:[bx + 0x30], 0
    je short L_3035
    push ss
    lea ax, [bp - 0x30]
    push ax
    mov al, byte [bp - 0x20]
    push ax
    call 0x12ff:0x00b1   ; [reloc]
    add sp, 6
L_3035:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x08,0x00   ; test word ptr es:[bx + 0x2b], 8
    je short L_309f
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x19]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x06,0x00   ; cmp ax, word ptr es:[bx + 6]
    jne short L_309f
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00a7   ; [reloc]
    add sp, 6
    jmp near L_3867
L_309f:
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x19]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x06,0x00   ; cmp ax, word ptr es:[bx + 6]
    je short L_30c3
    jmp near L_3867
L_30c3:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x24,0x00   ; mov al, byte ptr es:[bx + 0x24]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_30e0
    jmp near L_3867
L_30e0:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0e,0x00,0xff   ; cmp byte ptr es:[bx + 0xe], 0xff
    je short L_30fa
    jmp near L_3867
L_30fa:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0d,0x00   ; mov al, byte ptr es:[bx + 0xd]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_3117
    jmp near L_31cd
L_3117:
    push ss
    lea ax, [bp - 0x1a]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_036e
    add sp, 8
    TRR 0x0a, al, al
    je short L_3153
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp - 0x1a]
    add bl, 0xff
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
    jmp near L_3310
L_3153:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x12,0x00,0x03   ; cmp byte ptr es:[bx + 0x12], 3
    je short L_3181
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x12,0x00,0x0f   ; cmp byte ptr es:[bx + 0x12], 0xf
    jne short L_31a5
L_3181:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x33
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_31a5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 9
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
    jmp near L_3310
    db 0xe9,0x43,0x01
L_31cd:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x01   ; cmp byte ptr es:[bx + 0xd], 1
    je short L_31e7
    jmp near L_326d
L_31e7:
    push ss
    lea ax, [bp - 0x1a]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    push cs
    call L_0000
    add sp, 8
    TRR 0x0a, al, al
    je short L_3245
    mov al, byte [bp - 0x1a]
    mov ah, 0
    dec ax
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x1389:0x002f   ; [reloc]
    add sp, 6
    TRR 0x0a, al, al
    je short L_3245
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp - 0x1a]
    add bl, 0xff
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
    jmp near L_3310
L_3245:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 0xa
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
    jmp near L_3310
    db 0xe9,0xa3,0x00
L_326d:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x02   ; cmp byte ptr es:[bx + 0xd], 2
    je short L_32b2
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x04   ; cmp byte ptr es:[bx + 0xd], 4
    je short L_32b2
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x05   ; cmp byte ptr es:[bx + 0xd], 5
    jne short L_3310
L_32b2:
    push ss
    lea ax, [bp - 0x1a]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x0075   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    je short L_32ee
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp - 0x1a]
    add bl, 0xff
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
    jmp short L_3310
L_32ee:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 0xb
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
L_3310:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    inc al
    mov byte [bp - 0x1a], al
    mov al, byte [bp - 0x1a]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_339e
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x24
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx], 0
    jne short L_339e
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x06   ; cmp byte ptr es:[bx + 0xd], 6
    je short L_33c3
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x02,0x00,0x14   ; cmp word ptr es:[bx + 2], 0x14
    jg short L_339e
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 2
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx], 0x14
    jle short L_33c3
L_339e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 0xc
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
    jmp near L_3867
L_33c3:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x01   ; cmp byte ptr es:[bx + 0xd], 1
    jne short L_3416
    push word [bp - 0x20]
    call 0x1389:0x0020   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_33ee
    jmp near L_3867
L_33ee:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 0xf
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
    jmp near L_3867
    db 0xe9,0x51,0x04
L_3416:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x02   ; cmp byte ptr es:[bx + 0xd], 2
    je short L_3447
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x04   ; cmp byte ptr es:[bx + 0xd], 4
    je short L_3447
    jmp near L_3555
L_3447:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0e,0x00,0xff   ; cmp byte ptr es:[bx + 0xe], 0xff
    je short L_3461
    jmp near L_3555
L_3461:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1d]
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0x00   ; mov byte ptr es:[bx + 0xe], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x2e,0x00,0x00   ; mov byte ptr es:[bx + 0x2e], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    mov bl, byte [es:bx + 0x15]
    add bl, byte [bp - 0x26]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0a,0x00   ; mov byte ptr es:[bx + 0xa], al
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_350b
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    mov bx, word [es:bx + 0x13]
    TRR 0x03, bx, si
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x08,0x00   ; mov word ptr es:[bx + 8], ax
    jmp short L_3528
L_350b:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 0x10]
    TRR 0x8b, cx, si
    sub cx, word [es:bx + 0x13]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x89,0x8f,0x08,0x00   ; mov word ptr es:[bx + 8], cx
L_3528:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0f,0x00   ; mov al, byte ptr es:[bx + 0xf]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x0b,0x00   ; mov byte ptr es:[bx + 0xb], al
    jmp near L_3867
L_3555:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x00   ; cmp byte ptr es:[bx + 0xd], 0
    jne short L_35e3
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x3c], 8
    jne short L_35e3
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1d]
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00a7   ; [reloc]
    add sp, 6
    jmp near L_3867
L_35e3:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x03   ; cmp byte ptr es:[bx + 0xd], 3
    je short L_35fd
    jmp near L_3766
L_35fd:
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0xffcc
    push 0x726   ; [reloc]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x00a7   ; [reloc]
    add sp, 8
    TRR 0x0a, al, al
    jne short L_362c
    jmp near L_3741
L_362c:
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0xf7,0xff,0x00,0x08   ; test word ptr es:[bx - 9], 0x800
    je short L_3649
    jmp near L_3741
L_3649:
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bx, 0xffcc
    add bx, 0x17
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    les bx, [es:bx]
    test word [es:bx + 0x14], 2
    je short L_36ea
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_36ea
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x00,0x08   ; test word ptr es:[bx + 0x2b], 0x800
    je short L_36ea
    mov ax, word [bp - 0x20]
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
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0xffcc
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0x8f,0x2b,0x00,0x00,0x08   ; or word ptr es:[bx + 0x2b], 0x800
    jmp short L_3741
L_36ea:
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0xffcc
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0x8f,0xf7,0xff,0x00,0x08   ; or word ptr es:[bx - 9], 0x800
    mov al, byte [bp - 0x1a]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0xffcc
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_3741:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 0xd
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
    jmp near L_3867
L_3766:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x05   ; cmp byte ptr es:[bx + 0xd], 5
    jne short L_37d4
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1d]
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0xf5   ; mov byte ptr es:[bx + 0xe], 0xf5
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x2e,0x00,0x01   ; mov byte ptr es:[bx + 0x2e], 1
    jmp near L_3867
L_37d4:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0d,0x00,0x06   ; cmp byte ptr es:[bx + 0xd], 6
    jne short L_3845
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1d]
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00a7   ; [reloc]
    add sp, 6
    jmp short L_3867
L_3845:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 0xe
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x009d   ; [reloc]
    add sp, 4
L_3867:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x39
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_3896
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_3896:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0x87,0x06,0x00   ; inc word ptr es:[bx + 6]
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0e,0x00,0xff   ; cmp byte ptr es:[bx + 0xe], 0xff
    jne short L_38c4
    jmp near L_3bdb
L_38c4:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0c,0x00,0xff   ; cmp byte ptr es:[bx + 0xc], 0xff
    jne short L_3900
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 7
    jmp near L_3bdb
L_3900:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x2e,0x00,0x00   ; cmp byte ptr es:[bx + 0x2e], 0
    je short L_395d
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2e,0x00   ; mov al, byte ptr es:[bx + 0x2e]
    mov ah, 0
    mov dx, 0x21
    imul dx
    mov dx, 0x122b   ; [reloc]
    mov bx, 0xffdf
    add bx, 0xb
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_395d
    push ss
    lea ax, [bp - 0x30]
    push ax
    push word [bp - 0x20]
    call 0x1389:0x0025   ; [reloc]
    add sp, 6
    jmp near L_3bdb
L_395d:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0e,0x00   ; mov al, byte ptr es:[bx + 0xe]
    mov ah, 0
    mov word [bp - 0x18], ax
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x2e,0x00,0x00   ; cmp byte ptr es:[bx + 0x2e], 0
    je short L_39cb
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x2e,0x00   ; mov al, byte ptr es:[bx + 0x2e]
    mov ah, 0
    mov dx, 0x21
    imul dx
    mov dx, 0x122b   ; [reloc]
    mov bx, 0xffdf
    add bx, 0xb
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov byte [bp - 0x1c], al
    jmp short L_39cf
L_39cb:
    mov byte [bp - 0x1c], 6
L_39cf:
    mov al, byte [bp - 0x1c]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    jne short L_39f9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9094]
    mov dx, word [es:0x9092]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
L_39f9:
    mov al, byte [bp - 0x1c]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov al, byte [bp - 0x1c]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    jne short L_3a33
    push 0xf
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_3a33:
    mov al, byte [bp - 0x18]
    push ax
    mov al, byte [bp - 0x1c]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0xc]
    TRR 0x03, bx, ax
    push word [es:bx + 0x5a]
    push word [es:bx + 0x58]
    call 0x1337:0x0025   ; [reloc]
    add sp, 6
    mov word [bp - 0x14], dx
    mov word [bp - 0x16], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x30
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0b,0x00   ; mov al, byte ptr es:[bx + 0xb]
    push ax
    push 0x10
    push ss
    lea ax, [bp - 0x30]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0a,0x00   ; mov al, byte ptr es:[bx + 0xa]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x08,0x00   ; push word ptr es:[bx + 8]
    mov ax, word [bp - 0x16]
    add ax, strict word 6
    push word [bp - 0x14]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x31
    les bx, [bp - 0x10]
    test byte [es:bx + 0x1c], 2
    je short L_3afb
    push word [bp - 0x14]
    push word [bp - 0x16]
    push word [bp - 0xe]
    push word [bp - 0x10]
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x00ac   ; [reloc]
    add sp, 0xc
    jmp near L_3bdb
L_3afb:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0b,0x00   ; mov al, byte ptr es:[bx + 0xb]
    cbw
    TRR 0x0b, ax, ax
    jne short L_3b34
    les bx, [bp - 0x16]
    mov al, byte [es:bx + 5]
    cbw
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x01,0x87,0x08,0x00   ; add word ptr es:[bx + 8], ax
    jmp short L_3b52
L_3b34:
    les bx, [bp - 0x16]
    mov al, byte [es:bx + 5]
    cbw
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x29,0x87,0x08,0x00   ; sub word ptr es:[bx + 8], ax
L_3b52:
    inc word [bp - 0x18]
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x19]
    mov ah, 0
    inc ax
    cmp ax, word [bp - 0x18]
    jne short L_3b92
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00ac   ; [reloc]
    add sp, 6
L_3b92:
    les bx, [bp - 0x10]
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    cmp ax, word [bp - 0x18]
    jg short L_3bc4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7e2], 8
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    jmp short L_3bdb
L_3bc4:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    mov bl, byte [bp - 0x18]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0e,0x00   ; mov byte ptr es:[bx + 0xe], al
L_3bdb:
    inc word [bp - 0x20]
L_3bde:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    cmp ax, word [bp - 0x20]
    jle short L_3bf1
    jmp near L_2a03
L_3bf1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_3c20
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_3c20:
    push ss
    lea ax, [bp - 0x30]
    push ax
    call 0x12ef:0x005c   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x2f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_3c5c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x84a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_3c5c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8ff5], 0
    je short L_3c79
    call 0x1315:0x0070   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff5], 0
L_3c79:
    mov byte [bp - 1], 0
    mov byte [bp - 2], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    dec ax
    mov word [bp - 0x20], ax
    jmp short L_3cf1
L_3c92:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    jne short L_3cee
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x25,0x00,0x02   ; cmp byte ptr es:[bx + 0x25], 2
    je short L_3cee
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x2f,0x00,0x00   ; cmp byte ptr es:[bx + 0x2f], 0
    je short L_3cde
    mov byte [bp - 2], 1
    jmp short L_3ce2
L_3cde:
    mov byte [bp - 1], 1
L_3ce2:
    cmp byte [bp - 2], 0
    je short L_3cee
    cmp byte [bp - 1], 0
    jne short L_3cf7
L_3cee:
    dec word [bp - 0x20]
L_3cf1:
    cmp word [bp - 0x20], 0
    jge short L_3c92
L_3cf7:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_3d09
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3d0f
L_3d09:
    mov byte [bp - 3], 1
    jmp short L_3d13
L_3d0f:
    mov byte [bp - 3], 0
L_3d13:
    mov byte [bp - 4], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    dec ax
    mov word [bp - 0x20], ax
    jmp near L_3ece
L_3d29:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x25,0x00,0x02   ; cmp byte ptr es:[bx + 0x25], 2
    jne short L_3d5b
    push 0
    push word [bp - 0x20]
    call 0x13d5:0x004d   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff5], 1
    jmp near L_3ecb
L_3d5b:
    cmp byte [bp - 3], 0
    jne short L_3d64
    jmp near L_3ecb
L_3d64:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe4,0x0a   ; test word ptr es:[bx + 0x2b], 0xae4
    jne short L_3d7f
    jmp near L_3ecb
L_3d7f:
    mov byte [bp - 4], 1
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x30,0x00,0x00   ; mov byte ptr es:[bx + 0x30], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0x00,0x08   ; test word ptr es:[bx + 0x2b], 0x800
    jne short L_3df9
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    cmp byte [es:bx], 0
    je short L_3dd3
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_3df9
L_3dd3:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3e66
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_3e66
L_3df9:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xa7,0x2b,0x00,0x1b,0xf5   ; and word ptr es:[bx + 0x2b], 0xf51b
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x21,0x00,0x00   ; mov byte ptr es:[bx + 0x21], 0
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x23,0x00,0x0a   ; mov byte ptr es:[bx + 0x23], 0xa
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x24,0x00,0x02   ; mov byte ptr es:[bx + 0x24], 2
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x06,0x00,0x00,0x00   ; mov word ptr es:[bx + 6], 0
    jmp short L_3ec0
L_3e66:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xa7,0x2b,0x00,0x1b,0xf5   ; and word ptr es:[bx + 0x2b], 0xf51b
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx]
    push ax
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x2f,0x00   ; mov byte ptr es:[bx + 0x2f], al
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    push 0x726   ; [reloc]
    push ax
    call 0x13d5:0x00cf   ; [reloc]
    add sp, 4
L_3ec0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff5], 1
L_3ecb:
    dec word [bp - 0x20]
L_3ece:
    cmp word [bp - 0x20], 0
    jl short L_3ed7
    jmp near L_3d29
L_3ed7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8ff5], 0
    je short L_3ef4
    call 0x1315:0x0070   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ff5], 0
L_3ef4:
    cmp byte [bp - 4], 0
    je short L_3f09
    push 0x80
    push 0
    push 0x3b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_3f09:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    dec ax
    TRR 0x8b, di, ax
    jmp near L_3fbc
L_3f18:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_3f38
    jmp near L_3fbb
L_3f38:
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    TRR 0x8b, ax, di
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_3fbb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    dec ax
    mov word [bp - 0x20], ax
    jmp short L_3f9b
L_3f82:
    mov ax, word [bp - 0x20]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x39,0xbf,0x1b,0x00   ; cmp word ptr es:[bx + 0x1b], di
    je short L_3fa1
    dec word [bp - 0x20]
L_3f9b:
    cmp word [bp - 0x20], 0
    jge short L_3f82
L_3fa1:
    cmp word [bp - 0x20], 0
    jge short L_3fbb
    push di
    call 0x1322:0x0034   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8ffd], 1
L_3fbb:
    dec di
L_3fbc:
    TRR 0x0b, di, di
    jl short L_3fc3
    jmp near L_3f18
L_3fc3:
    call 0x13d5:0x0061   ; [reloc]
    pop di
    pop si
    leave
    retf
