; reconstructed from STRONG.EXE flat seg 375a (5310 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    nop
    push cs
    call L_0b70
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 1
    mov dx, 0xef4   ; [reloc]
    mov es, dx
    mov word [es:bx + 0x2420], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x1322], 0
    mov word [es:bx + 0x1320], 0
    TRR 0x8b, ax, si
    pop si
    pop bp
    retf
L_004e:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0x2420], -1
    je short L_007c
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:bx + 0x2420]
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_007c:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x2420], 0xffff
    pop si
    pop bp
    retf
L_008f:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x14
    push si
    push di
    mov si, word [bp + 6]
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0xc]
    mov word [bp - 4], ax
    mov word [bp - 6], dx
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x1322]
    mov dx, word [es:bx + 0x1320]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0xef4   ; [reloc]
    mov es, cx
    cmp ax, word [es:bx + 0xaa2]
    jb short L_00dd
    jne short L_00d4
    cmp dx, word [es:bx + 0xaa0]
    jb short L_00dd
L_00d4:
    mov dx, word [bp + 0xe]
    mov ax, word [bp + 0xc]
    jmp near L_046c
L_00dd:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov dx, word [bp + 0xe]
    mov cx, word [bp + 0xc]
    mov es, ax
    add cx, word [es:bx + 0x1320]
    adc dx, word [es:bx + 0x1322]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    cmp dx, word [es:bx + 0xaa2]
    jb short L_013f
    ja short L_0111
    cmp cx, word [es:bx + 0xaa0]
    jbe short L_013f
L_0111:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0xaa2]
    mov dx, word [es:bx + 0xaa0]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0xef4   ; [reloc]
    mov es, cx
    sub dx, word [es:bx + 0x1320]
    sbb ax, word [es:bx + 0x1322]
    mov word [bp + 0xe], ax
    mov word [bp + 0xc], dx
L_013f:
    mov ax, word [bp + 0xe]
    mov dx, word [bp + 0xc]
    mov word [bp - 0xc], ax
    mov word [bp - 0xe], dx
    TRR 0x0b, si, si
    je short L_0152
    jmp near L_039d
L_0152:
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:0x1322]
    mov dx, word [es:0x1320]
    cmp ax, word [0x2a51]
    jbe short L_0169
    jmp near L_0236
L_0169:
    jb short L_0174
    cmp dx, word [0x2a4f]
    jb short L_0174
    jmp near L_0236
L_0174:
    mov ax, 0xef4   ; [reloc]
    mov dx, word [0x2a51]
    mov bx, word [0x2a4f]
    mov es, ax
    sub bx, word [es:0x1320]
    sbb dx, word [es:0x1322]
    cmp dx, word [bp - 0xc]
    jb short L_01a5
    ja short L_0197
    cmp bx, word [bp - 0xe]
    jbe short L_01a5
L_0197:
    mov ax, word [bp - 0xc]
    mov dx, word [bp - 0xe]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    jmp short L_01c2
L_01a5:
    mov ax, 0xef4   ; [reloc]
    mov dx, word [0x2a51]
    mov bx, word [0x2a4f]
    mov es, ax
    sub bx, word [es:0x1320]
    sbb dx, word [es:0x1322]
    mov word [bp - 8], dx
    mov word [bp - 0xa], bx
L_01c2:
    push word [bp - 8]
    push word [bp - 0xa]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:bx + 0x1322]
    push word [es:bx + 0x1320]
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    call 0x0000:0x032f   ; [reloc]
    add sp, 0xc
    mov ax, 0xef4   ; [reloc]
    mov dx, word [bp - 8]
    mov bx, word [bp - 0xa]
    mov es, ax
    add word [es:0x1320], bx
    adc word [es:0x1322], dx
    mov ax, word [bp - 8]
    mov dx, word [bp - 0xa]
    sub word [bp - 0xe], dx
    sbb word [bp - 0xc], ax
    mov dx, word [bp - 8]
    mov ax, word [bp - 0xa]
    mov cl, 4
    call 0x0000:0x0ab3   ; [reloc]
    add ax, word [bp + 0xa]
    mov dx, word [bp - 0xa]
    and dx, 0xf
    mov bx, word [bp + 8]
    TRR 0x03, bx, dx
    mov word [bp + 0xa], ax
    mov word [bp + 8], bx
L_0236:
    mov ax, word [bp - 0xe]
    or ax, word [bp - 0xc]
    jne short L_0241
    jmp near L_033f
