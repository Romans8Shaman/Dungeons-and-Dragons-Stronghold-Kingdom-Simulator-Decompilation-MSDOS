; reconstructed from STRONG.EXE flat seg 1ed2 (7628 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    cmp word [bp + 6], 5
    jl short L_000e
    jmp near L_0094
L_000e:
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp + 6]
    mov es, ax
    cmp byte [es:bx - 0x6f22], 0xff
    je short L_0094
    mov al, byte [bp + 6]
    push ax
    call 0x1315:0x003e   ; [reloc]
    add sp, 2
    mov ah, 0
    mov dx, 0x17
    imul dx
    mov bx, 0x51
    cwd
    idiv bx
    TRR 0x8b, si, ax
    mov ax, word [bp + 6]
    mov dx, 0xd
    imul dx
    add ax, 0x91
    TRR 0x8b, di, ax
    TRR 0x0b, si, si
    je short L_006d
    push word [bp + 8]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a7]
    mov ah, 0
    push ax
    push di
    TRR 0x8b, ax, si
    add ax, 0x124
    dec ax
    push ax
    push di
    push 0x124
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_006d:
    cmp si, 0x15
    ja short L_0094
    push word [bp + 8]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a8]
    mov ah, 0
    push ax
    push di
    push 0x139
    push di
    TRR 0x8b, ax, si
    add ax, 0x124
    push ax
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_0094:
    pop di
    pop si
    pop bp
    retf
L_0098:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 8]
    cmp byte [0x8980], 5
    jb short L_00ad
    jmp near L_0186
L_00ad:
    cmp si, 0xa000
    jne short L_00b8
    nop
    push cs
    call L_0573
L_00b8:
    mov al, byte [0x8980]
    push ax
    call 0x1315:0x0048   ; [reloc]
    add sp, 2
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x136f:0x0061   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    jge short L_00ec
    mov word [bp - 2], 0
L_00ec:
    cmp word [bp + 6], 0
    jge short L_00f9
    mov word [bp + 6], 0
    jmp short L_0107
L_00f9:
    mov ax, word [bp + 6]
    cmp ax, word [bp - 2]
    jbe short L_0107
    mov ax, word [bp - 2]
    mov word [bp + 6], ax
L_0107:
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov bl, byte [bp + 6]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx - 0x6f7e], al
    mov al, byte [0x8980]
    push ax
    call 0x1315:0x003e   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    je short L_0151
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a7]
    mov ah, 0
    push ax
    push 0x6f
    TRR 0x8b, ax, di
    add ax, 0xe9
    push ax
    push 0x6d
    push 0xea
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_0151:
    cmp di, 0x4f
    jg short L_0178
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a8]
    mov ah, 0
    push ax
    push 0x6f
    push 0x139
    push 0x6d
    TRR 0x8b, ax, di
    add ax, 0xea
    push ax
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
L_0178:
    push si
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    push cs
    call L_0000
    add sp, 4
L_0186:
    pop di
    pop si
    leave
    retf
L_018a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:di - 0x6f83]
    cbw
    mov dx, 0x12
    imul dx
    mov bx, 0x39
    cwd
    idiv bx
    TRR 0x8b, cx, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:di - 0x6f88]
    cbw
    mov dx, 0x12
    imul dx
    mov bx, 0x39
    cwd
    idiv bx
    TRR 0x8b, si, ax
    cmp si, 8
    jle short L_01d3
    TRR 0x8b, ax, si
    add ax, strict word 0xfff8
    TRR 0x3b, ax, cx
    jle short L_01d3
    dec si
    jmp short L_01e2
L_01d3:
    cmp si, 8
    jge short L_01e2
    mov ax, 8
    TRR 0x2b, ax, si
    TRR 0x3b, ax, cx
    jle short L_01e2
    inc si
L_01e2:
    TRR 0x8b, ax, si
    add ax, 0x124
    pop di
    pop si
    pop bp
    retf
L_01eb:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:si - 0x6f83]
    cbw
    mov dx, 0x12
    imul dx
    mov bx, 0x39
    cwd
    idiv bx
    TRR 0x8b, bx, si
    shl bx, 1
    push ax
    mov ax, word [bx + 0xda]
    pop dx
    TRR 0x03, ax, dx
    pop si
    pop bp
    retf
L_0217:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [0x896d]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0x26
    mov word [0x897e], ax
    mov bx, word [0x897e]
    sub bx, 0xc
    shl bx, 1
    mov ax, 0x6b3   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x34c]
    add ax, strict word 0xfff1
    mov word [0x897c], ax
    pop bp
    retf
L_0245:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x13f
    sub ax, word [bp + 6]
    shl ax, 7
    mov bx, 0x140
    TRR 0x33, dx, dx
    div bx
    pop bp
    retf
L_025a:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_026d
    jmp near L_045b
L_026d:
    mov byte [0x896c], 0
    mov byte [0x897b], 0
    mov byte [0x15f], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    je short L_02a3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_02a3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x436], 0
    mov word [es:0x434], 0
    cmp byte [0x896f], 1
    je short L_02c0
    jmp near L_035d
L_02c0:
    cmp byte [0x8980], 5
    jne short L_031c
    mov al, byte [0xd8]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 6
    jbe short L_02d6
    jmp near L_03d9
