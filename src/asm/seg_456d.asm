; reconstructed from STRONG.EXE flat seg 456d (12536 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push si
    push di
    mov word [bp - 0xe], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 8], ax
    TRR 0x33, si, si
    jmp short L_0054
L_0026:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp - 8]
    TRR 0x03, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx - 4]
    and ax, 0x3000
    or word [bp - 0xe], ax
    inc si
L_0054:
    cmp si, 4
    jl short L_0026
    mov byte [0x91d6], 0
    push 8
    push 0xff
    push 0x1410   ; [reloc]
    push 0x91d7
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 4
    push 0
    push ds
    push 0x90ea
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov word [bp - 0xa], 0
    jmp near L_0185
L_0089:
    mov ax, word [bp - 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    je short L_00ac
    jmp near L_0182
L_00ac:
    mov ax, word [bp - 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf6,0x87,0x0d,0x00,0x01   ; test byte ptr es:[bx + 0xd], 1
    jne short L_00c6
    jmp near L_0182
L_00c6:
    mov ax, word [bp - 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x07,0x00   ; mov al, byte ptr es:[bx + 7]
    mov byte [bp - 4], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    mov ax, word [bp - 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    pop dx
    TRR 0x2b, ax, dx
    TRR 0x8b, di, ax
    mov al, byte [bp - 4]
    mov ah, 0
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    dec dx
    jl short L_0182
    cmp di, 3
    jg short L_0182
    mov ax, word [bp - 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x81,0xbf,0x00,0x00,0x20,0x4e   ; cmp word ptr es:[bx], 0x4e20
    jbe short L_0142
    mov ax, word [bp - 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x03,0x00   ; mov word ptr es:[bx], 3
L_0142:
    TRR 0x33, si, si
    jmp short L_0174
L_0146:
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    jl short L_0173
    TRR 0x8b, ax, si
    TRR 0x03, ax, di
    cmp ax, strict word 3
    jg short L_0173
    TRR 0x8b, bx, si
    TRR 0x03, bx, di
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 0xa]
    mov es, ax
    mov word [es:bx - 0x6e29], dx
    TRR 0x0b, si, si
    jle short L_0173
    TRR 0x8b, bx, di
    mov byte [bx + si - 0x6f16], 1
L_0173:
    inc si
L_0174:
    mov al, byte [bp - 4]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_0146
    mov byte [0x91d6], 1
L_0182:
    inc word [bp - 0xa]
L_0185:
    mov ax, word [bp - 0xa]
    cmp ax, word [0x91df]
    jae short L_0191
    jmp near L_0089
L_0191:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0xff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_01ae
    jmp near L_0479
L_01ae:
    cmp word [bp - 0xe], 0x3000
    jne short L_01b8
    jmp near L_0479
L_01b8:
    cmp byte [0x91d6], 0
    je short L_01cd
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0x70
    jmp near L_0479
L_01cd:
    mov byte [bp - 1], 0
    TRR 0x33, di, di
    mov byte [bp - 3], 0xff
    mov byte [bp - 6], 0
    mov si, 0xfffe
    jmp near L_037b
L_01e1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    TRR 0x03, ax, si
    push ax
    call 0x13f1:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 0xc], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    TRR 0x03, ax, si
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 5], al
    mov ax, word [bp - 0xc]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 2]
    mov byte [bp - 2], al
    cmp word [bp - 0xc], 0xf8
    jb short L_02a1
    cmp byte [bp - 2], 0xff
    je short L_02a1
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02a1
    mov ax, word [bp - 0xc]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    cmp al, byte [bp - 3]
    ja short L_02a1
    mov ax, word [bp - 0xc]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 1]
    mov byte [bp - 3], al
L_02a1:
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_02f4
    mov ax, word [bp - 0xc]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 2], 0xff
    je short L_02f4
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    mov ah, 0
    TRR 0x03, di, ax
L_02f4:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x132]
    mov byte [bp - 1], al
    mov ax, word [bp - 0xc]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    cmp byte [es:bx + 1], 6
    jb short L_033b
    cmp byte [bp - 1], 0x86
    jne short L_033b
    inc byte [bp - 6]
    cmp byte [bp - 6], 2
    jae short L_033b
    mov byte [bp - 1], 0
L_033b:
    cmp byte [bp - 1], 0
    je short L_037a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7a7], 0xff
    jne short L_035d
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x7a7], dl
    jmp short L_037a
L_035d:
    push 2
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_037a
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x7a7], dl
L_037a:
    inc si
L_037b:
    cmp si, 1
    jg short L_0383
    jmp near L_01e1
L_0383:
    cmp word [bp - 0xe], 0x1000
    jne short L_03c0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7a7], 0xff
    jne short L_03c0
    cmp byte [bp - 3], 0xff
    je short L_03c0
    cmp byte [bp - 3], 5
    jae short L_03b0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0x61
    jmp short L_03c0
L_03b0:
    cmp di, 3
    jl short L_03c0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7a7], 0x5e
L_03c0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7a7], 0xff
    je short L_03d0
    jmp near L_0479
L_03d0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    inc ax
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x12ef:0x0061   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 4
    jbe short L_03f9
    jmp near L_0479
L_03f9:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x7d,0x04   ; jmp word ptr cs:[bx + 0x47d]
    db 0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x80,0xeb,0x6c,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x83,0xeb,0x5f,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0x3a,0x69,0x02,0x75,0x0d,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x7a,0xeb,0x45,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x76,0xeb,0x38,0xeb,0x36,0xb8,0x10,0x14,0x8e,0xc0,0x26,0x80,0x3e,0x3a,0x69,0x02,0x75,0x0d,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x7a,0xeb,0x1c,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x7d,0xeb,0x0f,0xeb,0x0d,0xb8,0x10,0x14,0x8e,0xc0,0x26,0xc6,0x06,0xa7,0x07,0x7a,0xeb,0x00
L_0479:
    pop di
    pop si
    leave
    retf
    db 0x00,0x04,0x0d,0x04,0x1a,0x04,0x43,0x04,0x6c,0x04
L_0487:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 6]
    push di
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    mov byte [bp - 1], 0
    TRR 0x33, si, si
    jmp near L_05cb
L_04a6:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    cmp ax, word [bp + 8]
    je short L_04c1
    jmp near L_05ca
L_04c1:
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x3b,0x87,0x02,0x00   ; cmp ax, word ptr es:[bx + 2]
    jae short L_04de
    jmp near L_05ca
L_04de:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x07,0x00   ; mov al, byte ptr es:[bx + 7]
    mov ah, 0
    push ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    pop dx
    TRR 0x03, ax, dx
    dec ax
    TRR 0x8b, dx, di
    add dx, -2
    TRR 0x3b, ax, dx
    jae short L_0517
    jmp near L_05ca
L_0517:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    mov byte [bp - 2], al
    cmp byte [bp - 2], 0xff
    jne short L_0536
    jmp near L_05ca
L_0536:
    mov al, byte [bp - 2]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    cmp al, byte [bp + 0xa]
    jne short L_05ca
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x9067]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x0f,0x00   ; mov word ptr es:[bx + 0xf], ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0xbf,0x0b,0x00,0x00   ; cmp byte ptr es:[bx + 0xb], 0
    je short L_0599
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xfe,0x8f,0x0b,0x00   ; dec byte ptr es:[bx + 0xb]
L_0599:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0b,0x00   ; mov al, byte ptr es:[bx + 0xb]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_05c6
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0x01   ; mov byte ptr es:[bx + 0xe], 1
L_05c6:
    mov byte [bp - 1], 1
