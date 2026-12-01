; reconstructed from STRONG.EXE flat seg 354f (8097 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4e0], 0
    call 0x12de:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e0], 0
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 1], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov si, word [es:0xe4]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:0xe6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0xe8], 0
L_0055:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [bp - 4]
    jne short L_0070
    cmp dx, word [bp - 6]
    je short L_0091
L_0070:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    call 0x12bb:0x0020   ; [reloc]
    call 0x130c:0x004d   ; [reloc]
L_0091:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_00ba
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x12bb:0x0025   ; [reloc]
    call 0x12c4:0x0048   ; [reloc]
    call 0x12bb:0x007a   ; [reloc]
    jmp near L_01ae
L_00ba:
    push 0x1410   ; [reloc]
    push 0xe6
    push 0x1410   ; [reloc]
    push 0xe4
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    je short L_014f
    cmp byte [bp - 1], 0
    jne short L_00f0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], si
    jne short L_00f0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], di
    je short L_0153
L_00f0:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0105
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0xe8], 1
L_0105:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    mov dx, 0x140
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0xe4]
    mov dx, 0xa000
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0xea], al
    call 0x12bb:0x0025   ; [reloc]
    call 0x12c4:0x0048   ; [reloc]
    mov ax, 0xffff
    jmp short L_01ae
    db 0xeb,0x04
L_014f:
    mov byte [bp - 1], 1
L_0153:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    jne short L_0163
    jmp near L_0055
L_0163:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    mov dx, 0x140
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0xe4]
    mov dx, 0xa000
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0xea], al
    call 0x12bb:0x0025   ; [reloc]
    call 0x12c4:0x0048   ; [reloc]
    mov ax, 0xfffe
    jmp short L_01ae
    db 0xe9,0xa7,0xfe
L_01ae:
    pop di
    pop si
    leave
    retf
L_01b2:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896c], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x897b], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x15f], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    jne short L_01fd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897e], 3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897c], 0xb0
    jmp short L_0228
L_01fd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x897e], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0xf
    imul dx
    add ax, strict word 0xfff1
    add ax, strict word 0x1a
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x897c], ax
L_0228:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    je short L_024f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_024f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x897c]
    add ax, strict word 9
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x897e]
    add ax, strict word 0xd
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x897c]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x897e]
    push 0xa000
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x436], dx
    mov word [es:0x434], ax
    push 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x897c]
    mov dx, 0x140
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x897e]
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8b77]
    push word [es:0x8b75]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_02f9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x897e]
    call 0x12bb:0x002a   ; [reloc]
    add sp, 2
    push ax
    push 1
    push 0
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_02f9:
    pop bp
    retf
L_02fb:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 0xa]
    mov di, word [bp + 0xc]
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    mov dx, 0x140
    imul dx
    add ax, 0x2096
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cb]
    push word [es:0x89c9]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x2a
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    push 3
    call 0x1391:0x0048   ; [reloc]
    add sp, 2
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    mov dx, 0x140
    imul dx
    add ax, 0x2096
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89c7]
    push word [es:0x89c5]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x2a
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    push 0xf
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    pop di
    pop si
    pop bp
    retf
L_0404:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 0xc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0462
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 9
    jb short L_0462
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x18
    ja short L_0462
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb5
    jb short L_0462
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb5
    ja short L_0456
    mov ax, 1
    jmp short L_0458
L_0456:
    TRR 0x33, ax, ax
L_0458:
    or ax, strict word 0xe
    je short L_0462
    mov al, 0
    jmp near L_0530
L_0462:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    je short L_0472
    jmp near L_052e
L_0472:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x16
    jae short L_0482
    jmp near L_052e
L_0482:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x25
    jbe short L_0492
    jmp near L_052e
L_0492:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0x1a
    jae short L_04a2
    jmp near L_052e
L_04a2:
    mov ax, word [bp + 0xa]
    mov dx, 0xf
    imul dx
    add ax, strict word 0xfff1
    add ax, strict word 0x28
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0xe6]
    jb short L_052e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0xe6]
    sub ax, strict word 0x1a
    mov bx, 0xf
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1a
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0xe6]
    TRR 0x2b, dx, ax
    cmp dx, 0xe
    ja short L_052e
    mov ax, word [bp - 2]
    TRR 0x03, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    je short L_052e
    push si
    push word [bp - 2]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_02fb
    add sp, 8
    mov al, byte [bp - 2]
    inc al
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x8980], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    jmp short L_0530
L_052e:
    mov al, 0xff
L_0530:
    pop si
    leave
    retf
L_0533:
    push bp
    TRR 0x8b, bp, sp
    call 0x1342:0x0043   ; [reloc]
    push 0
    push 0x10
    push 0x1410   ; [reloc]
    push 0x44a
    push 0
    push 0
    push word [0x90a5]
    push word [0x90a3]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    pop bp
    retf
L_055b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    mov si, word [bp + 0x12]
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x26ad
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp - 0xa], ax
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov word [bp - 8], ax
    mov ax, word [bp - 8]
    add ax, strict word 0xb
    mov word [bp - 4], ax
    push 0
    push ss
    lea ax, [bp - 0xa]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    push ax
    push 0x16
    push word [bp + 8]
    push word [bp + 6]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x2a
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    push 0xf
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42c]
    les bx, [bp + 0xe]
    cmp ax, word [es:bx]
    jae short L_0637
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42c]
    mov word [bp - 0xa], ax
    push 0
    push ss
    lea ax, [bp - 0xa]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    push ax
    push 0x16
    push word [bp + 8]
    push word [bp + 6]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
L_0637:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x42c]
    les bx, [bp + 0xe]
    mov word [es:bx], ax
    push 0xf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push 0x5f
    call 0x12c4:0x002a   ; [reloc]
    add sp, 8
    pop si
    leave
    retf
