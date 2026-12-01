; reconstructed from STRONG.EXE flat seg 4d16 (8454 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x2e
    push si
    push di
    lea ax, [bp - 0x2e]
    push ss
    push ax
    push ds
    push 0x592a
    mov cx, 0x20
    call 0x0000:0x094f   ; [reloc]
    mov ax, word [bp + 0xa]
    cmp ax, word [bp + 6]
    jge short L_0045
    mov ax, word [bp + 0xa]
    mov word [bp - 4], ax
    mov ax, word [bp + 6]
    mov word [bp + 0xa], ax
    mov ax, word [bp - 4]
    mov word [bp + 6], ax
    mov ax, word [bp + 0xc]
    mov word [bp - 4], ax
    mov ax, word [bp + 8]
    mov word [bp + 0xc], ax
    mov ax, word [bp - 4]
    mov word [bp + 8], ax
L_0045:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    cmp ax, word [bp + 6]
    jle short L_0059
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp + 6], ax
L_0059:
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    cmp ax, word [bp + 0xa]
    jge short L_006f
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    mov word [bp + 0xa], ax
L_006f:
    mov ax, word [bp + 0xa]
    cmp ax, word [bp + 6]
    jge short L_007a
    jmp near L_01a8
L_007a:
    mov ax, word [bp + 6]
    cmp ax, word [bp + 0xa]
    je short L_00af
    mov ax, word [bp + 0xc]
    sub ax, word [bp + 8]
    mov bx, word [bp + 0xa]
    sub bx, word [bp + 6]
    cwd
    idiv bx
    mov word [bp - 8], ax
    mov bx, word [bp + 0xa]
    sub bx, word [bp + 6]
    mov ax, word [bp + 0xc]
    sub ax, word [bp + 8]
    cwd
    idiv bx
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
    jmp short L_00b9
L_00af:
    mov word [bp - 8], 0
    mov word [bp - 0xa], 0
L_00b9:
    mov ax, word [bp + 0xc]
    sub ax, word [bp + 8]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0xc], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    sar ax, 1
    mov word [bp - 0xe], ax
    mov byte [bp - 1], 0
    mov ax, word [bp + 6]
    mov word [bp - 6], ax
    jmp near L_019d
L_00e3:
    mov al, byte [bp - 1]
    mov ah, 0
    mov dl, byte [bp + 0x12]
    mov dh, 0
    TRR 0x03, ax, dx
    and ax, strict word 0xf
    shl ax, 1
    lea dx, [bp - 0x2e]
    TRR 0x03, ax, dx
    mov dx, word [bp + 8]
    TRR 0x8b, bx, ax
    add dx, word [ss:bx]
    dec dx
    TRR 0x8b, si, dx
    inc byte [bp - 1]
    TRR 0x8b, ax, si
    mov dx, 0x140
    imul dx
    add ax, word [bp - 6]
    TRR 0x8b, di, ax
    les bx, [bp + 0xe]
    cmp word [es:bx + 2], si
    jg short L_0130
    les bx, [bp + 0xe]
    cmp word [es:bx + 6], si
    jl short L_0130
    les bx, [bp + 0xe]
    mov es, word [es:bx + 8]
    mov byte [es:di], 0xc
L_0130:
    inc si
    add di, 0x140
    les bx, [bp + 0xe]
    cmp word [es:bx + 2], si
    jg short L_0152
    les bx, [bp + 0xe]
    cmp word [es:bx + 6], si
    jl short L_0152
    les bx, [bp + 0xe]
    mov es, word [es:bx + 8]
    mov byte [es:di], 0xf
L_0152:
    inc si
    add di, 0x140
    les bx, [bp + 0xe]
    cmp word [es:bx + 2], si
    jg short L_0174
    les bx, [bp + 0xe]
    cmp word [es:bx + 6], si
    jl short L_0174
    les bx, [bp + 0xe]
    mov es, word [es:bx + 8]
    mov byte [es:di], 0xc
L_0174:
    mov ax, word [bp - 8]
    add word [bp + 8], ax
    mov ax, word [bp - 0xa]
    add word [bp - 0xe], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    cmp ax, word [bp - 0xe]
    jg short L_019a
    mov ax, word [bp - 0xc]
    add word [bp + 8], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    sub word [bp - 0xe], ax
L_019a:
    inc word [bp - 6]
L_019d:
    mov ax, word [bp - 6]
    cmp ax, word [bp + 0xa]
    jg short L_01a8
    jmp near L_00e3
L_01a8:
    pop di
    pop si
    leave
    retf
L_01ac:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x6e
    push si
    push di
    lea ax, [bp - 0x2e]
    push ss
    push ax
    push ds
    push 0x594a
    mov cx, 0x20
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x4e]
    push ss
    push ax
    push ds
    push 0x596a
    mov cx, 0x20
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x6e]
    push ss
    push ax
    push ds
    push 0x598a
    mov cx, 0x20
    call 0x0000:0x094f   ; [reloc]
    mov ax, word [bp + 0xa]
    cmp ax, word [bp + 6]
    jge short L_0213
    mov ax, word [bp + 0xa]
    mov word [bp - 4], ax
    mov ax, word [bp + 6]
    mov word [bp + 0xa], ax
    mov ax, word [bp - 4]
    mov word [bp + 6], ax
    mov ax, word [bp + 0xc]
    mov word [bp - 4], ax
    mov ax, word [bp + 8]
    mov word [bp + 0xc], ax
    mov ax, word [bp - 4]
    mov word [bp + 8], ax
L_0213:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    cmp ax, word [bp + 6]
    jle short L_0227
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov word [bp + 6], ax
L_0227:
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    cmp ax, word [bp + 0xa]
    jge short L_023d
    les bx, [bp + 0xe]
    mov ax, word [es:bx + 4]
    mov word [bp + 0xa], ax
L_023d:
    mov ax, word [bp + 0xa]
    cmp ax, word [bp + 6]
    jge short L_0248
    jmp near L_0400
