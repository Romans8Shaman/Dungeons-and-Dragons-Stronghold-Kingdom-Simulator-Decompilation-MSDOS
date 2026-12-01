; reconstructed from STRONG.EXE flat seg 5ed7 (30021 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x90b6], 0xd93
    jae short L_002a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x90ba]
    mov dx, word [es:0x90b8]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_0034
L_002a:
    push 0x24
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0034:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc word [es:0x90b6]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x90b8]
    add ax, strict word 0x15
    push word [es:0x90ba]
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90ba], dx
    mov word [es:0x90b8], ax
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    les bx, [bp - 4]
    mov word [es:bx + 0xb], 0
    mov word [es:bx + 9], 0
    les bx, [bp - 4]
    mov word [es:bx + 0xf], 0
    mov word [es:bx + 0xd], 0
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_009b:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dde], ax
    pop ax
    mov word [es:bx + 0x4ddc], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4de2], ax
    pop ax
    mov word [es:bx + 0x4de0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4de6], ax
    pop ax
    mov word [es:bx + 0x4de4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dea], ax
    pop ax
    mov word [es:bx + 0x4de8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dee], ax
    pop ax
    mov word [es:bx + 0x4dec], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4df2], ax
    pop ax
    mov word [es:bx + 0x4df0], ax
    pop si
    pop bp
    retf
L_01c5:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    push si
    push cs
    call L_009b
    add sp, 2
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423e], ax
    pop ax
    mov word [es:bx + 0x423c], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4242], ax
    pop ax
    mov word [es:bx + 0x4240], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4246], ax
    pop ax
    mov word [es:bx + 0x4244], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x424a], ax
    pop ax
    mov word [es:bx + 0x4248], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x424e], ax
    pop ax
    mov word [es:bx + 0x424c], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4252], ax
    pop ax
    mov word [es:bx + 0x4250], ax
    pop si
    pop bp
    retf
L_02f7:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0xa
    push si
    push di
    call 0x1398:0x0020   ; [reloc]
    push 1
    push 0x1d0f
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90be], dx
    mov word [es:0x90bc], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x90be]
    mov dx, word [es:0x90bc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x90ba], ax
    mov word [es:0x90b8], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x90b6], 0
    call 0x1322:0x0048   ; [reloc]
    call 0x1337:0x0052   ; [reloc]
    push 0
    push 0xba0
    push 0x95d   ; [reloc]
    push 0x4dd0
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    push 0
    push 0xba0
    push 0x95d   ; [reloc]
    push 0x4230
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    push 0
    push 0x2e8
    push 0x95d   ; [reloc]
    push 0x3f48
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x4800], 0
    mov word [es:0x47fe], 0
    cmp byte [bp + 6], 0
    je short L_03bb
    push ds
    push 0x747e
    call 0x1337:0x0061   ; [reloc]
    add sp, 4
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x90b4], ax
    jmp near L_0445
L_03bb:
    push ds
    push 0x747e
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov word [es:0x90b4], ax
    push 4
    push 0x1410   ; [reloc]
    push 0x47fe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4800]
    push word [es:0x47fe]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
    push 1
    push 0x1d0f
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90be]
    push word [es:0x90bc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x134c:0x0052   ; [reloc]
    add sp, 0xa
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_0445:
    cmp byte [bp + 6], 0
    je short L_0474
    push 4
    push ds
    push 0x7489
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    add word [es:0x47fe], 4
    adc word [es:0x4800], 0
L_0474:
    cmp byte [bp + 6], 0
    jne short L_047d
    jmp near L_0578
L_047d:
    push 0
    push 0
    push 0x81
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0xf
    push 0xa
    push 0
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ba0], dx
    mov word [es:0x8b9e], ax
    push 0x1b
    push 0x5d
    push 0xb
    push 0x4d
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ba4], dx
    mov word [es:0x8ba2], ax
    push 0x3e
    push 0x6d
    push 0x37
    push 0x60
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ba8], dx
    mov word [es:0x8ba6], ax
    push 0x20
    push 0xab
    push 0x16
    push 0x9f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8bac], dx
    mov word [es:0x8baa], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_05c0
L_0578:
    push cs
    call L_0000
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ba0], dx
    mov word [es:0x8b9e], ax
    push cs
    call L_0000
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ba4], dx
    mov word [es:0x8ba2], ax
    push cs
    call L_0000
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8ba8], dx
    mov word [es:0x8ba6], ax
    push cs
    call L_0000
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8bac], dx
    mov word [es:0x8baa], ax
L_05c0:
    cmp byte [bp + 6], 0
    je short L_05d6
    push 1
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_05d6:
    mov word [bp - 2], 0
    mov word [bp - 6], 1
    jmp near L_0668
L_05e3:
    mov word [bp - 4], 1
    jmp short L_065d
L_05ea:
    cmp byte [bp + 6], 0
    je short L_063d
    mov ax, word [bp - 6]
    add ax, strict word 0x2a
    push ax
    mov ax, word [bp - 4]
    add ax, strict word 0x32
    push ax
    push word [bp - 6]
    push word [bp - 4]
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x762d], dx
    mov word [es:bx - 0x762f], ax
    inc word [bp - 2]
    jmp short L_0659
L_063d:
    push cs
    call L_0000
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x762d], dx
    mov word [es:bx - 0x762f], ax
    inc word [bp - 2]
L_0659:
    add word [bp - 4], 0x34
L_065d:
    cmp word [bp - 4], 0x9d
    jle short L_05ea
    add word [bp - 6], 0x2c
L_0668:
    cmp word [bp - 6], 0x2d
    jg short L_0671
    jmp near L_05e3
L_0671:
    cmp byte [bp + 6], 0
    je short L_0685
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_0685:
    cmp byte [bp + 6], 0
    je short L_06a0
    push 0
    push 0
    push 0x1fc
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_06a0:
    mov word [bp - 2], 0
    jmp short L_071b
L_06a7:
    cmp byte [bp + 6], 0
    je short L_06ff
    push 0x3e
    mov ax, word [bp - 2]
    mov dx, 0x17
    imul dx
    add ax, strict word 0x1b
    push ax
    push 0x15
    mov ax, word [bp - 2]
    mov dx, 0x17
    imul dx
    add ax, strict word 6
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6fcb], dx
    mov word [es:bx - 0x6fcd], ax
    jmp short L_0718
L_06ff:
    push cs
    call L_0000
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6fcb], dx
    mov word [es:bx - 0x6fcd], ax
L_0718:
    inc word [bp - 2]
