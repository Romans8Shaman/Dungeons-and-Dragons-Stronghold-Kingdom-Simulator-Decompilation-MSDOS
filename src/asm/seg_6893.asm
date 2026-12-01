; reconstructed from STRONG.EXE flat seg 6893 (15626 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    mov si, 0xab
    cmp byte [bp + 6], 0
    jne short L_0013
    jmp near L_0581
L_0013:
    push 0x1e9
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -6
    push 0
    push 0xb0
    push 0x6e
    push 0x7e
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb0
    push 0xc9
    push 0x7e
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb0
    push 0x124
    push 0x7e
    push 0xd1
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x77
    push 0x6e
    push 0x45
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x77
    push 0xc9
    push 0x45
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x77
    push 0x124
    push 0x45
    push 0xd1
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3d
    push 0x6e
    push 0xb
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3d
    push 0xc9
    push 0xb
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3d
    push 0x124
    push 0xb
    push 0xd1
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1ea
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -6
    push 0
    push 0xb0
    push 0x6e
    push 0x7e
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb0
    push 0xc9
    push 0x7e
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb0
    push 0x124
    push 0x7e
    push 0xd1
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x77
    push 0x6e
    push 0x45
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x77
    push 0xc9
    push 0x45
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x77
    push 0x124
    push 0x45
    push 0xd1
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3d
    push 0x6e
    push 0xb
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3d
    push 0xc9
    push 0xb
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3d
    push 0x124
    push 0xb
    push 0xd1
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_058a
L_0581:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_058a:
    mov si, 0xae
    cmp byte [bp + 6], 0
    jne short L_0596
    jmp near L_0b0a
L_0596:
    push 0x1eb
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -6
    push 0
    push 0xb4
    push 0x5f
    push 0x82
    push 2
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb4
    push 0xbf
    push 0x82
    push 0x6c
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb4
    push 0x12a
    push 0x82
    push 0xcc
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x78
    push 0x5f
    push 0x46
    push 2
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x78
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x78
    push 0x12a
    push 0x46
    push 0xcc
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3b
    push 0x5f
    push 9
    push 2
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3b
    push 0xbf
    push 9
    push 0x6c
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3b
    push 0x12a
    push 9
    push 0xcc
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1ec
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -6
    push 0
    push 0xb4
    push 0x5f
    push 0x82
    push 2
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb4
    push 0xbf
    push 0x82
    push 0x6c
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0xb4
    push 0x12a
    push 0x82
    push 0xcc
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x78
    push 0x5f
    push 0x46
    push 2
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x78
    push 0xbf
    push 0x46
    push 0x6c
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x78
    push 0x12a
    push 0x46
    push 0xcc
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3b
    push 0x5f
    push 9
    push 2
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3b
    push 0xbf
    push 9
    push 0x6c
    les bx, [bp - 4]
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
    push -6
    push 0
    push 0x3b
    push 0x12a
    push 9
    push 0xcc
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_0b13
L_0b0a:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_0b13:
    mov si, 0xb1
    cmp byte [bp + 6], 0
    jne short L_0b1f
    jmp near L_108d
L_0b1f:
    push 0x1ed
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -6
    push -0xa
    push 0xb0
    push 0x6e
    push 0x7e
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0xb0
    push 0xc9
    push 0x7e
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0xb0
    push 0x124
    push 0x7e
    push 0xd1
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0x77
    push 0x6e
    push 0x45
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0x77
    push 0xc9
    push 0x45
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0x77
    push 0x124
    push 0x45
    push 0xd1
    les bx, [bp - 4]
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
    push 4
    push -0xa
    push 0x3d
    push 0x6e
    push 1
    push 0x1b
    les bx, [bp - 4]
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
    push 4
    push -0xa
    push 0x3d
    push 0xc9
    push 1
    push 0x76
    les bx, [bp - 4]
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
    push 4
    push -0xa
    push 0x3d
    push 0x124
    push 1
    push 0xd1
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1ee
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -6
    push -0xa
    push 0xb0
    push 0x6e
    push 0x7e
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0xb0
    push 0xc9
    push 0x7e
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0xb0
    push 0x124
    push 0x7e
    push 0xd1
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0x77
    push 0x6e
    push 0x45
    push 0x1b
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0x77
    push 0xc9
    push 0x45
    push 0x76
    les bx, [bp - 4]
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
    push -6
    push -0xa
    push 0x77
    push 0x124
    push 0x45
    push 0xd1
    les bx, [bp - 4]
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
    push 4
    push -0xa
    push 0x3d
    push 0x6e
    push 1
    push 0x1b
    les bx, [bp - 4]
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
    push 4
    push -0xa
    push 0x3d
    push 0xc9
    push 1
    push 0x76
    les bx, [bp - 4]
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
    push 4
    push -0xa
    push 0x3d
    push 0x124
    push 1
    push 0xd1
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1096
L_108d:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_1096:
    mov si, 0xb4
    cmp byte [bp + 6], 0
    je short L_10b0
    push si
    push 0x1da
    push 0x1d9
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_10b9
L_10b0:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_10b9:
    mov si, 0xb7
    cmp byte [bp + 6], 0
    jne short L_10c5
    jmp near L_12b6
L_10c5:
    push 0x1db
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xf
    push 0
    push 0x73
    push 0x55
    push 0x4b
    push 2
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x73
    push 0xbf
    push 0x4b
    push 0x6c
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x73
    push 0x12a
    push 0x4b
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1dc
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xf
    push 0
    push 0x73
    push 0x55
    push 0x4b
    push 2
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x73
    push 0xbf
    push 0x4b
    push 0x6c
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x73
    push 0x12a
    push 0x4b
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_137c
L_12b6:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_137c:
    mov si, 0xb8
    cmp byte [bp + 6], 0
    jne short L_1388
    jmp near L_1458
L_1388:
    push 0x1f2
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 9
    push -4
    push 0x73
    push 0xbf
    push 0x32
    push 0x6c
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1f3
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 9
    push -4
    push 0x73
    push 0xbf
    push 0x32
    push 0x6c
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_149a
L_1458:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_149a:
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
    push 0xb9
    push 0xb8
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    push 0xba
    push 0xb8
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    push 0xbb
    push 0xb8
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    push 0xbc
    push 0xb8
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    push 0xbd
    push 0xb8
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    push 0xbe
    push 0xb8
    call 0x134c:0x0070   ; [reloc]
    add sp, 4
    mov si, 0xbf
    cmp byte [bp + 6], 0
    jne short L_15ca
    jmp near L_17c7
L_15ca:
    push 0x1d7
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0x1a
    push -8
    push 0xb4
    push 0xb9
    push 0x97
    push 0x6e
    les bx, [bp - 4]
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
    push -0xc
    push -8
    push 0x73
    push 0xb9
    push 0x48
    push 0x6e
    les bx, [bp - 4]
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
    push -2
    push -8
    push 0x3b
    push 0xb9
    push 6
    push 0x6e
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1d8
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0x1a
    push -8
    push 0xb4
    push 0xb9
    push 0x97
    push 0x6e
    les bx, [bp - 4]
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
    push -0xc
    push -8
    push 0x73
    push 0xb9
    push 0x48
    push 0x6e
    les bx, [bp - 4]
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
    push -2
    push -8
    push 0x3b
    push 0xb9
    push 6
    push 0x6e
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_1895
L_17c7:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_1895:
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
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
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
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd6]
    mov dx, word [es:bx + 0x4dd4]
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
    pop dx
    mov word [es:bx + 0x4dda], dx
    mov word [es:bx + 0x4dd8], ax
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
    add ax, strict word 2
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
    add ax, strict word 2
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
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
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
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    TRR 0x8b, ax, si
    inc ax
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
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
    pop dx
    mov word [es:bx + 0x423a], dx
    mov word [es:bx + 0x4238], ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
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
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    TRR 0x8b, ax, si
    add ax, strict word 2
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4236]
    mov dx, word [es:bx + 0x4234]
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
    pop dx
    mov word [es:bx + 0x423a], dx
    mov word [es:bx + 0x4238], ax
    mov si, 0xc2
    cmp byte [bp + 6], 0
    jne short L_1b31
    jmp near L_1c03