L_05ca:
    inc si
L_05cb:
    cmp si, word [0x91df]
    jae short L_05d4
    jmp near L_04a6
L_05d4:
    mov al, byte [bp - 1]
    pop di
    pop si
    leave
    retf
L_05db:
    push bp
    TRR 0x8b, bp, sp
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    pop dx
    TRR 0x3b, dx, ax
    jne short L_0613
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    cmp ax, word [bp + 8]
    jne short L_0613
    mov al, 1
    jmp short L_0615
L_0613:
    mov al, 0
L_0615:
    pop bp
    retf
L_0617:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x12
    push si
    push di
    mov si, word [bp + 6]
    push ss
    lea ax, [bp - 4]
    push ax
    push -1
    push si
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0xc], ax
    push ss
    lea ax, [bp - 8]
    push ax
    push 0
    push si
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0xe], ax
    mov ax, word [bp + 8]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 1
    ja short L_068d
    push ss
    lea ax, [bp - 6]
    push ax
    push -1
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0x10], ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push 0
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0x12], ax
    jmp short L_0706
L_068d:
    mov ax, word [bp + 8]
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    ja short L_06d6
    push ss
    lea ax, [bp - 6]
    push ax
    push -1
    TRR 0x8b, ax, si
    add ax, strict word 2
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0x10], ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push 0
    TRR 0x8b, ax, si
    add ax, strict word 2
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0x12], ax
    jmp short L_0706
L_06d6:
    push ss
    lea ax, [bp - 6]
    push ax
    push -1
    TRR 0x8b, ax, si
    add ax, strict word 4
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0x10], ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push 0
    TRR 0x8b, ax, si
    add ax, strict word 4
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 0x12], ax
L_0706:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x73c]
    mov ah, 0
    TRR 0x8b, di, ax
    mov ax, word [bp - 0xe]
    add ax, word [bp - 0xc]
    add ax, word [bp - 0x10]
    add ax, word [bp - 0x12]
    sar ax, 2
    mov word [bp - 2], ax
    mov ax, word [bp - 0xc]
    TRR 0x2b, ax, di
    mov dx, word [bp - 0x10]
    TRR 0x2b, dx, di
    TRR 0x3b, ax, dx
    jge short L_073a
    mov ax, word [bp - 0xc]
    TRR 0x2b, ax, di
    jmp short L_073f
L_073a:
    mov ax, word [bp - 0x10]
    TRR 0x2b, ax, di
L_073f:
    cmp ax, word [bp - 2]
    jle short L_0761
    mov ax, word [bp - 0xc]
    TRR 0x2b, ax, di
    mov dx, word [bp - 0x10]
    TRR 0x2b, dx, di
    TRR 0x3b, ax, dx
    jge short L_0759
    mov ax, word [bp - 0xc]
    TRR 0x2b, ax, di
    jmp short L_075e
L_0759:
    mov ax, word [bp - 0x10]
    TRR 0x2b, ax, di
L_075e:
    mov word [bp - 2], ax
L_0761:
    mov ax, word [bp - 2]
    pop di
    pop si
    leave
    retf
L_0768:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    mov si, word [bp + 6]
    cmp word [bp + 8], 4
    jne short L_07d6
    push ss
    lea ax, [bp - 8]
    push ax
    push -1
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    TRR 0x8b, di, ax
    push ss
    lea ax, [bp - 0xc]
    push ax
    push 0
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push -1
    TRR 0x8b, ax, si
    add ax, strict word 2
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 4], ax
    push ss
    lea ax, [bp - 0xe]
    push ax
    push 0
    TRR 0x8b, ax, si
    add ax, strict word 2
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 6], ax
    jmp short L_082b
L_07d6:
    push ss
    lea ax, [bp - 8]
    push ax
    push -1
    push si
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    TRR 0x8b, di, ax
    push ss
    lea ax, [bp - 0xc]
    push ax
    push 0
    push si
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    push ss
    lea ax, [bp - 0xa]
    push ax
    push -1
    TRR 0x8b, ax, si
    add ax, word [bp + 8]
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 4], ax
    push ss
    lea ax, [bp - 0xe]
    push ax
    push 0
    TRR 0x8b, ax, si
    add ax, word [bp + 8]
    push ax
    call 0x12ef:0x0070   ; [reloc]
    add sp, 8
    mov word [bp - 6], ax
L_082b:
    mov ax, word [bp - 2]
    TRR 0x03, ax, di
    add ax, word [bp - 4]
    add ax, word [bp - 6]
    sar ax, 2
    mov word [bp - 0x10], ax
    cmp di, word [bp - 4]
    jge short L_0845
    TRR 0x8b, ax, di
    jmp short L_0848
L_0845:
    mov ax, word [bp - 4]
L_0848:
    cmp ax, word [bp - 0x10]
    jle short L_085c
    cmp di, word [bp - 4]
    jge short L_0856
    TRR 0x8b, ax, di
    jmp short L_0859
L_0856:
    mov ax, word [bp - 4]
L_0859:
    mov word [bp - 0x10], ax
L_085c:
    mov ax, word [bp - 0x10]
    pop di
    pop si
    leave
    retf
L_0863:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov byte [bp - 7], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x9202], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov di, word [es:0x8eea]
    jmp near L_0a2f
L_0887:
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov si, word [es:bx + 0x360]
    cmp si, -2
    jge short L_089d
    jmp near L_0a2e
L_089d:
    cmp si, 1
    jle short L_08a5
    jmp near L_0a2e
L_08a5:
    push 0
    push si
    call 0x12ef:0x0075   ; [reloc]
    add sp, 4
    mov word [bp - 6], ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov dx, word [bp - 6]
    shl dx, 1
    add dx, word [bp - 6]
    mov es, ax
    db 0x26,0x03,0x97,0x00,0x00   ; add dx, word ptr es:[bx]
    mov ax, 0x95d   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    cmp byte [es:bx + 0x3f48], 0
    je short L_0939
    push word [bp - 6]
    push si
    push cs
    call L_0617
    add sp, 4
    mov word [bp - 2], ax
    push word [bp + 8]
    push word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x728]
    mov ah, 0
    sub ax, word [bp - 2]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov dx, word [bp - 6]
    shl dx, 1
    add dx, word [bp - 6]
    mov es, ax
    db 0x26,0x03,0x97,0x00,0x00   ; add dx, word ptr es:[bx]
    mov ax, 0x95d   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    mov al, byte [es:bx + 0x3f48]
    push ax
    push si
    call 0x1398:0x0025   ; [reloc]
    add sp, 0xc
    mov byte [bp - 7], 1
L_0939:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:bx - 0x6e25], -1
    jne short L_094d
    jmp near L_0a2e
L_094d:
    mov al, byte [si - 0x6f14]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_09be
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x6e25]
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x07,0x00   ; mov al, byte ptr es:[bx + 7]
    mov ah, 0
    push ax
    push si
    push cs
    call L_0768
    add sp, 4
    mov word [bp - 2], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 4]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x728]
    mov ah, 0
    sub ax, word [bp - 2]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    push word [es:bx + 0xa20]
    nop
    push cs
    call L_23d8
    add sp, 0xa
    mov byte [bp - 7], 1
    jmp short L_0a2e