L_071b:
    cmp word [bp - 2], 0xc
    jl short L_06a7
    mov word [bp - 2], 0
    jmp short L_079c
L_0728:
    cmp byte [bp + 6], 0
    je short L_0780
    push 0x4b
    mov ax, word [bp - 2]
    mov dx, 0x17
    imul dx
    add ax, strict word 0x16
    push ax
    push 0x48
    mov ax, word [bp - 2]
    mov dx, 0x17
    imul dx
    add ax, strict word 9
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6fe3], dx
    mov word [es:bx - 0x6fe5], ax
    jmp short L_0799
L_0780:
    push cs
    call L_0000
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x6fe3], dx
    mov word [es:bx - 0x6fe5], ax
L_0799:
    inc word [bp - 2]
L_079c:
    cmp word [bp - 2], 6
    jl short L_0728
    cmp byte [bp + 6], 0
    je short L_07b6
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_07b6:
    cmp byte [bp + 6], 0
    jne short L_07bf
    jmp near L_0929
L_07bf:
    push 0x50
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0xb3
    push 0x32
    push 0xad
    push 0x28
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4de2], dx
    mov word [es:0x4de0], ax
    push 0x72
    push 0x96
    push 0x6c
    push 0x8c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4dee], dx
    mov word [es:0x4dec], ax
    push 0x31
    push 0xfc
    push 0x2b
    push 0xf0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4dfa], dx
    mov word [es:0x4df8], ax
    push 0x72
    push 0x32
    push 0x6c
    push 0x28
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4242], dx
    mov word [es:0x4240], ax
    push 0xb3
    push 0x96
    push 0xad
    push 0x8c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x424e], dx
    mov word [es:0x424c], ax
    push 0x72
    push 0xfc
    push 0x6c
    push 0xf0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x425a], dx
    mov word [es:0x4258], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_0995
L_0929:
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4de2], dx
    mov word [es:0x4de0], ax
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4dee], dx
    mov word [es:0x4dec], ax
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4dfa], dx
    mov word [es:0x4df8], ax
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x4242], dx
    mov word [es:0x4240], ax
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x424e], dx
    mov word [es:0x424c], ax
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x425a], dx
    mov word [es:0x4258], ax
L_0995:
    mov si, 4
    cmp byte [bp + 6], 0
    jne short L_09a1
    jmp near L_0f1b
L_09a1:
    push 0x183
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -5
    push 0xb
    push 0xc2
    push 0x61
    push 0x82
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -5
    push 0xb
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -5
    push 0xb
    push 0xc2
    push 0x124
    push 0x82
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -5
    push 0xb
    push 0x81
    push 0x61
    push 0x41
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -5
    push 0xb
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -5
    push 0xb
    push 0x81
    push 0x124
    push 0x41
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -5
    push 0xb
    push 0x40
    push 0x61
    push 0
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -5
    push 0xb
    push 0x40
    push 0xbf
    push 0
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -5
    push 0xb
    push 0x40
    push 0x124
    push 0
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1e5
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -5
    push 0xb
    push 0xc2
    push 0x61
    push 0x82
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -5
    push 0xb
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -5
    push 0xb
    push 0xc2
    push 0x124
    push 0x82
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -5
    push 0xb
    push 0x81
    push 0x61
    push 0x41
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -5
    push 0xb
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -5
    push 0xb
    push 0x81
    push 0x124
    push 0x41
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -5
    push 0xb
    push 0x40
    push 0x61
    push 0
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -5
    push 0xb
    push 0x40
    push 0xbf
    push 0
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -5
    push 0xb
    push 0x40
    push 0x124
    push 0
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_0f23
L_0f1b:
    push si
    push cs
    call L_01c5
    add sp, 2
L_0f23:
    mov si, 7
    cmp byte [bp + 6], 0
    jne short L_0f2f
    jmp near L_14a9
L_0f2f:
    push 0x188
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -1
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -1
    push 0x1a
    push 0x81
    push 0x63
    push 0x41
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
L_10ac:
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push 7
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 7
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 7
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x189
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -1
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
L_1276:
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -1
    push 0x1a
    push 0x81
    push 0x63
    push 0x41
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push 7
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push 7
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 7
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_14b1
L_14a9:
    push si
    push cs
    call L_01c5
    add sp, 2
L_14b1:
    mov si, 0xa
    cmp byte [bp + 6], 0
    jne short L_14bd
    jmp near L_1a30
L_14bd:
    push 0x38
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -0x19
    push 0
    push 0xb4
    push 0x5b
    push 0x97
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -0x19
    push 0
    push 0xb4
    push 0xb9
    push 0x97
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -0x19
    push 0
    push 0xb4
    push 0x12b
    push 0x97
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -0xb
    push 0
    push 0x73
    push 0x5b
    push 0x48
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -0xb
    push 0
    push 0x73
    push 0xb9
    push 0x48
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -0xb
    push 0
    push 0x73
    push 0x12b
    push 0x48
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -1
    push 0
    push 0x3b
    push 0x5b
    push 6
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -1
    push 0
    push 0x3b
    push 0xb9
    push 6
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -1
    push 0
    push 0x3b
    push 0x12b
    push 6
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1bc
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -0x19
    push 0
    push 0xb4
    push 0x5b
    push 0x97
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -0x19
    push 0
    push 0xb4
    push 0xb9
    push 0x97
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -0x19
    push 0
    push 0xb4
    push 0x12b
    push 0x97
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -0xb
    push 0
    push 0x73
    push 0x5b
    push 0x48
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -0xb
    push 0
    push 0x73
    push 0xb9
    push 0x48
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -0xb
    push 0
    push 0x73
    push 0x12b
    push 0x48
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -1
    push 0
    push 0x3b
    push 0x5b
    push 6
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -1
    push 0
    push 0x3b
    push 0xb9
    push 6
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -1
    push 0
    push 0x3b
    push 0x12b
    push 6
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1a38
L_1a30:
    push si
    push cs
    call L_01c5
    add sp, 2
L_1a38:
    mov si, 0xd
    cmp byte [bp + 6], 0
    jne short L_1a44
    jmp near L_1fb8