L_0248:
    mov ax, word [bp + 6]
    cmp ax, word [bp + 0xa]
    je short L_027d
    mov ax, word [bp + 0xc]
    sub ax, word [bp + 8]
    mov bx, word [bp + 0xa]
    sub bx, word [bp + 6]
    cwd
    idiv bx
    mov word [bp - 8], ax
    mov bx, word [bp + 0xa]
    sub bx, word [bp + 6]
    mov ax, word [bp + 0xc]
    sub ax, word [bp + 8]
    cwd
    idiv bx
    TRR 0x8b, ax, dx
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov word [bp - 0xa], ax
    jmp short L_0287
L_027d:
    mov word [bp - 8], 0
    mov word [bp - 0xa], 0
L_0287:
    mov ax, word [bp + 0xc]
    sub ax, word [bp + 8]
    push ax
    call 0x12da:0x002f   ; [reloc]
    add sp, 2
    mov word [bp - 0xc], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    sar ax, 1
    mov word [bp - 0xe], ax
    mov al, byte [bp + 0x12]
    mov byte [bp - 1], al
    mov ax, word [bp + 6]
    mov word [bp - 6], ax
    jmp near L_03f5
L_02b3:
    mov al, byte [bp - 1]
    inc al
    and al, 0xf
    mov byte [bp - 1], al
    mov ax, word [bp + 8]
    dec ax
    TRR 0x8b, si, ax
    TRR 0x8b, ax, si
    mov dx, 0x140
    imul dx
    add ax, word [bp - 6]
    TRR 0x8b, di, ax
    les bx, [bp + 0xe]
    cmp word [es:bx + 2], si
    jg short L_0320
    les bx, [bp + 0xe]
    cmp word [es:bx + 6], si
    jl short L_0320
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x2e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp word [ss:bx], 0
    je short L_0320
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0320
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x2e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    les bx, [bp + 0xe]
    mov es, word [es:bx + 8]
    mov byte [es:di], al
L_0320:
    inc si
    add di, 0x140
    les bx, [bp + 0xe]
    cmp word [es:bx + 2], si
    jg short L_0376
    les bx, [bp + 0xe]
    cmp word [es:bx + 6], si
    jl short L_0376
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x4e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp word [ss:bx], 0
    je short L_0376
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0376
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x4e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    les bx, [bp + 0xe]
    mov es, word [es:bx + 8]
    mov byte [es:di], al
L_0376:
    inc si
    add di, 0x140
    les bx, [bp + 0xe]
    cmp word [es:bx + 2], si
    jg short L_03cc
    les bx, [bp + 0xe]
    cmp word [es:bx + 6], si
    jl short L_03cc
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x6e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    cmp word [ss:bx], 0
    je short L_03cc
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_03cc
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 1
    lea dx, [bp - 0x6e]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    les bx, [bp + 0xe]
    mov es, word [es:bx + 8]
    mov byte [es:di], al
L_03cc:
    mov ax, word [bp - 8]
    add word [bp + 8], ax
    mov ax, word [bp - 0xa]
    add word [bp - 0xe], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    cmp ax, word [bp - 0xe]
    jg short L_03f2
    mov ax, word [bp - 0xc]
    add word [bp + 8], ax
    mov ax, word [bp + 0xa]
    sub ax, word [bp + 6]
    sub word [bp - 0xe], ax
L_03f2:
    inc word [bp - 6]
L_03f5:
    mov ax, word [bp - 6]
    cmp ax, word [bp + 0xa]
    jg short L_0400
    jmp near L_02b3
L_0400:
    pop di
    pop si
    leave
    retf
L_0404:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 0xa]
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 2
    je short L_044c
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x3e], 0x10
    je short L_0448
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 3
    jae short L_0448
    mov al, 0
    jmp near L_04ca
L_0448:
    mov al, 1
    jmp short L_04ca
L_044c:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 1
    je short L_049a
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x3c], 4
    je short L_0488
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 4
    jb short L_0488
    mov al, 1
    jmp short L_04ca
L_0488:
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xa
    jb short L_049a
    mov al, 1
    jmp short L_04ca
L_049a:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x800
    je short L_04c8
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x3c], 4
    je short L_04c8
    mov al, 1
    jmp short L_04ca
L_04c8:
    mov al, 0
L_04ca:
    pop si
    pop bp
    retf
L_04cd:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0xff
    jne short L_04ed
    mov byte [bp - 2], 6
    jmp short L_050f
L_04ed:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x29]
    mov byte [bp - 2], al
L_050f:
    push 0x28
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    inc ax
    mov dl, byte [bp - 2]
    mov dh, 0
    TRR 0x3b, ax, dx
    jg short L_0529
    mov al, 1
    jmp short L_052b
L_0529:
    mov al, 0
L_052b:
    leave
    retf
L_052d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1a
    push si
    lea ax, [bp - 0xa]
    push ss
    push ax
    push ds
    push 0x59aa
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0x1a]
    push ss
    push ax
    push ds
    push 0x59b4
    mov cx, 0xb
    call 0x0000:0x094f   ; [reloc]
    mov ax, word [bp + 0xe]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 0xc], 0x726   ; [reloc]
    mov word [bp - 0xe], ax
    les bx, [bp + 0xa]
    cmp byte [es:bx + 8], 0
    jne short L_05ae
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 2
    jne short L_0587
    mov al, 0
    jmp near L_079a
L_0587:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 9]
    mov ah, 0
    lea dx, [bp - 0xa]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp al, byte [es:bx + 0xf]
    jbe short L_0611
    mov al, 0
    jmp near L_079a
    db 0xeb,0x63
L_05ae:
    les bx, [bp + 0xa]
    cmp byte [es:bx + 8], 1
    jne short L_05f3
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 1
    jne short L_05cc
    mov al, 0
    jmp near L_079a
