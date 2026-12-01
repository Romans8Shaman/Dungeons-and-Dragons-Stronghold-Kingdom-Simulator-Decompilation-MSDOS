; reconstructed from STRONG.EXE flat seg 57ca (1423 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    push si
    push di
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x6a89
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jl short L_0067
    TRR 0x33, si, si
    jmp short L_0057
L_0033:
    push di
    call 0x132e:0x0034   ; [reloc]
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
L_0057:
    cmp si, 6
    jl short L_0033
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    jmp short L_0086
L_0067:
    TRR 0x33, si, si
    jmp short L_0081
L_006b:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov word [es:bx + 2], 0
    mov word [es:bx], 0
    inc si
L_0081:
    cmp si, 6
    jl short L_006b
L_0086:
    pop di
    pop si
    leave
    retf
L_008a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x50
    push si
    push di
    push 0x1410   ; [reloc]
    push 0x8c6c
    push ds
    push 0x6a89
    push ss
    lea ax, [bp - 0x50]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x1337:0x0061   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jl short L_00f9
    TRR 0x33, si, si
    jmp short L_00eb
L_00bd:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    je short L_00ea
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    push di
    call 0x132e:0x0039   ; [reloc]
    add sp, 6
L_00ea:
    inc si
L_00eb:
    cmp si, 6
    jl short L_00bd
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_00f9:
    pop di
    pop si
    leave
    retf
L_00fd:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_0132
L_0105:
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    je short L_0131
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_0131:
    inc si
L_0132:
    cmp si, 6
    jl short L_0105
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    pop si
    pop bp
    retf
L_0148:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x80
    push si
    push di
    push 0
    push 0x18
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push word [bp - 6]
    push word [bp - 8]
    push cs
    call L_0000
    add sp, 4
    call 0x132e:0x0025   ; [reloc]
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
    push ds
    push 0x6a94
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42e], 0x1a
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x6aa7
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xae
    push 7
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ds
    push 0x6aac
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    TRR 0x33, di, di
    jmp near L_02ed
L_0216:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0x16
    TRR 0x8b, ax, di
    mov dx, 0xf
    imul dx
    add ax, strict word 0x2a
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    TRR 0x8b, ax, di
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    or ax, word [es:bx + 2]
    jne short L_024b
    jmp near L_02ec
L_024b:
    TRR 0x8b, ax, di
    shl ax, 2
    les bx, [bp - 8]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    inc word [bp - 4]
    TRR 0x33, si, si
    jmp short L_0276
L_0269:
    les bx, [bp - 4]
    mov al, byte [es:bx]
    mov byte [bp + si - 0x58], al
    inc word [bp - 4]
    inc si
L_0276:
    cmp si, 0x4f
    jge short L_028d
    les bx, [bp - 4]
    cmp byte [es:bx], 0x40
    je short L_028d
    les bx, [bp - 4]
    cmp byte [es:bx], 0
    jne short L_0269
L_028d:
    mov byte [bp + si - 0x58], 0
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push ss
    lea ax, [bp - 0x58]
    push ax
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xc2
    les bx, [bp - 4]
    cmp byte [es:bx], 0x40
    jne short L_02ca
    inc word [bp - 4]
L_02ca:
    push 8
    push 0xde
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8a27]
    push word [es:0x8a25]
    push word [bp - 2]
    push word [bp - 4]
    call 0x12c4:0x002f   ; [reloc]
    add sp, 0xc
L_02ec:
    inc di
L_02ed:
    cmp di, 6
    jge short L_02f5
    jmp near L_0216
L_02f5:
    TRR 0x33, si, si
    push 0x28
    push 0
    push ss
    lea ax, [bp - 0x80]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 0x62], ds
    mov word [bp - 0x64], 0x6ab4
    push 8
    push ss
    lea ax, [bp - 0x80]
    push ax
    push 0
    push 0
    call 0x132e:0x002a   ; [reloc]
    add sp, 0xa
    push word [bp - 6]
    push word [bp - 8]
    push cs
    call L_00fd
    add sp, 4
    call 0x132e:0x0025   ; [reloc]
    pop di
    pop si
    leave
    retf
L_0339:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    jne short L_034d
    mov al, 0
    jmp near L_03f9
