; reconstructed from STRONG.EXE flat seg 38b6 (4889 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push 0xa000
    push 0xc306
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x89c7]
    push word [es:0x89c5]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    mov byte [0x90ae], 1
    pop bp
    retf
L_0027:
    push bp
    TRR 0x8b, bp, sp
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_004f
    push 0xa000
    push 0xc306
    push word [0x90aa]
    push word [0x90a8]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
L_004f:
    pop bp
    retf
L_0051:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    mov byte [0x90ae], 0
    cmp byte [0x45b8], 0
    jne short L_0071
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7144], 0
    je short L_0079
L_0071:
    mov byte [0x45b8], 0
    jmp near L_024a
L_0079:
    push 2
    push 0
    push ss
    lea ax, [bp - 6]
    push ax
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    jmp near L_0160
L_008f:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    jne short L_00a8
    jmp near L_015f
L_00a8:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    lea dx, [bp - 6]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    inc byte [ss:bx]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899f]
    jne short L_015f
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_015f
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0113
    jmp near L_024e
L_0113:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0158
    push word [bp - 2]
    push word [bp - 4]
    push ds
    push 0x45c5
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_0158:
    push cs
    call L_0000
    jmp near L_024e
L_015f:
    inc si
L_0160:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_0172
    jmp near L_008f
L_0172:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e4], 0
    je short L_01f2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0xfe,0xff   ; mov ax, word ptr es:[bx - 2]
    db 0x26,0x8b,0x97,0xfc,0xff   ; mov dx, word ptr es:[bx - 4]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    nop
    push cs
    call L_1092
    TRR 0x0a, al, al
    je short L_01cb
    push word [bp - 2]
    push word [bp - 4]
    push ds
    push 0x45ce
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_01e7
L_01cb:
    push word [bp - 2]
    push word [bp - 4]
    push ds
    push 0x45d8
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_01e7:
    mov byte [0x90ae], 1
    push cs
    call L_0000
    jmp short L_024e
L_01f2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e5]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp al, byte [es:0x90e3]
    jae short L_024a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x7144]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_023f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0233
    push ds
    push 0x45f0
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    jmp short L_023f
L_0233:
    push ds
    push 0x460a
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
L_023f:
    mov byte [0x90ae], 1
    push cs
    call L_0000
    jmp short L_024e
L_024a:
    push cs
    call L_0027
L_024e:
    pop si
    leave
    retf
L_0251:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov si, word [bp + 6]
    mov di, word [bp + 8]
    mov al, byte [bp + 0x10]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 2], al
    mov al, byte [bp - 2]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x800
    jne short L_0297
    jmp near L_0326
L_0297:
    push 5
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 4
    ja short L_02cd
    shl bx, 1
    db 0x2e,0xff,0xa7,0x78,0x03   ; jmp word ptr cs:[bx + 0x378]
    db 0xc6,0x46,0xff,0x13,0xeb,0x16,0xc6,0x46,0xff,0x19,0xeb,0x10,0xc6,0x46,0xff,0x06,0xeb,0x0a,0xc6,0x46,0xff,0x1a,0xeb,0x04,0xc6,0x46,0xff,0x1a
L_02cd:
    cmp byte [bp + 0x12], 2
    jne short L_02f0
    mov al, byte [bp + 0x10]
    push ax
    push 0xa
    mov al, byte [bp - 1]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    push si
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp near L_0374
L_02f0:
    mov al, byte [bp + 0x10]
    push ax
    mov al, byte [bp + 0x10]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa4]
    push ax
    mov al, byte [bp - 1]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    push si
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp short L_0374
    db 0xeb,0x4e
L_0326:
    cmp byte [bp + 0xe], 5
    ja short L_0332
    mov byte [bp - 1], 6
    jmp short L_0342
L_0332:
    cmp byte [bp + 0xe], 0xa
    ja short L_033e
    mov byte [bp - 1], 0x19
    jmp short L_0342
L_033e:
    mov byte [bp - 1], 0x13
L_0342:
    mov al, byte [bp + 0x10]
    push ax
    mov al, byte [bp + 0x10]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0xa4]
    push ax
    mov al, byte [bp - 1]
    push ax
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    push si
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
L_0374:
    pop di
    pop si
    leave
    retf
    db 0xb1,0x02,0xb7,0x02,0xbd,0x02,0xc3,0x02,0xc9,0x02