L_05cc:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 9]
    mov ah, 0
    lea dx, [bp - 0x1a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp al, byte [es:bx + 0xf]
    jbe short L_0611
    mov al, 0
    jmp near L_079a
    db 0xeb,0x1e
L_05f3:
    les bx, [bp + 0xa]
    cmp byte [es:bx + 8], 2
    jne short L_0611
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x800
    jne short L_0611
    mov al, 0
    jmp near L_079a
L_0611:
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x1d]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x15]
    pop es
    test word [es:bx + 0x3c], ax
    je short L_062c
    mov al, 0
    jmp near L_079a
L_062c:
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x1d]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x19]
    pop es
    test word [es:bx + 0x3e], ax
    je short L_0647
    mov al, 0
    jmp near L_079a
L_0647:
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x1d]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x1d]
    pop es
    test word [es:bx + 0x40], ax
    je short L_0662
    mov al, 0
    jmp near L_079a
L_0662:
    les bx, [bp - 0xe]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0xf]
    pop es
    test word [es:bx + 0x2b], ax
    je short L_0679
    mov al, 0
    jmp near L_079a
L_0679:
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x13]
    mov ah, 0
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x17]
    test word [es:bx + 0x14], ax
    je short L_0694
    mov al, 0
    jmp near L_079a
L_0694:
    les bx, [bp + 0xa]
    cmp word [es:bx + 0x17], 0
    je short L_06b9
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x1d]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x17]
    pop es
    test word [es:bx + 0x3c], ax
    jne short L_06b9
    mov al, 0
    jmp near L_079a
L_06b9:
    les bx, [bp + 0xa]
    cmp word [es:bx + 0x1b], 0
    je short L_06de
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x1d]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x1b]
    pop es
    test word [es:bx + 0x3e], ax
    jne short L_06de
    mov al, 0
    jmp near L_079a
L_06de:
    les bx, [bp + 0xa]
    cmp word [es:bx + 0x1f], 0
    je short L_0703
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x1d]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x1f]
    pop es
    test word [es:bx + 0x40], ax
    jne short L_0703
    mov al, 0
    jmp near L_079a
L_0703:
    les bx, [bp + 0xa]
    cmp word [es:bx + 0x11], 0
    je short L_0723
    les bx, [bp - 0xe]
    push es
    les si, [bp + 0xa]
    mov ax, word [es:si + 0x11]
    pop es
    test word [es:bx + 0x2b], ax
    jne short L_0723
    mov al, 0
    jmp short L_079a
L_0723:
    les bx, [bp + 0xa]
    cmp byte [es:bx + 0x14], 0
    je short L_0747
    les bx, [bp + 0xa]
    mov al, byte [es:bx + 0x14]
    mov ah, 0
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x17]
    test word [es:bx + 0x14], ax
    jne short L_0747
    mov al, 0
    jmp short L_079a
L_0747:
    les bx, [bp + 0xa]
    cmp byte [es:bx + 0xc], 0
    je short L_075f
    les bx, [bp - 0xe]
    cmp byte [es:bx + 0x11], 0
    je short L_075f
    mov al, 0
    jmp short L_079a
L_075f:
    les bx, [bp - 0xe]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    les bx, [bp + 0xa]
    cmp al, byte [es:bx + 0xe]
    jb short L_0777
    mov al, 0
    jmp short L_079a
L_0777:
    les bx, [bp + 0xa]
    cmp byte [es:bx + 0xd], 0x64
    jae short L_0798
    push 0x64
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    les bx, [bp + 0xa]
    cmp al, byte [es:bx + 0xd]
    jb short L_0798
    mov al, 0
    jmp short L_079a
L_0798:
    mov al, 1
L_079a:
    pop si
    leave
    retf
L_079d:
    push bp
    TRR 0x8b, bp, sp
    mov al, byte [bp + 6]
    cmp al, byte [bp + 8]
    jae short L_07ac
    mov al, 0
    jmp short L_07ce
L_07ac:
    mov al, byte [bp + 6]
    cmp al, byte [bp + 8]
    jne short L_07cc
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07c8
    mov al, 1
    jmp short L_07ce
L_07c8:
    mov al, 0
    jmp short L_07ce
L_07cc:
    mov al, 1
L_07ce:
    pop bp
    retf
L_07d0:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov si, word [bp + 0xa]
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 2
    je short L_0856
    push 1
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    push cs
    call L_079d
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0809
    mov al, 0
    jmp near L_095d
L_0809:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x3e], 0x10
    je short L_0837
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 3
    jae short L_0837
    mov al, 0
    jmp near L_095d
L_0837:
    push 1
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_04cd
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0851
    mov al, 0
    jmp near L_095d
L_0851:
    mov al, 1
    jmp near L_095d
L_0856:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 1
    jne short L_0868
    jmp near L_08e8
L_0868:
    push si
    push 0x122b   ; [reloc]
    push 0x108
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_052d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_0886
    mov byte [bp - 1], 4
    jmp short L_08a9
L_0886:
    push si
    push 0x122b   ; [reloc]
    push 0x14a
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_052d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_08a4
    mov byte [bp - 1], 0xa
    jmp short L_08a9
L_08a4:
    mov al, 0
    jmp near L_095d
L_08a9:
    mov al, byte [bp - 1]
    push ax
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    push cs
    call L_079d
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08cb
    mov al, 0
    jmp near L_095d
L_08cb:
    push 2
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_04cd
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08e4
    mov al, 0
    jmp short L_095d
L_08e4:
    mov al, 1
    jmp short L_095d
L_08e8:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x800
    je short L_095b
    push 5
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_04cd
    add sp, 6
    TRR 0x0a, al, al
    je short L_095b
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf7,0x87,0x2b,0x00,0xe0,0x07   ; test word ptr es:[bx + 0x2b], 0x7e0
    jne short L_095b
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x40], 0x80
    jne short L_095b
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    test word [es:bx + 0x3c], 4
    je short L_095b
    mov al, 1
    jmp short L_095d
L_095b:
    mov al, 0