L_02d6:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x5d,0x04   ; jmp word ptr cs:[bx + 0x45d]
    db 0xc7,0x06,0x7e,0x89,0x08,0x01,0xc7,0x06,0x7c,0x89,0x46,0x00,0xe9,0xed,0x00,0xc7,0x06,0x7e,0x89,0x0c,0x01,0xc7,0x06,0x7c,0x89,0x49,0x00,0xe9,0xde,0x00,0xc7,0x06,0x7e,0x89,0x08,0x01,0xc7,0x06,0x7c,0x89,0x4d,0x00,0xe9,0xcf,0x00,0xc7,0x06,0x7e,0x89,0x03,0x01,0xc7,0x06,0x7c,0x89,0x49,0x00,0xe9,0xc0,0x00,0xe9,0xbd,0x00
L_031c:
    cmp byte [0x8980], 4
    jbe short L_0326
    jmp near L_03d9
L_0326:
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f88]
    cbw
    add ax, 0xed
    mov word [0x897e], ax
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    cbw
    add ax, strict word 0x3b
    sub ax, strict word 5
    mov word [0x897c], ax
    jmp short L_03d9
    db 0xeb,0x7c
L_035d:
    cmp byte [0x896f], 2
    jne short L_0397
    cmp byte [0x8980], 5
    jne short L_0379
    mov word [0x897e], 0x128
    mov word [0x897c], 0x73
    jmp short L_03d9
L_0379:
    mov al, byte [0x8980]
    push ax
    call 0x1315:0x003e   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, 0xe4
    mov word [0x897e], ax
    mov word [0x897c], 0x68
    jmp short L_03d9
    db 0xeb,0x42
L_0397:
    cmp byte [0x8980], 5
    jne short L_03ac
    mov word [0x897e], 0x128
    mov word [0x897c], 0x73
    jmp short L_03d9
L_03ac:
    cmp byte [0x8980], 4
    ja short L_03d9
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    push cs
    call L_018a
    add sp, 2
    add ax, strict word 0xfffa
    mov word [0x897e], ax
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    push cs
    call L_01eb
    add sp, 2
    add ax, strict word 0xfffb
    mov word [0x897c], ax
L_03d9:
    mov al, byte [0x896c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_043c
    mov ax, word [0x897c]
    add ax, strict word 9
    push ax
    mov ax, word [0x897e]
    add ax, strict word 0xd
    push ax
    push word [0x897c]
    push word [0x897e]
    push 0xa000
    push 0
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x436], dx
    mov word [es:0x434], ax
    push 0xa000
    mov ax, word [0x897c]
    mov dx, 0x140
    imul dx
    mov dx, word [0x897e]
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8b77]
    push word [es:0x8b75]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
L_043c:
    cmp word [0xe8], 0
    jne short L_045b
    push word [0x897e]
    push cs
    call L_0245
    add sp, 2
    push ax
    push 1
    push 0
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_045b:
    pop bp
    retf
    db 0xdd,0x02,0xd9,0x03,0xec,0x02,0xd9,0x03,0xfb,0x02,0xd9,0x03,0x0a,0x03
L_046b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    cmp byte [0x896c], 0
    je short L_047b
    jmp near L_0571
L_047b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    jne short L_048e
    jmp near L_0571
L_048e:
    inc byte [0x897b]
    cmp byte [0x897b], 3
    jae short L_049c
    jmp near L_0571
L_049c:
    mov byte [0x897b], 0
    cmp byte [0x15f], 0
    jne short L_04ab
    jmp near L_0571
L_04ab:
    cmp byte [0x15f], 4
    jbe short L_04b5
    jmp near L_0571
L_04b5:
    mov ax, word [0x897e]
    mov word [bp - 0xa], ax
    mov ax, word [0x897c]
    mov word [bp - 8], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x434]
    mov ax, word [0x897e]
    add ax, word [es:bx + 5]
    dec ax
    mov word [bp - 6], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x434]
    mov ax, word [0x897c]
    add ax, word [es:bx + 7]
    dec ax
    mov word [bp - 4], ax
    mov word [bp - 2], 0xa000
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 0xa000
    mov ax, word [0x897c]
    mov dx, 0x140
    imul dx
    mov dx, word [0x897e]
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    cmp byte [0x15f], 3
    ja short L_0560
    push 0xa000
    mov ax, word [0x897c]
    mov dx, 0x140
    imul dx
    mov dx, word [0x897e]
    TRR 0x03, dx, ax
    push dx
    mov al, byte [0x15f]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x7489]
    push word [es:bx - 0x748b]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
L_0560:
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    inc byte [0x15f]
L_0571:
    leave
    retf
L_0573:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [0x15f]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_05e7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    je short L_05e7
    mov byte [0x15f], 0
    push 0xa000
    mov ax, word [0x897c]
    mov dx, 0x140
    imul dx
    mov dx, word [0x897e]
    TRR 0x03, dx, ax
    push dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x436], 0
    mov word [es:0x434], 0
L_05e7:
    pop bp
    retf
L_05e9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push word [0x8936]
    push word [0x8934]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0b, dx, dx
    ja short L_0611
    jae short L_0609
    jmp near L_0935
L_0609:
    cmp ax, strict word 2
    jae short L_0611
    jmp near L_0935