L_0382:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    mov si, word [bp + 8]
    mov di, word [bp + 0xa]
    mov al, byte [bp + 6]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0x8b,0x87,0x02,0x00   ; mov ax, word ptr es:[bx + 2]
    db 0x26,0x8b,0x97,0x00,0x00   ; mov dx, word ptr es:[bx]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    les bx, [bp - 0xa]
    mov ax, word [es:bx + 0x39]
    mov word [bp - 4], ax
    les bx, [bp - 0xa]
    mov ax, word [es:bx + 0x3b]
    mov word [bp - 6], ax
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x2f]
    mov ah, 0
    cmp ax, strict word 4
    jne short L_03d4
    jmp near L_04f5
L_03d4:
    jg short L_03e7
    TRR 0x8b, bx, ax
    cmp bx, 3
    jbe short L_03e0
    jmp near L_05af
L_03e0:
    shl bx, 1
    db 0x2e,0xff,0xa7,0xea,0x05   ; jmp word ptr cs:[bx + 0x5ea]
L_03e7:
    cmp ax, strict word 5
    jne short L_03ef
    jmp near L_0510
L_03ef:
    cmp ax, strict word 6
    jne short L_03f7
    jmp near L_052b
L_03f7:
    cmp ax, 0xff
    jne short L_03ff
    jmp near L_0545
L_03ff:
    jmp near L_05af
    db 0x6a,0x02,0x9a,0x5c,0x00,0x37,0x13,0x83,0xc4,0x02,0xb4,0x00,0x0b,0xc0,0x75,0x49,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x00,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0x6a,0x02,0x9a,0x5c,0x00,0x37,0x13,0x83,0xc4,0x02,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0x72,0x01,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x05,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0xe9,0x57,0x01,0xe9,0x54,0x01,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x05,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0x6a,0x02,0x9a,0x5c,0x00,0x37,0x13,0x83,0xc4,0x02,0xb4,0x00,0x0b,0xc0,0x74,0x03,0xe9,0x29,0x01,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x00,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0xe9,0x0e,0x01,0xe9,0x0b,0x01,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x01,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0xe9,0xf0,0x00,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x02,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0xe9,0xd5,0x00,0x8a,0x46,0x06,0x50,0x6a,0x01,0x6a,0x03,0x57,0x56,0xff,0x76,0xfa,0xff,0x76,0xfc,0x9a,0x20,0x00,0x22,0x13,0x83,0xc4,0x0e,0xe9,0xba,0x00
L_04f5:
    mov al, byte [bp + 6]
    push ax
    push 1
    push 0xa
    push di
    push si
    push word [bp - 6]
    push word [bp - 4]
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp near L_05af
L_0510:
    mov al, byte [bp + 6]
    push ax
    push 1
    push 8
    push di
    push si
    push word [bp - 6]
    push word [bp - 4]
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp near L_05af
L_052b:
    mov al, byte [bp + 6]
    push ax
    push 1
    push 0xb
    push di
    push si
    push word [bp - 6]
    push word [bp - 4]
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp short L_05af
L_0545:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x3e]
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2716], 0x800
    jne short L_05af
    cmp byte [bp + 0xc], 0
    je short L_058f
    mov al, byte [bp + 6]
    push ax
    push 1
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x3e]
    push ax
    push di
    push si
    push word [bp - 6]
    push word [bp - 4]
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp short L_05af
L_058f:
    mov al, byte [bp + 6]
    push ax
    push 1
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x3e]
    push ax
    push di
    push si
    push word [bp - 6]
    push word [bp - 4]
    call 0x1322:0x0020   ; [reloc]
    add sp, 0xe
    jmp short L_05af
L_05af:
    les bx, [bp - 0xa]
    mov al, byte [es:bx + 0x3e]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x2714], 0x8000
    je short L_05e6
    mov al, byte [bp + 0xc]
    push ax
    mov al, byte [bp + 6]
    push ax
    push 1
    push di
    push si
    push word [bp - 6]
    push word [bp - 4]
    push cs
    call L_0251
    add sp, 0xe
L_05e6:
    pop di
    pop si
    leave
    retf
    db 0x02,0x04,0xa4,0x04,0xbf,0x04,0xda,0x04