L_095d:
    pop si
    leave
    retf
L_0960:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x12
    les bx, [bp + 6]
    cmp byte [es:bx + 0xc], 0xff
    jne short L_0975
    mov al, 0
    jmp near L_0a03
L_0975:
    push 0xf
    push 0
    push ss
    lea ax, [bp - 0x12]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov byte [bp - 1], 0
    mov byte [bp - 2], 0
    jmp short L_09d6
L_0990:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    push ax
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x21
    imul dx
    add ax, strict word 0
    push 0x122b   ; [reloc]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_052d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_09d3
    mov al, byte [bp - 1]
    mov ah, 0
    lea dx, [bp - 0x12]
    TRR 0x03, ax, dx
    mov dl, byte [bp - 2]
    inc dl
    TRR 0x8b, bx, ax
    mov byte [ss:bx], dl
    inc byte [bp - 1]
L_09d3:
    inc byte [bp - 2]
L_09d6:
    cmp byte [bp - 2], 0xf
    jb short L_0990
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09e9
    mov al, 0
    jmp short L_0a03
L_09e9:
    mov al, byte [bp - 1]
    mov ah, 0
    push ax
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    lea dx, [bp - 0x12]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
L_0a03:
    leave
    retf
L_0a05:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa8
    mov ax, word [bp + 6]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 2], 0x726   ; [reloc]
    mov word [bp - 4], ax
    les bx, [bp - 4]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x803
    jne short L_0a33
    mov al, 0
    jmp near L_0cc0
L_0a33:
    les bx, [bp - 4]
    cmp byte [es:bx + 0xe], 0xff
    je short L_0a42
    mov al, 0
    jmp near L_0cc0
L_0a42:
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 6], 0x726   ; [reloc]
    mov word [bp - 8], ax
    les bx, [bp - 4]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3c], 0x1000
    je short L_0aaf
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x10
    jne short L_0aaf
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 8
    je short L_0a9a
    push word [bp - 2]
    push word [bp - 4]
    call 0x12ff:0x0043   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jle short L_0aaf
L_0a9a:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0aaf
    mov al, 0
    jmp near L_0cc0
L_0aaf:
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_0960
    add sp, 4
    mov byte [bp - 0x11], al
    mov al, byte [bp - 0x11]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0adb
    push word [bp - 2]
    push word [bp - 4]
    call 0x12ff:0x0034   ; [reloc]
    add sp, 4
    mov al, 0
    jmp near L_0cc0
L_0adb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    les bx, [bp - 8]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x21
    imul dx
    mov dx, 0x122b   ; [reloc]
    mov bx, 0xffdf
    add bx, 4
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 2]
    push word [es:bx]
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x21
    imul dx
    mov dx, 0x122b   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0xe1,0xff   ; push word ptr es:[bx - 0x1f]
    db 0x26,0xff,0xb7,0xdf,0xff   ; push word ptr es:[bx - 0x21]
    les bx, [bp - 4]
    les bx, [es:bx + 0x1d]
    push word [es:bx + 0x26]
    push word [es:bx + 0x24]
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5ba4
    push ss
    lea ax, [bp - 0xa8]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x18
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp - 4]
    mov al, byte [bp - 0x11]
    mov byte [es:bx + 0x2e], al
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x21
    imul dx
    mov dx, 0x122b   ; [reloc]
    mov bx, 0xffdf
    add bx, 0xa
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx], 0x39
    jne short L_0bb5
    push word [bp - 2]
    push word [bp - 4]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x39
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp short L_0beb
L_0bb5:
    push word [bp - 2]
    push word [bp - 4]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    mov al, byte [bp - 0x11]
    mov ah, 0
    mov dx, 0x21
    imul dx
    mov dx, 0x122b   ; [reloc]
    mov bx, 0xffdf
    add bx, 0xa
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx]
    push ax
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_0beb:
    mov al, byte [bp - 0x11]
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
    jne short L_0c1a
    les bx, [bp - 4]
    mov byte [es:bx + 0xe], 0xf5
    mov al, 1
    jmp near L_0cc0
L_0c1a:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x10]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    mov ax, word [bp - 0xc]
    or ax, word [bp - 0xa]
    jne short L_0c5b
    push 0x42
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0c5b:
    les bx, [bp - 4]
    mov byte [es:bx + 0xe], 0
    les bx, [bp - 0xc]
    mov al, byte [es:bx + 0x15]
    les bx, [bp - 4]
    add al, byte [es:bx + 0x28]
    les bx, [bp - 4]
    mov byte [es:bx + 0xa], al
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0c9b
    les bx, [bp - 0xc]
    mov ax, word [es:bx + 0x13]
    les bx, [bp - 4]
    add ax, word [es:bx + 0x26]
    les bx, [bp - 4]
    mov word [es:bx + 8], ax
    jmp short L_0cb0
L_0c9b:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x26]
    les bx, [bp - 0xc]
    sub ax, word [es:bx + 0x13]
    les bx, [bp - 4]
    mov word [es:bx + 8], ax
L_0cb0:
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xf]
    les bx, [bp - 4]
    mov byte [es:bx + 0xb], al
    mov al, 1
L_0cc0:
    leave
    retf
L_0cc2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1c
    push si
    push di
    mov ax, word [bp + 6]
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 2], 0x726   ; [reloc]
    mov word [bp - 4], ax
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 6], 0x726   ; [reloc]
    mov word [bp - 8], ax
    les bx, [bp - 4]
    cmp byte [es:bx + 0x24], 0
    jne short L_0d14
    les bx, [bp - 4]
    cmp byte [es:bx + 0xc], 0xff
    je short L_0d14
    les bx, [bp - 4]
    cmp byte [es:bx + 0xe], 0xff
    jne short L_0d27
L_0d14:
    les bx, [bp - 4]
    mov byte [es:bx + 0xe], 0xff
    les bx, [bp - 4]
    mov byte [es:bx + 0x2e], 0
    jmp near L_0fce