L_1a44:
    push 0x1bf
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -3
    push 0
    push 0xb4
    push 0x59
    push 0x82
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -3
    push 0
    push 0xb4
    push 0xbf
    push 0x82
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -3
    push 0
    push 0xb4
    push 0x12a
    push 0x82
    push 0xd4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -3
    push 0
    push 0x73
    push 0x59
    push 0x41
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -3
    push 0
    push 0x73
    push 0xbf
    push 0x41
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -3
    push 0
    push 0x73
    push 0x12a
    push 0x41
    push 0xd4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -3
    push 0
    push 0x3b
    push 0x59
    push 9
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -3
    push 0
    push 0x3b
    push 0xbf
    push 9
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -3
    push 0
    push 0x3b
    push 0x12a
    push 9
    push 0xd4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1c0
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -3
    push 0
    push 0xb4
    push 0x59
    push 0x82
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -3
    push 0
    push 0xb4
    push 0xbf
    push 0x82
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -3
    push 0
    push 0xb4
    push 0x12a
    push 0x82
    push 0xd4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -3
    push 0
    push 0x73
    push 0x59
    push 0x41
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -3
    push 0
    push 0x73
    push 0xbf
    push 0x41
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -3
    push 0
    push 0x73
    push 0x12a
    push 0x41
    push 0xd4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -3
    push 0
    push 0x3b
    push 0x59
    push 9
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -3
    push 0
    push 0x3b
    push 0xbf
    push 9
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -3
    push 0
    push 0x3b
    push 0x12a
    push 9
    push 0xd4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1fc0
L_1fb8:
    push si
    push cs
    call L_01c5
    add sp, 2
L_1fc0:
    mov si, 0x10
    cmp byte [bp + 6], 0
    je short L_1fd8
    push si
    push 0x74
    push 0x73
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_1fe0
L_1fd8:
    push si
    push cs
    call L_01c5
    add sp, 2
L_1fe0:
    mov si, 0x13
    cmp byte [bp + 6], 0
    je short L_200f
    push si
    push 0x1be
    push 0x1a7
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    add si, 3
    push si
    push 0x139
    push 0x138
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    add si, 3
    jmp short L_2025
L_200f:
    push si
    push cs
    call L_01c5
    add sp, 2
    add si, 3
    push si
    push cs
    call L_01c5
    add sp, 2
    add si, 3
L_2025:
    mov si, 0x19
    cmp byte [bp + 6], 0
    jne short L_2031
    jmp near L_2230
L_2031:
    push 0x1cb
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x38
    push -4
    push 0xb6
    push 0x5c
    push 0x44
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x38
    push -3
    push 0xb6
    push 0xbf
    push 0x44
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x38
    push -1
    push 0xb6
    push 0x123
    push 0x44
    push 0xd0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1cc
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x38
    push -4
    push 0xb6
    push 0x5c
    push 0x44
    push 9
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x38
    push -3
    push 0xb6
    push 0xbf
    push 0x44
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x38
    push -1
    push 0xb6
    push 0x123
    push 0x44
    push 0xd0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_22f8
L_2230:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_22f8:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0x1c
    cmp byte [bp + 6], 0
    je short L_231b
    push 0xac
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_231b:
    mov word [bp - 2], 0
    jmp near L_2423
L_2323:
    cmp byte [bp + 6], 0
    je short L_2389
    push 0x1c
    push 8
    push 0x74
    mov ax, word [bp - 2]
    mov dx, 0x64
    imul dx
    add ax, strict word 0x63
    push ax
    push 0x21
    mov ax, word [bp - 2]
    mov dx, 0x64
    imul dx
    add ax, strict word 0x14
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    jmp short L_23ac
L_2389:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
L_23ac:
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    inc word [bp - 2]
L_2423:
    cmp word [bp - 2], 3
    jge short L_242c
    jmp near L_2323
L_242c:
    cmp byte [bp + 6], 0
    je short L_2440
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_2440:
    cmp byte [bp + 6], 0
    je short L_2457
    push 0xaf
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_2457:
    mov word [bp - 2], 0
    jmp near L_255f
L_245f:
    cmp byte [bp + 6], 0
    je short L_24c5
    push 0x1c
    push 8
    push 0x74
    mov ax, word [bp - 2]
    mov dx, 0x64
    imul dx
    add ax, strict word 0x63
    push ax
    push 0x21
    mov ax, word [bp - 2]
    mov dx, 0x64
    imul dx
    add ax, strict word 0x14
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    jmp short L_24e8
L_24c5:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_24e8:
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x423a], dx
    mov word [es:bx + 0x4238], ax
    inc word [bp - 2]
L_255f:
    cmp word [bp - 2], 3
    jge short L_2568
    jmp near L_245f
L_2568:
    cmp byte [bp + 6], 0
    je short L_257c
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_257c:
    mov si, 0x1f
    cmp byte [bp + 6], 0
    jne short L_2588
    jmp near L_2787
L_2588:
    push 0xae
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -4
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -4
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -4
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0xb0
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -4
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -4
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -4
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_284f
L_2787:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_284f:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0x22
    cmp byte [bp + 6], 0
    je short L_2872
    push si
    push 0x1c2
    push 0x1c1
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_287a
L_2872:
    push si
    push cs
    call L_01c5
    add sp, 2
L_287a:
    mov si, 0x25
    cmp byte [bp + 6], 0
    je short L_2894
    push si
    push 0x187
    push 0x186
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_289c
L_2894:
    push si
    push cs
    call L_01c5
    add sp, 2
L_289c:
    mov si, 0x28
    cmp byte [bp + 6], 0
    je short L_28b6
    push si
    push 0x1ba
    push 0x185
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_28be
L_28b6:
    push si
    push cs
    call L_01c5
    add sp, 2
L_28be:
    mov si, 0x2b
    cmp byte [bp + 6], 0
    jne short L_28ca
    jmp near L_2e3e
L_28ca:
    push 0x18a
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -0x1a
    push -0xa
    push 0xb4
    push 0x5b
    push 0x97
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -0x1a
    push -0xa
    push 0xb4
    push 0xb9
    push 0x97
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -0x1a
    push -0xa
    push 0xb4
    push 0x12b
    push 0x97
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -0xc
    push -0xa
    push 0x73
    push 0x5b
    push 0x48
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -0xc
    push -0xa
    push 0x73
    push 0xb9
    push 0x48
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -0xc
    push -0xa
    push 0x73
    push 0x12b
    push 0x48
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push -4
    push -0xa
    push 0x3b
    push 0x5b
    push 6
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push -4
    push -0xa
    push 0x3b
    push 0xb9
    push 6
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push -4
    push -0xa
    push 0x3b
    push 0x12b
    push 6
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1bb
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push -0x1a
    push -0xa
    push 0xb4
    push 0x5b
    push 0x97
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -0x1a
    push -0xa
    push 0xb4
    push 0xb9
    push 0x97
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -0x1a
    push -0xa
    push 0xb4
    push 0x12b
    push 0x97
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -0xc
    push -0xa
    push 0x73
    push 0x5b
    push 0x48
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -0xc
    push -0xa
    push 0x73
    push 0xb9
    push 0x48
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -0xc
    push -0xa
    push 0x73
    push 0x12b
    push 0x48
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push -4
    push -0xa
    push 0x3b
    push 0x5b
    push 6
    push 6
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push -4
    push -0xa
    push 0x3b
    push 0xb9
    push 6
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push -4
    push -0xa
    push 0x3b
    push 0x12b
    push 6
    push 0xd8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2e46