L_1b31:
    push 0x1dd
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 3
    push 0
    push 0xb7
    push 0xbf
    push 0x7c
    push 0x6b
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1de
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 3
    push 0
    push 0xb7
    push 0xbf
    push 0x7c
    push 0x6b
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1c45
L_1c03:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_1c45:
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
    mov si, 0xc3
    cmp byte [bp + 6], 0
    jne short L_1d21
    jmp near L_1df3
L_1d21:
    push 0x1e7
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xf
    push 0
    push 0xa6
    push 0xbf
    push 0x7e
    push 0x6b
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1e8
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xf
    push 0
    push 0xa6
    push 0xbf
    push 0x7e
    push 0x6b
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_1e35
L_1df3:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_1e35:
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
    mov si, 0xc4
    cmp byte [bp + 6], 0
    jne short L_1f11
    jmp near L_248b
L_1f11:
    push 0x218
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0x10
    push 0
    push 0xbb
    push 0x63
    push 0x91
    push 0xd
    les bx, [bp - 4]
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
    push -0x10
    push 0
    push 0xbb
    push 0xc3
    push 0x91
    push 0x6c
    les bx, [bp - 4]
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
    push -0x10
    push 0
    push 0xbb
    push 0x124
    push 0x91
    push 0xcc
    les bx, [bp - 4]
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
    push -2
    push 0
    push 0x86
    push 0x63
    push 0x4e
    push 0xd
    les bx, [bp - 4]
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
    push -2
    push 0
    push 0x86
    push 0xc3
    push 0x4e
    push 0x6c
    les bx, [bp - 4]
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
    push -2
    push 0
    push 0x86
    push 0x124
    push 0x4e
    push 0xcc
    les bx, [bp - 4]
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
    push 3
    push 0
    push 0x3e
    push 0x63
    push 1
    push 0xd
    les bx, [bp - 4]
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
    push 3
    push 0
    push 0x3e
    push 0xc3
    push 1
    push 0x6c
    les bx, [bp - 4]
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
    push 3
    push 0
    push 0x3e
    push 0x124
    push 1
    push 0xcc
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x219
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0x10
    push 0
    push 0xbb
    push 0x63
    push 0x91
    push 0xd
    les bx, [bp - 4]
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
    push -0x10
    push 0
    push 0xbb
    push 0xc3
    push 0x91
    push 0x6c
    les bx, [bp - 4]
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
    push -0x10
    push 0
    push 0xbb
    push 0x124
    push 0x91
    push 0xcc
    les bx, [bp - 4]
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
    push -2
    push 0
    push 0x86
    push 0x63
    push 0x4e
    push 0xd
    les bx, [bp - 4]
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
    push -2
    push 0
    push 0x86
    push 0xc3
    push 0x4e
    push 0x6c
    les bx, [bp - 4]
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
    push -2
    push 0
    push 0x86
    push 0x124
    push 0x4e
    push 0xcc
    les bx, [bp - 4]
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
    push 3
    push 0
    push 0x3e
    push 0x63
    push 1
    push 0xd
    les bx, [bp - 4]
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
    push 3
    push 0
    push 0x3e
    push 0xc3
    push 1
    push 0x6c
    les bx, [bp - 4]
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
    push 3
    push 0
    push 0x3e
    push 0x124
    push 1
    push 0xcc
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_2494
L_248b:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_2494:
    add si, 3
    mov si, 0xc7
    cmp byte [bp + 6], 0
    jne short L_24a3
    jmp near L_2575