L_0d27:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0x16], ax
    mov word [bp - 0x18], dx
    les bx, [bp - 4]
    cmp byte [es:bx + 0x11], 0
    je short L_0d55
    les bx, [bp - 0x18]
    mov ax, word [es:bx + 0x12]
    mov dx, word [es:bx + 0x10]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
    jmp short L_0d66
L_0d55:
    les bx, [bp - 0x18]
    mov ax, word [es:bx + 0xe]
    mov dx, word [es:bx + 0xc]
    mov word [bp - 0xa], ax
    mov word [bp - 0xc], dx
L_0d66:
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xf]
    cbw
    TRR 0x0b, ax, ax
    jne short L_0da0
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x26]
    les bx, [bp - 0xc]
    add ax, word [es:bx + 0x13]
    TRR 0x8b, si, ax
    les bx, [bp - 8]
    cmp word [es:bx + 0x26], si
    ja short L_0dcc
    les bx, [bp - 4]
    mov byte [es:bx + 0xe], 0xff
    les bx, [bp - 4]
    mov byte [es:bx + 0x2e], 0
    jmp near L_0fce
    db 0xeb,0x2c
L_0da0:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x26]
    les bx, [bp - 0xc]
    sub ax, word [es:bx + 0x13]
    TRR 0x8b, si, ax
    les bx, [bp - 8]
    cmp word [es:bx + 0x26], si
    jb short L_0dcc
    les bx, [bp - 4]
    mov byte [es:bx + 0xe], 0xff
    les bx, [bp - 4]
    mov byte [es:bx + 0x2e], 0
    jmp near L_0fce
L_0dcc:
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x15]
    mov dx, word [es:bx + 0x13]
    mov word [bp - 0x1a], ax
    mov word [bp - 0x1c], dx
    les bx, [bp - 8]
    mov al, byte [es:bx + 0x12]
    mov ah, 0
    shl ax, 2
    les bx, [bp - 0x1c]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
    les bx, [bp - 8]
    cmp word [es:bx + 0x28], 0
    jne short L_0e12
    les bx, [bp - 8]
    cmp word [es:bx + 0x26], 0
    jne short L_0e12
    jmp near L_0fce
L_0e12:
    les bx, [bp - 4]
    cmp byte [es:bx + 0x2e], 1
    je short L_0e1f
    jmp near L_0eb7
L_0e1f:
    les bx, [bp - 4]
    cmp byte [es:bx + 0xe], 0xfc
    jae short L_0e68
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xe]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    les bx, [bp - 0x10]
    mov ax, word [es:bx + 0xd]
    sar ax, 1
    les bx, [bp - 8]
    mov dx, word [es:bx + 0x28]
    TRR 0x2b, dx, ax
    push dx
    les bx, [bp - 8]
    push word [es:bx + 0x26]
    les bx, [bp - 0xc]
    mov ax, word [es:bx + 0x15]
    les bx, [bp - 4]
    add ax, word [es:bx + 0x28]
    push ax
    push si
    push cs
    call L_0000
    add sp, 0xe
L_0e68:
    push 0
    push 0x10
    push word [bp + 0xa]
    push word [bp + 8]
    les bx, [bp - 0x10]
    mov ax, word [es:bx + 0xd]
    sar ax, 1
    les bx, [bp - 8]
    mov dx, word [es:bx + 0x28]
    TRR 0x2b, dx, ax
    push dx
    les bx, [bp - 8]
    push word [es:bx + 0x26]
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xe]
    mov ah, 0
    and ax, strict word 3
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6e12]
    push word [es:bx - 0x6e14]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_0f8d
L_0eb7:
    les bx, [bp - 8]
    cmp word [es:bx + 0x26], si
    jbe short L_0ed6
    les bx, [bp - 4]
    mov byte [es:bx + 0x32], 0
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x26]
    sub ax, strict word 8
    TRR 0x8b, di, ax
    jmp short L_0eea
L_0ed6:
    les bx, [bp - 4]
    mov byte [es:bx + 0x32], 1
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x26]
    add ax, strict word 8
    TRR 0x8b, di, ax
L_0eea:
    les bx, [bp - 4]
    cmp byte [es:bx + 0xe], 0xfb
    jae short L_0f27
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xe]
    shl al, 1
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    les bx, [bp - 8]
    mov ax, word [es:bx + 0x28]
    sub ax, strict word 6
    push ax
    push di
    les bx, [bp - 0xc]
    mov ax, word [es:bx + 0x15]
    les bx, [bp - 4]
    add ax, word [es:bx + 0x28]
    push ax
    push si
    push cs
    call L_01ac
    add sp, 0xe
L_0f27:
    les bx, [bp - 4]
    cmp byte [es:bx + 0xe], 0xf9
    jb short L_0f8d
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xe]
    add al, 7
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x9092]
    push word [es:bx + 0x8e]
    push word [es:bx + 0x8c]
    call 0x1337:0x0025   ; [reloc]
    add sp, 6
    mov word [bp - 0x12], dx
    mov word [bp - 0x14], ax
    les bx, [bp - 4]
    mov al, byte [es:bx + 0x32]
    push ax
    push 0x10
    push word [bp + 0xa]
    push word [bp + 8]
    les bx, [bp - 8]
    push word [es:bx + 0x28]
    les bx, [bp - 8]
    push word [es:bx + 0x26]
    mov ax, word [bp - 0x14]
    add ax, strict word 6
    push word [bp - 0x12]
    push ax
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_0f8d:
    les bx, [bp - 4]
    inc byte [es:bx + 0xe]
    les bx, [bp - 4]
    mov byte [es:bx + 0x10], 2
    les bx, [bp - 4]
    cmp byte [es:bx + 0xe], 0xff
    jne short L_0fce
    les bx, [bp - 4]
    mov al, byte [es:bx + 0xc]
    mov ah, 0
    push ax
    push word [bp - 2]
    push word [bp - 4]
    call 0x13d5:0x00a7   ; [reloc]
    add sp, 6
    les bx, [bp - 4]
    mov byte [es:bx + 0x2e], 0
    les bx, [bp - 4]
    mov byte [es:bx + 0x10], 0
