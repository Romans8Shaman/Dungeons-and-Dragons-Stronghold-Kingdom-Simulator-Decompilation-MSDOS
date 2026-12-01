; reconstructed from STRONG.EXE flat seg 5c75 (8297 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x78e1], 1
L_0029:
    call 0x12a6:0x0061   ; [reloc]
    TRR 0x0a, al, al
    je short L_004d
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x8b, si, ax
    cmp si, 0x11b
    jne short L_0043
    mov al, 2
    jmp short L_0098
L_0043:
    cmp si, 0x1c0d
    jne short L_004d
    mov al, 1
    jmp short L_0098
L_004d:
    call 0x12de:0x003e   ; [reloc]
    TRR 0x0b, ax, ax
    jne short L_0063
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_0078
L_0063:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8baf], 0
    je short L_0074
    mov al, 2
    jmp short L_0098
L_0074:
    mov al, 1
    jmp short L_0098
L_0078:
    push word [bp - 2]
    push word [bp - 4]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    cmp dx, word [bp + 8]
    jb short L_0029
    jne short L_0092
    cmp ax, word [bp + 6]
    jb short L_0029
L_0092:
    mov al, 0
    jmp short L_0098
    db 0xeb,0x91
L_0098:
    pop si
    leave
    retf
L_009b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8baf], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x78e1], 0
    je short L_00ec
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 1], 1
    jmp short L_00f2
L_00ec:
    mov byte [bp - 1], 0
    jmp short L_00f2
L_00f2:
    call 0x12bb:0x0034   ; [reloc]
    TRR 0x0a, al, al
    jne short L_00f2
L_00fb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    cmp ax, word [es:0x8988]
    jne short L_011f
    cmp dx, word [es:0x8986]
    je short L_0143
L_011f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8988], ax
    mov word [es:0x8986], dx
    call 0x12bb:0x003e   ; [reloc]
L_0143:
    call 0x12bb:0x0034   ; [reloc]
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0
    jne short L_0177
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898c]
    push word [es:0x898a]
    call 0x1315:0x0034   ; [reloc]
    add sp, 4
    mov bl, byte [bp + 6]
    mov bh, 0
    TRR 0x0b, dx, dx
    jb short L_00fb
    jne short L_0177
    TRR 0x3b, ax, bx
    jb short L_00fb
L_0177:
    cmp byte [bp - 1], 0
    je short L_018b
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
L_018b:
    mov al, byte [bp - 2]
    leave
    retf
L_0190:
    push bp
    TRR 0x8b, bp, sp
    cmp byte [bp + 6], 0
    je short L_01b9
    cmp byte [bp + 6], 3
    je short L_01b9
    push 0
    push ds
    push 0x7165
    nop
    push cs
    call L_078f
    add sp, 6
    push 0
    push 9
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
L_01b9:
    cmp byte [bp + 6], 2
    je short L_01e1
    mov ax, word [bp + 8]
    or ax, word [bp + 0xa]
    jne short L_01d3
    push 0
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    jmp short L_01e1
L_01d3:
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
L_01e1:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    call 0x12e3:0x0043   ; [reloc]
    mov byte [0x7144], 0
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
    push 0xa000
    push 0x9af
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90a1]
    push word [es:0x909f]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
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
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4756], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    call 0x12e3:0x0034   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0xff
    call 0x12f8:0x002a   ; [reloc]
    cmp byte [bp + 6], 0
    je short L_02a9
    push 1
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
L_02a9:
    pop bp
    retf
L_02ab:
    push bp
    TRR 0x8b, bp, sp
    push si
    TRR 0x33, si, si
    jmp short L_032c
L_02b3:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 0x1a], 0xff
    je short L_032b
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x26d6], 0
    je short L_032b
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx], 0
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov word [es:bx + 2], 0
L_032b:
    inc si
L_032c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_033b
    jmp near L_02b3
L_033b:
    pop si
    pop bp
    retf