L_0611:
    les bx, [0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [0x8936], ax
    mov word [0x8934], dx
    mov byte [bp - 5], 0
    mov byte [bp - 6], 0
    TRR 0x33, si, si
    jmp near L_0910
L_0630:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0x87,0x00,0x00   ; inc word ptr es:[bx]
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xbf,0x00,0x00,0x20,0x4e   ; cmp word ptr es:[bx], 0x4e20
    jbe short L_066f
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x14,0x00   ; mov word ptr es:[bx], 0x14
L_066f:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0e,0x00   ; mov al, byte ptr es:[bx + 0xe]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_069b
    cmp ax, strict word 1
    jne short L_0690
    jmp near L_0716
L_0690:
    cmp ax, strict word 2
    jne short L_0698
    jmp near L_08a3
L_0698:
    jmp near L_090f
L_069b:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov ah, 0
    inc ax
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x06,0x00   ; mov al, byte ptr es:[bx + 6]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    jl short L_06cf
    jmp near L_090f
L_06cf:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x00,0x00,0x14   ; cmp word ptr es:[bx], 0x14
    jae short L_06e8
    jmp near L_090f
L_06e8:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x87,0x11,0x00   ; inc byte ptr es:[bx + 0x11]
    jmp near L_090f
    db 0xe9,0xf9,0x01
L_0716:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov ah, 0
    inc ax
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x06,0x00   ; mov al, byte ptr es:[bx + 6]
    mov ah, 0
    pop dx
    TRR 0x3b, dx, ax
    jge short L_078e
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x00,0x00,0x14   ; cmp word ptr es:[bx], 0x14
    jae short L_0760
    jmp near L_090f
L_0760:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x87,0x11,0x00   ; inc byte ptr es:[bx + 0x11]
    jmp near L_090f
    db 0xe9,0x81,0x01
L_078e:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0x02   ; mov byte ptr es:[bx + 0xe], 2
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    mov word [bp - 4], ax
    push word [bp - 4]
    push word [bp - 2]
    call 0x136f:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_0802
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x08,0x00,0x00   ; cmp byte ptr es:[bx + 8], 0
    je short L_0802
    push 0
    push 0x50
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_0802:
    mov al, byte [bp - 4]
    push ax
    mov al, byte [bp - 2]
    push ax
    call 0x1363:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_081a
    mov byte [bp - 5], 1
L_081a:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    push ax
    push word [bp - 4]
    push word [bp - 2]
    call 0x136f:0x0057   ; [reloc]
    add sp, 8
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_088c
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x08,0x00   ; mov al, byte ptr es:[bx + 8]
    push ax
    push word [bp - 4]
    push word [bp - 2]
    call 0x136f:0x0052   ; [reloc]
    add sp, 8
L_088c:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
    jmp short L_090f
L_08a3:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x83,0xbf,0x00,0x00,0x0a   ; cmp word ptr es:[bx], 0xa
    jb short L_090f
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x91df]
    jae short L_08ff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x91df]
    TRR 0x2b, ax, si
    dec ax
    mov dx, 0x12
    imul dx
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    add ax, strict word 0x12
    push 0x11f2   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    add ax, strict word 0
    push 0x11f2   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    dec si
L_08ff:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec word [es:0x91df]
    mov byte [bp - 6], 1
    jmp short L_090f
L_090f:
    inc si
L_0910:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x91df], si
    jbe short L_091f
    jmp near L_0630
L_091f:
    cmp byte [bp - 6], 0
    je short L_092a
    call 0x136f:0x0025   ; [reloc]
L_092a:
    cmp byte [bp - 5], 0
    je short L_0935
    call 0x12ef:0x0039   ; [reloc]
L_0935:
    pop si
    leave
    retf
L_0938:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4e0], 1
    mov byte [0x160], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_097a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_097a:
    push cs
    call L_046b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_09ad
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_09ad:
    call 0x12ff:0x0020   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x161], 0
    jne short L_0a08
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x439]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_09e6
    call 0x1322:0x0057   ; [reloc]
    TRR 0x0a, al, al
    je short L_0a0d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0a0d
L_09e6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9072]
    push word [es:0x9070]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    TRR 0x0b, dx, dx
    jb short L_0a0d
    jne short L_0a08
    cmp ax, strict word 0x5b
    jb short L_0a0d
L_0a08:
    call 0x1315:0x002f   ; [reloc]
L_0a0d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8990], 0
    je short L_0a22
    mov byte [0x160], 0
    jmp near L_0acf
L_0a22:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0a51
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0a51:
    call 0x130c:0x004d   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0a85
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0a85:
    push cs
    call L_05e9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0ab8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0ab8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x91e2], 0
    je short L_0aca
    call 0x1379:0x002a   ; [reloc]
L_0aca:
    mov byte [0x160], 0
L_0acf:
    pop bp
    retf
L_0ad1:
    push bp
    TRR 0x8b, bp, sp
    push cs
    call L_0573
    call 0x12c4:0x0048   ; [reloc]
    pop bp
    retf
L_0adf:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    push si
    call 0x12a6:0x0057   ; [reloc]
    TRR 0x8b, si, ax
    cmp si, 0x320d
    jne short L_0b21
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7ab], 0
    je short L_0b05
    call 0x12f8:0x002a   ; [reloc]
L_0b05:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7ab]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x7ab], al
    jmp near L_0d30
L_0b21:
    cmp si, 0x1f13
    jne short L_0b55
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7aa], 0
    je short L_0b39
    call 0x12f8:0x002a   ; [reloc]
L_0b39:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7aa]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x7aa], al
    jmp near L_0d30
L_0b55:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x43a], 0
    jne short L_0b65
    jmp near L_0d30
L_0b65:
    cmp si, 0x1000
    jne short L_0b8a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x139b:0x0034   ; [reloc]
    add sp, 4
    jmp near L_0d30