L_24a3:
    push 0x1ef
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 1
    push -0xa
    push 0x81
    push 0xee
    push 0x3b
    push 0x47
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1f0
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 1
    push -0xa
    push 0x81
    push 0xee
    push 0x3b
    push 0x47
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_25b7
L_2575:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_25b7:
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
    mov si, 0xc8
    cmp byte [bp + 6], 0
    jne short L_2693
    jmp near L_2892
L_2693:
    push 0x1d5
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 9
    push 0
    push 0xb7
    push 0x5c
    push 0x76
    push 9
    les bx, [bp - 4]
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
    push 9
    push 0
    push 0xb7
    push 0xbf
    push 0x76
    push 0x6c
    les bx, [bp - 4]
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
    push 9
    push 0
    push 0xb7
    push 0x123
    push 0x76
    push 0xcf
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1d6
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 9
    push 0
    push 0xb7
    push 0x5c
    push 0x76
    push 9
    les bx, [bp - 4]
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
    push 9
    push 0
    push 0xb7
    push 0xbf
    push 0x76
    push 0x6c
    les bx, [bp - 4]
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
    push 9
    push 0
    push 0xb7
    push 0x123
    push 0x76
    push 0xcf
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_2960
L_2892:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_2960:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0xcb
    cmp byte [bp + 6], 0
    jne short L_2975
    jmp near L_2b6c
L_2975:
    push 0x1df
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xf
    push 0
    push 0xb4
    push 0x55
    push 0x8c
    push 2
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x73
    push 0x55
    push 0x4b
    push 2
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x3b
    push 0x55
    push 0x13
    push 2
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1e0
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xf
    push 0
    push 0xb4
    push 0x55
    push 0x8c
    push 2
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x73
    push 0x55
    push 0x4b
    push 2
    les bx, [bp - 4]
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
    push -0xf
    push 0
    push 0x3b
    push 0x55
    push 0x13
    push 2
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp near L_2c3a
L_2b6c:
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
    call 0x13ed:0x0020   ; [reloc]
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
L_2c3a:
    push si
    call 0x134c:0x0075   ; [reloc]
    add sp, 2
    mov si, 0xce
    cmp byte [bp + 6], 0
    jne short L_2c4f
    jmp near L_31c3