L_05f2:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    lea ax, [bp - 0x10]
    push ss
    push ax
    push ds
    push 0x45b9
    mov cx, 0xc
    call 0x0000:0x094f   ; [reloc]
    TRR 0x33, si, si
    jmp near L_06b0
L_0610:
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
    je short L_06af
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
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
    jne short L_06af
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_06af
    call 0x13ac:0x003e   ; [reloc]
    push ds
    push 0x4689
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov byte [0x45b8], 1
    jmp near L_0bf0
L_06af:
    inc si
L_06b0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_06bf
    jmp near L_0610
L_06bf:
    TRR 0x33, si, si
    jmp short L_0731
L_06c3:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_0730
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899f]
    jne short L_0730
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_0730
    call 0x13ac:0x003e   ; [reloc]
    push ds
    push 0x46b8
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov byte [0x45b8], 1
    jmp near L_0bf0
L_0730:
    inc si
L_0731:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_06c3
    cmp byte [bp + 6], 2
    je short L_0749
    jmp near L_081b
L_0749:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07d9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07d9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07d9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_07d9
    jmp near L_089f
L_07d9:
    call 0x13ac:0x003e   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8f90]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x14]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push ds
    push 0x46dc
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov byte [0x45b8], 1
    jmp near L_0bf0
    db 0xe9,0x84,0x00
L_081b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0860
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_089f
L_0860:
    call 0x13ac:0x003e   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8f90]
    mov ah, 0
    shl ax, 2
    lea dx, [bp - 0x14]
    TRR 0x03, ax, dx
    TRR 0x8b, bx, ax
    push word [ss:bx + 2]
    push word [ss:bx]
    push ds
    push 0x4713
    call 0x1337:0x004d   ; [reloc]
    add sp, 8
    push dx
    push ax
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov byte [0x45b8], 1
    jmp near L_0bf0
L_089f:
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08c3
    call 0x13ac:0x003e   ; [reloc]
    push ds
    push 0x4734
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov byte [0x45b8], 1
    jmp near L_0bf0
L_08c3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e5], 1
    ja short L_08d3
    jmp near L_0990
L_08d3:
    mov word [bp - 2], 0xffff
    TRR 0x33, si, si
    jmp near L_095f
L_08dd:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_095e
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_095e
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x39]
    pop es
    sub ax, word [es:0x899f]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    mov es, dx
    sub ax, word [es:0x899d]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    cmp di, word [bp - 2]
    jae short L_095e
    mov word [bp - 2], di
L_095e:
    inc si
L_095f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_0971
    jmp near L_08dd
L_0971:
    cmp word [bp - 2], 0x1e
    jbe short L_0990
    call 0x13ac:0x003e   ; [reloc]
    push ds
    push 0x4734
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov byte [0x45b8], 1
    jmp near L_0bf0
L_0990:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899f]
    pop es
    mov word [es:bx + 0x39], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x899d]
    pop es
    mov word [es:bx + 0x3b], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov byte [es:bx + 0x3d], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov al, byte [es:0x90e5]
    add al, 0xff
    pop es
    mov byte [es:bx + 0x89], al
    cmp byte [bp + 6], 2
    je short L_0a36
    jmp near L_0acd
L_0a36:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov byte [es:bx + 0x5a], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    push ss
    lea ax, [bp - 3]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    push 0x89
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    push cs
    call L_0382
    add sp, 8
    push ss
    lea ax, [bp - 3]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    call 0x1363:0x0039   ; [reloc]
    add sp, 6
    jmp near L_0b77
L_0acd:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov al, byte [bp + 6]
    mov byte [es:bx + 0x5a], al
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    push ss
    lea ax, [bp - 3]
    push ax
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
    mov al, byte [es:0x90e4]
    mov ah, 0
    shl ax, 2
    mov dx, 0x117a   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    db 0x26,0xc4,0x9f,0xfc,0xff   ; les bx, ptr es:[bx - 4]
    mov al, byte [es:bx + 0x3e]
    mov ah, 0
    mov dx, 0x95
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x2723]
    push ax
    call 0x136f:0x002a   ; [reloc]
    add sp, 0xc
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    push cs
    call L_0382
    add sp, 8