L_0241:
    mov ax, word [0x2a51]
    mov dx, word [0x2a4f]
    add dx, word [0x2a53]
    adc ax, word [0x2a55]
    mov bx, 0xef4   ; [reloc]
    mov es, bx
    cmp ax, word [es:0x1322]
    jae short L_025f
    jmp near L_033f
L_025f:
    ja short L_026b
    cmp dx, word [es:0x1320]
    ja short L_026b
    jmp near L_033f
L_026b:
    mov ax, word [0x2a51]
    mov dx, word [0x2a4f]
    add dx, word [0x2a53]
    adc ax, word [0x2a55]
    mov bx, 0xef4   ; [reloc]
    mov es, bx
    sub dx, word [es:0x1320]
    sbb ax, word [es:0x1322]
    cmp ax, word [bp - 0xc]
    jb short L_02a3
    ja short L_0295
    cmp dx, word [bp - 0xe]
    jbe short L_02a3
L_0295:
    mov ax, word [bp - 0xc]
    mov dx, word [bp - 0xe]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
    jmp short L_02c7
L_02a3:
    mov ax, word [0x2a51]
    mov dx, word [0x2a4f]
    add dx, word [0x2a53]
    adc ax, word [0x2a55]
    mov bx, 0xef4   ; [reloc]
    mov es, bx
    sub dx, word [es:0x1320]
    sbb ax, word [es:0x1322]
    mov word [bp - 8], ax
    mov word [bp - 0xa], dx
L_02c7:
    push word [bp - 8]
    push word [bp - 0xa]
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:0x1322]
    mov dx, word [es:0x1320]
    sub dx, word [0x2a4f]
    sbb ax, word [0x2a51]
    push ax
    push dx
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    push dx
    push ax
    call 0x0000:0x05c5   ; [reloc]
    add sp, 0xc
    mov ax, 0xef4   ; [reloc]
    mov dx, word [bp - 8]
    mov bx, word [bp - 0xa]
    mov es, ax
    add word [es:0x1320], bx
    adc word [es:0x1322], dx
    mov ax, word [bp - 8]
    mov dx, word [bp - 0xa]
    sub word [bp - 0xe], dx
    sbb word [bp - 0xc], ax
    mov dx, word [bp - 8]
    mov ax, word [bp - 0xa]
    mov cl, 4
    call 0x0000:0x0ab3   ; [reloc]
    add ax, word [bp + 0xa]
    mov dx, word [bp - 0xa]
    and dx, 0xf
    mov bx, word [bp + 8]
    TRR 0x03, bx, dx
    mov word [bp + 0xa], ax
    mov word [bp + 8], bx
L_033f:
    mov ax, word [0x2a51]
    mov dx, word [0x2a4f]
    add dx, word [0x2a53]
    adc ax, word [0x2a55]
    mov bx, 0xef4   ; [reloc]
    mov es, bx
    cmp ax, word [es:0x1322]
    ja short L_0386
    jne short L_0363
    cmp dx, word [es:0x1320]
    ja short L_0386
L_0363:
    push 0
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:0x1322]
    push word [es:0x1320]
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:0x2420]
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
L_0386:
    mov ax, word [bp - 0xe]
    or ax, word [bp - 0xc]
    jne short L_039d
    mov dx, word [bp - 4]
    mov ax, word [bp - 6]
    sub ax, word [bp + 0xc]
    sbb dx, word [bp + 0xe]
    jmp near L_046c
L_039d:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:bx + 0x2420]
    mov word [bp - 2], ax
    mov ax, word [bp + 0xa]
    mov dx, word [bp + 8]
    mov word [bp - 0x12], ax
    mov word [bp - 0x14], dx
    jmp near L_044c
L_03bd:
    cmp word [bp - 0xc], 0
    jb short L_03d1
    ja short L_03cc
    cmp word [bp - 0xe], 0xc000
    jbe short L_03d1
L_03cc:
    mov ax, 0xc000
    jmp short L_03d4
L_03d1:
    mov ax, word [bp - 0xe]
L_03d4:
    mov word [bp - 0x10], ax
    push word [bp - 0x10]
    push word [bp - 0x12]
    push word [bp - 0x14]
    push word [bp - 2]
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    TRR 0x8b, di, ax
    cmp di, word [bp - 0x10]
    je short L_0419
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push ds
    push 0x45a3
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
    call 0x12a6:0x0057   ; [reloc]
    jmp short L_0460
L_0419:
    sub word [bp - 0xe], di
    sbb word [bp - 0xc], 0
    mov ax, word [bp - 0x14]
    TRR 0x03, ax, di
    push word [bp - 0x12]
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 0x12], dx
    mov word [bp - 0x14], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    add word [es:bx + 0x1320], di
    adc word [es:bx + 0x1322], 0