L_0fce:
    pop di
    pop si
    leave
    retf
L_0fd2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc8
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 4
    jne short L_0ff5
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0x10
    jae short L_1011
L_0ff5:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 6
    jne short L_105a
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 9
    jb short L_105a
L_1011:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xc8]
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
    push 0x5bbf
    push ss
    lea ax, [bp - 0x78]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov al, 1
    jmp short L_105c
L_105a:
    mov al, 0
L_105c:
    leave
    retf
L_105e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc8
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 5
    jne short L_1081
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xe
    jae short L_109d
L_1081:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x46], 6
    jne short L_10e6
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 0xf
    jb short L_10e6
L_109d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xc8]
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
    push 0x5be1
    push ss
    lea ax, [bp - 0x78]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    mov al, 1
    jmp short L_10e8
L_10e6:
    mov al, 0
L_10e8:
    leave
    retf
L_10ea:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x122
    push si
    push di
    mov di, word [bp + 0xa]
    TRR 0x8b, ax, di
    mov dx, 0x34
    imul dx
    add ax, strict word 0
    mov word [bp - 8], 0x726   ; [reloc]
    mov word [bp - 0xa], ax
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 1
    je short L_1115
    jmp near L_120b
L_1115:
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 1
    je short L_1146
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    TRR 0x8b, si, ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_105e
    add sp, 4
    TRR 0x0a, al, al
    je short L_1173
    sar si, 1
    jmp short L_1173
    db 0xeb,0x2d
L_1146:
    push 6
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x8b, si, ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_0fd2
    add sp, 4
    TRR 0x0a, al, al
    je short L_1173
    sar si, 1
L_1173:
    les bx, [bp - 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 1
    je short L_11cd
    sar si, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c0a
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_11cd:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_11e3
    sar si, 1
L_11e3:
    push si
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a2   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xb
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_120b:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 2
    jne short L_127e
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    mov bx, 5
    cwd
    idiv bx
    shl ax, 1
    inc ax
    mov word [bp - 6], ax
    push 6
    mov al, byte [bp - 6]
    push ax
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    mov ah, 0
    add ax, word [bp - 6]
    TRR 0x8b, si, ax
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_0fd2
    add sp, 4
    TRR 0x0a, al, al
    je short L_1256
    sar si, 1
L_1256:
    push si
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a2   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xb
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_127e:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0xa
    je short L_128b
    jmp near L_13ce
L_128b:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x420
    je short L_1299
    jmp near L_1be7
L_1299:
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_12ac
    jmp near L_1363
L_12ac:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_12c5
    jmp near L_1363
L_12c5:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c2f
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x2f], al
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x20
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_1363:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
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
    push 0x5c44
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x400
    jmp near L_1be7
    db 0xe9,0x19,0x08
L_13ce:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 3
    je short L_13e5
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 5
    je short L_13e5
    jmp near L_14a8
L_13e5:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x20
    je short L_13f3
    jmp near L_1be7
L_13f3:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_140a
    jmp near L_1be7
L_140a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c2f
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x2f], al
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x20
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_14a8:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 4
    je short L_14b5
    jmp near L_15f5
L_14b5:
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x4c
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    les bx, [bp - 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x40], 0x20
    je short L_1528
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c5a
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_1528:
    push 6
    call 0x1391:0x0048   ; [reloc]
    add sp, 2
    push 6
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    push ax
    call 0x1356:0x0057   ; [reloc]
    add sp, 4
    mov ah, 0
    inc ax
    TRR 0x8b, si, ax
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_1563
    sar si, 1
L_1563:
    push word [bp - 8]
    push word [bp - 0xa]
    push cs
    call L_0fd2
    add sp, 4
    TRR 0x0a, al, al
    je short L_1576
    sar si, 1
L_1576:
    les bx, [bp - 0xa]
    les bx, [es:bx + 0x1d]
    test word [es:bx + 0x3e], 0x200
    je short L_15cd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c70
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    sar si, 1
L_15cd:
    push si
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a2   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_15f5:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 6
    je short L_1602
    jmp near L_16d4
L_1602:
    les bx, [bp - 0xa]
    cmp byte [es:bx + 0x11], 0
    je short L_160f
    jmp near L_1be7
L_160f:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x40
    je short L_161d
    jmp near L_1be7
L_161d:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_1634
    jmp near L_1be7
L_1634:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c90
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x40
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0x10
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_16d4:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 7
    je short L_16e1
    jmp near L_17ae
L_16e1:
    les bx, [bp - 0xa]
    cmp byte [es:bx + 0x11], 0
    je short L_16ee
    jmp near L_1be7
L_16ee:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x80
    je short L_16fc
    jmp near L_1be7
L_16fc:
    les bx, [bp - 0xa]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 5
    jb short L_170d
    jmp near L_1be7
L_170d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5ca2
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x80
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xc
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_17ae:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 8
    je short L_17bb
    jmp near L_1877
L_17bb:
    les bx, [bp - 0xa]
    cmp byte [es:bx + 0x11], 0
    je short L_17c8
    jmp near L_1be7
L_17c8:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x100
    je short L_17d6
    jmp near L_1be7
L_17d6:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5cbc
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x32]
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x33], al
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xd
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 5
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x100
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_1877:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 9
    je short L_1884
    jmp near L_1949
L_1884:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x40
    je short L_1892
    jmp near L_1be7
L_1892:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_18a9
    jmp near L_1be7
L_18a9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c90
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x40
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0x10
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_1949:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0xb
    jne short L_199d
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_196a
    jmp near L_1be7
L_196a:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    TRR 0x8b, si, ax
    push si
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a2   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xb
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_199d:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0xc
    jne short L_1a02
    les bx, [bp - 0xa]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0xf], 8
    jb short L_19b8
    jmp near L_1be7