L_0b77:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x909d], 3
    jb short L_0b9d
    push ss
    lea ax, [bp - 3]
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    call 0x1363:0x0039   ; [reloc]
    add sp, 6
L_0b9d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e4]
    add al, 0xff
    push ax
    call 0x1363:0x002f   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x90e4], 0
    call 0x1356:0x004d   ; [reloc]
    call 0x13ac:0x003e   ; [reloc]
    call 0x13b6:0x0020   ; [reloc]
    push ds
    push 0x45cd
    call 0x12c4:0x003e   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x9210]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0bf0
    push 2
    call 0x139b:0x0020   ; [reloc]
    add sp, 2
L_0bf0:
    pop di
    pop si
    leave
    retf
L_0bf4:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    cmp byte [bp + 0xa], 0
    jne short L_0c05
    jmp near L_0f30
L_0c05:
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    cmp word [es:bx], 0xf8
    jb short L_0c48
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    mov si, word [es:bx]
    jmp near L_0d61
L_0c48:
    mov si, 0xf8
    jmp short L_0c6a
L_0c4d:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0c76
    inc si
L_0c6a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    ja short L_0c4d
L_0c76:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x8999], si
    jbe short L_0c85
    jmp near L_0d61
L_0c85:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8999]
    inc ax
    cmp ax, 0x4b0
    jae short L_0ca1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x8999]
    jmp near L_0d61
L_0ca1:
    push 0x3b8
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    mov ah, 0
    add ax, 0xf8
    TRR 0x8b, si, ax
    mov word [bp - 2], si
L_0cb6:
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0xa0
    jne short L_0d08
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 0
    je short L_0d08
    TRR 0x8b, ax, si
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx + 0x133], 7
    je short L_0d08
    inc si
    cmp si, 0x4b0
    jb short L_0d03
    mov si, 0xf8
L_0d03:
    cmp word [bp - 2], si
    jne short L_0cb6
L_0d08:
    mov word [bp - 4], 0
    jmp short L_0d5a
L_0d0f:
    TRR 0x33, di, di
    jmp short L_0d52
L_0d13:
    mov ax, word [bp - 4]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    cmp word [es:bx], si
    jne short L_0d51
    mov ax, word [bp - 4]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [es:bx], 0
L_0d51:
    inc di
L_0d52:
    cmp di, 0x3c
    jb short L_0d13
    inc word [bp - 4]
L_0d5a:
    cmp word [bp - 4], 0x94
    jb short L_0d0f
L_0d61:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [bp + 0xa]
    mov byte [es:bx], al
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 1], 8
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov al, byte [bp + 0xc]
    mov byte [es:bx + 2], al
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [bp + 6]
    mov word [es:bx + 4], ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    mov word [es:bx + 6], ax
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [es:bx], si
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx + 0x11e]
    mov ah, 0
    shl ax, 0xe
    push ax
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp + 6]
    shl ax, 1
    TRR 0x03, bx, ax
    mov ax, word [es:bx]
    and ax, 0x3fff
    pop dx
    TRR 0x0b, ax, dx
    push ax
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp + 6]
    shl ax, 1
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx], ax
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x27
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    test word [es:bx + 0x121], 0x40
    jne short L_0e7b
    jmp near L_0f12
L_0e7b:
    push word [bp + 8]
    push word [bp + 6]
    call 0x12ef:0x0061   ; [reloc]
    add sp, 4
    mov ah, 0
    cmp ax, strict word 3
    je short L_0ebf
    cmp ax, strict word 4
    je short L_0ee7
    jmp short L_0e97
L_0e97:
    push 0x14
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0xf
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 8], al
    jmp near L_101c
L_0ebf:
    push 0x28
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x1e
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 8], al
    jmp near L_101c
L_0ee7:
    push 0x50
    call 0x1337:0x005c   ; [reloc]
    add sp, 2
    add al, 0x3c
    push ax
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    pop ax
    mov byte [es:bx + 8], al
    jmp near L_101c
    db 0xe9,0x0a,0x01
L_0f12:
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 8], 0
    jmp near L_101c
    db 0xe9,0xec,0x00
L_0f30:
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    cmp word [es:bx], 0xf8
    jae short L_0f55
    jmp near L_0fdc