L_044c:
    cmp word [bp - 0xc], 0
    jbe short L_0455
    jmp near L_03bd
L_0455:
    jne short L_0460
    cmp word [bp - 0xe], 0
    jbe short L_0460
    jmp near L_03bd
L_0460:
    mov dx, word [bp - 4]
    mov ax, word [bp - 6]
    sub ax, word [bp + 0xc]
    sbb dx, word [bp + 0xe]
L_046c:
    pop di
    pop si
    leave
    retf
L_0470:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    push 0x440
    push -1
    push 0xef4   ; [reloc]
    push 0x2420
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push 0x220
    push 0
    push 0xef4   ; [reloc]
    push 0x880
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    jmp short L_051b
L_04a2:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    nop
    push cs
    call L_0b70
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jl short L_04de
    push di
    call 0x0000:0x238b   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    jmp short L_04e8
L_04de:
    mov word [bp - 2], 0
    mov word [bp - 4], 0
L_04e8:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov dx, word [bp - 2]
    mov cx, word [bp - 4]
    mov es, ax
    mov word [es:bx + 0xaa2], dx
    mov word [es:bx + 0xaa0], cx
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x1322], 0
    mov word [es:bx + 0x1320], 0
    inc si
L_051b:
    cmp si, 0x220
    jl short L_04a2
    call 0x0000:0x02c9   ; [reloc]
    mov word [0x2a51], dx
    mov word [0x2a4f], ax
    call 0x0000:0x04b3   ; [reloc]
    mov word [0x2a55], dx
    mov word [0x2a53], ax
    mov ax, word [0x2a4f]
    or ax, word [0x2a51]
    je short L_05af
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:0xaa2]
    mov dx, word [es:0xaa0]
    cmp ax, word [0x2a51]
    ja short L_058a
    jb short L_055e
    cmp dx, word [0x2a4f]
    jae short L_058a
L_055e:
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:0xaa2]
    push word [es:0xaa0]
    call 0x0000:0x0472   ; [reloc]
    add sp, 4
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:0xaa2]
    mov dx, word [es:0xaa0]
    mov word [0x2a51], ax
    mov word [0x2a4f], dx
L_058a:
    push word [0x2a51]
    push word [0x2a4f]
    push 0
    push 0
    push 0
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:2]
    push word [es:0]
    nop
    push cs
    call L_0ba8
    add sp, 0xe
L_05af:
    mov ax, word [0x2a53]
    or ax, word [0x2a55]
    jne short L_05bb
    jmp near L_0656
L_05bb:
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:0xaa2]
    mov dx, word [es:0xaa0]
    cmp ax, word [0x2a51]
    jae short L_05d2
    jmp near L_0656
L_05d2:
    ja short L_05da
    cmp dx, word [0x2a4f]
    jbe short L_0656
L_05da:
    mov ax, word [0x2a51]
    mov dx, word [0x2a4f]
    add dx, word [0x2a53]
    adc ax, word [0x2a55]
    mov bx, 0xef4   ; [reloc]
    mov es, bx
    cmp ax, word [es:0xaa2]
    jb short L_062b
    ja short L_05fe
    cmp dx, word [es:0xaa0]
    jbe short L_062b
L_05fe:
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov ax, word [es:0xaa2]
    mov dx, word [es:0xaa0]
    sub dx, word [0x2a4f]
    sbb ax, word [0x2a51]
    mov word [0x2a55], ax
    mov word [0x2a53], dx
    push word [0x2a55]
    push word [0x2a53]
    call 0x0000:0x06c4   ; [reloc]
    add sp, 4
L_062b:
    push word [0x2a55]
    push word [0x2a53]
    push 1
    push word [0x2a51]
    push word [0x2a4f]
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:2]
    push word [es:0]
    nop
    push cs
    call L_0ba8
    add sp, 0xe
    jmp short L_0677
L_0656:
    mov ax, word [0x2a53]
    or ax, word [0x2a55]
    je short L_066b
    push 0
    push 0
    call 0x0000:0x06c4   ; [reloc]
    add sp, 4
L_066b:
    mov word [0x2a55], 0
    mov word [0x2a53], 0
L_0677:
    pop di
    pop si
    leave
    retf
L_067b:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x0b, si, si
    jne short L_06c3
    mov ax, word [0x2a55]
    mov dx, word [0x2a53]
    add dx, word [0x2a4f]
    adc ax, word [0x2a51]
    cmp ax, word [bp + 0xa]
    ja short L_06e1
    jne short L_06a1
    cmp dx, word [bp + 8]
    ja short L_06e1