L_0664:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 0xa]
    TRR 0x33, si, si
    jmp near L_06fb
L_0671:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    je short L_06fa
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    mov dx, 0x140
    imul dx
    add ax, 0x2096
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89c7]
    push word [es:0x89c5]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x2a
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    push 0xf
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_06fa:
    inc si
L_06fb:
    TRR 0x3b, si, di
    jge short L_0702
    jmp near L_0671
L_0702:
    pop di
    pop si
    pop bp
    retf
L_0706:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x26
    push si
    push di
    mov si, word [bp + 0xe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_075f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_075f:
    mov word [bp - 4], 0
    cmp si, 8
    jle short L_0770
    mov word [bp - 6], 8
    jmp short L_0773
L_0770:
    mov word [bp - 6], si
L_0773:
    mov byte [bp - 2], 0
    jmp short L_07a4
L_0779:
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bl, byte [bp - 2]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x26]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 2]
L_07a4:
    mov al, byte [bp - 2]
    mov ah, 0
    cmp ax, word [bp - 6]
    jl short L_0779
    cmp si, 8
    jle short L_07bb
    mov word [bp - 8], ds
    mov word [bp - 0xa], 0x2733
L_07bb:
    push word [bp - 6]
    push ss
    lea ax, [bp - 0x26]
    push ax
    push cs
    call L_0664
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp + 0x10]
    mov es, ax
    mov byte [es:0x8980], dl
    jmp short L_07e3
L_07d9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
L_07e3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp - 6]
    jg short L_0811
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x2a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx]
    or ax, word [ss:bx + 2]
    je short L_07d9
L_0811:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp - 6]
    jle short L_082c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0
L_082c:
    push cs
    call L_01b2
    call 0x13d0:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 1
L_0840:
    push cs
    call L_0000
    TRR 0x8b, di, ax
    TRR 0x8b, ax, di
    cmp ax, 0x5000
    jne short L_0850
    jmp near L_0903
L_0850:
    ja short L_0882
    cmp ax, 0x4838
    je short L_08ad
    ja short L_0870
    cmp ax, 0x11b
    jne short L_0861
    jmp near L_0c82
L_0861:
    cmp ax, 0x1c0d
    jne short L_0869
    jmp near L_0b46
L_0869:
    cmp ax, 0x4800
    je short L_08ad
    jmp short L_0840
L_0870:
    cmp ax, 0x4900
    jne short L_0878
    jmp near L_095a
L_0878:
    cmp ax, 0x4939
    jne short L_0880
    jmp near L_095a
L_0880:
    jmp short L_0840
L_0882:
    cmp ax, 0x5133
    jne short L_088a
    jmp near L_0a3f
L_088a:
    ja short L_089b
    cmp ax, 0x5032
    je short L_0903
    cmp ax, 0x5100
    jne short L_0899
    jmp near L_0a3f
L_0899:
    jmp short L_0840
L_089b:
    cmp ax, strict word 0xfffe
    jne short L_08a3
    jmp near L_0c82
L_08a3:
    cmp ax, strict word 0xffff
    jne short L_08ab
    jmp near L_0b1c
L_08ab:
    jmp short L_0840
L_08ad:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8980]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0xff
    jne short L_08d1
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 6]
    mov es, ax
    mov byte [es:0x8980], dl
L_08d1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_08fc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x2a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx]
    or ax, word [ss:bx + 2]
    je short L_08ad
L_08fc:
    push cs
    call L_01b2
    jmp near L_0840
L_0903:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    cmp ax, word [bp - 6]
    jle short L_0928
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0
L_0928:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_0953
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x2a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx]
    or ax, word [ss:bx + 2]
    je short L_0903
L_0953:
    push cs
    call L_01b2
    jmp near L_0840
L_095a:
    cmp si, 8
    jg short L_0962
    jmp near L_0840
L_0962:
    cmp word [bp - 4], 0
    jne short L_097b
    TRR 0x8b, ax, si
    dec ax
    mov bx, 7
    cwd
    idiv bx
    mov dx, 7
    imul dx
    mov word [bp - 4], ax
    jmp short L_097f
L_097b:
    sub word [bp - 4], 7
L_097f:
    push 0
    push 0x1c
    push ss
    lea ax, [bp - 0x26]
    push ax
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov byte [bp - 2], 0
    jmp short L_09c4
L_0996:
    mov al, byte [bp - 2]
    mov ah, 0
    add ax, word [bp - 4]
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bl, byte [bp - 2]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x26]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 2]
L_09c4:
    cmp byte [bp - 2], 7
    jae short L_09d6
    mov al, byte [bp - 2]
    mov ah, 0
    add ax, word [bp - 4]
    TRR 0x3b, ax, si
    jl short L_0996
L_09d6:
    push cs
    call L_0533
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_0a1c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0a1c:
    push 8
    push ss
    lea ax, [bp - 0x26]
    push ax
    push cs
    call L_0664
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 8
    push cs
    call L_01b2
    jmp near L_0840
    db 0xe9,0x01,0xfe
L_0a3f:
    cmp si, 8
    jg short L_0a47
    jmp near L_0840
L_0a47:
    mov ax, word [bp - 4]
    add ax, strict word 7
    TRR 0x3b, ax, si
    jl short L_0a58
    mov word [bp - 4], 0
    jmp short L_0a5c
L_0a58:
    add word [bp - 4], 7
L_0a5c:
    push 0
    push 0x1c
    push ss
    lea ax, [bp - 0x26]
    push ax
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov byte [bp - 2], 0
    jmp short L_0aa1