L_034d:
    les bx, [bp + 6]
    mov al, byte [es:bx]
    TRR 0x8a, cl, al
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    TRR 0x8a, al, cl
    cmp al, byte [bp - 1]
    jae short L_036a
    mov al, 1
    jmp near L_03f9
L_036a:
    TRR 0x8a, al, cl
    cmp al, byte [bp - 1]
    jbe short L_0376
    mov al, 0
    jmp near L_03f9
L_0376:
    TRR 0x33, si, si
    jmp short L_037d
L_037a:
    inc word [bp + 0xa]
L_037d:
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0
    je short L_038f
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0x40
    jne short L_037a
L_038f:
    les bx, [bp + 0xa]
    cmp byte [es:bx], 0x40
    jne short L_039b
    inc word [bp + 0xa]
L_039b:
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx - 0x7ae7], 2
    je short L_03ed
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    cbw
    add ax, strict word 0xffd0
    TRR 0x8b, si, ax
    inc word [bp + 0xa]
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    cbw
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx - 0x7ae7], 2
    je short L_03ed
    les bx, [bp + 0xa]
    mov al, byte [es:bx]
    cbw
    push ax
    TRR 0x8b, ax, si
    mov dx, 0xa
    imul dx
    pop dx
    TRR 0x03, ax, dx
    sub ax, strict word 0x30
    TRR 0x8b, si, ax
L_03ed:
    cmp word [0x6a86], si
    jae short L_03f7
    mov al, 1
    jmp short L_03f9
L_03f7:
    mov al, 0
L_03f9:
    pop si
    leave
    retf
L_03fc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xce
    push si
    push di
    cmp byte [0x6a88], 0
    je short L_040f
    jmp near L_058b
L_040f:
    call 0x1356:0x0034   ; [reloc]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_0420
    jmp near L_058b
L_0420:
    push 0
    push 0x18
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_0000
    add sp, 4
    les bx, [bp - 6]
    mov ax, word [es:bx + 0x14]
    or ax, word [es:bx + 0x16]
    je short L_045f
    les bx, [bp - 6]
    push word [es:bx + 0x16]
    push word [es:bx + 0x14]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
L_045f:
    push word [0x6a86]
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1356:0x0039   ; [reloc]
    add sp, 4
    push dx
    push ax
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x86]
    mov ah, 0
    add ax, strict word 0x2f
    push ax
    push ds
    push 0x6ab9
    push ss
    lea ax, [bp - 0xce]
    push ax
    call 0x0000:0x2c7f   ; [reloc]
    add sp, 0x14
    mov si, 5
    jmp short L_051e
L_04d5:
    TRR 0x8b, bx, si
    shl bx, 2
    mov es, word [bp - 4]
    add bx, word [bp - 6]
    push word [es:bx - 2]
    push word [es:bx - 4]
    push ss
    lea ax, [bp - 0xce]
    push ax
    push cs
    call L_0339
    add sp, 8
    TRR 0x0a, al, al
    jne short L_0522
    TRR 0x8b, bx, si
    shl bx, 2
    mov es, word [bp - 4]
    add bx, word [bp - 6]
    mov ax, word [es:bx - 2]
    mov dx, word [es:bx - 4]
    TRR 0x8b, bx, si
    shl bx, 2
    les di, [bp - 6]
    TRR 0x03, di, bx
    mov word [es:di + 2], ax
    mov word [es:di], dx
    dec si
L_051e:
    TRR 0x0b, si, si
    jg short L_04d5
L_0522:
    push ss
    lea ax, [bp - 0xce]
    push ax
    call 0x0000:0x2d9b   ; [reloc]
    add sp, 4
    inc ax
    push 0
    push ax
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    les di, [bp - 6]
    TRR 0x03, di, bx
    mov word [es:di + 2], dx
    mov word [es:di], ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    TRR 0x8b, ax, si
    shl ax, 2
    les bx, [bp - 6]
    TRR 0x03, bx, ax
    push word [es:bx + 2]
    push word [es:bx]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_008a
    add sp, 4
    push word [bp - 4]
    push word [bp - 6]
    push cs
    call L_00fd
    add sp, 4
    mov byte [0x6a88], 1
L_058b:
    pop di
    pop si
    leave
    retf