L_033e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x76
    call 0x12bb:0x0039   ; [reloc]
    push 0xa
    push 0x1410   ; [reloc]
    push 0x44a
    push ss
    lea ax, [bp - 0xa]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov word [bp - 4], 0x96
    push 0
    push 0x10
    push ss
    lea ax, [bp - 0xa]
    push ax
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x8b87]
    push word [es:0x8b85]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0x34
    push 0
    push ss
    lea ax, [bp - 0x3e]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 0x37
    push 0
    push ss
    lea ax, [bp - 0x76]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    add ax, 0x26d6
    mov word [bp - 0x1f], 0x95d   ; [reloc]
    mov word [bp - 0x21], ax
    lea ax, [bp - 0x76]
    mov word [bp - 0x25], ss
    mov word [bp - 0x27], ax
    mov al, byte [bp + 6]
    mov byte [bp - 0x69], al
    mov byte [bp - 0x68], 1
    mov al, byte [bp + 8]
    mov byte [bp - 0x5c], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov byte [bp - 0xf], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2711]
    mov byte [bp - 0x1d], al
    cmp byte [bp + 0xa], 0
    je short L_0413
    or word [bp - 0x60], 1
L_0413:
    cmp byte [bp + 0x10], 0
    je short L_0434
    mov al, byte [bp + 0x10]
    mov byte [bp - 0x67], al
    mov al, byte [bp + 0x10]
    mov ah, 0
    TRR 0x8b, dx, ax
    shl dx, 1
    TRR 0x03, dx, ax
    mov al, byte [bp - 0x1d]
    TRR 0x02, al, dl
    mov byte [bp - 0x1d], al
    jmp short L_044d
L_0434:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2719]
    mov byte [bp - 0x67], al
L_044d:
    mov al, byte [bp - 0x1d]
    mov byte [bp - 0x1c], al
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x271c], 0xff
    jne short L_048d
    mov al, byte [bp - 0x67]
    mov ah, 0
    shl ax, 2
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    mov word [bp - 0x64], ax
    mov word [bp - 0x66], dx
    jmp short L_04cb
L_048d:
    mov al, byte [bp + 6]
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
    mov dl, byte [bp - 0x67]
    mov dh, 0
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x11b1   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    mov word [bp - 0x64], ax
    mov word [bp - 0x66], dx
L_04cb:
    mov ax, word [bp - 0x66]
    or ax, word [bp - 0x64]
    jne short L_04dd
    mov word [bp - 0x64], 0
    mov word [bp - 0x66], 0x64
L_04dd:
    push word [bp + 0xe]
    push word [bp + 0xc]
    push ss
    lea ax, [bp - 0x3e]
    push ax
    call 0x13ac:0x0025   ; [reloc]
    add sp, 8
    leave
    retf
L_04f2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x1a
    push si
    push di
    lea ax, [bp - 0x1a]
    push ss
    push ax
    push ds
    push 0x7145
    mov cx, 0xe
    call 0x0000:0x094f   ; [reloc]
    lea ax, [bp - 0xc]
    push ss
    push ax
    push ds
    push 0x7153
    mov cx, 8
    call 0x0000:0x094f   ; [reloc]
    mov word [bp - 2], 0xffec
    jmp near L_0636
L_0524:
    mov word [bp - 4], 0xffec
    jmp near L_062a
L_052c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, word [bp - 2]
    TRR 0x8b, si, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    add ax, word [bp - 4]
    TRR 0x8b, di, ax
    cmp word [bp - 2], -0xa
    jge short L_0561
    push 3
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0561
    jmp near L_0627
L_0561:
    cmp di, 0x24
    jne short L_0582
    push si
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    push 0x48
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_0582
    jmp near L_0627
L_0582:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x899d], di
    jne short L_05aa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    TRR 0x3b, ax, si
    jg short L_05aa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    TRR 0x3b, ax, si
    jge short L_0627
L_05aa:
    push di
    push si
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_0627
    push 0xe
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    lea dx, [bp - 0x1a]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    mov ah, 0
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
    push 5
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0627
    mov al, byte [bp + 6]
    push ax
    push 1
    push 8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    lea dx, [bp - 0xc]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    mov al, byte [ss:bx]
    push ax
    push di
    push si
    push di
    push si
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
L_0627:
    inc word [bp - 4]