L_0a73:
    mov al, byte [bp - 2]
    mov ah, 0
    add ax, word [bp - 4]
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bl, byte [bp - 2]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x26]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 2]
L_0aa1:
    cmp byte [bp - 2], 7
    jae short L_0ab3
    mov al, byte [bp - 2]
    mov ah, 0
    add ax, word [bp - 4]
    TRR 0x3b, ax, si
    jl short L_0a73
L_0ab3:
    push cs
    call L_0533
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_0af9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0af9:
    push 8
    push ss
    lea ax, [bp - 0x26]
    push ax
    push cs
    call L_0664
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 8
    push cs
    call L_01b2
    jmp near L_0840
    db 0xe9,0x24,0xfd
L_0b1c:
    push 0
    push word [bp - 6]
    push ss
    lea ax, [bp - 0x26]
    push ax
    push cs
    call L_0404
    add sp, 8
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_0b39
    jmp near L_0840
L_0b39:
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x8980], dl
L_0b46:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    jbe short L_0b6e
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    dec ax
    push ax
    push ss
    lea ax, [bp - 0x26]
    push ax
    push cs
    call L_02fb
    add sp, 8
L_0b6e:
    cmp si, 8
    jg short L_0b76
    jmp near L_0c4d
L_0b76:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 8
    je short L_0b86
    jmp near L_0c4d
L_0b86:
    mov ax, word [bp - 4]
    add ax, strict word 7
    TRR 0x3b, ax, si
    jl short L_0b97
    mov word [bp - 4], 0
    jmp short L_0b9b
L_0b97:
    add word [bp - 4], 7
L_0b9b:
    push 0
    push 0x1c
    push ss
    lea ax, [bp - 0x26]
    push ax
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov byte [bp - 2], 0
    jmp short L_0be0
L_0bb2:
    mov al, byte [bp - 2]
    mov ah, 0
    add ax, word [bp - 4]
    shl ax, 2
    les bx, [bp + 0xa]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bl, byte [bp - 2]
    mov bh, 0
    shl bx, 2
    lea cx, [bp - 0x26]
    TRR 0x03, bx, cx
    mov word [ss:bx + 2], ax
    mov word [ss:bx], dx
    inc byte [bp - 2]
L_0be0:
    cmp byte [bp - 2], 7
    jae short L_0bf2
    mov al, byte [bp - 2]
    mov ah, 0
    add ax, word [bp - 4]
    TRR 0x3b, ax, si
    jl short L_0bb2
L_0bf2:
    push cs
    call L_0533
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_0c38
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0c38:
    push 8
    push ss
    lea ax, [bp - 0x26]
    push ax
    push cs
    call L_0664
    add sp, 6
    push cs
    call L_01b2
    jmp near L_0840
L_0c4d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_0c73
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    add al, byte [bp - 4]
    jmp short L_0c94
L_0c73:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 0
    jmp short L_0c94
L_0c82:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, 0
    jmp short L_0c94
    db 0xe9,0xac,0xfb
L_0c94:
    pop di
    pop si
    leave
    retf
L_0c98:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x5a
    push si
    mov si, word [bp + 0xa]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x91fc], 0
    mov byte [0x909c], 0
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_0cf4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_0cf4:
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    je short L_0d11
    push word [bp + 0xe]
    push word [bp + 0xc]
    push ss
    lea ax, [bp - 0x5a]
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_0d15
L_0d11:
    mov byte [bp - 0x5a], 0
L_0d15:
    push ss
    lea ax, [bp - 0x5a]
    push ax
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    mov byte [bp - 3], al
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x29
    push ax
    push 0xde
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    push ax
    push 0x16
    push 0xa000
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x2a
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    mov word [bp - 6], 0
    push si
    push ss
    lea ax, [bp - 6]
    push ax
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_055b
    add sp, 0xe
    push 0xa000
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    mov dx, 0x140
    imul dx
    add ax, 0x2096
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89c7]
    push word [es:0x89c5]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x13d0:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 1
L_0dc9:
    push cs
    call L_0000
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    and ax, 0xff
    cmp ax, strict word 0x20
    jae short L_0dde
    jmp near L_0e97
L_0dde:
    mov ax, word [bp - 2]
    and ax, 0xff
    cmp ax, strict word 0x7e
    jbe short L_0dec
    jmp near L_0e97
L_0dec:
    cmp byte [bp - 3], 0x4f
    jb short L_0df5
    jmp near L_0e97
L_0df5:
    mov ax, word [bp - 2]
    and ax, 0xff
    cmp ax, strict word 0x40
    jne short L_0e03
    jmp near L_0e97
L_0e03:
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x5a]
    TRR 0x03, ax, dx
    mov dl, byte [bp - 2]
    TRR 0x8b, bx, ax
    mov byte [ss:bx], dl
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x59]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ss
    lea ax, [bp - 0x5a]
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x2738
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    pop dx
    TRR 0x03, dx, ax
    add dx, 0x2a
    cmp dx, 0xdf
    ja short L_0e6c
    inc byte [bp - 3]
L_0e6c:
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x5a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    push si
    push ss
    lea ax, [bp - 6]
    push ax
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_055b
    add sp, 0xe
    jmp near L_0dc9
L_0e97:
    mov ax, word [bp - 2]
    cmp ax, 0x4b00
    je short L_0ece
    ja short L_0eb9
    cmp ax, 0x11b
    jne short L_0ea9
    jmp near L_105d
L_0ea9:
    cmp ax, 0xe08
    je short L_0ece
    cmp ax, 0x1c0d
    jne short L_0eb6
    jmp near L_0ff7
L_0eb6:
    jmp near L_0dc9
L_0eb9:
    cmp ax, 0x4b34
    je short L_0ece
    cmp ax, strict word 0xfffe
    jne short L_0ec6
    jmp near L_1068
L_0ec6:
    cmp ax, strict word 0xffff
    je short L_0f0b
    jmp near L_0dc9