L_06a1:
    push 0
    push word [bp + 0xa]
    push word [bp + 8]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:bx + 0x2420]
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
    jmp short L_06e1
    db 0xeb,0x1e
L_06c3:
    push 0
    push word [bp + 0xa]
    push word [bp + 8]
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    push word [es:bx + 0x2420]
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
L_06e1:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov dx, word [bp + 0xa]
    mov cx, word [bp + 8]
    mov es, ax
    mov word [es:bx + 0x1322], dx
    mov word [es:bx + 0x1320], cx
    pop si
    pop bp
    retf
L_06fe:
    push bp
    TRR 0x8b, bp, sp
    mov bx, word [bp + 6]
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov dx, word [es:bx + 0x1322]
    mov ax, word [es:bx + 0x1320]
    pop bp
    retf
L_0718:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    cmp ax, word [0x2a59]
    jne short L_072d
    cmp dx, word [0x2a57]
    je short L_0758
L_072d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x61b0], 0
    je short L_074a
    push word [bp + 8]
    push word [bp + 6]
    call 0x13a6:0x0039   ; [reloc]
    add sp, 4
    jmp short L_0758
L_074a:
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x172e   ; [reloc]
    add sp, 4
L_0758:
    pop bp
    retf
L_075a:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    cmp word [bp + 8], 0
    jne short L_0795
    cmp word [bp + 6], 0xfa0f
    jne short L_0795
    mov ax, word [0x2a57]
    or ax, word [0x2a59]
    jne short L_078b
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x1842   ; [reloc]
    add sp, 4
    mov word [0x2a59], dx
    mov word [0x2a57], ax
L_078b:
    mov dx, word [0x2a59]
    mov ax, word [0x2a57]
    jmp near L_0820
L_0795:
    push 0
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_07b1
    push 0x1c
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_07b1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x61b0], 0
    je short L_07d4
    push word [bp + 8]
    push word [bp + 6]
    call 0x13a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_07e8
L_07d4:
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x1842   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
L_07e8:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_080a
    push word [bp + 8]
    push word [bp + 6]
    nop
    push cs
    call L_12dc
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_080a
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_0820
L_080a:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    je short L_07b1
    push word [bp - 2]
    push word [bp - 4]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
L_0820:
    leave
    retf
L_0822:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_0840
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_075a
    add sp, 4
    jmp near L_08cf
L_0840:
    push 0
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    jne short L_085c
    push 0x13
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_085c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x61b0], 0
    je short L_0885
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x13a6:0x002f   ; [reloc]
    add sp, 8
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_089f
L_0885:
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x19a6   ; [reloc]
    add sp, 8
    mov word [bp - 2], dx
    mov word [bp - 4], ax
L_089f:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_08c1
    push word [bp + 0xc]
    push word [bp + 0xa]
    nop
    push cs
    call L_12dc
    add sp, 4
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_08c1
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_08cf
L_08c1:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    je short L_085c
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
L_08cf:
    leave
    retf
L_08d1:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push 0
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_08f3
    push 0x1c
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_08f3:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x61b0], 0
    je short L_0916
    push word [bp + 8]
    push word [bp + 6]
    call 0x13a6:0x002a   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_092a
L_0916:
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x1842   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
L_092a:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_0943
    nop
    push cs
    call L_1196
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0943
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp short L_0951
L_0943:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    je short L_08f3
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
L_0951:
    leave
    retf
L_0953:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xce
    mov al, byte [0x2a7b]
    inc al
    and al, 7
    mov byte [0x2a7b], al
    lea ax, [bp + 0xa]
    mov word [bp - 2], ss
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    push word [bp + 8]
    push word [bp + 6]
    push ss
    lea ax, [bp - 0xce]
    push ax
    call 0x0000:0x2ca1   ; [reloc]
    add sp, 0xc
    mov word [bp - 6], ax
    push ss
    lea ax, [bp - 0xce]
    push ax
    mov ax, word [bp - 6]
    inc ax
    cwd
    push dx
    push ax
    mov al, byte [0x2a7b]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x2a5d]
    push word [bx + 0x2a5b]
    push cs
    call L_0822
    add sp, 8
    push dx
    push ax
    call 0x0000:0x2d31   ; [reloc]
    add sp, 8
    mov bl, byte [0x2a7b]
    mov bh, 0
    shl bx, 2
    mov word [bx + 0x2a5d], dx
    mov word [bx + 0x2a5b], ax
    mov al, byte [0x2a7b]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov dx, word [bx + 0x2a5d]
    mov ax, word [bx + 0x2a5b]
    leave
    retf