L_2e3e:
    push si
    push cs
    call L_01c5
    add sp, 2
L_2e46:
    mov si, 0x2e
    cmp byte [bp + 6], 0
    jne short L_2e52
    jmp near L_303a
L_2e52:
    push 0xad
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push 0x1a
    push 0xc2
    push 0xc7
    push 0x82
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push 0x1a
    push 0x81
    push 0x63
    push 0x41
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_3107
L_303a:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
L_3107:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0x34
    cmp byte [bp + 6], 0
    je short L_314c
    push si
    push 0x13b
    push 0x13a
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push 0x13d
    push 0x13c
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_3161
L_314c:
    push si
    push cs
    call L_01c5
    add sp, 2
    TRR 0x8b, ax, si
    add ax, strict word 3
    push ax
    push cs
    call L_01c5
    add sp, 2
L_3161:
    mov si, 0x3a
    cmp byte [bp + 6], 0
    jne short L_316d
    jmp near L_336c
L_316d:
    push 0x140
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0
    push -4
    push 0xc7
    push 0x86
    push 0x8d
    push 0x3a
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push -4
    push 0x8e
    push 0x86
    push 0x54
    push 0x3a
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0
    push -4
    push 0x53
    push 0x86
    push 0x19
    push 0x3a
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x141
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0
    push -4
    push 0xc7
    push 0x86
    push 0x8d
    push 0x3a
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0
    push -4
    push 0x8e
    push 0x86
    push 0x54
    push 0x3a
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0
    push -4
    push 0x53
    push 0x86
    push 0x19
    push 0x3a
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_3434
L_336c:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_3434:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0x3d
    cmp byte [bp + 6], 0
    je short L_3457
    push 0x1f4
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3457:
    TRR 0x33, di, di
    jmp near L_35d3
L_345c:
    cmp byte [bp + 6], 0
    jne short L_3465
    jmp near L_3572
L_3465:
    push 1
    push 0
    push 0x36
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ae], ax
    pop ax
    mov word [es:bx + 0x50ac], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50b2], ax
    pop ax
    mov word [es:bx + 0x50b0], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50b6], ax
    pop ax
    mov word [es:bx + 0x50b4], ax
    jmp short L_35d2
L_3572:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ae], ax
    pop ax
    mov word [es:bx + 0x50ac], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50b2], ax
    pop ax
    mov word [es:bx + 0x50b0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50b6], ax
    pop ax
    mov word [es:bx + 0x50b4], ax
L_35d2:
    inc di
L_35d3:
    cmp di, 4
    jge short L_35db
    jmp near L_345c
L_35db:
    cmp byte [bp + 6], 0
    je short L_35ef
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_35ef:
    cmp byte [bp + 6], 0
    je short L_3606
    push 0x1f5
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3606:
    TRR 0x33, di, di
    jmp near L_3782
L_360b:
    cmp byte [bp + 6], 0
    jne short L_3614
    jmp near L_3721
L_3614:
    push 1
    push 0
    push 0x36
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ba], ax
    pop ax
    mov word [es:bx + 0x50b8], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50be], ax
    pop ax
    mov word [es:bx + 0x50bc], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50c2], ax
    pop ax
    mov word [es:bx + 0x50c0], ax
    jmp short L_3781
L_3721:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ba], ax
    pop ax
    mov word [es:bx + 0x50b8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50be], ax
    pop ax
    mov word [es:bx + 0x50bc], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50c2], ax
    pop ax
    mov word [es:bx + 0x50c0], ax
L_3781:
    inc di
L_3782:
    cmp di, 4
    jge short L_378a
    jmp near L_360b
L_378a:
    cmp byte [bp + 6], 0
    je short L_379e
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_379e:
    cmp byte [bp + 6], 0
    je short L_37b5
    push 0x1f6
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_37b5:
    TRR 0x33, di, di
    jmp near L_3931
L_37ba:
    cmp byte [bp + 6], 0
    jne short L_37c3
    jmp near L_38d0
L_37c3:
    push 1
    push 0
    push 0x36
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50c6], ax
    pop ax
    mov word [es:bx + 0x50c4], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ca], ax
    pop ax
    mov word [es:bx + 0x50c8], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ce], ax
    pop ax
    mov word [es:bx + 0x50cc], ax
    jmp short L_3930
L_38d0:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50c6], ax
    pop ax
    mov word [es:bx + 0x50c4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ca], ax
    pop ax
    mov word [es:bx + 0x50c8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ce], ax
    pop ax
    mov word [es:bx + 0x50cc], ax
L_3930:
    inc di
L_3931:
    cmp di, 4
    jge short L_3939
    jmp near L_37ba
L_3939:
    cmp byte [bp + 6], 0
    je short L_394d
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_394d:
    cmp byte [bp + 6], 0
    je short L_3964
    push 0x1f7
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3964:
    TRR 0x33, di, di
    jmp near L_3ae0
L_3969:
    cmp byte [bp + 6], 0
    jne short L_3972
    jmp near L_3a7f
L_3972:
    push 1
    push 0
    push 0x36
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50d2], ax
    pop ax
    mov word [es:bx + 0x50d0], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50d6], ax
    pop ax
    mov word [es:bx + 0x50d4], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50da], ax
    pop ax
    mov word [es:bx + 0x50d8], ax
    jmp short L_3adf
L_3a7f:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50d2], ax
    pop ax
    mov word [es:bx + 0x50d0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50d6], ax
    pop ax
    mov word [es:bx + 0x50d4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50da], ax
    pop ax
    mov word [es:bx + 0x50d8], ax
L_3adf:
    inc di
L_3ae0:
    cmp di, 4
    jge short L_3ae8
    jmp near L_3969
L_3ae8:
    cmp byte [bp + 6], 0
    je short L_3afc
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_3afc:
    cmp byte [bp + 6], 0
    je short L_3b13
    push 0x1f8
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3b13:
    TRR 0x33, di, di
    jmp near L_3c8f