L_2c4f:
    push 0x1e6
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -9
    push 0
    push 0xb3
    push 0x5d
    push 0x85
    push 2
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0xb3
    push 0xc0
    push 0x85
    push 0x6b
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0xb3
    push 0x130
    push 0x85
    push 0xd7
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x72
    push 0x5d
    push 0x44
    push 2
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x72
    push 0xc0
    push 0x44
    push 0x6b
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x72
    push 0x130
    push 0x44
    push 0xd7
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x3a
    push 0x5d
    push 0xc
    push 2
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x3a
    push 0xc0
    push 0xc
    push 0x6b
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x3a
    push 0x130
    push 0xc
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1f1
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -9
    push 0
    push 0xb3
    push 0x5d
    push 0x85
    push 2
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0xb3
    push 0xc0
    push 0x85
    push 0x6b
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0xb3
    push 0x130
    push 0x85
    push 0xd7
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x72
    push 0x5d
    push 0x44
    push 2
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x72
    push 0xc0
    push 0x44
    push 0x6b
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x72
    push 0x130
    push 0x44
    push 0xd7
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x3a
    push 0x5d
    push 0xc
    push 2
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x3a
    push 0xc0
    push 0xc
    push 0x6b
    les bx, [bp - 4]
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
    push -9
    push 0
    push 0x3a
    push 0x130
    push 0xc
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_31cc
L_31c3:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_31cc:
    mov si, 0xd1
    cmp byte [bp + 6], 0
    jne short L_31d8
    jmp near L_374c
L_31d8:
    push 0x1e1
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xe
    push -3
    push 0xb4
    push 0x55
    push 0x8c
    push 2
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0xb4
    push 0xbf
    push 0x8c
    push 0x6c
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0xb4
    push 0x12a
    push 0x8c
    push 0xd7
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x73
    push 0x55
    push 0x4b
    push 2
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x73
    push 0xbf
    push 0x4b
    push 0x6c
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x73
    push 0x12a
    push 0x4b
    push 0xd7
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x3b
    push 0x55
    push 0x13
    push 2
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x3b
    push 0xbf
    push 0x13
    push 0x6c
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x3b
    push 0x12a
    push 0x13
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1e2
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -0xe
    push -3
    push 0xb4
    push 0x55
    push 0x8c
    push 2
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0xb4
    push 0xbf
    push 0x8c
    push 0x6c
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0xb4
    push 0x12a
    push 0x8c
    push 0xd7
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x73
    push 0x55
    push 0x4b
    push 2
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x73
    push 0xbf
    push 0x4b
    push 0x6c
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x73
    push 0x12a
    push 0x4b
    push 0xd7
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x3b
    push 0x55
    push 0x13
    push 2
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x3b
    push 0xbf
    push 0x13
    push 0x6c
    les bx, [bp - 4]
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
    push -0xe
    push -3
    push 0x3b
    push 0x12a
    push 0x13
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_3755
L_374c:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_3755:
    mov si, 0xd4
    cmp byte [bp + 6], 0
    jne short L_3761
    jmp near L_3cdb
L_3761:
    push 0x1e3
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 5
    push -0xa
    push 0xc0
    push 0x55
    push 0x85
    push 2
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0xc0
    push 0xbf
    push 0x85
    push 0x6c
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0xc0
    push 0x12a
    push 0x85
    push 0xd7
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x84
    push 0x55
    push 0x49
    push 2
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x84
    push 0xbf
    push 0x49
    push 0x6c
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x84
    push 0x12a
    push 0x49
    push 0xd7
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x48
    push 0x55
    push 0xd
    push 2
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x48
    push 0xbf
    push 0xd
    push 0x6c
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x48
    push 0x12a
    push 0xd
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    push 0x1e4
    call 0x134c:0x005c   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 5
    push -0xa
    push 0xc0
    push 0x55
    push 0x85
    push 2
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0xc0
    push 0xbf
    push 0x85
    push 0x6c
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0xc0
    push 0x12a
    push 0x85
    push 0xd7
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x84
    push 0x55
    push 0x49
    push 2
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x84
    push 0xbf
    push 0x49
    push 0x6c
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x84
    push 0x12a
    push 0x49
    push 0xd7
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x48
    push 0x55
    push 0xd
    push 2
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x48
    push 0xbf
    push 0xd
    push 0x6c
    les bx, [bp - 4]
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
    push 5
    push -0xa
    push 0x48
    push 0x12a
    push 0xd
    push 0xd7
    les bx, [bp - 4]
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
    push word [bp - 2]
    push word [bp - 4]
    call 0x134c:0x0066   ; [reloc]
    add sp, 4
    jmp short L_3ce4
L_3cdb:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_3ce4:
    mov si, 0xd7
    cmp byte [bp + 6], 0
    je short L_3cfe
    push si
    push 0x1fb
    push 0x1fa
    call 0x134c:0x0057   ; [reloc]
    add sp, 6
    jmp short L_3d07
L_3cfe:
    push si
    call 0x13ed:0x002a   ; [reloc]
    add sp, 2
L_3d07:
    pop si
    leave
    retf