L_09be:
    TRR 0x8b, ax, si
    add ax, strict word 2
    jne short L_0a2e
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x6e25]
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x07,0x00   ; mov al, byte ptr es:[bx + 7]
    mov ah, 0
    push ax
    push si
    push cs
    call L_0768
    add sp, 4
    mov word [bp - 2], ax
    push word [bp + 8]
    push word [bp + 6]
    push word [bp - 4]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x728]
    mov ah, 0
    sub ax, word [bp - 2]
    push ax
    TRR 0x8b, bx, di
    shl bx, 1
    mov ax, 0x539   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xa20]
    add ax, strict word 0xffd0
    push ax
    nop
    push cs
    call L_23d8
    add sp, 0xa
    mov byte [bp - 7], 1
L_0a2e:
    inc di
L_0a2f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8ed8], di
    jbe short L_0a3e
    jmp near L_0887
L_0a3e:
    cmp byte [bp - 7], 0
    je short L_0a52
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ef:0x004d   ; [reloc]
    add sp, 4
L_0a52:
    pop di
    pop si
    leave
    retf
L_0a56:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0f]
    add ax, word [es:0x8a0d]
    mov bx, word [bp + 8]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx - 0x78]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11b], 2
    jb short L_0ab6
    mov al, 1
    jmp short L_0ab8
L_0ab6:
    mov al, 0
L_0ab8:
    leave
    retf
L_0aba:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899d]
    cmp ax, word [bp + 8]
    jne short L_0af2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    TRR 0x3b, ax, si
    jg short L_0af2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    TRR 0x3b, ax, si
    jl short L_0af2
    mov byte [0x564c], 1
L_0af2:
    pop si
    pop bp
    retf
L_0af5:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    call 0x1315:0x006b   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0b44
    mov al, 1
    jmp near L_0cd3
L_0b44:
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_0b53
    jmp near L_0cd1
L_0b53:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xd7,0x0c   ; jmp word ptr cs:[bx + 0xcd7]
    db 0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x26,0x8b,0x47,0xfe,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x72,0x03,0xe9,0x3a,0x01,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x01,0x75,0x03,0xe9,0x1e,0x01,0xb0,0x01,0xe9,0x1b,0x01,0xe9,0x16,0x01,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0x8b,0x16,0x0f,0x8a,0x26,0x03,0x06,0x0d,0x8a,0x8b,0xdf,0xd1,0xe3,0x03,0xc3,0x8b,0xd8,0x8e,0xc2,0x26,0x8b,0x47,0x78,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x72,0x03,0xe9,0xd2,0x00,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x02,0x75,0x03,0xe9,0xb6,0x00,0xb0,0x01,0xe9,0xb3,0x00,0xe9,0xae,0x00,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x26,0x8b,0x07,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x73,0x75,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x01,0x74,0x5c,0xb0,0x01,0xeb,0x5a,0xeb,0x56,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x26,0x8b,0x07,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x73,0x1d,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x02,0x74,0x04,0xb0,0x01,0xeb,0x02
L_0cd1:
    mov al, 0
L_0cd3:
    pop di
    pop si
    leave
    retf
    db 0x5a,0x0b,0xbb,0x0b,0x23,0x0c,0x7b,0x0c
L_0cdf:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x889]
    cbw
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    push dx
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x885]
    cbw
    TRR 0x8b, dx, si
    TRR 0x03, dx, ax
    push dx
    call 0x1315:0x006b   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0d2e
    mov al, 0
    jmp near L_0f2d
L_0d2e:
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_0d3d
    jmp near L_0f2b
L_0d3d:
    shl bx, 1
    db 0x2e,0xff,0xa7,0x31,0x0f   ; jmp word ptr cs:[bx + 0xf31]
    db 0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x26,0x8b,0x47,0xfe,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x72,0x03,0xe9,0xaa,0x01,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x01,0x75,0x03,0xe9,0x8e,0x01,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x20,0x75,0x03,0xe9,0x72,0x01,0xb0,0x01,0xe9,0x6f,0x01,0xe9,0x6a,0x01,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0x8b,0x16,0x0f,0x8a,0x26,0x03,0x06,0x0d,0x8a,0x8b,0xdf,0xd1,0xe3,0x03,0xc3,0x8b,0xd8,0x8e,0xc2,0x26,0x8b,0x47,0x78,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x72,0x03,0xe9,0x26,0x01,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x02,0x75,0x03,0xe9,0x0a,0x01,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x20,0x75,0x03,0xe9,0xee,0x00,0xb0,0x01,0xe9,0xeb,0x00,0xe9,0xe6,0x00,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x26,0x8b,0x07,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x72,0x03,0xe9,0xaa,0x00,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x01,0x75,0x03,0xe9,0x8e,0x00,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x20,0x74,0x75,0xb0,0x01,0xeb,0x73,0xeb,0x6f,0x8b,0xc6,0xba,0x78,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x0d,0x8a,0x03,0xd8,0x8b,0xc7,0xd1,0xe0,0x03,0xd8,0x26,0x8b,0x07,0xba,0x09,0x00,0xf7,0xea,0xba,0x10,0x14,0x8e,0xc2,0x26,0xc4,0x1e,0x95,0x89,0x03,0xd8,0x26,0x8a,0x07,0x88,0x46,0xff,0x80,0x7e,0xff,0xf8,0x73,0x36,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x02,0x74,0x1d,0x8a,0x46,0xff,0xb4,0x00,0xba,0x27,0x00,0xf7,0xea,0xba,0x5d,0x09,0x8b,0xd8,0x8e,0xc2,0x26,0xf6,0x87,0x1e,0x01,0x20,0x74,0x04,0xb0,0x01,0xeb,0x02
L_0f2b:
    mov al, 0
L_0f2d:
    pop di
    pop si
    leave
    retf
    db 0x44,0x0d,0xc1,0x0d,0x45,0x0e,0xbc,0x0e
L_0f39:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    cmp si, 0x94
    jl short L_0f50
    jmp near L_1001
L_0f50:
    TRR 0x0b, si, si
    jge short L_0f57
    jmp near L_1001
L_0f57:
    cmp di, 0x3c
    jl short L_0f5f
    jmp near L_1001
L_0f5f:
    TRR 0x0b, di, di
    jge short L_0f66
    jmp near L_1001
L_0f66:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    and word [es:bx], 0xff0f
    mov byte [bp - 1], 0
    jmp short L_0ffb
L_0f8a:
    mov al, byte [bp - 1]
    push ax
    push di
    push si
    push cs
    call L_0af5
    add sp, 6
    TRR 0x0a, al, al
    je short L_0fc1
    mov ax, 0x10
    mov cl, byte [bp - 1]
    shl ax, cl
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    or word [es:bx], ax
L_0fc1:
    mov al, byte [bp - 1]
    push ax
    push di
    push si
    push cs
    call L_0cdf
    add sp, 6
    TRR 0x0a, al, al
    je short L_0ff8
    mov ax, 0x100
    mov cl, byte [bp - 1]
    shl ax, cl
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    or word [es:bx], ax
L_0ff8:
    inc byte [bp - 1]
L_0ffb:
    cmp byte [bp - 1], 4
    jb short L_0f8a
L_1001:
    pop di
    pop si
    leave
    retf
L_1005:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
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
    mov ax, word [es:bx]
    mov word [bp - 4], ax
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 5], al
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 4
    je short L_1071
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x91e2], 1
L_1071:
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp + 0xa]
    push ax
    push di
    push si
    call 0x1342:0x0034   ; [reloc]
    add sp, 8
    mov word [bp - 2], ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    and ax, strict word 2
    cmp ax, strict word 2
    jne short L_10af
    push di
    push si
    push cs
    call L_0aba
    add sp, 4
L_10af:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 0xf
    jne short L_10e1
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 0xf
    je short L_10ea
L_10e1:
    push di
    push si
    push cs
    call L_0f39
    add sp, 4