L_0ece:
    cmp byte [bp - 3], 0
    jne short L_0ed7
    jmp near L_0dc9
L_0ed7:
    dec byte [bp - 3]
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x5a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    push si
    push ss
    lea ax, [bp - 6]
    push ax
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_055b
    add sp, 0xe
    jmp near L_0dc9
    db 0xe9,0xc1,0xfe,0xe9,0xbe,0xfe
L_0f0b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    jne short L_0f95
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 9
    jb short L_0f95
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x18
    ja short L_0f95
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb5
    jb short L_0f95
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe6], 0xb5
    ja short L_0f53
    mov ax, 1
    jmp short L_0f55
L_0f53:
    TRR 0x33, ax, ax
L_0f55:
    or ax, strict word 0xe
    je short L_0f95
    mov byte [0x909c], 1
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    je short L_0f83
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_0f83:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp near L_10a5
L_0f95:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    je short L_0fa5
    jmp near L_0dc9
L_0fa5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x16
    jae short L_0fb5
    jmp near L_0dc9
L_0fb5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe4], 0x25
    jbe short L_0fc5
    jmp near L_0dc9
L_0fc5:
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1a
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0xe6]
    jbe short L_0fde
    jmp near L_0dc9
L_0fde:
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x28
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0xe6]
    jae short L_0ff7
    jmp near L_0dc9
L_0ff7:
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1035
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    je short L_102f
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_102f:
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_10a5
L_1035:
    push ss
    lea ax, [bp - 0x5a]
    push ax
    mov al, byte [bp - 3]
    mov ah, 0
    inc ax
    cwd
    push dx
    push ax
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x1337:0x0048   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_10a5
L_105d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x91fc], 1
L_1068:
    mov byte [0x909c], 1
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    je short L_1091
    push word [bp + 0xe]
    push word [bp + 0xc]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_1091:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x844], 0
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_10a5
    db 0xe9,0x24,0xfd
L_10a5:
    pop si
    leave
    retf
L_10a8:
    push bp
    TRR 0x8b, bp, sp
    push 1
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0706
    add sp, 0xc
    pop bp
    retf
L_10c5:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    mov ax, word [bp + 8]
    or ax, word [bp + 0xa]
    je short L_10f2
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
L_10f2:
    push 2
    push ds
    push 0x273a
    push si
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    pop si
    pop bp
    retf
L_1104:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    push si
    push di
    mov di, word [bp + 6]
    TRR 0x33, si, si
    jmp short L_1139
L_1113:
    push 1
    push ss
    lea ax, [bp - 0x50]
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    push di
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    cmp ax, strict word 1
    jne short L_113e
    cmp byte [bp + si - 0x50], 0xa
    je short L_113e
    cmp byte [bp + si - 0x50], 0xd
    je short L_1139
    inc si
L_1139:
    cmp si, 0x4f
    jl short L_1113
L_113e:
    cmp byte [bp - 0x50], 0x1a
    jne short L_1146
    TRR 0x33, si, si
L_1146:
    mov byte [bp + si - 0x50], 0
    TRR 0x0b, si, si
    je short L_116d
    push ss
    lea ax, [bp - 0x50]
    push ax
    TRR 0x8b, ax, si
    inc ax
    cwd
    push dx
    push ax
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    push dx
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    jmp short L_1171
L_116d:
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
L_1171:
    pop di
    pop si
    leave
    retf
L_1175:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov word [bp - 2], 0
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x273d
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jl short L_1206
    push di
    push cs
    call L_1104
    add sp, 2
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x219f   ; [reloc]
    add sp, 4
    mov word [bp - 2], ax
    push word [bp - 4]
    push word [bp - 6]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    TRR 0x33, si, si
    jmp short L_11f8
L_11d5:
    push di
    push cs
    call L_1104
    add sp, 2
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
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    inc si
L_11f8:
    cmp si, word [bp - 2]
    jb short L_11d5
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_1206:
    mov ax, word [bp - 2]
    pop di
    pop si
    leave
    retf
L_120d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x273d
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1337:0x0061   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jl short L_1284
    push word [bp + 0xa]
    push ds
    push 0x2749
    push ss
    lea ax, [bp - 0x14]
    push ax
    call 0x0000:0x2c7f   ; [reloc]
    add sp, 0xa
    push ss
    lea ax, [bp - 0x14]
    push ax
    push di
    push cs
    call L_10c5
    add sp, 6
    TRR 0x33, si, si
    jmp short L_1276
L_125c:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    push di
    push cs
    call L_10c5
    add sp, 6
    inc si
L_1276:
    cmp si, word [bp + 0xa]
    jb short L_125c
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_1284:
    pop di
    pop si
    leave
    retf
L_1288:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 0xa]
    TRR 0x33, si, si
    jmp short L_12fb
L_1294:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    je short L_12e5
    push word [0x26ab]
    push word [0x26a9]
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x0000:0x2d01   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    je short L_12e5
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_12e5:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov word [es:bx + 2], 0
    mov word [es:bx], 0
    inc si
L_12fb:
    TRR 0x3b, si, di
    jb short L_1294
    pop di
    pop si
    pop bp
    retf
L_1303:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1e
    mov byte [bp - 1], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 1
L_1318:
    call 0x12c4:0x0048   ; [reloc]
    push cs
    call L_0533
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x2f3]
    mov ah, 0
    push ax
    push ds
    push 0x274c
    call 0x1337:0x004d   ; [reloc]
    add sp, 6
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x2f3], 0
    je short L_135a
    mov word [bp - 0x1c], ds
    mov word [bp - 0x1e], 0x2765
    jmp short L_1364
L_135a:
    mov word [bp - 0x1c], 0
    mov word [bp - 0x1e], 0