L_0f55:
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    mov si, word [es:bx]
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx], 0
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 1], 8
    TRR 0x8b, ax, si
    mov dx, 9
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8995]
    TRR 0x03, bx, ax
    mov byte [es:bx + 2], 0xff
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [es:bx], 0
    jmp short L_0ffc
L_0fdc:
    mov ax, word [bp + 6]
    mov dx, 0x78
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a0d]
    TRR 0x03, bx, ax
    mov ax, word [bp + 8]
    shl ax, 1
    TRR 0x03, bx, ax
    mov word [es:bx], 0
L_0ffc:
    mov ax, word [bp + 8]
    mov dx, 0x128
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x8a09]
    TRR 0x03, bx, ax
    mov ax, word [bp + 6]
    shl ax, 1
    TRR 0x03, bx, ax
    and word [es:bx], 0x3fff
L_101c:
    TRR 0x8b, ax, si
    pop di
    pop si
    leave
    retf
L_1022:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    mov di, word [bp + 8]
    push word [bp + 6]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    mov word [bp - 2], ax
    TRR 0x33, si, si
    jmp short L_1080
L_103f:
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
    call 0x1379:0x0043   ; [reloc]
    add sp, 2
    cmp ax, word [bp - 2]
    jne short L_107f
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    cmp word [es:bx + 2], di
    jne short L_107f
    mov al, 1
    jmp short L_108e
L_107f:
    inc si
L_1080:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    ja short L_103f
    mov al, 0
L_108e:
    pop di
    pop si
    leave
    retf
L_1092:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    push si
    push di
    call 0x12bb:0x002f   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_10aa
    mov al, 0
    jmp near L_1315
L_10aa:
    TRR 0x33, si, si
    jmp near L_113b
L_10af:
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
    je short L_113a
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    push word [es:bx]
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
    jne short L_113a
    TRR 0x8b, ax, si
    mov dx, 0x37
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    les bx, [es:0x908e]
    TRR 0x03, bx, ax
    mov ax, word [es:bx + 2]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_113a
    mov al, 0
    jmp near L_1315
L_113a:
    inc si
L_113b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9097], si
    jbe short L_114a
    jmp near L_10af
L_114a:
    TRR 0x33, si, si
    jmp short L_11a8
L_114e:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_11a7
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x39]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899f]
    jne short L_11a7
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [es:bx + 0x3b]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x899d]
    jne short L_11a7
    mov al, 0
    jmp near L_1315
L_11a7:
    inc si
L_11a8:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jg short L_114e
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    dec ax
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_11fc
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899f]
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_1201
L_11fc:
    mov al, 0
    jmp near L_1315
L_1201:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e5], 1
    jne short L_125b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    add ax, strict word 0xfffe
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_1256
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x899d]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x899f]
    inc ax
    push ax
    call 0x12ef:0x002a   ; [reloc]
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_125b
L_1256:
    mov al, 0
    jmp near L_1315
L_125b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90e5], 1
    ja short L_126b
    jmp near L_1313
L_126b:
    mov word [bp - 2], 0xffff
    TRR 0x33, si, si
    jmp near L_12f7
L_1275:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    cmp byte [es:bx + 0x3d], 0
    je short L_12f6
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x117a   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov al, byte [es:bx + 0x3f]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_12f6
    mov ax, 0x1410   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov dx, 0x117a   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x39]
    pop es
    sub ax, word [es:0x899f]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x117a   ; [reloc]
    mov es, cx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    push ax
    mov ax, word [es:bx + 0x3b]
    mov es, dx
    sub ax, word [es:0x899d]
    cwd
    TRR 0x33, ax, dx
    TRR 0x2b, ax, dx
    pop dx
    TRR 0x03, dx, ax
    TRR 0x8b, di, dx
    cmp di, word [bp - 2]
    jae short L_12f6
    mov word [bp - 2], di
L_12f6:
    inc si
L_12f7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x90e6]
    mov ah, 0
    TRR 0x3b, ax, si
    jle short L_1309
    jmp near L_1275
L_1309:
    cmp word [bp - 2], 0x1e
    jbe short L_1313
    mov al, 0
    jmp short L_1315
L_1313:
    mov al, 1
L_1315:
    pop di
    pop si
    leave
    retf