L_10ea:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 1
    jne short L_111c
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 1
    je short L_1128
L_111c:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_1128:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 2
    jne short L_115a
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 2
    je short L_1166
L_115a:
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
L_1166:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    and ax, strict word 3
    cmp ax, strict word 3
    je short L_11a6
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    and ax, strict word 3
    cmp ax, strict word 3
    jne short L_11be
L_11a6:
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_11be:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11a], 2
    je short L_11da
    jmp near L_14f1
L_11da:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    je short L_1242
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    or byte [es:bx + 3], 4
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    and word [es:bx + 0x128], 0xfffc
L_1242:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 4
    jne short L_125e
    jmp near L_1386
L_125e:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x126], 3
    je short L_12f2
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    or byte [es:bx + 3], 8
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    and word [es:bx + 0x126], 0xfffc
    push di
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
L_12f2:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x12a], 3
    je short L_1386
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    or byte [es:bx + 3], 0x10
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    and word [es:bx + 0x12a], 0xfffc
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    add ax, strict word 2
    push ax
    push cs
    call L_0f39
    add sp, 4
L_1386:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test byte [es:bx + 0x11e], 8
    jne short L_13a2
    jmp near L_14b8
L_13a2:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    test word [es:bx], 3
    je short L_1424
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    or byte [es:bx + 3], 8
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, si
    shl ax, 1
    TRR 0x03, bx, ax
    and word [es:bx], 0xfffc
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    add ax, strict word 0xfffe
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_1424:
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x250], 3
    je short L_14b8
    mov ax, word [bp - 2]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    or byte [es:bx + 3], 0x10
    TRR 0x8b, ax, di
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    and word [es:bx + 0x250], 0xfffc
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_14b8:
    push di
    push si
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_14f1:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11a], 2
    je short L_150d
    jmp near L_177c
L_150d:
    push di
    push si
    push cs
    call L_0aba
    add sp, 4
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    test byte [es:bx + 3], 4
    je short L_153b
    push di
    push si
    nop
    push cs
    call L_2e4c
    add sp, 4
L_153b:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 4
    je short L_1557
    jmp near L_1645
L_1557:
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    jne short L_15c8
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    test byte [es:bx + 3], 8
    je short L_15c8
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0aba
    add sp, 4
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    nop
    push cs
    call L_2e4c
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    add ax, strict word 0xfffe
    push ax
    push cs
    call L_0f39
    add sp, 4
L_15c8:
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    je short L_15dc
    jmp near L_1743
L_15dc:
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    test byte [es:bx + 3], 0x10
    jne short L_15fa
    jmp near L_1743
L_15fa:
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0aba
    add sp, 4
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    nop
    push cs
    call L_2e4c
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    add ax, strict word 2
    push ax
    push cs
    call L_0f39
    add sp, 4
    jmp near L_1743
    db 0xe9,0xfe,0x00
L_1645:
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 8
    je short L_1661
    jmp near L_1743
L_1661:
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    jne short L_16d2
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    test byte [es:bx + 3], 8
    je short L_16d2
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_0aba
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    nop
    push cs
    call L_2e4c
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    add ax, strict word 0xfffe
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_16d2:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0b, ax, ax
    jne short L_1743
    mov ax, word [bp - 4]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    test byte [es:bx + 3], 0x10
    je short L_1743
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0aba
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    nop
    push cs
    call L_2e4c
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    add ax, strict word 2
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_1743:
    push di
    push si
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_0f39
    add sp, 4
L_177c:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0x12
    jne short L_17c8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x92c6], 5
    jae short L_17c8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x92c6]
    mov ah, 0
    shl ax, 1
    mov dx, 0x1410   ; [reloc]
    mov bx, word [bp - 2]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    mov word [es:bx - 0x6d44], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x92c6]
L_17c8:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x12e], 0
    jne short L_17fa
    mov al, byte [bp - 5]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp word [es:bx + 0x12e], 0
    je short L_17ff
L_17fa:
    call 0x13b6:0x0020   ; [reloc]
L_17ff:
    pop di
    pop si
    leave
    retf
L_1803:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    inc ax
    cmp ax, word [0x91df]
    jae short L_1843
    mov ax, word [0x91df]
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
L_1843:
    dec word [0x91df]
    push cs
    call L_0000
    pop si
    pop bp
    retf
L_184e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push si
    push di
    mov word [bp - 6], 0
    jmp short L_1885
L_185d:
    push word [bp + 0xa]
    mov ax, word [bp + 8]
    add ax, word [bp - 6]
    push ax
    nop
    push cs
    call L_2937
    add sp, 4
    mov word [bp - 8], ax
    cmp word [bp - 8], 0
    jl short L_1882
    push word [bp - 8]
    push cs
    call L_1803
    add sp, 2
L_1882:
    inc word [bp - 6]
L_1885:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    mov ah, 0
    cmp ax, word [bp - 6]
    jg short L_185d
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_0a56
    add sp, 4
    TRR 0x0a, al, al
    je short L_18e5
    mov al, byte [bp + 0x10]
    push ax
    push 0
    push word [bp + 0xa]
    mov ax, word [bp + 8]
    dec ax
    push ax
    push cs
    call L_1005
    add sp, 8
    mov al, byte [bp + 0xa]
    push ax
    mov al, byte [bp + 8]
    dec al
    push ax
    call 0x1363:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_18e5
    les bx, [bp + 0xc]
    mov byte [es:bx], 1
L_18e5:
    mov word [bp - 6], 1
    jmp short L_1924
L_18ec:
    mov al, byte [bp + 0x10]
    push ax
    push 0
    push word [bp + 0xa]
    mov ax, word [bp + 8]
    add ax, word [bp - 6]
    push ax
    push cs
    call L_1005
    add sp, 8
    mov al, byte [bp + 0xa]
    push ax
    mov al, byte [bp + 8]
    add al, byte [bp - 6]
    push ax
    call 0x1363:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_1921
    les bx, [bp + 0xc]
    mov byte [es:bx], 1
L_1921:
    inc word [bp - 6]
L_1924:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    mov ah, 0
    cmp ax, word [bp - 6]
    jg short L_18ec
    mov al, byte [bp + 0x10]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_1995
    mov al, byte [bp + 0x10]
    push ax
    mov al, byte [bp + 6]
    push ax
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_1005
    add sp, 8
    mov al, byte [bp + 0xa]
    push ax
    mov al, byte [bp + 8]
    push ax
    call 0x1363:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    jne short L_1988
    jmp near L_1e83
L_1988:
    les bx, [bp + 0xc]
    mov byte [es:bx], 1
    jmp near L_1e83
    db 0xe9,0xee,0x04
L_1995:
    cmp word [0x91df], 0x32
    jae short L_199f
    jmp near L_1ae1
L_199f:
    TRR 0x33, si, si
    mov di, 0xffff
    mov word [bp - 6], 0
    jmp near L_1a2c
L_19ac:
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x04,0x00   ; mov al, byte ptr es:[bx + 4]
    push ax
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x02,0x00   ; mov al, byte ptr es:[bx + 2]
    push ax
    call 0x1363:0x0025   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1a29
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x9067]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x2b,0x87,0x0f,0x00   ; sub ax, word ptr es:[bx + 0xf]
    TRR 0x3b, ax, si
    jb short L_1a29
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x9067]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x2b,0x87,0x0f,0x00   ; sub ax, word ptr es:[bx + 0xf]
    TRR 0x8b, si, ax
    mov di, word [bp - 6]
L_1a29:
    inc word [bp - 6]
L_1a2c:
    mov ax, word [bp - 6]
    cmp ax, word [0x91df]
    jae short L_1a38
    jmp near L_19ac