L_3b18:
    cmp byte [bp + 6], 0
    jne short L_3b21
    jmp near L_3c2e
L_3b21:
    push 1
    push 0
    push 0x36
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50de], ax
    pop ax
    mov word [es:bx + 0x50dc], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50e2], ax
    pop ax
    mov word [es:bx + 0x50e0], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50e6], ax
    pop ax
    mov word [es:bx + 0x50e4], ax
    jmp short L_3c8e
L_3c2e:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50de], ax
    pop ax
    mov word [es:bx + 0x50dc], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50e2], ax
    pop ax
    mov word [es:bx + 0x50e0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50e6], ax
    pop ax
    mov word [es:bx + 0x50e4], ax
L_3c8e:
    inc di
L_3c8f:
    cmp di, 4
    jge short L_3c97
    jmp near L_3b18
L_3c97:
    cmp byte [bp + 6], 0
    je short L_3cab
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_3cab:
    cmp byte [bp + 6], 0
    je short L_3cc2
    push 0x1f9
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3cc2:
    TRR 0x33, di, di
    jmp near L_3e3e
L_3cc7:
    cmp byte [bp + 6], 0
    jne short L_3cd0
    jmp near L_3ddd
L_3cd0:
    push 1
    push 0
    push 0x36
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ea], ax
    pop ax
    mov word [es:bx + 0x50e8], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ee], ax
    pop ax
    mov word [es:bx + 0x50ec], ax
    push 1
    push 0
    push 0x74
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 0x32
    push ax
    push 0x3e
    TRR 0x8b, ax, di
    mov dx, 0x30
    imul dx
    add ax, strict word 3
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50f2], ax
    pop ax
    mov word [es:bx + 0x50f0], ax
    jmp short L_3e3d
L_3ddd:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ea], ax
    pop ax
    mov word [es:bx + 0x50e8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50ee], ax
    pop ax
    mov word [es:bx + 0x50ec], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    mov bx, 0x48
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x50f2], ax
    pop ax
    mov word [es:bx + 0x50f0], ax
L_3e3d:
    inc di
L_3e3e:
    cmp di, 4
    jge short L_3e46
    jmp near L_3cc7
L_3e46:
    cmp byte [bp + 6], 0
    je short L_3e5a
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
L_3e5a:
    mov word [bp - 2], 0
    jmp short L_3e7a
L_3e61:
    mov ax, word [bp - 2]
    add ax, strict word 0x55
    push ax
    mov ax, word [bp - 2]
    add ax, strict word 0x43
    push ax
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    inc word [bp - 2]
L_3e7a:
    cmp word [bp - 2], 0x12
    jl short L_3e61
    cmp byte [bp + 6], 0
    je short L_3e96
    push 0xb
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3e96:
    TRR 0x33, di, di
    jmp near L_3fd1
L_3e9b:
    mov word [bp - 2], 0
    jmp near L_3fc7
L_3ea3:
    cmp byte [bp + 6], 0
    je short L_3f19
    push -4
    push 0x1e
    TRR 0x8b, ax, di
    mov dx, 0x41
    imul dx
    add ax, strict word 0x40
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x64
    imul dx
    add ax, strict word 0x63
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x41
    imul dx
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x64
    imul dx
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, ax, di
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x52a6], ax
    pop ax
    mov word [es:bx + 0x52a4], ax
    jmp short L_3f40
L_3f19:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, ax, di
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x52a6], ax
    pop ax
    mov word [es:bx + 0x52a4], ax
L_3f40:
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, ax, di
    add ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x52a6]
    mov dx, word [es:bx + 0x52a4]
    push ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, ax, di
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x52aa], dx
    mov word [es:bx + 0x52a8], ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, ax, di
    add ax, word [bp - 2]
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x52a6]
    mov dx, word [es:bx + 0x52a4]
    push ax
    TRR 0x8b, ax, di
    shl ax, 1
    TRR 0x03, ax, di
    add ax, word [bp - 2]
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x52ae], dx
    mov word [es:bx + 0x52ac], ax
    inc word [bp - 2]
L_3fc7:
    cmp word [bp - 2], 3
    jge short L_3fd0
    jmp near L_3ea3
L_3fd0:
    inc di
L_3fd1:
    cmp di, 3
    jge short L_3fd9
    jmp near L_3e9b
L_3fd9:
    cmp byte [bp + 6], 0
    je short L_3ffd
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x34
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_3ffd:
    cmp byte [bp + 6], 0
    je short L_4040
    push -0x25
    push -4
    push 0x20
    push 0xce
    push 0xc
    push 0xa7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x5316], dx
    mov word [es:0x5314], ax
    jmp short L_4052
L_4040:
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x5316], dx
    mov word [es:0x5314], ax
L_4052:
    push 0x70
    call 0x134c:0x0089   ; [reloc]
    add sp, 2
    cmp byte [bp + 6], 0
    je short L_409f
    push -0x25
    push -4
    push 0x41
    push 0xce
    push 0x2d
    push 0xa7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x5322], dx
    mov word [es:0x5320], ax
    jmp short L_40b1
L_409f:
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x5322], dx
    mov word [es:0x5320], ax
L_40b1:
    push 0x71
    call 0x134c:0x0089   ; [reloc]
    add sp, 2
    cmp byte [bp + 6], 0
    je short L_40fe
    push -0x25
    push -4
    push 0x62
    push 0xce
    push 0x4e
    push 0xa7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x532e], dx
    mov word [es:0x532c], ax
    jmp short L_4110
L_40fe:
    push cs
    call L_0000
    mov bx, 0x95d   ; [reloc]
    mov es, bx
    mov word [es:0x532e], dx
    mov word [es:0x532c], ax
L_4110:
    push 0x72
    call 0x134c:0x0089   ; [reloc]
    add sp, 2
    cmp byte [bp + 6], 0
    jne short L_4123
    jmp near L_427f
L_4123:
    mov word [bp - 2], 0
    jmp near L_41ea
L_412b:
    push -0x2c
    push -0x16
    mov ax, word [bp - 2]
    mov dx, 0x21
    imul dx
    add ax, strict word 0x20
    push ax
    push 0x10
    mov ax, word [bp - 2]
    mov dx, 0x21
    imul dx
    add ax, strict word 0x14
    push ax
    push 0xd
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    push ax
    push dx
    push bx
    les bx, [es:0x9207]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    push -0x2c
    push -0x16
    mov ax, word [bp - 2]
    mov dx, 0x21
    imul dx
    add ax, strict word 0x20
    push ax
    push 0x62
    mov ax, word [bp - 2]
    mov dx, 0x21
    imul dx
    add ax, strict word 0x14
    push ax
    push 0x5f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    push ax
    push dx
    push bx
    les bx, [es:0x920b]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    inc word [bp - 2]