L_0b8a:
    cmp si, 0x1300
    jne short L_0bd6
    cmp word [0x167], 0
    jne short L_0bd6
    mov word [0x167], 1
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0
    push ds
    push 0x27a
    push ds
    push 0x251
    push 0
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov word [0x167], 0
    jmp near L_0d30
L_0bd6:
    cmp si, 0x1500
    jne short L_0be4
    call 0x13d5:0x0020   ; [reloc]
    jmp near L_0d30
L_0be4:
    cmp si, 0x1900
    jne short L_0c2f
    cmp word [0x167], 0
    jne short L_0c2f
    mov word [0x167], 1
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    push ax
    call 0x13c2:0x0025   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov word [0x167], 0
    jmp near L_0d30
L_0c2f:
    cmp si, 0x1f00
    jne short L_0c3d
    mov byte [0x166], 1
    jmp near L_0d30
L_0c3d:
    cmp si, 0x2000
    jne short L_0c5f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x438]
    mov ah, 0
    neg ax
    TRR 0x1b, ax, ax
    inc ax
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov byte [es:0x438], al
    jmp near L_0d30
L_0c5f:
    cmp si, 0x2100
    jne short L_0c72
    push 0xa
    call 0x13d5:0x0093   ; [reloc]
    add sp, 2
    jmp near L_0d30
L_0c72:
    cmp si, 0x2200
    jne short L_0c80
    mov byte [0x165], 1
    jmp near L_0d30
L_0c80:
    cmp si, 0x2300
    jne short L_0cb2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x26e1]
    push word [es:0x26df]
    push ds
    push 0x286
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_0d30
L_0cb2:
    cmp si, 0x2400
    jne short L_0cbf
    call 0x1400:0x0025   ; [reloc]
    jmp short L_0d30
L_0cbf:
    cmp si, 0x2500
    jne short L_0ccc
    mov byte [0x164], 1
    jmp short L_0d30
L_0ccc:
    cmp si, 0x2600
    jne short L_0cf9
    inc byte [0x163]
    mov al, byte [0x163]
    mov ah, 0
    push ax
    push ds
    push 0x297
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xa
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_0d30
L_0cf9:
    cmp si, 0x2c00
    jne short L_0d06
    call 0x13d5:0x00c0   ; [reloc]
    jmp short L_0d30
L_0d06:
    cmp si, 0x2e00
    jne short L_0d13
    call 0x13d5:0x0070   ; [reloc]
    jmp short L_0d30
L_0d13:
    cmp si, 0x3000
    jne short L_0d25
    push 1
    call 0x13d5:0x0093   ; [reloc]
    add sp, 2
    jmp short L_0d30
L_0d25:
    cmp si, 0x3200
    jne short L_0d30
    call 0x134c:0x0020   ; [reloc]
L_0d30:
    TRR 0x8b, ax, si
    pop si
    leave
    retf
L_0d35:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov word [bp - 6], 0xffff
    mov word [bp - 8], 0xffff
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 3], 0
    mov di, word [0xe4]
    mov ax, word [0xe6]
    mov word [bp - 2], ax
    mov word [0xe8], 0
L_0d69:
    les bx, [0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    cmp ax, word [bp - 6]
    jne short L_0d7e
    cmp dx, word [bp - 8]
    je short L_0db7
L_0d7e:
    les bx, [0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    push cs
    call L_0938
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8990], 0
    je short L_0db7
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_0ad1
    TRR 0x33, ax, ax
    jmp near L_0ef9
L_0db7:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0dc3
    jmp near L_0e4f
L_0dc3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x3b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0df2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0df2:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_0ad1
    push cs
    call L_0adf
    TRR 0x8b, si, ax
    jmp short L_0e12
L_0e0c:
    push cs
    call L_0adf
    TRR 0x8b, si, ax
L_0e12:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    jne short L_0e0c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x35
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0e4a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0e4a:
    TRR 0x8b, ax, si
    jmp near L_0ef9
L_0e4f:
    push ds
    push 0xe6
    push ds
    push 0xe4
    call 0x12de:0x002f   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, ax
    jne short L_0e66
    jmp near L_0eef
L_0e66:
    cmp byte [bp - 3], 0
    jne short L_0e7e
    cmp di, word [0xe4]
    jne short L_0e7e
    mov ax, word [bp - 2]
    cmp ax, word [0xe6]
    jne short L_0e7e
    jmp near L_0d69
L_0e7e:
    mov al, byte [bp - 3]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0e8d
    mov word [0xe8], 1
L_0e8d:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, word [0xe6]
    mov dx, 0x140
    imul dx
    add ax, word [0xe4]
    mov dx, 0xa000
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    mov byte [0xea], al
    push cs
    call L_0ad1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x36
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0ee7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0ee7:
    mov ax, 0xffff
    jmp short L_0ef9
    db 0xe9,0x7a,0xfe
L_0eef:
    mov byte [bp - 3], 1
    jmp near L_0d69
    db 0xe9,0x70,0xfe
L_0ef9:
    pop di
    pop si
    leave
    retf
L_0efd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp + 6]
    mov es, ax
    cmp byte [es:bx - 0x6f22], 0xff
    jne short L_0f18
    jmp near L_10c3