L_1a38:
    cmp di, -1
    jne short L_1a95
    mov word [bp - 6], 0
    jmp short L_1a8c
L_1a44:
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x9067]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x2b,0x87,0x0f,0x00   ; sub ax, word ptr es:[bx + 0xf]
    TRR 0x3b, ax, si
    jb short L_1a89
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x9067]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x2b,0x87,0x0f,0x00   ; sub ax, word ptr es:[bx + 0xf]
    TRR 0x8b, si, ax
    mov di, word [bp - 6]
L_1a89:
    inc word [bp - 6]
L_1a8c:
    mov ax, word [bp - 6]
    cmp ax, word [0x91df]
    jb short L_1a44
L_1a95:
    cmp di, -1
    jne short L_1a9d
    jmp near L_1e83
L_1a9d:
    mov word [bp - 6], di
    mov ax, word [bp - 6]
    inc ax
    cmp ax, word [0x91df]
    jae short L_1add
    mov ax, word [0x91df]
    sub ax, word [bp - 6]
    dec ax
    mov dx, 0x12
    imul dx
    push ax
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    add ax, strict word 0x12
    push 0x11f2   ; [reloc]
    push ax
    mov ax, word [bp - 6]
    mov dx, 0x12
    imul dx
    add ax, strict word 0
    push 0x11f2   ; [reloc]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
L_1add:
    dec word [0x91df]
L_1ae1:
    push 0x12
    push 0
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    add ax, strict word 0
    push 0x11f2   ; [reloc]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bl, byte [bp + 6]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x08,0x00   ; mov byte ptr es:[bx + 8], al
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, word [bp + 8]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x02,0x00   ; mov word ptr es:[bx + 2], ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, word [bp + 0xa]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x04,0x00   ; mov word ptr es:[bx + 4], ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bl, byte [bp + 0x10]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x09,0x00   ; mov byte ptr es:[bx + 9], al
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_0a56
    add sp, 4
    TRR 0x0a, al, al
    je short L_1ba1
    mov ax, word [bp + 8]
    dec ax
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xa]
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 3], al
    jmp short L_1bd6
L_1ba1:
    mov ax, word [bp + 8]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 0xa]
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov byte [bp - 3], al
L_1bd6:
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11d]
    mov byte [bp - 1], al
    mov al, byte [bp - 3]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    mov byte [bp - 2], al
    cmp byte [bp - 1], 1
    jae short L_1c12
    mov byte [bp - 1], 1
L_1c12:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11c]
    cmp al, byte [bp - 1]
    ja short L_1c46
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bl, byte [bp - 1]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x06,0x00   ; mov byte ptr es:[bx + 6], al
    jmp short L_1c72
L_1c46:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11c]
    push ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x06,0x00   ; mov byte ptr es:[bx + 6], al
L_1c72:
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov bx, word [es:0x9067]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x89,0x87,0x0f,0x00   ; mov word ptr es:[bx + 0xf], ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc7,0x87,0x00,0x00,0x00,0x00   ; mov word ptr es:[bx], 0
    push word [0x91df]
    mov al, byte [bp + 0x10]
    push ax
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x120]
    push ax
    nop
    push cs
    call L_2f90
    add sp, 6
    push ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1d12
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0c,0x00,0x01   ; mov byte ptr es:[bx + 0xc], 1
L_1d12:
    mov al, byte [bp + 6]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1d1e
    jmp near L_1dba
L_1d1e:
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_0a56
    add sp, 4
    TRR 0x0a, al, al
    je short L_1d43
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0x8f,0x02,0x00   ; dec word ptr es:[bx + 2]
L_1d43:
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bl, byte [bp - 2]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x07,0x00   ; mov byte ptr es:[bx + 7], al
    cmp byte [bp + 0x12], 1
    je short L_1d8e
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    mov bl, byte [bp + 0x12]
    mov es, dx
    db 0x87,0xd8   ; xchg ax, bx
    db 0x26,0x88,0x87,0x0c,0x00   ; mov byte ptr es:[bx + 0xc], al
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0x00   ; mov byte ptr es:[bx + 0xe], 0
    jmp short L_1da3
L_1d8e:
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0x01   ; mov byte ptr es:[bx + 0xe], 1
L_1da3:
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0x8f,0x0d,0x00,0x03   ; or byte ptr es:[bx + 0xd], 3
    jmp short L_1e2f
L_1dba:
    mov al, byte [bp + 6]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11b]
    push ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x07,0x00   ; mov byte ptr es:[bx + 7], al
    cmp byte [bp + 0x12], 0
    je short L_1e1a
    mov al, byte [bp + 0x10]
    push ax
    push 0
    push word [bp + 0xa]
    push word [bp + 8]
    push cs
    call L_1005
    add sp, 8
    mov al, byte [bp + 0xa]
    push ax
    mov al, byte [bp + 8]
    push ax
    call 0x1363:0x0025   ; [reloc]
    add sp, 4
    TRR 0x0a, al, al
    je short L_1e1a
    les bx, [bp + 0xc]
    mov byte [es:bx], 1
L_1e1a:
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x0e,0x00,0x00   ; mov byte ptr es:[bx + 0xe], 0
L_1e2f:
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc6,0x87,0x11,0x00,0x00   ; mov byte ptr es:[bx + 0x11], 0
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0c,0x00   ; mov al, byte ptr es:[bx + 0xc]
    push ax
    mov ax, word [0x91df]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    db 0x26,0x88,0x87,0x0b,0x00   ; mov byte ptr es:[bx + 0xb], al
    inc word [0x91df]
    mov ax, word [0x91df]
    dec ax
    push ax
    nop
    push cs
    call L_29a2
    add sp, 2
    push cs
    call L_0000
L_1e83:
    pop di
    pop si
    leave
    retf
L_1e87:
    push bp
    TRR 0x8b, bp, sp
    push 1
    mov al, byte [bp + 0x10]
    push ax
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    mov al, byte [bp + 6]
    push ax
    push cs
    call L_184e
    add sp, 0xe
    pop bp
    retf
L_1ea9:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    mov di, word [bp + 6]
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x06,0x00   ; mov al, byte ptr es:[bx + 6]
    mov ah, 0
    mov word [bp - 0xe], ax
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xb7,0x00,0x00   ; mov si, word ptr es:[bx]
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0e,0x00   ; mov al, byte ptr es:[bx + 0xe]
    mov byte [bp - 0xf], al
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov byte [bp - 0x10], al
    mov al, byte [bp - 0x10]
    mov ah, 0
    cmp ax, word [bp - 0xe]
    jge short L_1f22
    mov al, byte [bp - 0x10]
    mov ah, 0
    inc ax
    mov word [bp - 0xe], ax
L_1f22:
    mov ax, word [bp - 0xe]
    mov dx, 0x26
    imul dx
    mov dx, word [bp + 8]
    TRR 0x2b, dx, ax
    add dx, -0x32
    mov word [bp - 0xa], dx
    TRR 0x8b, ax, di
    dec ax
    TRR 0x8b, di, ax
    mov ax, word [bp - 0xe]
    dec ax
    mov word [bp - 0xc], ax
    jmp near L_23cb
L_1f44:
    TRR 0x8b, ax, si
    shr ax, 5
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    mov word [bp - 2], ax
    add word [bp - 0xa], 0x26
    cmp byte [bp - 0xf], 2
    je short L_1fc5
    cmp si, 0x14
    jae short L_1fc5
    mov ax, word [bp - 0xe]
    dec ax
    cmp ax, word [bp - 0xc]
    jne short L_1f92
    cmp si, 0xe
    ja short L_1f92
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7555]
    mov dx, word [es:bx - 0x7557]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    jmp short L_1fa6