L_1364:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x2f3], 0x28
    jae short L_137b
    mov word [bp - 0x18], ds
    mov word [bp - 0x1a], 0x277c
    jmp short L_1385
L_137b:
    mov word [bp - 0x18], 0
    mov word [bp - 0x1a], 0
L_1385:
    mov word [bp - 0x14], ds
    mov word [bp - 0x16], 0x2793
    mov word [bp - 0x10], ds
    mov word [bp - 0x12], 0x2798
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    push 4
    push ss
    lea ax, [bp - 0x1e]
    push ax
    push ds
    push 0x279d
    push cs
    call L_0706
    add sp, 0xc
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 4
    ja short L_1436
    shl bx, 1
    db 0x2e,0xff,0xa7,0x44,0x14   ; jmp word ptr cs:[bx + 0x1444]
    db 0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0xf3,0x02,0x00,0x74,0x62,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xfe,0x0e,0xf3,0x02,0xeb,0x56,0xeb,0x54,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0xf3,0x02,0x28,0x73,0x47,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xfe,0x06,0xf3,0x02,0xeb,0x3b,0xeb,0x39,0x9a,0x48,0x00,0xc4,0x12,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0xf3,0x02,0xb4,0x00,0x50,0x1e,0x68,0xb3,0x27,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x06,0x52,0x50,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0x1e,0x68,0x32,0x27,0x9a,0x3e,0x00,0xc4,0x12,0x83,0xc4,0x04,0xeb,0x04,0xc6,0x46,0xff,0x01
L_1436:
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1442
    jmp near L_1318
L_1442:
    leave
    retf
    db 0x32,0x14,0xc7,0x13,0xe2,0x13,0xfd,0x13,0x32,0x14
L_144e:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    push 0xc31d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a03]
    push word [es:0x8a01]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    pop bp
    retf
L_1470:
    push bp
    TRR 0x8b, bp, sp
    push cs
    call L_144e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x1d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb7
    push 0xf
    push 0xcf
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x27e4
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    pop bp
    retf
L_14b1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x32
    push si
    push di
    lea ax, [bp - 0x32]
    push ss
    push ax
    push ds
    push 0x26b7
    mov cx, 0x20
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x10]
    push ss
    push ax
    push ds
    push 0x26d7
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    push ds
    push 0x2851
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    push 0xa000
    push 0x9af
    push word [0x90a1]
    push word [0x909f]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    call 0x13ac:0x0034   ; [reloc]
    push cs
    call L_0533
    push 0
    push 0x190
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    push 0
    push 0x190
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    mov byte [bp - 2], 0
L_1532:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4756], 0
    je short L_1549
    mov word [bp - 0x2c], ds
    mov word [bp - 0x2e], 0x27f4
    jmp short L_1553
L_1549:
    mov word [bp - 0x2c], 0
    mov word [bp - 0x2e], 0
L_1553:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8990]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1579
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x4756], 0
    je short L_1579
    mov word [bp - 0x14], ds
    mov word [bp - 0x16], 0x283f
    jmp short L_1583
L_1579:
    mov word [bp - 0x14], 0
    mov word [bp - 0x16], 0
L_1583:
    push 8
    push ss
    lea ax, [bp - 0x32]
    push ax
    push ds
    push 0x2863
    push cs
    call L_10a8
    add sp, 0xa
    mov byte [bp - 0x11], al
    push ds
    push 0x2732
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov al, byte [bp - 0x11]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 8
    jbe short L_15b3
    jmp near L_1a93