L_09df:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    lea ax, [bp + 0xe]
    mov word [bp - 2], ss
    mov word [bp - 4], ax
    push word [bp - 2]
    push word [bp - 4]
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2ca1   ; [reloc]
    add sp, 0xc
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    leave
    retf
L_0a10:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov byte [bp - 1], 0
    jmp short L_0a62
L_0a1c:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov ax, word [bx + 0x2a5b]
    or ax, word [bx + 0x2a5d]
    je short L_0a49
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    push word [bx + 0x2a5d]
    push word [bx + 0x2a5b]
    push cs
    call L_0718
    add sp, 4
L_0a49:
    mov al, byte [bp - 1]
    mov ah, 0
    shl ax, 2
    TRR 0x8b, bx, ax
    mov word [bx + 0x2a5d], 0
    mov word [bx + 0x2a5b], 0
    inc byte [bp - 1]
L_0a62:
    cmp byte [bp - 1], 8
    jb short L_0a1c
    leave
    retf
L_0a6a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push 0x220
    push 0
    push 0xef4   ; [reloc]
    push 0x880
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    TRR 0x33, si, si
    jmp short L_0a9e
L_0a85:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov word [es:bx + 0xaa2], 0x7fff
    mov word [es:bx + 0xaa0], 0xffff
    inc si
L_0a9e:
    cmp si, 0x220
    jl short L_0a85
    pop si
    pop bp
    retf
L_0aa7:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov si, word [bp + 6]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0xaa2], 0x7fff
    jne short L_0b0e
    cmp word [es:bx + 0xaa0], -1
    jne short L_0b0e
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    nop
    push cs
    call L_0b70
    add sp, 4
    TRR 0x8b, di, ax
    push di
    call 0x0000:0x238b   ; [reloc]
    add sp, 2
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0xef4   ; [reloc]
    mov es, cx
    mov word [es:bx + 0xaa2], dx
    mov word [es:bx + 0xaa0], ax
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_0b0e:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    mov dx, word [es:bx + 0xaa2]
    mov ax, word [es:bx + 0xaa0]
    pop di
    pop si
    pop bp
    retf
L_0b26:
    push bp
    TRR 0x8b, bp, sp
    call 0x0000:0x06f8   ; [reloc]
    mov ah, 0
    imul word [bp + 6]
    shr ax, 8
    pop bp
    retf
L_0b38:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
L_0b3d:
    call 0x0000:0x0776   ; [reloc]
    push 0
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x2270   ; [reloc]
    add sp, 6
    TRR 0x8b, di, ax
    call 0x0000:0x07e7   ; [reloc]
    TRR 0x8b, si, ax
    cmp di, -1
    jne short L_0b6a
    cmp si, 0x20
    je short L_0b3d
    cmp si, 0x37
    je short L_0b3d
L_0b6a:
    TRR 0x8b, ax, di
    pop di
    pop si
    pop bp
    retf
L_0b70:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
L_0b75:
    call 0x0000:0x0776   ; [reloc]
    push 0x41
    push word [bp + 8]
    push word [bp + 6]
    call 0x0000:0x26f8   ; [reloc]
    add sp, 6
    TRR 0x8b, di, ax
    call 0x0000:0x07e7   ; [reloc]
    TRR 0x8b, si, ax
    cmp di, -1
    jne short L_0ba2
    cmp si, 0x20
    je short L_0b75
    cmp si, 0x37
    je short L_0b75
L_0ba2:
    TRR 0x8b, ax, di
    pop di
    pop si
    pop bp
    retf
L_0ba8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xc
    push si
    push di
    push word [bp + 8]
    push word [bp + 6]
    push cs
    call L_0b70
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_0bc6
    jmp near L_0cf4
L_0bc6:
    push di
    call 0x0000:0x238b   ; [reloc]
    add sp, 2
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    je short L_0c00
    push 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push di
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    sub dx, word [bp + 0xa]
    sbb ax, word [bp + 0xc]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
L_0c00:
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    cmp ax, word [bp + 0x12]
    jb short L_0c1e
    ja short L_0c12
    cmp dx, word [bp + 0x10]
    jbe short L_0c1e
L_0c12:
    mov ax, word [bp + 0x12]
    mov dx, word [bp + 0x10]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
L_0c1e:
    cmp word [bp - 6], 0
    jl short L_0c41
    jg short L_0c2d
    cmp word [bp - 8], 0xc000
    jbe short L_0c41