L_1f92:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8ae3]
    mov dx, word [es:0x8ae1]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
L_1fa6:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 0xa]
    push di
    push word [bp - 6]
    push word [bp - 8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_23c8
L_1fc5:
    cmp byte [bp - 0xf], 2
    jb short L_2022
    cmp si, 8
    ja short L_1fef
    TRR 0x8b, bx, si
    add bx, 0xe
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x7555]
    mov dx, word [es:bx - 0x7557]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    jmp short L_2003
L_1fef:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b07]
    mov dx, word [es:0x8b05]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
L_2003:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 0xa]
    push di
    push word [bp - 6]
    push word [bp - 8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_23c8
L_2022:
    cmp word [bp - 0xc], 0
    jne short L_2055
    TRR 0x8b, ax, si
    TRR 0x2b, ax, di
    and ax, strict word 0x3f
    cmp ax, strict word 0x20
    jae short L_2055
    TRR 0x8b, bx, si
    TRR 0x2b, bx, di
    and bx, 0x3f
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x75d5]
    mov dx, word [es:bx - 0x75d7]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    jmp short L_2069
L_2055:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8ae3]
    mov dx, word [es:0x8ae1]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
L_2069:
    cmp word [bp - 0xc], 0
    jne short L_20b8
    push 1
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x65
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0xf
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    mov bx, 0xe
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6e60]
    push word [es:bx - 0x6e62]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_20b8:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 0xa]
    push di
    push word [bp - 6]
    push word [bp - 8]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    TRR 0x03, ax, di
    and ax, strict word 0x1f
    cmp ax, strict word 0x11
    jb short L_20f0
    jmp near L_217c
L_20f0:
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    TRR 0x03, ax, di
    shr ax, 5
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    mov word [bp - 2], ax
    mov bx, word [bp - 2]
    and bx, 0xff
    mov ax, 0x529   ; [reloc]
    mov es, ax
    db 0x26,0x8a,0x87,0x00,0x00   ; mov al, byte ptr es:[bx]
    mov ah, 0
    mov dx, 0x50
    imul dx
    mov bx, 0x100
    cwd
    idiv bx
    mov word [bp - 4], ax
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x40
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 4]
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    TRR 0x03, ax, di
    and ax, strict word 0x1f
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6ea4]
    push word [es:bx - 0x6ea6]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_217c:
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    TRR 0x2b, ax, di
    and ax, strict word 0xf
    cmp ax, strict word 7
    jb short L_2198
    jmp near L_2227
L_2198:
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    TRR 0x2b, ax, di
    shr ax, 4
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    mov word [bp - 2], ax
    mov bx, word [bp - 2]
    add bx, 0xe
    and bx, 0xff
    mov ax, 0x529   ; [reloc]
    mov es, ax
    db 0x26,0x8a,0x87,0x00,0x00   ; mov al, byte ptr es:[bx]
    mov ah, 0
    mov dx, 0x50
    imul dx
    mov bx, 0x100
    cwd
    idiv bx
    mov word [bp - 4], ax
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x40
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 4]
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    TRR 0x2b, ax, di
    and ax, strict word 0xf
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6ec0]
    push word [es:bx - 0x6ec2]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_2227:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0xa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    mov bx, 7
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6edc]
    push word [es:bx - 0x6ede]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0xe
    push ax
    TRR 0x8b, ax, si
    mov bx, 7
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6edc]
    push word [es:bx - 0x6ede]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x32
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 7
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6edc]
    push word [es:bx - 0x6ede]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x46
    push ax
    TRR 0x8b, bx, si
    add bx, 3
    and bx, 7
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x6efc]
    push word [es:bx - 0x6efe]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, bx, si
    and bx, 7
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x6efc]
    push word [es:bx - 0x6efe]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x28
    push ax
    TRR 0x8b, ax, si
    mov bx, 5
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6f10]
    push word [es:bx - 0x6f12]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 0xa]
    add ax, strict word 0x3c
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 0x40
    push ax
    TRR 0x8b, ax, si
    mov bx, 5
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6f10]
    push word [es:bx - 0x6f12]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_23c8:
    dec word [bp - 0xc]
L_23cb:
    cmp word [bp - 0xc], 0
    jl short L_23d4
    jmp near L_1f44
L_23d4:
    pop di
    pop si
    leave
    retf
L_23d8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x12
    push si
    push di
    mov si, word [bp + 6]
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x07,0x00   ; mov al, byte ptr es:[bx + 7]
    mov ah, 0
    mov word [bp - 0xe], ax
    cmp word [bp - 0xe], 1
    jle short L_2446
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    mov ax, word [bp + 8]
    add ax, strict word 0xa
    push ax
    push si
    push cs
    call L_1ea9
    add sp, 0xa
    cmp word [bp - 0xe], 3
    jge short L_2423
    jmp near L_2933
L_2423:
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp + 0xa]
    mov ax, word [bp + 8]
    add ax, strict word 0xa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0x5e
    push ax
    push cs
    call L_1ea9
    add sp, 0xa
    jmp near L_2933
    db 0xe9,0xed,0x04
L_2446:
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x06,0x00   ; mov al, byte ptr es:[bx + 6]
    mov ah, 0
    mov word [bp - 0x10], ax
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x00,0x00   ; mov di, word ptr es:[bx]
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0e,0x00   ; mov al, byte ptr es:[bx + 0xe]
    mov byte [bp - 0x11], al
    mov ax, word [bp + 0xa]
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x11,0x00   ; mov al, byte ptr es:[bx + 0x11]
    mov byte [bp - 0x12], al
    mov al, byte [bp - 0x12]
    mov ah, 0
    cmp ax, word [bp - 0x10]
    jge short L_24b4
    mov al, byte [bp - 0x12]
    mov ah, 0
    inc ax
    mov word [bp - 0x10], ax
L_24b4:
    mov ax, word [bp - 0x10]
    mov dx, 0x13
    imul dx
    mov dx, word [bp + 8]
    TRR 0x2b, dx, ax
    add dx, 0x2a
    mov word [bp - 8], dx
    TRR 0x8b, ax, si
    dec ax
    TRR 0x8b, si, ax
    mov ax, word [bp - 0x10]
    dec ax
    mov word [bp - 0xa], ax
    jmp near L_292a
L_24d6:
    TRR 0x8b, ax, di
    shr ax, 5
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    mov word [bp - 2], ax
    add word [bp - 8], 0x13
    cmp byte [bp - 0x11], 2
    je short L_2557
    cmp di, 0x14
    jae short L_2557
    mov ax, word [bp - 0x10]
    dec ax
    cmp ax, word [bp - 0xa]
    jne short L_2524
    cmp di, 0xc
    ja short L_2524
    TRR 0x8b, bx, di
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x74f5]
    mov dx, word [es:bx - 0x74f7]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    jmp short L_2538
L_2524:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b3b]
    mov dx, word [es:0x8b39]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
L_2538:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 8]
    push si
    push word [bp - 4]
    push word [bp - 6]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_2927
L_2557:
    cmp byte [bp - 0x11], 2
    jb short L_25b4
    cmp di, 9
    ja short L_2581
    TRR 0x8b, bx, di
    add bx, 0xc
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:bx - 0x74f5]
    mov dx, word [es:bx - 0x74f7]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    jmp short L_2595
L_2581:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b63]
    mov dx, word [es:0x8b61]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
