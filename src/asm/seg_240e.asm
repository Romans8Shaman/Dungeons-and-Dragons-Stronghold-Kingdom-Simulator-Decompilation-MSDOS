; reconstructed from STRONG.EXE flat seg 240e (1102 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x432], 0
    jne short L_0015
    jmp near L_00fa
L_0015:
    les bx, [bp + 6]
    cmp word [es:bx + 8], 0xa000
    je short L_0023
    jmp near L_00fa
L_0023:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e1], 1
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8c]
    add ax, word [bx + 0x4be]
    mov bx, word [0x4de]
    shl bx, 1
    sub ax, word [bx + 0x4ce]
    les bx, [bp + 6]
    cmp ax, word [es:bx]
    jge short L_0050
    jmp near L_00fa
L_0050:
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8a]
    add ax, word [bx + 0x4c6]
    mov bx, word [0x4de]
    shl bx, 1
    sub ax, word [bx + 0x4d6]
    les bx, [bp + 6]
    cmp ax, word [es:bx + 2]
    jge short L_0073
    jmp near L_00fa
L_0073:
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8c]
    sub ax, word [bx + 0x4ce]
    les bx, [bp + 6]
    cmp ax, word [es:bx + 4]
    jg short L_00fa
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8a]
    sub ax, word [bx + 0x4d6]
    les bx, [bp + 6]
    cmp ax, word [es:bx + 6]
    jg short L_00fa
    mov word [0x4b8], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e0], 0
    je short L_00fa
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8c]
    sub ax, word [bx + 0x4ce]
    TRR 0x8b, si, ax
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8a]
    sub ax, word [bx + 0x4d6]
    TRR 0x8b, di, ax
    TRR 0x0b, si, si
    jge short L_00d6
    TRR 0x33, si, si
L_00d6:
    TRR 0x0b, di, di
    jge short L_00dc
    TRR 0x33, di, di
L_00dc:
    push di
    push si
    push 0x124a   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    push 0xa000
    call 0x03aa:0x02ec   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e0], 0
L_00fa:
    pop di
    pop si
    pop bp
    retf
L_00fe:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    cmp ax, word [bp + 6]
    jae short L_0119
    mov ax, word [bp + 6]
    mov word [bp - 2], ax
    jmp short L_0122
L_0119:
    les bx, [bp + 0xa]
    mov ax, word [es:bx]
    mov word [bp - 2], ax
L_0122:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 8]
    jae short L_0136
    mov ax, word [bp + 8]
    mov word [bp - 4], ax
    jmp short L_0140
L_0136:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 2]
    mov word [bp - 4], ax
L_0140:
    les bx, [bp + 0xa]
    mov ax, word [bp + 6]
    add ax, strict word 0x10
    cmp word [es:bx + 4], ax
    jbe short L_015a
    mov ax, word [bp + 6]
    add ax, strict word 0x10
    mov word [bp - 6], ax
    jmp short L_0164
L_015a:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 4]
    mov word [bp - 6], ax
L_0164:
    les bx, [bp + 0xa]
    mov ax, word [bp + 8]
    add ax, strict word 0x10
    cmp word [es:bx + 6], ax
    jbe short L_017e
    mov ax, word [bp + 8]
    add ax, strict word 0x10
    mov word [bp - 8], ax
    jmp short L_0188
L_017e:
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 6]
    mov word [bp - 8], ax
L_0188:
    mov ax, word [bp - 2]
    cmp ax, word [bp - 6]
    jle short L_0193
    jmp near L_0221
L_0193:
    mov ax, word [bp - 4]
    cmp ax, word [bp - 8]
    jle short L_019e
    jmp near L_0221
L_019e:
    mov ax, word [bp - 4]
    mov dx, 0x140
    imul dx
    mov dx, word [bp - 2]
    TRR 0x03, dx, ax
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 8]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    mov ax, word [bp - 4]
    sub ax, word [bp + 8]
    mov dx, 0x11
    imul dx
    add ax, word [bp - 2]
    sub ax, word [bp + 6]
    TRR 0x8b, si, ax
    mov ax, word [bp - 6]
    sub ax, word [bp - 2]
    inc ax
    mov word [bp - 0xa], ax
    mov ax, word [bp - 8]
    sub ax, word [bp - 4]
    inc ax
    mov word [bp - 0xc], ax
    cmp word [bp - 0xa], 0x11
    jbe short L_01ea
    mov word [bp - 0xa], 0x11
L_01ea:
    cmp word [bp - 0xc], 0x11
    jbe short L_01f5
    mov word [bp - 0xc], 0x11
L_01f5:
    TRR 0x33, di, di
    jmp short L_021c