L_062a:
    cmp word [bp - 4], 2
    jg short L_0633
    jmp near L_052c
L_0633:
    inc word [bp - 2]
L_0636:
    cmp word [bp - 2], 0xa
    jg short L_063f
    jmp near L_0524
L_063f:
    pop di
    pop si
    leave
    retf
L_0643:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov word [bp - 8], 0xfff6
    jmp near L_0729
L_0653:
    mov si, 0xffec
    jmp near L_071e
L_0659:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, word [bp - 8]
    TRR 0x8b, di, ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    TRR 0x03, ax, si
    mov word [bp - 6], ax
    push word [bp - 6]
    push di
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_0688
    jmp near L_071d
L_0688:
    TRR 0x8b, ax, di
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 3], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x12c], 0
    je short L_071d
    mov al, byte [bp - 3]
    mov ah, 0
    mov dl, byte [bp - 3]
    mov dh, 0
    mov bx, 0x27
    push ax
    TRR 0x8b, ax, dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x12c]
    mov ah, 0
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, ax, di
    mov bx, 0x78
    push dx
    imul bx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp - 6]
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx], ax
L_071d:
    inc si
L_071e:
    cmp si, 2
    jg short L_0726
    jmp near L_0659
L_0726:
    inc word [bp - 8]
L_0729:
    cmp word [bp - 8], 0xa
    jg short L_0732
    jmp near L_0653
L_0732:
    pop di
    pop si
    leave
    retf
L_0736:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push 0xf0
    mov ax, word [bp + 6]
    add ax, 0xf0
    push word [bp + 8]
    push ax
    mov ax, word [bp + 6]
    add ax, 0x210
    push word [bp + 8]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    TRR 0x33, si, si
    jmp short L_0786
L_0760:
    mov ax, 0xa000
    mov es, ax
    mov al, byte [es:si]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0x50
    jb short L_0785
    cmp byte [bp - 1], 0x9f
    ja short L_0785
    mov ax, 0xa000
    mov dl, byte [bp - 1]
    add dl, 0x60
    mov es, ax
    mov byte [es:si], dl
L_0785:
    inc si
L_0786:
    cmp si, 0xfa00
    jb short L_0760
    pop si
    leave
    retf
L_078f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    lea ax, [bp - 0xe]
    push ss
    push ax
    push ds
    push 0x715b
    mov cx, 0xa
    call 0x0000:0x094f   ; [reloc]
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_07d1
    push 0
    push ss
    lea ax, [bp - 0xe]
    push ax
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89cf]
    push word [es:0x89cd]
    call 0x12d3:0x002f   ; [reloc]
    add sp, 0xe
L_07d1:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0xd
    imul dx
    add ax, 0x9e
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xb
    push word [0x937e]
    push word [0x937c]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    push 0xe0
    push 0x13f
    push word [bp - 2]
    push word [bp - 4]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    leave
    retf
L_0850:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 1
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0xd
    imul dx
    add ax, 0x9c
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x42e], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x42c], 0xb
    push word [0x937e]
    push word [0x937c]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 0xe0
    push 0x13f
    push word [bp - 2]
    push word [bp - 4]
    push word [bp + 8]
    push word [bp + 6]
    call 0x12c4:0x0057   ; [reloc]
    add sp, 0xc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x2f2], 0
    leave
    retf