L_2595:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 8]
    push si
    push word [bp - 4]
    push word [bp - 6]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    jmp near L_2927
L_25b4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8b3b]
    mov dx, word [es:0x8b39]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    cmp word [bp - 0xa], 0
    jne short L_2617
    push 1
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xf
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0xf
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    mov bx, 0xe
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6e60]
    push word [es:bx - 0x6e62]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_2617:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    push word [bp - 8]
    push si
    push word [bp - 4]
    push word [bp - 6]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    TRR 0x03, ax, si
    and ax, strict word 0x1f
    cmp ax, strict word 0x11
    jb short L_264f
    jmp near L_26db
L_264f:
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    TRR 0x03, ax, si
    shr ax, 5
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    mov word [bp - 2], ax
    mov bx, word [bp - 2]
    and bx, 0xff
    mov ax, 0x529   ; [reloc]
    mov es, ax
    db 0x26,0x8a,0x87,0x00,0x00   ; mov al, byte ptr es:[bx]
    mov ah, 0
    mov dx, 0x25
    imul dx
    sar ax, 8
    mov word [bp - 0xc], ax
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffd
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    add ax, strict word 3
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    add ax, word [es:0x899d]
    TRR 0x03, ax, si
    and ax, strict word 0x1f
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6ea4]
    push word [es:bx - 0x6ea6]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_26db:
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    TRR 0x2b, ax, si
    and ax, strict word 0xf
    cmp ax, strict word 7
    jb short L_26f7
    jmp near L_2786
L_26f7:
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    TRR 0x2b, ax, si
    shr ax, 4
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    mov word [bp - 2], ax
    mov bx, word [bp - 2]
    add bx, 0xe
    and bx, 0xff
    mov ax, 0x529   ; [reloc]
    mov es, ax
    db 0x26,0x8a,0x87,0x00,0x00   ; mov al, byte ptr es:[bx]
    mov ah, 0
    mov dx, 0x25
    imul dx
    sar ax, 8
    mov word [bp - 0xc], ax
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffd
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 0xc]
    add ax, strict word 3
    push ax
    TRR 0x8b, ax, di
    add ax, word [bp - 0xa]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    sub ax, word [es:0x899d]
    TRR 0x2b, ax, si
    and ax, strict word 0xf
    shl ax, 2
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx - 0x6ec0]
    push word [es:bx - 0x6ec2]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_2786:
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 5
    mov bx, 7
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6edc]
    push word [es:bx - 0x6ede]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 7
    push ax
    TRR 0x8b, ax, di
    mov bx, 7
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6edc]
    push word [es:bx - 0x6ede]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0x19
    push ax
    TRR 0x8b, ax, di
    add ax, strict word 2
    mov bx, 7
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6edc]
    push word [es:bx - 0x6ede]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0x23
    push ax
    TRR 0x8b, bx, di
    add bx, 3
    and bx, 7
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x6efc]
    push word [es:bx - 0x6efe]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0x1e
    push ax
    TRR 0x8b, bx, di
    and bx, 7
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x6efc]
    push word [es:bx - 0x6efe]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0x14
    push ax
    TRR 0x8b, ax, di
    mov bx, 5
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6f10]
    push word [es:bx - 0x6f12]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
    push 0
    push 0x10
    push word [bp + 0xe]
    push word [bp + 0xc]
    mov ax, word [bp - 8]
    add ax, strict word 0xfffa
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 0x20
    push ax
    TRR 0x8b, ax, di
    mov bx, 5
    TRR 0x33, dx, dx
    div bx
    shl dx, 2
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, dx
    mov es, ax
    push word [es:bx - 0x6f10]
    push word [es:bx - 0x6f12]
    call 0x12d3:0x0034   ; [reloc]
    add sp, 0x10
L_2927:
    dec word [bp - 0xa]
L_292a:
    cmp word [bp - 0xa], 0
    jl short L_2933
    jmp near L_24d6
L_2933:
    pop di
    pop si
    leave
    retf
L_2937:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov cx, word [bp + 6]
    TRR 0x33, si, si
    jmp short L_2995
L_2943:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    cmp ax, word [bp + 8]
    jne short L_2994
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0xbf,0x02,0x00   ; mov di, word ptr es:[bx + 2]
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x07,0x00   ; mov al, byte ptr es:[bx + 7]
    mov ah, 0
    TRR 0x8b, dx, di
    TRR 0x03, dx, ax
    dec dx
    TRR 0x3b, dx, cx
    jl short L_2994
    TRR 0x3b, di, cx
    jg short L_2994
    TRR 0x8b, ax, si
    jmp short L_299e
L_2994:
    inc si
L_2995:
    cmp si, word [0x91df]
    jb short L_2943
    mov ax, 0xffff
L_299e:
    pop di
    pop si
    pop bp
    retf
L_29a2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov si, word [bp + 6]
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    mov byte [bp - 0xa], al
    mov al, byte [bp - 0xa]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3f], 0
    je short L_29e1
    jmp near L_2b7e
L_29e1:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 2], ax
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x04,0x00   ; mov ax, word ptr es:[bx + 4]
    mov word [bp - 4], ax
    mov al, byte [bp - 0xa]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cl, byte [es:bx + 0x3f]
    mov ax, 0x1000
    shl ax, cl
    mov word [bp - 6], ax
    mov al, byte [bp - 0xa]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov cl, byte [es:bx + 0x3f]
    xor cl, 1
    mov ax, 0x1000
    shl ax, cl
    mov word [bp - 8], ax
    TRR 0x33, di, di
    mov byte [bp - 9], 0
    jmp short L_2a90
L_2a60:
    mov al, byte [bp - 9]
    mov ah, 0
    mov dx, word [bp - 2]
    TRR 0x03, dx, ax
    shl dx, 1
    mov ax, word [bp - 4]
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
    TRR 0x0b, di, ax
    inc byte [bp - 9]
L_2a90:
    cmp byte [bp - 9], 4
    jb short L_2a60
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0d,0x00   ; mov al, byte ptr es:[bx + 0xd]
    mov ah, 0
    and ax, strict word 3
    cmp ax, strict word 1
    je short L_2ab6
    jmp near L_2b4b
L_2ab6:
    cmp di, word [bp - 8]
    je short L_2abe
    jmp near L_2b4b
L_2abe:
    mov al, byte [bp - 0xa]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    push ax
    push word [bp - 4]
    push word [bp - 2]
    call 0x1379:0x002f   ; [reloc]
    add sp, 6
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2b4b
    push word [bp - 4]
    push word [bp - 2]
    push cs
    call L_05db
    add sp, 4
    TRR 0x0a, al, al
    je short L_2b08
    push ds
    push 0x564d
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_2b08:
    TRR 0x8b, ax, si
    inc ax
    cmp ax, word [0x91df]
    jae short L_2b41
    mov ax, word [0x91df]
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
L_2b41:
    dec word [0x91df]
    push cs
    call L_0000
    jmp short L_2b7e
L_2b4b:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x0d,0x00   ; mov al, byte ptr es:[bx + 0xd]
    mov ah, 0
    test ax, 1
    jne short L_2b7e
    test word [bp - 6], di
    je short L_2b7e
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0x8f,0x0d,0x00,0x01   ; or byte ptr es:[bx + 0xd], 1
L_2b7e:
    pop di
    pop si
    leave
    retf
L_2b82:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, word [0x91df]
    dec ax
    TRR 0x8b, si, ax
    jmp short L_2b97
L_2b8e:
    push si
    push cs
    call L_29a2
    add sp, 2
    dec si