L_0c2d:
    push 0
    push 0xc000
    push cs
    call L_075a
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_0c54
L_0c41:
    push word [bp - 6]
    push word [bp - 8]
    push cs
    call L_075a
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
L_0c54:
    mov word [bp - 0xa], 0
    mov word [bp - 0xc], 0
    jmp short L_0cd6
L_0c60:
    cmp word [bp - 6], 0
    jl short L_0c74
    jg short L_0c6f
    cmp word [bp - 8], 0xc000
    jbe short L_0c74
L_0c6f:
    mov si, 0xc000
    jmp short L_0c77
L_0c74:
    mov si, word [bp - 8]
L_0c77:
    push si
    push word [bp - 2]
    push word [bp - 4]
    push di
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    TRR 0x8b, si, ax
    TRR 0x0b, si, si
    je short L_0cde
    cmp si, -1
    je short L_0cde
    cmp byte [bp + 0xe], 0
    je short L_0cb1
    push 0
    push si
    push word [bp - 2]
    push word [bp - 4]
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x0000:0x0632   ; [reloc]
    add sp, 0xc
    jmp short L_0cc8
L_0cb1:
    push 0
    push si
    push word [bp - 2]
    push word [bp - 4]
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x0000:0x03c2   ; [reloc]
    add sp, 0xc
L_0cc8:
    add word [bp - 0xc], si
    adc word [bp - 0xa], 0
    sub word [bp - 8], si
    sbb word [bp - 6], 0
L_0cd6:
    mov ax, word [bp - 8]
    or ax, word [bp - 6]
    jne short L_0c60
L_0cde:
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_0718
    add sp, 4
L_0cf4:
    pop di
    pop si
    leave
    retf
L_0cf8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    push word [bp + 8]
    push word [bp + 6]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
    les bx, [bp + 6]
    cmp byte [es:bx], 0
    je short L_0d24
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_0e99
L_0d24:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x47f8]
    push word [es:0x47f6]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    cmp dx, word [bp + 8]
    jne short L_0d48
    cmp ax, word [bp + 6]
    jne short L_0d48
    jmp near L_0e0a
L_0d48:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xf]
    mov dx, word [es:bx + 0xd]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    je short L_0d83
    les bx, [bp - 4]
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    mov word [es:bx + 0xf], ax
    mov word [es:bx + 0xd], dx
L_0d83:
    mov ax, word [bp - 8]
    or ax, word [bp - 6]
    je short L_0d9e
    les bx, [bp - 8]
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    mov word [es:bx + 0xb], ax
    mov word [es:bx + 9], dx
    jmp short L_0db3
L_0d9e:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov bx, word [bp - 4]
    mov es, ax
    mov word [es:0x47fc], dx
    mov word [es:0x47fa], bx
L_0db3:
    les bx, [bp + 6]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x47f8]
    mov dx, word [es:0x47f6]
    pop es
    mov word [es:bx + 0xf], ax
    mov word [es:bx + 0xd], dx
    les bx, [bp + 6]
    mov word [es:bx + 0xb], 0
    mov word [es:bx + 9], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x47f6]
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [es:bx + 0xb], ax
    mov word [es:bx + 9], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp + 8]
    mov bx, word [bp + 6]
    mov es, ax
    mov word [es:0x47f8], dx
    mov word [es:0x47f6], bx
L_0e0a:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    jne short L_0e8e
    les bx, [bp + 6]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push cs
    call L_08d1
    add sp, 4
    les bx, [bp + 6]
    mov word [es:bx + 0x13], dx
    mov word [es:bx + 0x11], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    jne short L_0e4b
    push 0x47
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0e4b:
    les bx, [bp + 6]
    push word [es:bx + 3]
    push word [es:bx + 1]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    push cs
    call L_067b
    add sp, 6
    les bx, [bp + 6]
    push word [es:bx + 7]
    push word [es:bx + 5]
    les bx, [bp + 6]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    push cs
    call L_008f
    add sp, 0xa
L_0e8e:
    les bx, [bp + 6]
    mov dx, word [es:bx + 0x13]
    mov ax, word [es:bx + 0x11]
L_0e99:
    leave
    retf
L_0e9b:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xe
    push word [bp + 8]
    push word [bp + 6]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp + 8], dx
    mov word [bp + 6], ax
    les bx, [bp + 6]
    cmp byte [es:bx], 0
    je short L_0ec7
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_10aa
L_0ec7:
    les bx, [bp + 6]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push cs
    call L_08d1
    add sp, 4
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    mov ax, word [bp - 0xc]
    or ax, word [bp - 0xa]
    jne short L_0eee
    TRR 0x33, dx, dx
    TRR 0x33, ax, ax
    jmp near L_10aa