L_0f18:
    mov di, 0x126
    mov bx, word [bp + 6]
    shl bx, 1
    mov si, word [bx + 0xda]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    TRR 0x8b, ax, si
    mov dx, 0x140
    imul dx
    add ax, 0x124
    push ax
    push word [0x893a]
    push word [0x8938]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push word [bp + 6]
    push cs
    call L_018a
    add sp, 2
    add ax, strict word 2
    mov word [bp - 2], ax
    push word [bp + 6]
    push cs
    call L_01eb
    add sp, 2
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a1]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 8
    push ax
    push di
    push word [bp - 4]
    push word [bp - 2]
    push si
    TRR 0x8b, ax, di
    add ax, strict word 8
    push ax
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a2]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 8
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x10
    push ax
    push word [bp - 4]
    push word [bp - 2]
    push si
    TRR 0x8b, ax, di
    add ax, strict word 8
    push ax
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a3]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 8
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x10
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 8
    push ax
    push di
    push word [bp - 4]
    push word [bp - 2]
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a4]
    mov ah, 0
    push ax
    push word [bp - 4]
    push word [bp - 2]
    push si
    TRR 0x8b, ax, di
    add ax, strict word 8
    push ax
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a5]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 8
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x10
    push ax
    push word [bp - 4]
    push word [bp - 2]
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a6]
    mov ah, 0
    push ax
    push word [bp - 4]
    push word [bp - 2]
    TRR 0x8b, ax, si
    add ax, strict word 8
    push ax
    push di
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0x6c
    push word [bp - 4]
    push word [bp - 2]
    push word [bp - 4]
    push word [bp - 2]
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    push cs
    call L_0000
    add sp, 4
L_10c3:
    pop di
    pop si
    leave
    retf
L_10c7:
    push bp
    TRR 0x8b, bp, sp
    cmp word [bp + 6], 0
    jge short L_10d5
    mov word [bp + 6], 0
L_10d5:
    cmp word [bp + 8], 0
    jge short L_10e0
    mov word [bp + 8], 0
L_10e0:
    cmp word [bp + 6], 0x38
    jle short L_10eb
    mov word [bp + 6], 0x38
L_10eb:
    cmp word [bp + 8], 0x1c
    jle short L_10f6
    mov word [bp + 8], 0x1c
L_10f6:
    cmp word [bp + 6], 0x1c
    jle short L_1133
    mov ax, word [bp + 6]
    add ax, strict word 0xffe4
    cmp ax, word [bp + 8]
    jle short L_1133
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f88]
    cbw
    mov word [bp + 6], ax
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    cbw
    mov word [bp + 8], ax
    jmp short L_116e
L_1133:
    cmp word [bp + 6], 0x1c
    jge short L_116e
    mov ax, 0x1c
    sub ax, word [bp + 6]
    cmp ax, word [bp + 8]
    jle short L_116e
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f88]
    cbw
    mov word [bp + 6], ax
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    cbw
    mov word [bp + 8], ax
L_116e:
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov bl, byte [bp + 6]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx - 0x6f88], al
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    mov bl, byte [bp + 8]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov byte [es:bx - 0x6f83], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a1]
    mov ah, 0
    push ax
    push 0x57
    push 0xf3
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    push 0x3b
    push 0x10f
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a2]
    mov ah, 0
    push ax
    push 0x57
    push 0x12b
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    push 0x3b
    push 0x10f
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a3]
    mov ah, 0
    push ax
    push 0x57
    push 0x12b
    push 0x57
    push 0xf3
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    call 0x12a6:0x00a2   ; [reloc]
    add sp, 0x10
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a4]
    mov ah, 0
    push ax
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    push 0x3b
    push 0x10f
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a5]
    mov ah, 0
    push ax
    push 0x57
    push 0x12b
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x89a6]
    mov ah, 0
    push ax
    push 0x57
    push 0xf3
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    call 0x12a6:0x0101   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0x6c
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    mov ax, word [bp + 8]
    add ax, strict word 0x3b
    push ax
    mov ax, word [bp + 6]
    add ax, 0xf3
    push ax
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    push cs
    call L_0efd
    add sp, 2
    pop bp
    retf
L_130a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x30
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_1320
    jmp near L_15d4
L_1320:
    push 0
    push 0xfa0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x12cb:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0x4826
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89ff]
    push word [es:0x89fd]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    cmp byte [0x8980], 5
    jne short L_13df
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0x4975
    mov al, byte [0xd8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x762d]
    push word [es:bx - 0x762f]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xea
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x62
    push 0xe
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x2d5
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    jmp near L_159b
L_13df:
    cmp byte [0x8980], 4
    jbe short L_13e9
    jmp near L_159b
L_13e9:
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    jne short L_1400
    jmp near L_159b
L_1400:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0x482a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89fb]
    push word [es:0x89f9]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xe6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x3e
    push 0xe
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x2de
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x11e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x3e
    push 0xe
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x2e6
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x104
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x5b
    push 0xe
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a23]
    push word [es:0x8a21]
    push ds
    push 0x2ec
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xea
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x62
    push 0xe
    push 0x13f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push 3
    push 0x54
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f22]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ss
    lea ax, [bp - 0x30]
    push ax
    call 0x13f1:0x0039   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f83]
    cbw
    push ax
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f88]
    cbw
    push ax
    push cs
    call L_10c7
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    mov al, byte [0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f7e]
    mov ah, 0
    push ax
    push cs
    call L_0098
    add sp, 4
L_159b:
    push 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x430]
    push 0x71
    push 0x13a
    push 0x39
    push 0xe6
    call 0x12a6:0x0043   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_15d4:
    leave
    retf