L_19b8:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_19cf
    jmp near L_1be7
L_19cf:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    TRR 0x8b, si, ax
    push si
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a2   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xb
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_1a02:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0xd
    jne short L_1a56
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_1a23
    jmp near L_1be7
L_1a23:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x21]
    mov ah, 0
    TRR 0x8b, si, ax
    push si
    push word [bp - 8]
    push word [bp - 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x00a2   ; [reloc]
    add sp, 0xa
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x30], 0xb
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x31], 0
    jmp near L_1be7
L_1a56:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0xe
    jne short L_1ab9
    les bx, [bp - 0xa]
    cmp byte [es:bx + 0x11], 0
    je short L_1a6d
    jmp near L_1be7
L_1a6d:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    TRR 0x0a, al, al
    je short L_1a84
    jmp near L_1be7
L_1a84:
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x800
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    jmp near L_1be7
L_1ab9:
    les bx, [bp + 6]
    cmp byte [es:bx + 0x2e], 0xf
    je short L_1ac6
    jmp near L_1be7
L_1ac6:
    mov word [bp - 4], 0x1e
    mov word [bp - 2], 0
L_1ad0:
    les bx, [bp - 0xa]
    test word [es:bx + 0x2b], 0x20
    je short L_1ade
    jmp near L_1b92
L_1ade:
    push 3
    push word [bp - 8]
    push word [bp - 0xa]
    nop
    push cs
    call L_1c94
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1af7
    jmp near L_1b92
L_1af7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8ff7]
    push ss
    lea ax, [bp - 0x122]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ss
    lea ax, [bp - 0xd2]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12ff:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x1322:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    push ds
    push 0x5c2f
    push ss
    lea ax, [bp - 0x82]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13d5:0x00c5   ; [reloc]
    add sp, 4
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x2f]
    les bx, [bp - 0xa]
    mov byte [es:bx + 0x2f], al
    les bx, [bp - 0xa]
    or word [es:bx + 0x2b], 0x20
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1b
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
L_1b92:
    push ss
    lea ax, [bp - 2]
    push ax
    mov al, byte [bp - 4]
    push ax
    push 0xe
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_1beb
    add sp, 0xc
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    mov ax, word [bp - 0xa]
    or ax, word [bp - 8]
    je short L_1bbe
    cmp word [bp - 2], di
    je short L_1b92
L_1bbe:
    mov ax, word [bp - 0xa]
    or ax, word [bp - 8]
    je short L_1bd6
    les bx, [bp - 0xa]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    sub word [bp - 4], ax
L_1bd6:
    mov ax, word [bp - 0xa]
    or ax, word [bp - 8]
    je short L_1be7
    cmp word [bp - 4], 0
    je short L_1be7
    jmp near L_1ad0
L_1be7:
    pop di
    pop si
    leave
    retf
L_1beb:
    push bp
    TRR 0x8b, bp, sp
    jmp near L_1c78
L_1bf1:
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x17,0x00   ; les bx, ptr es:[bx + 0x17]
    mov al, byte [es:bx + 0xf]
    cmp al, byte [bp + 0xc]
    ja short L_1c72
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    mov al, byte [es:bx]
    les bx, [bp + 6]
    cmp al, byte [es:bx + 0x2f]
    je short L_1c72
    les bx, [bp + 0xe]
    push word [es:bx]
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x21
    imul dx
    add ax, strict word 0
    push 0x122b   ; [reloc]
    push ax
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_052d
    add sp, 0xa
    TRR 0x0a, al, al
    je short L_1c72
    les bx, [bp + 0xe]
    mov ax, word [es:bx]
    inc word [es:bx]
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    add ax, strict word 0
    jmp short L_1c92
L_1c72:
    les bx, [bp + 0xe]
    inc word [es:bx]
L_1c78:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    les bx, [bp + 0xe]
    cmp ax, word [es:bx]
    jle short L_1c8e
    jmp near L_1bf1
L_1c8e:
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
L_1c92:
    pop bp
    retf
L_1c94:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0xf]
    mov byte [bp - 5], al
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    mov al, byte [es:bx + 0x46]
    mov byte [bp - 6], al
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x5aed]
    mov dx, word [bx + 0x5aeb]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    cmp byte [bp - 6], 0xff
    jne short L_1ce9
    mov byte [bp - 6], 0
    les bx, [bp + 6]
    les bx, [es:bx + 0x1d]
    cmp byte [es:bx + 0x53], 3
    ja short L_1ce9
    shr byte [bp - 5], 1
L_1ce9:
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x5aed]
    mov dx, word [bx + 0x5aeb]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_1d07
L_1d03:
    add word [bp - 4], 6
L_1d07:
    les bx, [bp - 4]
    cmp byte [es:bx], 0xff
    je short L_1d1b
    les bx, [bp - 4]
    mov al, byte [es:bx]
    cmp al, byte [bp - 5]
    jb short L_1d03
L_1d1b:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov es, word [bp - 2]
    add ax, word [bp - 4]
    TRR 0x8b, bx, ax
    mov al, byte [es:bx + 1]
    mov byte [bp - 7], al
    cmp byte [bp + 0xa], 3
    jne short L_1d6f
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    cmp byte [es:bx + 0x1a], 0xff
    je short L_1d6f
    les bx, [bp + 6]
    les bx, [es:bx + 0x17]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2b]
    push ax
    call 0x1356:0x005c   ; [reloc]
    add sp, 2
    sub byte [bp - 7], al
L_1d6f:
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    inc ax
    push ax
    mov al, byte [bp - 7]
    cbw
    pop dx
    TRR 0x3b, dx, ax
    jl short L_1d8a
    mov al, 1
    jmp short L_1d8c
L_1d8a:
    mov al, 0
L_1d8c:
    leave
    retf