L_15b3:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xd6,0x1a   ; jmp word ptr cs:[bx + 0x1ad6]
    db 0x0e,0xe8,0x75,0xef,0xc6,0x46,0xff,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0x56,0x47,0x00,0x74,0x25,0x80,0x3e,0x9b,0x90,0x00,0x74,0x1e,0x6a,0x02,0x16,0x8d,0x46,0xf0,0x50,0x1e,0x68,0x75,0x28,0x0e,0xe8,0xc3,0xfa,0x83,0xc4,0x0a,0x3c,0x01,0x75,0x0c,0xc6,0x46,0xff,0x01,0xeb,0x06,0xeb,0x04,0xc6,0x46,0xff,0x01,0x0e,0xe8,0x37,0xef,0x80,0x7e,0xff,0x00,0x75,0x03,0xe9,0x8e,0x04,0x9a,0x52,0x00,0xe3,0x12,0x90,0x0e,0xe8,0xd9,0x04,0xe9,0x81,0x04,0xe9,0x7e,0x04,0x0e,0xe8,0x1a,0xef,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0x64,0xfc,0x83,0xc4,0x06,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0x44,0xfb,0x83,0xc4,0x04,0x8b,0xf0,0x33,0xff,0xeb,0x2c,0x8b,0xc7,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0x26,0x8b,0x07,0x26,0x0b,0x47,0x02,0x75,0x18,0x8b,0xc7,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0xa1,0xab,0x26,0x8b,0x16,0xa9,0x26,0x26,0x89,0x47,0x02,0x26,0x89,0x17,0x47,0x3b,0xfe,0x72,0xd0,0x83,0xfe,0x64,0x73,0x18,0x8b,0xc6,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0xa1,0xab,0x26,0x8b,0x16,0xa9,0x26,0x26,0x89,0x47,0x02,0x26,0x89,0x17,0x46,0x0e,0xe8,0xe4,0xfd,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x1e,0x68,0x93,0x28,0x0e,0xe8,0x0d,0xfa,0x83,0xc4,0x0a,0x88,0x46,0xf9,0x0e,0xe8,0xa9,0xfd,0x80,0x7e,0xf9,0x00,0x75,0x03,0xe9,0xe6,0x01,0xff,0x36,0xab,0x26,0xff,0x36,0xa9,0x26,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xff,0x77,0xfe,0x26,0xff,0x77,0xfc,0x9a,0x01,0x2d,0x00,0x00,0x83,0xc4,0x08,0x0b,0xc0,0x75,0x35,0x0e,0xe8,0x55,0xee,0x0e,0xe8,0x8e,0xfd,0x6a,0x00,0x6a,0x00,0x6a,0x00,0x1e,0x68,0x9e,0x28,0x0e,0xe8,0xa8,0xf5,0x83,0xc4,0x0a,0x8a,0x5e,0xf9,0xb7,0x00,0xc1,0xe3,0x02,0x8e,0x46,0xfc,0x03,0x5e,0xfa,0x26,0x89,0x57,0xfe,0x26,0x89,0x47,0xfc,0x0e,0xe8,0x41,0xfd,0xeb,0x47,0x0e,0xe8,0x20,0xee,0x0e,0xe8,0x59,0xfd,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xff,0x77,0xfe,0x26,0xff,0x77,0xfc,0x6a,0x00,0x1e,0x68,0xbf,0x28,0x0e,0xe8,0x5f,0xf5,0x83,0xc4,0x0a,0x8a,0x5e,0xf9,0xb7,0x00,0xc1,0xe3,0x02,0x8e,0x46,0xfc,0x03,0x5e,0xfa,0x26,0x89,0x57,0xfe,0x26,0x89,0x47,0xfc,0x0e,0xe8,0xf8,0xfc,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0x8b,0x47,0xfc,0x26,0x0b,0x47,0xfe,0x74,0x68,0xff,0x36,0xab,0x26,0xff,0x36,0xa9,0x26,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xff,0x77,0xfe,0x26,0xff,0x77,0xfc,0x9a,0x01,0x2d,0x00,0x00,0x83,0xc4,0x08,0x0b,0xc0,0x75,0x3c,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xff,0x77,0xfe,0x26,0xff,0x77,0xfc,0x9a,0x70,0x00,0x37,0x13,0x83,0xc4,0x04,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xc7,0x47,0xfe,0x00,0x00,0x26,0xc7,0x47,0xfc,0x00,0x00,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0x8b,0x47,0xfc,0x26,0x0b,0x47,0xfe,0x75,0x03,0xe9,0x9f,0x00,0x8a,0x46,0xf9,0x50,0x9a,0x25,0x00,0x47,0x13,0x83,0xc4,0x02,0x0a,0xc0,0x74,0x07,0xc6,0x06,0x9b,0x90,0x00,0xeb,0x1c,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xc7,0x47,0xfe,0x00,0x00,0x26,0xc7,0x47,0xfc,0x00,0x00,0x33,0xff,0xeb,0x3b,0xff,0x36,0xab,0x26,0xff,0x36,0xa9,0x26,0x8b,0xc7,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0x26,0xff,0x77,0x02,0x26,0xff,0x37,0x9a,0x01,0x2d,0x00,0x00,0x83,0xc4,0x08,0x0b,0xc0,0x75,0x15,0x8b,0xc7,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0x26,0xc7,0x47,0x02,0x00,0x00,0x26,0xc7,0x07,0x00,0x00,0x47,0x3b,0xfe,0x72,0xc1,0xeb,0x01,0x4e,0x0b,0xf6,0x74,0x14,0x8b,0xc6,0x48,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0x26,0x8b,0x07,0x26,0x0b,0x47,0x02,0x74,0xe7,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0x7c,0xf9,0x83,0xc4,0x06,0x0e,0xe8,0x9b,0xec,0xe9,0xf8,0x01,0x0e,0xe8,0x94,0xec,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0xde,0xf9,0x83,0xc4,0x06,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0xbe,0xf8,0x83,0xc4,0x04,0x8b,0xf0,0x0e,0xe8,0xb0,0xfb,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x1e,0x68,0xe4,0x28,0x0e,0xe8,0xd9,0xf7,0x83,0xc4,0x0a,0x88,0x46,0xf9,0x0e,0xe8,0x75,0xfb,0x80,0x7e,0xf9,0x00,0x74,0x59,0xc6,0x46,0xff,0x00,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0x56,0x47,0x00,0x74,0x29,0x80,0x3e,0x9b,0x90,0x00,0x74,0x22,0x0e,0xe8,0x38,0xec,0x6a,0x02,0x16,0x8d,0x46,0xf0,0x50,0x1e,0x68,0x75,0x28,0x0e,0xe8,0x9e,0xf7,0x83,0xc4,0x0a,0x3c,0x01,0x75,0x0c,0xc6,0x46,0xff,0x01,0xeb,0x06,0xeb,0x04,0xc6,0x46,0xff,0x01,0x0e,0xe8,0x12,0xec,0x80,0x7e,0xff,0x00,0x74,0x11,0x8a,0x46,0xf9,0x50,0x9a,0x20,0x00,0x47,0x13,0x83,0xc4,0x02,0xc6,0x06,0x9b,0x90,0x00,0x0e,0xe8,0xf7,0xeb,0xe9,0x54,0x01,0x0e,0xe8,0xf0,0xeb,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0x3a,0xf9,0x83,0xc4,0x06,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0x1a,0xf8,0x83,0xc4,0x04,0x8b,0xf0,0x0e,0xe8,0x0c,0xfb,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x1e,0x68,0xef,0x28,0x0e,0xe8,0x35,0xf7,0x83,0xc4,0x0a,0x88,0x46,0xf9,0x0e,0xe8,0xd1,0xfa,0x80,0x7e,0xf9,0x00,0x75,0x03,0xe9,0x9f,0x00,0x0e,0xe8,0xa9,0xeb,0x6a,0x02,0x16,0x8d,0x46,0xf0,0x50,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xff,0x77,0xfe,0x26,0xff,0x77,0xfc,0x1e,0x68,0xfc,0x28,0x9a,0x4d,0x00,0x37,0x13,0x83,0xc4,0x08,0x52,0x50,0x0e,0xe8,0xed,0xf6,0x83,0xc4,0x0a,0x3c,0x01,0x75,0x63,0x8a,0x46,0xf9,0x50,0x9a,0x2a,0x00,0x47,0x13,0x83,0xc4,0x02,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xff,0x77,0xfe,0x26,0xff,0x77,0xfc,0x9a,0x70,0x00,0x37,0x13,0x83,0xc4,0x04,0x8a,0x46,0xf9,0xb4,0x00,0xc1,0xe0,0x02,0x8e,0x46,0xfc,0x03,0x46,0xfa,0x8b,0xd8,0x26,0xc7,0x47,0xfe,0x00,0x00,0x26,0xc7,0x47,0xfc,0x00,0x00,0xeb,0x01,0x4e,0x0b,0xf6,0x74,0x14,0x8b,0xc6,0x48,0xc1,0xe0,0x02,0xc4,0x5e,0xfa,0x03,0xd8,0x26,0x8b,0x07,0x26,0x0b,0x47,0x02,0x74,0xe7,0x56,0xff,0x76,0xfc,0xff,0x76,0xfa,0x0e,0xe8,0xdd,0xf7,0x83,0xc4,0x06,0x0e,0xe8,0xfc,0xea,0xeb,0x5a,0x0e,0xe8,0xf6,0xea,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0x56,0x47,0x00,0x74,0x0a,0x6a,0x00,0x9a,0x25,0x00,0x47,0x13,0x83,0xc4,0x02,0x6a,0x00,0x9a,0x20,0x00,0xce,0x12,0x83,0xc4,0x02,0xeb,0x33,0x0e,0xe8,0x9f,0xf8,0x0e,0xe8,0xcb,0xea,0xeb,0x29,0x9a,0x25,0x00,0xc8,0x13,0xeb,0x22,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xa0,0x90,0x89,0xb4,0x00,0x0b,0xc0,0x75,0x13,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0x56,0x47,0x00,0x74,0x06,0xc6,0x46,0xfe,0x01,0xeb,0x00