L_0eee:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_0f22
    les bx, [bp + 6]
    push word [es:bx + 5]
    les bx, [bp + 6]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0xd], 1
    jmp near L_0fb5
L_0f22:
    les bx, [bp + 6]
    push word [es:bx + 3]
    push word [es:bx + 1]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    push cs
    call L_067b
    add sp, 6
    les bx, [bp + 6]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push word [bp - 0xa]
    push word [bp - 0xc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    push cs
    call L_008f
    add sp, 0xa
    les bx, [bp + 6]
    push word [es:bx + 7]
    push word [es:bx + 5]
    call 0x13a6:0x002a   ; [reloc]
    add sp, 4
    les bx, [bp + 6]
    mov word [es:bx + 0x13], dx
    mov word [es:bx + 0x11], ax
    les bx, [bp + 6]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_0fb1
    les bx, [bp + 6]
    push word [es:bx + 5]
    push word [bp - 0xa]
    push word [bp - 0xc]
    les bx, [bp + 6]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    mov byte [bp - 0xd], 1
    jmp short L_0fb5
L_0fb1:
    mov byte [bp - 0xd], 0
L_0fb5:
    cmp byte [bp - 0xd], 0
    jne short L_0fbe
    jmp near L_10a4
L_0fbe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x47f8]
    push word [es:0x47f6]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    cmp dx, word [bp + 8]
    jne short L_0fe2
    cmp ax, word [bp + 6]
    jne short L_0fe2
    jmp near L_10a4
L_0fe2:
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xf]
    mov dx, word [es:bx + 0xd]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    les bx, [bp + 6]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    je short L_101d
    les bx, [bp - 4]
    mov ax, word [bp - 6]
    mov dx, word [bp - 8]
    mov word [es:bx + 0xf], ax
    mov word [es:bx + 0xd], dx
L_101d:
    mov ax, word [bp - 8]
    or ax, word [bp - 6]
    je short L_1038
    les bx, [bp - 8]
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    mov word [es:bx + 0xb], ax
    mov word [es:bx + 9], dx
    jmp short L_104d
L_1038:
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 2]
    mov bx, word [bp - 4]
    mov es, ax
    mov word [es:0x47fc], dx
    mov word [es:0x47fa], bx
L_104d:
    les bx, [bp + 6]
    mov ax, 0x1410   ; [reloc]
    push es
    mov es, ax
    mov ax, word [es:0x47f8]
    mov dx, word [es:0x47f6]
    pop es
    mov word [es:bx + 0xf], ax
    mov word [es:bx + 0xd], dx
    les bx, [bp + 6]
    mov word [es:bx + 0xb], 0
    mov word [es:bx + 9], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x47f6]
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [es:bx + 0xb], ax
    mov word [es:bx + 9], dx
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp + 8]
    mov bx, word [bp + 6]
    mov es, ax
    mov word [es:0x47f8], dx
    mov word [es:0x47f6], bx
L_10a4:
    mov dx, word [bp - 0xa]
    mov ax, word [bp - 0xc]
L_10aa:
    leave
    retf
L_10ac:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_10c2
    push 0xb
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_10c2:
    les bx, [bp + 6]
    cmp byte [es:bx], 0
    je short L_1116
    TRR 0x33, si, si
    jmp short L_10f3
L_10cf:
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_10e1
    push 0xb
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_10e1:
    inc si
    les bx, [bp + 6]
    mov ax, word [es:bx + 3]
    mov dx, word [es:bx + 1]
    mov word [bp + 8], ax
    mov word [bp + 6], dx
L_10f3:
    mov al, byte [bp + 0xa]
    mov ah, 0
    TRR 0x3b, ax, si
    ja short L_10cf
    mov ax, word [bp + 6]
    or ax, word [bp + 8]
    jne short L_110e
    push 0xb
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_110e:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp short L_1130
L_1116:
    mov al, byte [bp + 0xa]
    mov ah, 0
    mov dx, 0x15
    imul dx
    mov dx, word [bp + 6]
    TRR 0x03, dx, ax
    push word [bp + 8]
    push dx
    push cs
    call L_0cf8
    add sp, 4
L_1130:
    pop si
    pop bp
    retf