L_08df:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x30a
    push si
    push di
    push 0
    push 0x64
    call 0x0000:0x0730   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x909d], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x909e], 0
    mov byte [0x7144], 1
    call 0x12e3:0x002f   ; [reloc]
    mov byte [0x7144], 0
    push 0
    push 0xda
    call 0x0000:0x0730   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x5df4], 0x58
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x5df6], 0x24
    push 0x64
    push 2
    push 1
    push 0xa
    call 0x139b:0x002a   ; [reloc]
    add sp, 8
    mov byte [bp - 2], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x5df4]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x899f], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x5df6]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x899d], ax
    push ds
    push 0x7175
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push 0x64
    push 2
    push 1
    push 0xa
    call 0x139b:0x002a   ; [reloc]
    add sp, 8
    mov byte [bp - 3], al
    push ds
    push 0x717c
    mov al, byte [bp - 3]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push 0x64
    push 2
    push 1
    push 0xa
    call 0x139b:0x002a   ; [reloc]
    add sp, 8
    mov byte [bp - 4], al
    push ds
    push 0x7183
    mov al, byte [bp - 4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_04f2
    add sp, 2
    mov di, 0xfffe
    jmp short L_0a49
L_0a25:
    mov si, 0xffff
    jmp short L_0a44
L_0a2a:
    push 0xff
    push 0
    TRR 0x8b, ax, si
    add ax, strict word 0x24
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x48
    push ax
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    inc si
L_0a44:
    TRR 0x0b, si, si
    jle short L_0a2a
    inc di
L_0a49:
    cmp di, 2
    jle short L_0a25
    push 0xff
    push 0x40
    push 0x24
    push 0x49
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 0xff
    push 0x3e
    push 0x23
    push 0x47
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 0xff
    push 0x26
    push 0x23
    push 0x46
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 0xff
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 0xff
    push 0x8c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 0x64
    push 1
    push 1
    push 4
    call 0x139b:0x002a   ; [reloc]
    add sp, 8
    push 0x64
    push 1
    push 1
    push 0x1a
    call 0x139b:0x002a   ; [reloc]
    add sp, 8
    mov byte [bp - 1], al
    push ds
    push 0x718a
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    push 1
    push 1
    push 1
    push 0x24
    push 0x48
    push 0x24
    push 0x48
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 2
    push 0x24
    push 0x48
    push 0x24
    push 0x48
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 2
    push 0x24
    push 0x48
    push 0x24
    push 0x48
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0xb
    push 0x24
    push 0x48
    push 0x24
    push 0x48
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffb
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffb
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffb
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    sub word [es:0x899f], 0x10
    push 0x300
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    call 0x1337:0x008e   ; [reloc]
    push 0
    push 0x89
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    push 2
    push ss
    lea ax, [bp - 0x30a]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9382]
    push word [es:0x9380]
    call 0x13e9:0x0020   ; [reloc]
    add sp, 0xa
    cmp al, 2
    jb short L_0d47
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0d47:
    push 0
    push 0x48
    push cs
    call L_0000
    add sp, 4
    cmp al, 2
    jb short L_0d6a
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0d6a:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push word [0x935a]
    push word [0x9358]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x300
    push word [bp - 8]
    push word [bp - 0xa]
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0xa000
    push 0
    push word [0x9376]
    push word [0x9374]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x0025   ; [reloc]
    add sp, 4
    push 0
    push 0x48
    push cs
    call L_0000
    add sp, 4
    cmp al, 2
    jb short L_0e02
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0e02:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    call 0x1337:0x008e   ; [reloc]
    push 3
    push 0x2e
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
    mov byte [0x7144], 1
    call 0x12e3:0x0043   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90d2]
    push word [es:0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x13c2:0x002f   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push cs
    call L_0736
    add sp, 4
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 0x184
    call 0x13e9:0x0025   ; [reloc]
    add sp, 6
    cmp al, 2
    jb short L_0ea9
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0ea9:
    push 0
    push 0x10
    push cs
    call L_0000
    add sp, 4
    cmp al, 2
    jb short L_0ecc
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0ecc:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    call 0x12e3:0x0043   ; [reloc]
    call 0x1391:0x0057   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    nop
    push cs
    call L_1f25
    push 0
    push ds
    push 0x7192
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x71bf
    push cs
    call L_078f
    add sp, 6
    push 1
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x32
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_0f4f
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0f4f:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x899f], 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x32
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_0faa
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_0faa:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x899f], 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x32
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1005
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1005:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x899f], 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0
    push ds
    push 0x71d1
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x71f9
    push cs
    call L_078f
    add sp, 6
    push 2
    push ds
    push 0x7226
    push cs
    call L_078f
    add sp, 6
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x32
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1087
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1087:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x899f], 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x4b
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_10e2
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_10e2:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 0
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0
    push ds
    push 0x7241
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x726d
    push cs
    call L_078f
    add sp, 6
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 0
    mov al, byte [bp - 2]
    push ax
    push 0
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4e0], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x3c
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_1187
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1187:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    mov al, byte [bp - 3]
    push ax
    push 3
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x32
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_120b
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_120b:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    mov al, byte [bp - 4]
    push ax
    push 8
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x32
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_128f
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_128f:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0xc
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 0
    mov al, byte [bp - 4]
    push ax
    push 1
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x32
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_1313
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1313:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0
    push ds
    push 0x728f
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x72b8
    push cs
    call L_078f
    add sp, 6
    push 2
    push ds
    push 0x72e2
    push cs
    call L_078f
    add sp, 6
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    mov al, byte [bp - 1]
    push ax
    push 0x15
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x32
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_13be
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_13be:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    mov al, byte [bp - 1]
    push ax
    push 0x24
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x32
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_1442
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1442:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    mov al, byte [bp - 1]
    push ax
    push 0xe
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x32
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_14c6
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_14c6:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    call 0x1391:0x0057   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899f], 0x68
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899d], 0x10
    push 0xff
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 0xff
    push 0x86
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    push 1
    push 1
    push 0xd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0x21
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    push 1
    push 1
    push 5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0
    push ds
    push 0x72f5
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x7321
    push cs
    call L_078f
    add sp, 6
    push 1
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0xa0
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_17ca
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_17ca:
    push 0
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_02ab
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899f], 0x58
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x899d], 0x24
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0
    push ds
    push 0x734f
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x7377
    push cs
    call L_078f
    add sp, 6
    push 1
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x32
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1864
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1864:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_0643
    push 2
    push ds
    push 0x7394
    push cs
    call L_078f
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x32
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_18c5
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_18c5:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push cs
    call L_0643
    push 2
    push ds
    push 0x73a0
    push cs
    call L_078f
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x64
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1926
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1926:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 0
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0
    push ds
    push 0x73c1
    push cs
    call L_078f
    add sp, 6
    push 1
    push ds
    push 0x73e4
    push cs
    call L_078f
    add sp, 6
    push 0
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    mov al, byte [bp - 1]
    push ax
    push 0x29
    push cs
    call L_033e
    add sp, 0xc
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4e0], 0
    push 0
    push 0x78
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_19ac
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_19ac:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push 2
    push ds
    push 0x7174
    push ds
    push 0x7174
    push 4
    call 0x13d0:0x0020   ; [reloc]
    add sp, 0xc
    cmp al, 2
    jb short L_19f2
    push 0
    push 0
    push 2
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_19f2:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x5df4], 0x58
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x5df6], 0x1e
    push 0x64
    push 2
    push 1
    push 0xb
    call 0x139b:0x002a   ; [reloc]
    add sp, 8
    mov byte [bp - 5], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x5df4]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x899f], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x5df6]
    add ax, strict word 2
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x899d], ax
    mov al, byte [bp - 2]
    push ax
    push cs
    call L_04f2
    add sp, 2
    mov al, byte [bp - 5]
    push ax
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    add ax, strict word 0xfffe
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    mov al, byte [bp - 5]
    push ax
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    add ax, strict word 0xfffe
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    mov al, byte [bp - 5]
    push ax
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    add ax, strict word 0xfffe
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    mov al, byte [bp - 5]
    push ax
    push 0x8b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    add ax, strict word 0xfffe
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 1
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0
    push ds
    push 0x740d
    push cs
    call L_078f
    add sp, 6
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x3c
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1b50
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1b50:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 1
    push ds
    push 0x7434
    push cs
    call L_078f
    add sp, 6
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x3c
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1bb7
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1bb7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9096], 0
    push 0
    call 0x13d5:0x0075   ; [reloc]
    add sp, 2
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 2
    push ds
    push 0x7459
    push cs
    call L_078f
    add sp, 6
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0025   ; [reloc]
    add sp, 4
    push 0x3c
    push cs
    call L_009b
    add sp, 2
    cmp al, 2
    jb short L_1c1e
    push 0
    push 0
    push 1
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1c1e:
    push 0x1410   ; [reloc]
    push 0x44a
    call 0x12de:0x0020   ; [reloc]
    add sp, 4
    push 0
    call 0x13d0:0x002f   ; [reloc]
    add sp, 2
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    call 0x12e3:0x004d   ; [reloc]
    push 4
    push ss
    lea ax, [bp - 0x30a]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x9386]
    push word [es:0x9384]
    call 0x13e9:0x0020   ; [reloc]
    add sp, 0xa
    cmp al, 2
    jb short L_1c89
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1c89:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0x30
    push cs
    call L_0000
    add sp, 4
    cmp al, 2
    jb short L_1ccb
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1ccb:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push word [0x9342]
    push word [0x9340]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x300
    push word [bp - 8]
    push word [bp - 0xa]
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0xa000
    push 0
    push word [0x9362]
    push word [0x9360]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0xb4
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_1d84
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1d84:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push word [0x9346]
    push word [0x9344]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x300
    push word [bp - 8]
    push word [bp - 0xa]
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0xa000
    push 0
    push word [0x9366]
    push word [0x9364]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0xb4
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_1e3d
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp near L_1f21
L_1e3d:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x002a   ; [reloc]
    add sp, 4
    push word [0x934a]
    push word [0x9348]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x300
    push word [bp - 8]
    push word [bp - 0xa]
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push 0xa000
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push 0xa000
    push 0
    push word [0x936a]
    push word [0x9368]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push ss
    lea ax, [bp - 0x30a]
    push ax
    call 0x13d0:0x0025   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x15b]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x898c], ax
    mov word [es:0x898a], dx
    push 0
    push 0xb4
    call 0x12c4:0x004d   ; [reloc]
    add sp, 4
    cmp al, 2
    jb short L_1ef5
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 3
    push cs
    call L_0190
    add sp, 6
    mov al, 1
    jmp short L_1f21