L_1a93:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x4756]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1aa5
    jmp near L_1532
L_1aa5:
    mov al, byte [bp - 2]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1ab1
    jmp near L_1532
L_1ab1:
    push si
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_1288
    add sp, 6
    push word [bp - 4]
    push word [bp - 6]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    call 0x1391:0x0057   ; [reloc]
    pop di
    pop si
    leave
    retf
    db 0x71,0x1a,0xba,0x15,0x15,0x16,0x9b,0x18,0x3f,0x19,0x39,0x1a,0x60,0x1a,0x6a,0x1a,0x71,0x1a
L_1ae8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x52
    lea ax, [bp - 0x1e]
    push ss
    push ax
    push ds
    push 0x26e3
    mov cx, 0x14
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x32]
    push ss
    push ax
    push ds
    push 0x26f7
    mov cx, 0x14
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x52]
    push ss
    push ax
    push ds
    push 0x270b
    mov cx, 0x20
    call 0x0000:0x094f   ; [reloc]
    push 7
    push ss
    lea ax, [bp - 0x52]
    push ax
    push ds
    push 0x2979
    push cs
    call L_10a8
    add sp, 0xa
    mov byte [bp - 9], al
    push cs
    call L_0533
    cmp byte [bp - 9], 8
    jne short L_1b43
    jmp near L_1d0d
L_1b43:
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1b4f
    jmp near L_1d0d
L_1b4f:
    cmp byte [bp - 9], 7
    jne short L_1b6f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x26e1], ax
    mov word [0x26df], dx
    jmp short L_1b9a
L_1b6f:
    cmp byte [bp - 9], 1
    jne short L_1b7d
    call 0x1347:0x002f   ; [reloc]
    jmp near L_1d0d
L_1b7d:
    mov al, byte [bp - 9]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x26]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov ax, word [ss:bx + 2]
    mov dx, word [ss:bx]
    mov word [0x26e1], ax
    mov word [0x26df], dx
L_1b9a:
    push word [0x26e1]
    push word [0x26df]
    call 0x0000:0x0730   ; [reloc]
    add sp, 4
    mov al, byte [bp - 9]
    add al, 0xff
    mov byte [bp - 0xa], al
    push 5
    push ss
    lea ax, [bp - 0x32]
    push ax
    push ds
    push 0x298a
    push cs
    call L_10a8
    add sp, 0xa
    mov byte [bp - 9], al
    push cs
    call L_0533
    cmp byte [bp - 9], 5
    jne short L_1bd4
    jmp near L_1d0d
L_1bd4:
    mov al, byte [bp - 9]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1be0
    jmp near L_1d0d
L_1be0:
    cmp byte [bp - 9], 4
    je short L_1be9
    jmp near L_1ce4
L_1be9:
    push 6
    push ds
    push 0x299b
    nop
    push cs
    call L_1d55
    add sp, 6
    mov word [bp - 8], ax
    push cs
    call L_0533
    cmp word [bp - 8], 0
    jge short L_1c13
    cmp byte [0x909c], 0
    je short L_1c0e
    jmp near L_1d0d
L_1c0e:
    mov word [bp - 8], 0
L_1c13:
    push 6
    push ds
    push 0x29b5
    nop
    push cs
    call L_1d55
    add sp, 6
    mov word [bp - 6], ax
    push cs
    call L_0533
    cmp word [bp - 6], 0
    jge short L_1c3d
    cmp byte [0x909c], 0
    je short L_1c38
    jmp near L_1d0d
L_1c38:
    mov word [bp - 6], 0