L_15d6:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_15eb
    mov al, 1
    jmp short L_165f
L_15eb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_15fe
    mov al, 1
    jmp short L_165f
L_15fe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e5], 1
    jne short L_161c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e4], 0
    je short L_161c
    mov al, 1
    jmp short L_165f
L_161c:
    TRR 0x33, si, si
    jmp short L_1658
L_1620:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899f]
    TRR 0x03, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    pop es
    test word [es:bx - 4], 8
    je short L_1657
    mov al, 1
    jmp short L_165f
L_1657:
    inc si
L_1658:
    cmp si, 3
    jl short L_1620
    mov al, 0
L_165f:
    pop si
    pop bp
    retf
L_1662:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7e3]
    or ax, word [es:0x7e5]
    je short L_168c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7e5]
    push word [es:0x7e3]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_168c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x7e5], 0
    mov word [es:0x7e3], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7e7]
    or ax, word [es:0x7e9]
    je short L_16c6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7e9]
    push word [es:0x7e7]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_16c6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x7e9], 0
    mov word [es:0x7e7], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x1d05]
    or ax, word [es:0x1d07]
    je short L_1700
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x1d07]
    push word [es:0x1d05]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_1700:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x1d07], 0
    mov word [es:0x1d05], 0
    call 0x1337:0x006b   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x434]
    or ax, word [es:0x436]
    je short L_173f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x436]
    push word [es:0x434]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_173f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x436], 0
    mov word [es:0x434], 0
    call 0x12de:0x0039   ; [reloc]
    pop bp
    retf
L_1759:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    mov ah, 0
    cmp ax, strict word 0x37
    je short L_17ab
    jg short L_178c
    cmp ax, strict word 0x1e
    je short L_17ab
    jg short L_1780
    cmp ax, strict word 9
    je short L_17ab
    cmp ax, strict word 0xe
    je short L_17ab
    cmp ax, strict word 0x1c
    je short L_17ab
    jmp short L_17af
L_1780:
    cmp ax, strict word 0x1f
    je short L_17ab
    cmp ax, strict word 0x20
    je short L_17ab
    jmp short L_17af
L_178c:
    cmp ax, strict word 0x44
    je short L_17ab
    jg short L_179f
    cmp ax, strict word 0x38
    je short L_17ab
    cmp ax, strict word 0x39
    je short L_17ab
    jmp short L_17af
L_179f:
    cmp ax, strict word 0x45
    je short L_17ab
    cmp ax, strict word 0x55
    je short L_17ab
    jmp short L_17af
L_17ab:
    mov al, 1
    jmp short L_17b1
L_17af:
    mov al, 0
L_17b1:
    pop bp
    retf
L_17b3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x36
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_17ea
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x24c
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_17ea:
    cmp word [0xe4], 0xc
    jae short L_17f4
    jmp near L_1877
L_17f4:
    cmp word [0xe4], 0xde
    ja short L_1877
    cmp word [0xe6], 7
    jb short L_1877
    cmp word [0xe6], 0x96
    ja short L_1877
    cmp word [0xe8], 0
    jne short L_1877
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_183c
    push 0
    mov ax, word [0xe6]
    sub ax, strict word 7
    push ax
    mov ax, word [0xe4]
    sub ax, strict word 0xc
    shr ax, 1
    push ax
    call 0x130c:0x002a   ; [reloc]
    add sp, 6
    jmp near L_1d78
L_183c:
    mov ax, word [0xe6]
    sub ax, strict word 7
    push ax
    mov ax, word [0xe4]
    sub ax, strict word 0xc
    push ax
    call 0x13ac:0x0020   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_185b
    jmp near L_1d78
L_185b:
    mov ax, word [0xe6]
    sub ax, strict word 7
    push ax
    mov ax, word [0xe4]
    sub ax, strict word 0xc
    push ax
    call 0x13f1:0x002a   ; [reloc]
    add sp, 4
    jmp near L_1d78
    db 0xe9,0x01,0x05
L_1877:
    cmp word [0xe8], 0
    jne short L_18d7
    cmp word [0xe4], 0xdf
    jb short L_189c
    cmp word [0xe4], 0xed
    ja short L_189c
    cmp word [0xe6], 8
    jb short L_189c
    cmp word [0xe6], 0x32
    jbe short L_18cf
L_189c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_18d7
    cmp word [0xe4], 0xef
    jb short L_18d7
    cmp word [0xe4], 0x134
    ja short L_18d7
    cmp word [0xe6], 7
    jb short L_18d7
    cmp word [0xe6], 0x36
    ja short L_18d7
    push cs
    call L_15d6
    TRR 0x0a, al, al
    je short L_18d7
L_18cf:
    call 0x13d5:0x0084   ; [reloc]
    jmp near L_1d78
L_18d7:
    cmp word [0xe8], 0
    jne short L_1932
    cmp word [0xe4], 0xef
    jb short L_1932
    cmp word [0xe4], 0x134
    ja short L_1932
    cmp word [0xe6], 7
    jb short L_1932
    cmp word [0xe6], 0x36
    ja short L_1932
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1915
    push cs
    call L_15d6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1932
L_1915:
    push 0
    mov ax, word [0xe6]
    sub ax, strict word 7
    push ax
    mov ax, word [0xe4]
    sub ax, 0xef
    shr ax, 1
    push ax
    call 0x130c:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1d78