L_2b97:
    TRR 0x0b, si, si
    jge short L_2b8e
    pop si
    pop bp
    retf
L_2b9e:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2bd3
    mov al, 0
    jmp near L_2d9f
L_2bd3:
    cmp byte [bp - 1], 1
    je short L_2bdc
    jmp near L_2c6f
L_2bdc:
    TRR 0x8b, ax, di
    dec ax
    push ax
    push si
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 2
    jne short L_2c1a
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp + 0xa]
    add al, 2
    push ax
    push di
    push si
    push cs
    call L_1005
    add sp, 8
    jmp short L_2c2b
L_2c1a:
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp + 0xa]
    push ax
    push di
    push si
    push cs
    call L_1005
    add sp, 8
L_2c2b:
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 2
    jne short L_2c6a
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp - 2]
    inc al
    push ax
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_1005
    add sp, 8
L_2c6a:
    mov al, 1
    jmp near L_2d9f
L_2c6f:
    cmp byte [bp - 1], 2
    je short L_2c78
    jmp near L_2d0b
L_2c78:
    push di
    TRR 0x8b, ax, si
    inc ax
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 1
    jne short L_2cb6
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp + 0xa]
    inc al
    push ax
    push di
    push si
    push cs
    call L_1005
    add sp, 8
    jmp short L_2cc7
L_2cb6:
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp + 0xa]
    push ax
    push di
    push si
    push cs
    call L_1005
    add sp, 8
L_2cc7:
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 1
    jne short L_2d06
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp - 2]
    add al, 2
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_1005
    add sp, 8
L_2d06:
    mov al, 1
    jmp near L_2d9f
L_2d0b:
    cmp byte [bp - 1], 0x21
    jne short L_2d54
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 2
    jne short L_2d50
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp - 2]
    inc al
    push ax
    push di
    TRR 0x8b, ax, si
    dec ax
    push ax
    push cs
    call L_1005
    add sp, 8
L_2d50:
    mov al, 0
    jmp short L_2d9f
L_2d54:
    cmp byte [bp - 1], 0x22
    jne short L_2d9d
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    call 0x13f1:0x0025   ; [reloc]
    add sp, 4
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x11e], 1
    jne short L_2d99
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp - 2]
    add al, 2
    push ax
    TRR 0x8b, ax, di
    inc ax
    push ax
    push si
    push cs
    call L_1005
    add sp, 8
L_2d99:
    mov al, 0
    jmp short L_2d9f
L_2d9d:
    mov al, 0
L_2d9f:
    pop di
    pop si
    leave
    retf
L_2da3:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    mov bx, word [bp + 6]
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x128], 3
    jne short L_2dd8
    mov ax, word [bp + 6]
    jmp short L_2e27
L_2dd8:
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    TRR 0x33, si, si
    jmp short L_2e1f
L_2de9:
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, di
    TRR 0x03, bx, si
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x124], 3
    jne short L_2e1e
    TRR 0x8b, ax, di
    TRR 0x03, ax, si
    add ax, strict word 0xfffe
    jmp short L_2e27
L_2e1e:
    inc si
L_2e1f:
    cmp si, 4
    jl short L_2de9
    mov ax, 0xffff
L_2e27:
    pop di
    pop si
    pop bp
    retf
L_2e2b:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    push word [bp + 8]
    push di
    push cs
    call L_2da3
    add sp, 4
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    jge short L_2e46
    TRR 0x8b, si, di
L_2e46:
    TRR 0x8b, ax, si
    pop di
    pop si
    pop bp
    retf
L_2e4c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa4
    push si
    push di
    mov di, word [bp + 6]
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x8a0b]
    add ax, word [es:0x8a09]
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, ax, bx
    TRR 0x8b, bx, ax
    mov es, dx
    or word [es:bx + 0x128], 3
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9097]
    dec ax
    TRR 0x8b, si, ax
    jmp near L_2f85
L_2e8e:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx], di
    je short L_2ea9
    jmp near L_2f84
L_2ea9:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    cmp ax, word [bp + 8]
    je short L_2ec8
    jmp near L_2f84
L_2ec8:
    push word [bp + 8]
    push di
    push cs
    call L_2da3
    add sp, 4
    mov word [bp - 4], ax
    cmp word [bp - 4], 0
    jl short L_2ef8
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [bp - 4]
    mov word [es:bx], ax
    jmp near L_2f84
L_2ef8:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0xd]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x26d6]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_2f7b
    push 0xa000
    push word [bp + 8]
    push di
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    push word [es:bx + 0x26fc]
    push word [es:bx + 0x26fa]
    push ss
    lea ax, [bp - 0xa4]
    push ax
    call 0x1322:0x002a   ; [reloc]
    add sp, 8
    push dx
    push ax
    push ds
    push 0x5665
    push ss
    lea ax, [bp - 0x54]
    push ax
    call 0x1337:0x007a   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x12c4:0x0039   ; [reloc]
    add sp, 6
L_2f7b:
    push si
    call 0x1322:0x0034   ; [reloc]
    add sp, 2
L_2f84:
    dec si
L_2f85:
    TRR 0x0b, si, si
    jl short L_2f8c
    jmp near L_2e8e
L_2f8c:
    pop di
    pop si
    leave
    retf
L_2f90:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov di, word [bp + 0xa]
    mov al, byte [bp + 6]
    mov ah, 0
    mov word [bp - 6], ax
    push 3
    push 0
    push ss
    lea ax, [bp - 4]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    jmp short L_301c
L_2fb8:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8a,0x87,0x09,0x00   ; mov al, byte ptr es:[bx + 9]
    cmp al, byte [bp + 8]
    jne short L_301b
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf6,0x87,0x0d,0x00,0x04   ; test byte ptr es:[bx + 0xd], 4
    je short L_2fe9
    inc byte [bp - 4]
L_2fe9:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf6,0x87,0x0d,0x00,0x08   ; test byte ptr es:[bx + 0xd], 8
    je short L_3002
    inc byte [bp - 3]
L_3002:
    TRR 0x8b, ax, si
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xf6,0x87,0x0d,0x00,0x10   ; test byte ptr es:[bx + 0xd], 0x10
    je short L_301b
    inc byte [bp - 2]
L_301b:
    inc si
L_301c:
    cmp si, word [0x91df]
    jb short L_2fb8
    mov al, byte [bp + 8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x9c]
    cmp al, byte [bp - 2]
    jbe short L_3069
    mov ax, word [bp - 6]
    mov dx, 7
    imul dx
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 6], ax
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0x8f,0x0d,0x00,0x10   ; or byte ptr es:[bx + 0xd], 0x10
    jmp near L_30f1
L_3069:
    mov al, byte [bp + 8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x9b]
    cmp al, byte [bp - 3]
    jbe short L_30ad
    mov ax, word [bp - 6]
    shl ax, 3
    mov bx, 0x64
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 6], ax
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0x8f,0x0d,0x00,0x08   ; or byte ptr es:[bx + 0xd], 8
    jmp short L_30f1
L_30ad:
    mov al, byte [bp + 8]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x9a]
    cmp al, byte [bp - 4]
    jbe short L_30f1
    mov ax, word [bp - 6]
    mov dx, 9
    imul dx
    mov bx, 0xa
    TRR 0x33, dx, dx
    div bx
    mov word [bp - 6], ax
    TRR 0x8b, ax, di
    mov dx, 0x12
    imul dx
    mov dx, 0x11f2   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x80,0x8f,0x0d,0x00,0x04   ; or byte ptr es:[bx + 0xd], 4
L_30f1:
    mov al, byte [bp - 6]
    pop di
    pop si
    leave
    retf