L_1c3d:
    push 6
    push ds
    push 0x29d2
    nop
    push cs
    call L_1d55
    add sp, 6
    mov word [bp - 4], ax
    push cs
    call L_0533
    cmp word [bp - 4], 0
    jge short L_1c67
    cmp byte [0x909c], 0
    je short L_1c62
    jmp near L_1d0d
L_1c62:
    mov word [bp - 4], 0
L_1c67:
    push 6
    push ds
    push 0x29ed
    nop
    push cs
    call L_1d55
    add sp, 6
    mov word [bp - 2], ax
    push cs
    call L_0533
    cmp word [bp - 2], 0
    jge short L_1c91
    cmp byte [0x909c], 0
    je short L_1c8c
    jmp near L_1d0d
L_1c8c:
    mov word [bp - 2], 0
L_1c91:
    mov ax, word [bp - 8]
    add ax, word [bp - 6]
    add ax, word [bp - 4]
    add ax, word [bp - 2]
    cmp ax, strict word 0x3c
    jle short L_1cb0
    push ds
    push 0x2a02
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_1d0d
L_1cb0:
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 8]
    mov es, ax
    mov byte [es:0x5dcf], dl
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 6]
    mov es, ax
    mov byte [es:0x5dd7], dl
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 4]
    mov es, ax
    mov byte [es:0x5ddf], dl
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 2]
    mov es, ax
    mov byte [es:0x5de7], dl
L_1ce4:
    mov al, byte [bp - 9]
    mov byte [0x909d], al
    mov al, byte [bp - 0xa]
    mov byte [0x909e], al
    push ds
    push 0x2a28
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    call 0x12e3:0x002f   ; [reloc]
    push ds
    push 0x2a3a
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_1d0d:
    leave
    retf
L_1d0f:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_1d47
L_1d17:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx - 0x7ae7], 2
    je short L_1d44
    les bx, [bp + 6]
    mov al, byte [es:bx]
    cbw
    push ax
    TRR 0x8b, ax, si
    mov dx, 0xa
    imul dx
    pop dx
    TRR 0x03, dx, ax
    add dx, -0x30
    TRR 0x8b, si, dx
L_1d44:
    inc word [bp + 6]
L_1d47:
    les bx, [bp + 6]
    cmp byte [es:bx], 0
    jne short L_1d17
    TRR 0x8b, ax, si
    pop si
    pop bp
    retf
L_1d55:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x5a
    push si
    mov si, word [bp + 0xa]
    mov byte [0x909c], 0
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    je short L_1da6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0xb
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_1da6:
    mov byte [bp - 3], 0
    mov byte [bp - 0x5a], 0
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x27
    push ax
    push 0xde
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    push ax
    push 0x16
    push 0xa000
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x2a
    TRR 0x8b, ax, si
    mov dx, 0xf
    imul dx
    add ax, strict word 0x1d
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    mov word [bp - 6], 0
    push si
    push ss
    lea ax, [bp - 6]
    push ax
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_055b
    add sp, 0xe
    call 0x13d0:0x0034   ; [reloc]
L_1e1d:
    push cs
    call L_0000
    mov word [bp - 2], ax
    mov bx, word [bp - 2]
    and bx, 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    test byte [es:bx - 0x7ae7], 2
    jne short L_1e3b
    jmp near L_1ed8
L_1e3b:
    cmp byte [bp - 3], 2
    jb short L_1e44
    jmp near L_1ed8
L_1e44:
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x5a]
    TRR 0x03, ax, dx
    mov dl, byte [bp - 2]
    TRR 0x8b, bx, ax
    mov byte [ss:bx], dl
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x59]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ss
    lea ax, [bp - 0x5a]
    push ax
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x2738
    call 0x12c4:0x0034   ; [reloc]
    add sp, 8
    pop dx
    TRR 0x03, dx, ax
    add dx, 0x2a
    cmp dx, 0xdf
    ja short L_1ead
    inc byte [bp - 3]
L_1ead:
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x5a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    push si
    push ss
    lea ax, [bp - 6]
    push ax
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_055b
    add sp, 0xe
    jmp near L_1e1d
L_1ed8:
    mov ax, word [bp - 2]
    cmp ax, 0x4b00
    je short L_1f0c
    ja short L_1ef7
    cmp ax, 0x11b
    jne short L_1eea
    jmp near L_1f83
L_1eea:
    cmp ax, 0xe08
    je short L_1f0c
    cmp ax, 0x1c0d
    je short L_1f59
    jmp near L_1e1d
L_1ef7:
    cmp ax, 0x4b34
    je short L_1f0c
    cmp ax, strict word 0xfffe
    jne short L_1f04
    jmp near L_1f83
L_1f04:
    cmp ax, strict word 0xffff
    je short L_1f49
    jmp near L_1e1d
L_1f0c:
    cmp byte [bp - 3], 0
    jne short L_1f15
    jmp near L_1e1d
L_1f15:
    dec byte [bp - 3]
    mov al, byte [bp - 3]
    mov ah, 0
    lea dx, [bp - 0x5a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov byte [ss:bx], 0
    push si
    push ss
    lea ax, [bp - 6]
    push ax
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_055b
    add sp, 0xe
    jmp near L_1e1d
    db 0xe9,0xd7,0xfe,0xe9,0xd4,0xfe
L_1f49:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0xe8], 0
    je short L_1f59
    jmp near L_1e1d
L_1f59:
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1f75
    mov ax, 0xffff
    jmp short L_1f9e
L_1f75:
    push ss
    lea ax, [bp - 0x5a]
    push ax
    push cs
    call L_1d0f
    add sp, 4
    jmp short L_1f9e
L_1f83:
    mov byte [0x909c], 1
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov ax, 0xffff
    jmp short L_1f9e
    db 0xe9,0x7f,0xfe
L_1f9e:
    pop si
    leave
    retf