L_1932:
    cmp word [0xe4], 9
    jb short L_1964
    cmp word [0xe4], 0x18
    ja short L_1964
    cmp word [0xe6], 0xb5
    jb short L_1964
    cmp word [0xe6], 0xc4
    ja short L_1964
    cmp word [0xe8], 0
    jne short L_1964
    call 0x1315:0x0020   ; [reloc]
    call 0x13d5:0x008e   ; [reloc]
    jmp near L_1d78
L_1964:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90ae], 0
    je short L_199e
    cmp word [0xe4], 0xa
    jb short L_199e
    cmp word [0xe4], 0x16
    ja short L_199e
    cmp word [0xe6], 0x9e
    jb short L_199e
    cmp word [0xe6], 0xaa
    ja short L_199e
    cmp word [0xe8], 0
    jne short L_199e
    call 0x1356:0x0020   ; [reloc]
    jmp near L_1d78
L_199e:
    cmp byte [0x8980], 5
    je short L_19a8
    jmp near L_1a3d
L_19a8:
    cmp word [0xe4], 0xf5
    jae short L_19b3
    jmp near L_1a3d
L_19b3:
    cmp word [0xe6], 0x3a
    jae short L_19bd
    jmp near L_1a3d
L_19bd:
    cmp word [0xe4], 0x127
    ja short L_1a3d
    cmp word [0xe6], 0x64
    ja short L_1a3d
    mov al, byte [0xea]
    push ax
    push cs
    call L_1759
    add sp, 2
    TRR 0x0a, al, al
    je short L_1a3d
    mov word [bp - 4], 0
    mov byte [0x896f], 1
    mov ax, word [0xe4]
    sub ax, 0xf5
    TRR 0x8b, di, ax
    mov ax, word [0xe6]
    sub ax, strict word 0x3a
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    TRR 0x3b, ax, di
    jl short L_1a02
    add word [bp - 4], 2
L_1a02:
    mov ax, 0x2a
    TRR 0x2b, ax, si
    add ax, strict word 4
    TRR 0x3b, ax, di
    jge short L_1a1d
    cmp word [bp - 4], 0
    jne short L_1a28
    mov word [bp - 4], 1
    jmp short L_1a28
    db 0xeb,0x0b
L_1a1d:
    cmp word [bp - 4], 2
    jne short L_1a28
    mov word [bp - 4], 3
L_1a28:
    push 0
    mov al, byte [bp - 4]
    push ax
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    push cs
    call L_025a
    jmp near L_1d78
L_1a3d:
    cmp byte [0x8980], 4
    jbe short L_1a47
    jmp near L_1ac8
L_1a47:
    cmp word [0xe4], 0xf3
    jb short L_1ac8
    cmp word [0xe4], 0x12b
    ja short L_1ac8
    cmp word [0xe6], 0x57
    ja short L_1ac8
    cmp word [0xe6], 0x3b
    jb short L_1ac8
    cmp word [0xe4], 0x10f
    ja short L_1a7e
    mov ax, word [0xe6]
    sub ax, strict word 0x3b
    mov dx, 0x10f
    sub dx, word [0xe4]
    TRR 0x3b, ax, dx
    jae short L_1a9b
L_1a7e:
    cmp word [0xe4], 0x10f
    jbe short L_1ac8
    mov ax, word [0xe6]
    sub ax, strict word 0x3b
    mov dx, word [0xe4]
    sub dx, 0xf3
    sub dx, 0x1c
    TRR 0x3b, ax, dx
    jb short L_1ac8
L_1a9b:
    mov ax, word [0xe6]
    sub ax, strict word 0x3b
    push ax
    mov ax, word [0xe4]
    sub ax, 0xf3
    push ax
    push cs
    call L_10c7
    add sp, 4
    mov byte [0x896f], 1
    push cs
    call L_025a
    mov al, byte [0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    jmp near L_1d78
L_1ac8:
    cmp word [0xe4], 0xea
    jb short L_1b40
    cmp word [0xe4], 0x13a
    ja short L_1b40
    cmp word [0xe6], 0x6d
    jb short L_1b40
    cmp word [0xe6], 0x6f
    ja short L_1b40
    cmp byte [0x8980], 4
    ja short L_1b40
    push 0xa000
    mov al, byte [0x8980]
    push ax
    mov ax, word [0xe4]
    sub ax, 0xea
    push ax
    call 0x1315:0x0043   ; [reloc]
    add sp, 4
    push ax
    push cs
    call L_0098
    add sp, 4
    cmp byte [0x896f], 2
    jne short L_1b24
    push 0
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    call 0x1315:0x0039   ; [reloc]
    add sp, 4
    jmp short L_1b34
L_1b24:
    push 1
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    call 0x1315:0x0039   ; [reloc]
    add sp, 4
L_1b34:
    mov byte [0x896f], 2
    push cs
    call L_025a
    jmp near L_1d78
L_1b40:
    cmp word [0xe4], 0x124
    jae short L_1b4b
    jmp near L_1c8f
L_1b4b:
    cmp word [0xe4], 0x138
    jbe short L_1b56
    jmp near L_1c8f
L_1b56:
    cmp word [0xe6], 0x86
    jae short L_1b61
    jmp near L_1c8f
L_1b61:
    cmp word [0xe6], 0xc7
    jbe short L_1b6c
    jmp near L_1c8f
L_1b6c:
    mov ax, word [0xe6]
    sub ax, 0x86
    mov bx, 0xd
    TRR 0x33, dx, dx
    div bx
    TRR 0x8b, si, dx
    cmp si, 8
    jle short L_1b83
    jmp near L_1c3e
L_1b83:
    cmp word [0xe4], 0x12e
    ja short L_1b96
    mov ax, 0x12e
    sub ax, word [0xe4]
    TRR 0x3b, ax, si
    jbe short L_1bb1
L_1b96:
    cmp word [0xe4], 0x12e
    ja short L_1ba1
    jmp near L_1c3e
L_1ba1:
    mov ax, word [0xe4]
    sub ax, strict word 0xa
    sub ax, 0x124
    TRR 0x3b, ax, si
    jbe short L_1bb1
    jmp near L_1c3e
L_1bb1:
    mov ax, word [0xe6]
    sub ax, 0x86
    mov bx, 0xd
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 2], ax
    cmp word [bp - 2], 4
    jg short L_1c3e
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp - 2]
    mov es, ax
    cmp byte [es:bx - 0x6f22], 0xff
    je short L_1c3e
    mov al, byte [0x8980]
    mov ah, 0
    cmp ax, word [bp - 2]
    jne short L_1c1c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x899c], 0
    je short L_1bfd
    mov al, byte [bp - 2]
    push ax
    call 0x13b6:0x0025   ; [reloc]
    add sp, 2
    jmp near L_1d78