L_1133:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, 0xffff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x47fc]
    mov dx, word [es:0x47fa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_1181
L_1153:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_1170
    les bx, [bp - 4]
    cmp word [es:bx + 0x13], si
    jae short L_1170
    les bx, [bp - 4]
    mov si, word [es:bx + 0x13]
L_1170:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_1181:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_1153
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x9266], si
    pop si
    leave
    retf
L_1196:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push 0
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_11b0
    mov al, 1
    jmp near L_1251
L_11b0:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x47fc]
    mov dx, word [es:0x47fa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_1220
L_11c6:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_120f
    les bx, [bp - 4]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    push cs
    call L_0718
    add sp, 4
    les bx, [bp - 4]
    mov si, word [es:bx + 0x13]
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9266], si
    jne short L_120b
    push cs
    call L_1133
L_120b:
    mov al, 1
    jmp short L_1251
L_120f:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_1220:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_11c6
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_123a
    mov al, 1
    jmp short L_1251
L_123a:
    cmp byte [0x2a4e], 0
    je short L_1245
    mov al, 0
    jmp short L_1251
L_1245:
    push 0x15
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
    mov al, 1
L_1251:
    pop si
    leave
    retf
L_1254:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x47fc]
    mov dx, word [es:0x47fa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_12d1
L_127b:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_12c0
    les bx, [bp - 4]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    push cs
    call L_0718
    add sp, 4
    les bx, [bp - 4]
    mov si, word [es:bx + 0x13]
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9266], si
    jne short L_12c0
    push cs
    call L_1133
L_12c0:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_12d1:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_127b
    pop si
    leave
    retf
L_12dc:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    push 0
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_12f7
    mov al, 1
    jmp near L_14ba
L_12f7:
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    add ax, strict word 0x13
    adc dx, 0
    mov cl, 4
    call 0x0000:0x0a93   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    add ax, word [es:0x9266]
    adc dx, 0
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    cmp word [bp - 0xa], 1
    jb short L_1330
    jne short L_132b
    cmp word [bp - 0xc], 0
    jb short L_1330
L_132b:
    mov di, 0xffff
    jmp short L_1333
L_1330:
    mov di, word [bp - 0xc]
L_1333:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7a2]
    or ax, word [es:0x7a4]
    je short L_135a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7a4]
    TRR 0x33, dx, dx
    cmp dx, word [bp - 0xa]
    jb short L_1381
    jne short L_135a
    cmp ax, word [bp - 0xc]
    jb short L_1381
L_135a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x79e]
    or ax, word [es:0x7a0]
    je short L_138b
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7a4]
    TRR 0x33, dx, dx
    cmp dx, word [bp - 0xa]
    ja short L_138b
    jb short L_1381
    cmp ax, word [bp - 0xc]
    jae short L_138b
L_1381:
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
L_138b:
    mov word [bp - 8], 0xffff
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x9266], 0xffff
    mov si, 0xffff
    mov byte [bp - 5], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x47fc]
    mov dx, word [es:0x47fa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp near L_144a
L_13ba:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_1439
    les bx, [bp - 4]
    cmp word [es:bx + 0x13], di
    jae short L_13f7
    les bx, [bp - 4]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    push cs
    call L_0718
    add sp, 4
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    mov byte [bp - 5], 1
    jmp short L_1439
L_13f7:
    les bx, [bp - 4]
    cmp word [es:bx + 0x13], si
    jae short L_1416
    mov word [bp - 8], si
    les bx, [bp - 4]
    mov si, word [es:bx + 0x13]
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    mov word [bp - 0xe], ax
    mov word [bp - 0x10], dx
L_1416:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x13]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    cmp ax, word [es:0x9266]
    jae short L_1439
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x13]
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x9266], ax
L_1439:
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_144a:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    je short L_1455
    jmp near L_13ba
L_1455:
    mov al, byte [bp - 5]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_14b8
    cmp si, -1
    jne short L_148a
    push 1
    call 0x12f8:0x0039   ; [reloc]
    add sp, 2
    TRR 0x0a, al, al
    je short L_1475
    mov al, 1
    jmp short L_14ba
L_1475:
    cmp byte [0x2a4e], 0
    je short L_1480
    mov al, 0
    jmp short L_14ba
L_1480:
    push 0x14
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_148a:
    les bx, [bp - 0x10]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    push cs
    call L_0718
    add sp, 4
    les bx, [bp - 0x10]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    mov ax, 0x1410   ; [reloc]
    mov dx, word [bp - 8]
    mov es, ax
    mov word [es:0x9266], dx
L_14b8:
    mov al, 1
L_14ba:
    pop di
    pop si
    leave
    retf