L_01f9:
    push word [bp - 0xa]
    push word [bp - 0xe]
    push word [bp - 0x10]
    TRR 0x8b, ax, si
    add ax, strict word 0
    push 0x124a   ; [reloc]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    add word [bp - 0x10], 0x140
    add si, 0x11
    inc di
L_021c:
    cmp di, word [bp - 0xc]
    jb short L_01f9
L_0221:
    pop di
    pop si
    leave
    retf
L_0225:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x78e1]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0254
    push word [0x8b8a]
    mov ax, word [0x8b8c]
    shl ax, 1
    push ax
    call 0x12a6:0x0048   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e1], 0
L_0254:
    pop bp
    retf
L_0256:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x432], 0
    jne short L_026b
    jmp near L_0346
L_026b:
    les bx, [bp + 6]
    cmp word [es:bx + 8], 0xa000
    jne short L_02a1
    push cs
    call L_0225
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e0], 0
    je short L_028a
    jmp near L_0346
L_028a:
    push 0
    push word [0x8b8a]
    mov ax, word [0x8b8c]
    shl ax, 1
    push ax
    call 0x03aa:0x0372   ; [reloc]
    add sp, 6
    jmp near L_0346
L_02a1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e1], 1
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8c]
    sub ax, word [bx + 0x4ce]
    TRR 0x8b, si, ax
    mov bx, word [0x4de]
    shl bx, 1
    mov ax, word [0x8b8a]
    sub ax, word [bx + 0x4d6]
    TRR 0x8b, di, ax
    TRR 0x0b, si, si
    jge short L_02d0
    TRR 0x33, si, si
L_02d0:
    TRR 0x0b, di, di
    jge short L_02d6
    TRR 0x33, di, di
L_02d6:
    TRR 0x8b, ax, si
    add ax, strict word 0x10
    les bx, [bp + 6]
    cmp ax, word [es:bx]
    jl short L_0346
    les bx, [bp + 6]
    TRR 0x8b, ax, di
    add ax, strict word 0x10
    cmp word [es:bx + 2], ax
    jg short L_0346
    les bx, [bp + 6]
    cmp word [es:bx + 4], si
    jl short L_0346
    les bx, [bp + 6]
    cmp word [es:bx + 6], di
    jl short L_0346
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e0], 0
    je short L_0346
    push word [bp + 8]
    push word [bp + 6]
    push di
    push si
    push cs
    call L_00fe
    add sp, 8
    push di
    push si
    mov bx, word [0x4de]
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7470]
    push word [es:bx - 0x7472]
    les bx, [bp + 6]
    push word [es:bx + 8]
    call 0x03aa:0x02ec   ; [reloc]
    add sp, 0xa
L_0346:
    pop di
    pop si
    pop bp
    retf
L_034a:
    push bp
    TRR 0x8b, bp, sp
    push ds
    push 0x4e1
    call 0x0000:0x2747   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x432], 0
    je short L_0386
    call 0x038e:0x014b   ; [reloc]
    TRR 0x0a, al, al
    je short L_037a
    push 0x84
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_037a:
    mov word [0x8b8c], 0
    mov word [0x8b8a], 0
L_0386:
    pop bp
    retf
L_0388:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    call 0x12f8:0x003e   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x432], 0
    jne short L_03a4
    TRR 0x33, ax, ax
    jmp short L_03ff
L_03a4:
    nop
    push cs
    call L_0415
    mov byte [bp - 1], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e2], 0
    je short L_03e8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x938e]
    les bx, [bp + 6]
    mov word [es:bx], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x938c]
    les bx, [bp + 0xa]
    mov word [es:bx], ax
    or byte [bp - 1], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e2], 0
    jmp short L_03fa
L_03e8:
    les bx, [bp + 6]
    mov ax, word [0x8b8c]
    mov word [es:bx], ax
    les bx, [bp + 0xa]
    mov ax, word [0x8b8a]
    mov word [es:bx], ax
L_03fa:
    mov al, byte [bp - 1]
    mov ah, 0
L_03ff:
    leave
    retf
L_0401:
    push bp
    TRR 0x8b, bp, sp
    mov byte [0x8baf], 0
    mov byte [0x8bae], 0
    call 0x12a6:0x002a   ; [reloc]
    pop bp
    retf
L_0415:
    push bp
    TRR 0x8b, bp, sp
    push si
    call 0x12a6:0x002a   ; [reloc]
    TRR 0x8b, si, ax
    test si, 2
    je short L_042b
    mov byte [0x8baf], 1
L_042b:
    test si, 4
    je short L_0436
    mov byte [0x8bae], 1
L_0436:
    TRR 0x8b, ax, si
    and ax, strict word 1
    pop si
    pop bp
    retf
L_043e:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e0], 0
    pop bp
    retf