L_41ea:
    cmp word [bp - 2], 6
    jge short L_41f3
    jmp near L_412b
L_41f3:
    push -0x2c
    push -0x16
    push 0x20
    push 0x2e
    push 0x14
    push 0x2b
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    les bx, [es:0x9207]
    mov word [es:bx + 0x1a], dx
    mov word [es:bx + 0x18], ax
    push -0x2c
    push -0x16
    push 0x20
    push 0x80
    push 0x14
    push 0x7d
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    les bx, [es:0x920b]
    mov word [es:bx + 0x1a], dx
    mov word [es:bx + 0x18], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_4301
L_427f:
    mov word [bp - 2], 0
    jmp short L_42cf
L_4286:
    push cs
    call L_0000
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    push ax
    push dx
    push bx
    les bx, [es:0x9207]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    push cs
    call L_0000
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    push ax
    push dx
    push bx
    les bx, [es:0x920b]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    inc word [bp - 2]
L_42cf:
    cmp word [bp - 2], 6
    jl short L_4286
    push cs
    call L_0000
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    les bx, [es:0x9207]
    mov word [es:bx + 0x1a], dx
    mov word [es:bx + 0x18], ax
    push cs
    call L_0000
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    les bx, [es:0x920b]
    mov word [es:bx + 0x1a], dx
    mov word [es:bx + 0x18], ax
L_4301:
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:0x409b], 2
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:0x409c], 2
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:0x409d], 2
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:0x409e], 3
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:0x409f], 3
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:0x40a0], 3
    mov si, 0x73
    cmp byte [bp + 6], 0
    jne short L_434f
    jmp near L_454e
L_434f:
    push 0x134
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x26
    push -2
    push 0xb4
    push 0x55
    push 0x56
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x26
    push -2
    push 0xb4
    push 0xbf
    push 0x56
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x26
    push 0
    push 0xb4
    push 0x12a
    push 0x56
    push 0xd0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x135
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x26
    push -2
    push 0xb4
    push 0x55
    push 0x56
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x26
    push -2
    push 0xb4
    push 0xbf
    push 0x56
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x26
    push 0
    push 0xb4
    push 0x12a
    push 0x56
    push 0xd0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_4616
L_454e:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_4616:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0x76
    cmp byte [bp + 6], 0
    jne short L_462b
    jmp near L_482a
L_462b:
    push 0x1d3
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x32
    push -3
    push 0xb4
    push 0x5b
    push 0x4a
    push 4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x32
    push -3
    push 0xb4
    push 0xc3
    push 0x4a
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x32
    push 3
    push 0xb4
    push 0x12b
    push 0x4a
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1d4
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x32
    push -3
    push 0xb4
    push 0x5b
    push 0x4a
    push 4
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x32
    push -3
    push 0xb4
    push 0xc3
    push 0x4a
    push 0x6e
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x32
    push 3
    push 0xb4
    push 0x12b
    push 0x4a
    push 0xcc
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_48f2
L_482a:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
L_48c4:
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_48f2:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    push 0x79
    push 0x76
    call 0x134c:0x006b   ; [reloc]
    add sp, 4
    push 0x7c
    push 0x73
    call 0x134c:0x006b   ; [reloc]
    add sp, 4
    push 0x7f
    push 0x76
    call 0x134c:0x006b   ; [reloc]
    add sp, 4
    mov si, 0x82
    cmp byte [bp + 6], 0
    jne short L_492b
    jmp near L_4b22
L_492b:
    push 0x201
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0x56
    push 0x46
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x34
    push 0
    push 0xb4
    push 0x12a
    push 0x46
    push 0xd7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x202
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0x56
    push 0x46
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x34
    push 0
    push 0xb4
    push 0x12a
    push 0x46
    push 0xd7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_4be2
L_4b22:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
L_4be2:
    mov si, 0x83
    cmp byte [bp + 6], 0
    jne short L_4bee
    jmp near L_4de5
L_4bee:
    push 0x205
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0x56
    push 0x46
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x34
    push 0
    push 0xb4
    push 0x12a
    push 0x46
    push 0xd7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x206
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0x56
    push 0x46
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x34
    push 0
    push 0xb4
    push 0x12a
    push 0x46
    push 0xd7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_4ea5
L_4de5:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
L_4ea5:
    mov si, 0x84
    cmp byte [bp + 6], 0
    jne short L_4eb1
    jmp near L_4f83
L_4eb1:
    push 0x20d
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x20e
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_4fc3
L_4f83:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_4fc3:
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x423a], dx
    mov word [es:bx + 0x4238], ax
    mov si, 0x85
    cmp byte [bp + 6], 0
    jne short L_509f
    jmp near L_5296
L_509f:
    push 0x203
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0x56
    push 0x46
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x34
    push 0
    push 0xb4
    push 0x12a
    push 0x46
    push 0xd7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x204
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0x56
    push 0x46
    push 2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x34
    push 0
    push 0xb4
    push 0x12a
    push 0x46
    push 0xd7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_5356
L_5296:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4232], ax
    pop ax
    mov word [es:bx + 0x4230], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x423a], ax
    pop ax
    mov word [es:bx + 0x4238], ax
L_5356:
    mov si, 0x86
    cmp byte [bp + 6], 0
    jne short L_5362
    jmp near L_5434
L_5362:
    push 0x207
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x208
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_5474
L_5434:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_5474:
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x423a], dx
    mov word [es:bx + 0x4238], ax
    mov si, 0x87
    cmp byte [bp + 6], 0
    jne short L_5550
    jmp near L_5622
L_5550:
    push 0x209
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x20a
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x34
    push 0
    push 0xb4
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_5662
L_5622:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_5662:
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x423a], dx
    mov word [es:bx + 0x4238], ax
    mov si, 0x88
    cmp byte [bp + 6], 0
    jne short L_573e
    jmp near L_587e
L_573e:
    push 0x20b
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    mov word [bp - 2], 0
    jmp short L_57b7