L_1bfd:
    mov byte [0x896f], 1
    push cs
    call L_130a
    push cs
    call L_025a
    mov al, byte [0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    jmp near L_1d78
    db 0xe9,0x5c,0x01
L_1c1c:
    mov al, byte [bp - 2]
    mov byte [0x8980], al
    mov byte [0x896f], 1
    push cs
    call L_130a
    mov al, byte [0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    push cs
    call L_025a
    jmp near L_1d78
L_1c3e:
    cmp si, 0xb
    jne short L_1c8f
    mov ax, word [0xe6]
    sub ax, 0x86
    mov bx, 0xd
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 2], ax
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp - 2]
    mov es, ax
    cmp byte [es:bx - 0x6f22], 0xff
    jne short L_1c66
    jmp near L_1d78
L_1c66:
    mov al, byte [bp - 2]
    mov byte [0x8980], al
    mov byte [0x896f], 2
    push cs
    call L_130a
    push cs
    call L_025a
    push 1
    mov al, byte [0x8980]
    mov ah, 0
    push ax
    call 0x1315:0x0039   ; [reloc]
    add sp, 4
    jmp near L_1d78
    db 0xe9,0xe9,0x00
L_1c8f:
    cmp word [0xe4], 0xea
    jb short L_1d01
    cmp word [0xe4], 0x124
    jae short L_1d01
    cmp word [0xe6], 0x86
    jb short L_1d01
    cmp word [0xe6], 0xc7
    ja short L_1d01
    mov ax, word [0xe6]
    sub ax, 0x86
    mov bx, 0xd
    TRR 0x33, dx, dx
    div bx
    TRR 0x8b, si, dx
    mov ax, word [0xe6]
    sub ax, 0x86
    mov bx, 0xd
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 2], ax
    cmp si, 8
    jg short L_1d01
    cmp word [bp - 2], 4
    jg short L_1d01
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp - 2]
    mov es, ax
    cmp byte [es:bx - 0x6f22], 0xff
    je short L_1d01
    mov ax, 0x1410   ; [reloc]
    mov bx, word [bp - 2]
    mov es, ax
    mov al, byte [es:bx - 0x6f22]
    push ax
    call 0x1356:0x0052   ; [reloc]
    add sp, 2
    jmp short L_1d78
L_1d01:
    cmp word [0xe4], 0x125
    jb short L_1d4a
    cmp word [0xe4], 0x137
    ja short L_1d4a
    cmp word [0xe6], 0x72
    jb short L_1d4a
    cmp word [0xe6], 0x82
    ja short L_1d4a
    cmp word [0xe8], 0
    jne short L_1d4a
    mov al, byte [0xea]
    push ax
    push cs
    call L_1759
    add sp, 2
    TRR 0x0a, al, al
    je short L_1d4a
    mov byte [0x8980], 5
    mov byte [0x896f], 1
    push cs
    call L_130a
    push cs
    call L_025a
    jmp short L_1d78
L_1d4a:
    cmp word [0xe8], 0
    jne short L_1d78
    cmp word [0xe4], 0xeb
    jb short L_1d78
    cmp word [0xe4], 0x114
    ja short L_1d78
    cmp word [0xe6], 0x74
    jb short L_1d78
    cmp word [0xe6], 0x7f
    ja short L_1d78
    call 0x1391:0x002f   ; [reloc]
    push cs
    call L_130a
L_1d78:
    pop di
    pop si
    leave
    retf
L_1d7c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    call 0x12a6:0x0020   ; [reloc]
    mov byte [bp - 1], al
    test byte [bp - 1], 1
    je short L_1d95
    mov al, 1
    jmp short L_1dc9
L_1d95:
    test byte [bp - 1], 2
    je short L_1d9f
    mov al, 2
    jmp short L_1dc9
L_1d9f:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_1dc2
    push cs
    call L_0adf
    TRR 0x8b, si, ax
    cmp si, 0x11b
    jne short L_1db8
    mov al, 2
    jmp short L_1dc9
L_1db8:
    cmp si, 0x1c0d
    jne short L_1dc2
    mov al, 1
    jmp short L_1dc9
L_1dc2:
    call 0x12f8:0x003e   ; [reloc]
    mov al, 0
L_1dc9:
    pop si
    leave
    retf