L_1d8e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    mov byte [bp - 5], al
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271c]
    mov byte [bp - 6], al
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x5aed]
    mov dx, word [bx + 0x5aeb]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    cmp byte [bp - 6], 0xff
    jne short L_1dfd
    mov byte [bp - 6], 0
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x2729], 3
    ja short L_1dfd
    shr byte [bp - 5], 1
L_1dfd:
    mov al, byte [bp - 6]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x5aed]
    mov dx, word [bx + 0x5aeb]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_1e1b
L_1e17:
    add word [bp - 4], 6
L_1e1b:
    les bx, [bp - 4]
    cmp byte [es:bx], 0xff
    je short L_1e2f
    les bx, [bp - 4]
    mov al, byte [es:bx]
    cmp al, byte [bp - 5]
    jb short L_1e17
L_1e2f:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov es, word [bp - 2]
    add ax, word [bp - 4]
    TRR 0x8b, bx, ax
    mov al, byte [es:bx + 1]
    mov byte [bp - 7], al
    cmp byte [bp + 0xa], 3
    jne short L_1e98
    les bx, [bp + 6]
    cmp byte [es:bx + 0x1a], 0xff
    je short L_1e98
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx + 0x2b], 0x12
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x1a]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x2b]
    push ax
    call 0x1356:0x005c   ; [reloc]
    add sp, 2
    sub byte [bp - 7], al
L_1e98:
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    inc ax
    push ax
    mov al, byte [bp - 7]
    cbw
    pop dx
    TRR 0x3b, dx, ax
    jl short L_1eb3
    mov al, 1
    jmp short L_1eb5
L_1eb3:
    mov al, 0
L_1eb5:
    leave
    retf
L_1eb7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov word [bp - 2], 0
    jmp short L_1ede
L_1ec4:
    push word [bp + 8]
    push word [bp + 6]
    call 0x1322:0x004d   ; [reloc]
    add sp, 4
    mov ah, 0
    add word [bp - 2], ax
    les bx, [bp + 6]
    dec byte [es:bx + 0xf]
L_1ede:
    mov al, byte [bp + 0xa]
    dec byte [bp + 0xa]
    TRR 0x0a, al, al
    je short L_1ef2
    les bx, [bp + 6]
    cmp byte [es:bx + 0xf], 0
    jne short L_1ec4
L_1ef2:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xf]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1f0d
    les bx, [bp + 6]
    mov byte [es:bx + 0xf], 1
    mov byte [bp - 3], 1
    jmp short L_1f11
L_1f0d:
    mov byte [bp - 3], 0
L_1f11:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x32]
    mov ah, 0
    cmp ax, word [bp - 2]
    ja short L_1f29
    les bx, [bp + 6]
    mov byte [es:bx + 0x32], 1
    jmp short L_1f3a
L_1f29:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x32]
    sub al, byte [bp - 2]
    les bx, [bp + 6]
    mov byte [es:bx + 0x32], al
L_1f3a:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x31]
    mov ah, 0
    cmp ax, word [bp - 2]
    ja short L_1f52
    les bx, [bp + 6]
    mov byte [es:bx + 0x31], 1
    jmp short L_1f63
L_1f52:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x31]
    sub al, byte [bp - 2]
    les bx, [bp + 6]
    mov byte [es:bx + 0x31], al
L_1f63:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x31]
    les bx, [bp + 6]
    cmp al, byte [es:bx + 0x32]
    jbe short L_1f81
    les bx, [bp + 6]
    mov al, byte [es:bx + 0x32]
    les bx, [bp + 6]
    mov byte [es:bx + 0x31], al
L_1f81:
    les bx, [bp + 6]
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x271c]
    mov byte [bp - 4], al
    cmp byte [bp - 4], 0xff
    jne short L_1fa8
    mov byte [bp - 4], 0
L_1fa8:
    mov al, byte [bp - 4]
    mov ah, 0
    mov dx, 0x94
    imul dx
    les bx, [bp + 6]
    mov dl, byte [es:bx + 0xf]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    les bx, [bp + 6]
    mov word [es:bx + 0x12], ax
    mov word [es:bx + 0x10], dx
    mov al, byte [bp - 3]
    leave
    retf
L_1fe1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    les bx, [bp + 0xa]
    mov ax, word [es:bx + 0x19]
    mov dx, word [es:bx + 0x17]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov al, byte [bp + 0xe]
    push ax
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_1eb7
    add sp, 6
    TRR 0x0a, al, al
    je short L_2027
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13d5:0x0066   ; [reloc]
    add sp, 8
    mov al, 0
    jmp near L_2103
L_2027:
    TRR 0x33, si, si
    jmp near L_20d4
L_202c:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x1b,0x00   ; mov ax, word ptr es:[bx + 0x1b]
    les bx, [bp + 0xa]
    cmp ax, word [es:bx + 0x1b]
    je short L_204b
    jmp near L_20d3
L_204b:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x22,0x00   ; mov al, byte ptr es:[bx + 0x22]
    les bx, [bp - 4]
    cmp al, byte [es:bx + 0x32]
    jbe short L_2081
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    les bx, [bp - 4]
    mov bl, byte [es:bx + 0x32]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x22,0x00   ; mov byte ptr es:[bx + 0x22], al
L_2081:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x21,0x00   ; mov al, byte ptr es:[bx + 0x21]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3a,0x87,0x22,0x00   ; cmp al, byte ptr es:[bx + 0x22]
    jbe short L_20d3
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x22,0x00   ; mov al, byte ptr es:[bx + 0x22]
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x21,0x00   ; mov byte ptr es:[bx + 0x21], al
L_20d3:
    inc si
L_20d4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_20e6
    jmp near L_202c
L_20e6:
    push word [bp + 0xc]
    push word [bp + 0xa]
    call 0x12f8:0x0048   ; [reloc]
    add sp, 4
    push ax
    push 0
    push 0x1c
    call 0x12f8:0x002f   ; [reloc]
    add sp, 6
    mov al, 1
L_2103:
    pop si
    leave
    retf