L_5756:
    push 0x16
    push -0x44
    push 0x3a
    mov ax, word [bp - 2]
    mov dx, 0x22
    imul dx
    add ax, strict word 0x68
    push ax
    push 0x27
    mov ax, word [bp - 2]
    mov dx, 0x22
    imul dx
    add ax, strict word 0x50
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    push ax
    push dx
    push bx
    les bx, [es:0x9203]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    inc word [bp - 2]
L_57b7:
    cmp word [bp - 2], 5
    jl short L_5756
    push 0x20
    push 0x16
    push 0xb5
    push 0xde
    push 0x57
    push 0x52
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x20c
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x20
    push 0x16
    push 0xb5
    push 0xde
    push 0x57
    push 0x52
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_58f1
L_587e:
    mov word [bp - 2], 0
    jmp short L_58ab
L_5885:
    push cs
    call L_0000
    mov bx, word [bp - 2]
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    push ax
    push dx
    push bx
    les bx, [es:0x9203]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 2], ax
    pop ax
    mov word [es:bx], ax
    inc word [bp - 2]
L_58ab:
    cmp word [bp - 2], 5
    jl short L_5885
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_58f1:
    push si
    call 0x134c:0x0089   ; [reloc]
    add sp, 2
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:bx + si + 0x3f48], 1
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:bx + si + 0x3f49], 1
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x95d   ; [reloc]
    mov es, ax
    mov byte [es:bx + si + 0x3f4a], 1
    inc si
    cmp byte [bp + 6], 0
    jne short L_5931
    jmp near L_5b6c
L_5931:
    push 0x9c
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x1a
    push 0x3c
    push 0xc7
    push 0x13f
    push 0x65
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x1c
    push 0x3c
    push 0x64
    push 0x13f
    push 0
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1b9
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x1a
    push 0x3c
    push 0xc7
    push 0x13f
    push 0x65
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x1c
    push 0x3c
    push 0x64
    push 0x13f
    push 0
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x9d
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x33
    push 0x3c
    push 0xc1
    push 0x13f
    push 0x46
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1b8
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x33
    push 0x3c
    push 0xc1
    push 0x13f
    push 0x46
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_5c34
L_5b6c:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_5c34:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    push 0x8c
    push 0x73
    call 0x134c:0x006b   ; [reloc]
    add sp, 4
    mov si, 0x8f
    cmp byte [bp + 6], 0
    jne short L_5c56
    jmp near L_5e55
L_5c56:
    push 0x13e
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x2d
    push -4
    push 0x9a
    push 0x6e
    push 0x32
    push 8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x2d
    push -4
    push 0x9a
    push 0xd4
    push 0x32
    push 0x6f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x2d
    push -4
    push 0x9a
    push 0x139
    push 0x32
    push 0xd5
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x13f
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x2d
    push -4
    push 0x9a
    push 0x6e
    push 0x32
    push 8
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x2d
    push -4
    push 0x9a
    push 0xd4
    push 0x32
    push 0x6f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x2d
    push -4
    push 0x9a
    push 0x139
    push 0x32
    push 0xd5
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_5f1d
L_5e55:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_5f1d:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0x92
    cmp byte [bp + 6], 0
    je short L_5f5d
    push 0
    push 0
    push 0x11
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0
    push 0xff
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12a6:0x010b   ; [reloc]
    add sp, 8
L_5f5d:
    TRR 0x33, di, di
    jmp near L_607c
L_5f62:
    mov word [bp - 2], 0
    jmp near L_6072
L_5f6a:
    cmp word [bp - 2], 0
    jne short L_5f77
    TRR 0x0b, di, di
    jne short L_5f77
    jmp near L_606f
L_5f77:
    cmp byte [bp + 6], 0
    je short L_5fe6
    push -0xa
    push 0x1e
    TRR 0x8b, ax, di
    mov dx, 0x41
    imul dx
    add ax, strict word 0x40
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x87
    imul dx
    add ax, 0x86
    push ax
    TRR 0x8b, ax, di
    mov dx, 0x41
    imul dx
    push ax
    mov ax, word [bp - 2]
    mov dx, 0x87
    imul dx
    push ax
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    jmp short L_6006
L_5fe6:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
L_6006:
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd6], dx
    mov word [es:bx + 0x4dd4], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    inc si
L_606f:
    inc word [bp - 2]
L_6072:
    cmp word [bp - 2], 2
    jge short L_607b
    jmp near L_5f6a
L_607b:
    inc di
L_607c:
    cmp di, 3
    jge short L_6084
    jmp near L_5f62
L_6084:
    mov si, 0x97
    cmp byte [bp + 6], 0
    je short L_60ab
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1f
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
L_60ab:
    cmp byte [bp + 6], 0
    jne short L_60b4
    jmp near L_6183
L_60b4:
    push 0x21
    push 0xc8
    push 0x12
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x82
    push 0xb3
    push 0x4a
    push 0x83
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x37
    push 0x4f
    push 0x31
    push 0x1f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    jmp short L_61e3
L_6183:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
L_61e3:
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    add si, 3
    cmp byte [bp + 6], 0
    jne short L_631b
    jmp near L_63ea
L_631b:
    push 0x41
    push 0xc8
    push 0x31
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x82
    push 0x4f
    push 0x4a
    push 0x1f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x37
    push 0xb3
    push 0x31
    push 0x83
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    jmp short L_644a
L_63ea:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
L_644a:
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    add si, 3
    cmp byte [bp + 6], 0
    je short L_65c5
    push 0x11
    push 0xc8
    push 1
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    jmp short L_65e5
L_65c5:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
L_65e5:
    TRR 0x8b, ax, si
    sub ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd6], dx
    mov word [es:bx + 0x4dd4], ax
    cmp byte [bp + 6], 0
    je short L_6669
    push 0x37
    push 0x117
    push 0x31
    push 0xe7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    jmp short L_6689
L_6669:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
L_6689:
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    add si, 3
    mov si, 0xa0
    cmp byte [bp + 6], 0
    jne short L_67c4
    jmp near L_68c2
L_67c4:
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x33
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x41
    push 0xdb
    push 0x31
    push 0x83
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x82
    push 0xb3
    push 0x4a
    push 0x83
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x41
    push 0xb3
    push 0x3b
    push 0x83
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_6922
L_68c2:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
L_6922:
    inc si
    TRR 0x8b, ax, si
    dec ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    dec ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd6], dx
    mov word [es:bx + 0x4dd4], ax
    TRR 0x8b, ax, si
    dec ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    mov si, 0xa2
    cmp byte [bp + 6], 0
    jne short L_69ce
    jmp near L_6c6f