L_1ef5:
    push ss
    lea ax, [bp - 0x30a]
    push ax
    push 0
    push cs
    call L_0190
    add sp, 6
    mov byte [0x7144], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a6], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0xff
    mov al, 0
L_1f21:
    pop di
    pop si
    leave
    retf
L_1f25:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    mov byte [bp - 1], 0
    TRR 0x33, si, si
    jmp near L_2040
L_1f35:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    cmp byte [es:bx + 1], 2
    jne short L_1fb5
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1f84
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x2b,0x00   ; mov word ptr es:[bx], 0x2b
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x02,0x00,0x02,0x00   ; mov word ptr es:[bx + 2], 2
    jmp short L_1fae
L_1f84:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x6e,0x00   ; mov word ptr es:[bx], 0x6e
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x02,0x00,0x0b,0x00   ; mov word ptr es:[bx + 2], 0xb
L_1fae:
    mov byte [bp - 1], 1
    jmp near L_203f
L_1fb5:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    cmp byte [es:bx + 1], 1
    jne short L_1ffb
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x3d,0x00   ; mov word ptr es:[bx], 0x3d
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x02,0x00,0x12,0x00   ; mov word ptr es:[bx + 2], 0x12
    jmp short L_203f
L_1ffb:
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x1d,0x00   ; les bx, ptr es:[bx + 0x1d]
    cmp byte [es:bx + 1], 0xb
    jne short L_203f
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x56,0x00   ; mov word ptr es:[bx], 0x56
    TRR 0x8b, ax, si
    mov dx, 0x34
    imul dx
    mov dx, 0x726   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x02,0x00,0x14,0x00   ; mov word ptr es:[bx + 2], 0x14
L_203f:
    inc si
L_2040:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8ffe]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_2052
    jmp near L_1f35
L_2052:
    call 0x12ff:0x0020   ; [reloc]
    call 0x12ff:0x0020   ; [reloc]
    call 0x12ff:0x0020   ; [reloc]
    call 0x12ff:0x0020   ; [reloc]
    pop si
    leave
    retf