L_69ce:
    push 0x120
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x41
    push 0xc8
    push 0x33
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x82
    push 0x4f
    push 0x4a
    push 0x1f
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x39
    push 0x30
    push 0x33
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push 0x1c
    push 0xc8
    push 0xe
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x82
    push 0xb3
    push 0x4a
    push 0x83
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x14
    push 0x30
    push 0xe
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push 0xc3
    push 0xc8
    push 0xa8
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push 0x82
    push 0x117
    push 0x4a
    push 0xe7
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0020   ; [reloc]
    add sp, 0xc
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0xd
    push 0
    push 0xbb
    push 0x30
    push 0xa8
    push 0
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_6da1
L_6c6f:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd2], ax
    pop ax
    mov word [es:bx + 0x4dd0], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 4
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dda], ax
    pop ax
    mov word [es:bx + 0x4dd8], ax
L_6da1:
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    pop es
    pop bx
    mov word [es:bx + 0x4dd2], ax
    mov word [es:bx + 0x4dd0], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    pop es
    pop bx
    mov word [es:bx + 0x4dd6], ax
    mov word [es:bx + 0x4dd4], dx
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    pop es
    pop bx
    mov word [es:bx + 0x4dda], ax
    mov word [es:bx + 0x4dd8], dx
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd6], dx
    mov word [es:bx + 0x4dd4], ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd6], dx
    mov word [es:bx + 0x4dd4], ax
    TRR 0x8b, ax, si
    add ax, strict word 3
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dda]
    mov dx, word [es:bx + 0x4dd8]
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 5
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
    add si, 6
    cmp byte [bp + 6], 0
    jne short L_6f9c
    jmp near L_7195
L_6f9c:
    push 0x1ce
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x20
    push 0
    push 0x77
    push 0x60
    push 0x1c
    push 0xd
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x20
    push 0
    push 0x77
    push 0xca
    push 0x1c
    push 0x77
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push 0x20
    push 0
    push 0x77
    push 0x135
    push 0x1c
    push 0xe2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1cf
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 8], dx
    mov word [bp - 0xa], ax
    push 0x20
    push 0
    push 0x77
    push 0x60
    push 0x1c
    push 0xd
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x20
    push 0
    push 0x77
    push 0xca
    push 0x1c
    push 0x77
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push 0x20
    push 0
    push 0x77
    push 0x135
    push 0x1c
    push 0xe2
    les bx, [bp - 0xa]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    call 0x134c:0x0025   ; [reloc]
    add sp, 4
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push word [bp - 8]
    push word [bp - 0xa]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_725d
L_7195:
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4dd6], ax
    pop ax
    mov word [es:bx + 0x4dd4], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    inc ax
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
    push cs
    call L_0000
    push ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov bx, 0xc
    push dx
    imul bx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    mov word [es:bx + 0x4236], ax
    pop ax
    mov word [es:bx + 0x4234], ax
L_725d:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov al, byte [bp + 6]
    push ax
    call 0x13fd:0x0020   ; [reloc]
    add sp, 2
    mov al, byte [bp + 6]
    push ax
    call 0x1404:0x0020   ; [reloc]
    add sp, 2
    cmp byte [bp + 6], 0
    je short L_7301
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x90b6]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x15
    call 0x0000:0x0938   ; [reloc]
    push dx
    push ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90be]
    push word [es:0x90bc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x134c:0x004d   ; [reloc]
    add sp, 0xa
    push 0
    push 0
    push 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x0c57   ; [reloc]
    add sp, 8
    push 4
    push 0x1410   ; [reloc]
    push 0x47fe
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b4]
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
L_7301:
    cmp byte [bp + 6], 0
    je short L_7333
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x90b6], 0xd93
    je short L_7333
    push 0xd93
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x90b6]
    push ds
    push 0x748e
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
    call 0x12a6:0x0057   ; [reloc]
L_7333:
    nop
    push cs
    call L_733c
    pop di
    pop si
    leave
    retf
L_733c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x90be]
    mov dx, word [es:0x90bc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x47fc], ax
    mov word [es:0x47fa], dx
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x90bc]
    mov word [es:bx + 0xf], 0
    mov word [es:bx + 0xd], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov dx, word [es:0x90be]
    mov ax, word [es:0x90bc]
    TRR 0x33, cx, cx
    mov bx, 0x15
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    les bx, [es:0x90bc]
    mov word [es:bx + 0xb], dx
    mov word [es:bx + 9], ax
    mov si, 1
    jmp near L_7477
L_73af:
    TRR 0x8b, ax, si
    cwd
    push ax
    push dx
    TRR 0x33, dx, dx
    mov ax, 0x15
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    push ax
    push dx
    mov dx, word [es:0x90be]
    mov ax, word [es:0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    TRR 0x8b, ax, si
    cwd
    push ax
    push dx
    TRR 0x33, dx, dx
    mov ax, 0x15
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    push ax
    push dx
    mov dx, word [es:0x90be]
    mov ax, word [es:0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    TRR 0x33, cx, cx
    mov bx, 0x15
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    les bx, [bp - 4]
    mov word [es:bx + 0xb], dx
    mov word [es:bx + 9], ax
    TRR 0x8b, ax, si
    cwd
    push ax
    push dx
    TRR 0x33, dx, dx
    mov ax, 0x15
    pop cx
    pop bx
    call 0x0000:0x0938   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    push ax
    push dx
    mov dx, word [es:0x90be]
    mov ax, word [es:0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    mov cx, 0xffff
    mov bx, 0xffeb
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    les bx, [bp - 4]
    mov word [es:bx + 0xf], dx
    mov word [es:bx + 0xd], ax
    inc si
L_7477:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x90b6]
    dec ax
    TRR 0x3b, ax, si
    jbe short L_7488
    jmp near L_73af
L_7488:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x90b6]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x15
    call 0x0000:0x0938   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    push ax
    push dx
    mov dx, word [es:0x90be]
    mov ax, word [es:0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    mov cx, 0xffff
    mov bx, 0xffeb
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x47f8], dx
    mov word [es:0x47f6], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    les bx, [es:0x47f6]
    mov word [es:bx + 0xb], 0
    mov word [es:bx + 9], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov bx, word [es:0x90b6]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x15
    call 0x0000:0x0938   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    push ax
    push dx
    mov dx, word [es:0x90be]
    mov ax, word [es:0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    mov cx, 0xffff
    mov bx, 0xffd6
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    les bx, [es:0x47f6]
    mov word [es:bx + 0xf], dx
    mov word [es:bx + 0xd], ax
    pop si
    leave
    retf
