; reconstructed from STRONG.EXE flat seg 3aff (7553 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x302
    push si
    push di
    TRR 0x33, si, si
    jmp short L_0054
L_000d:
    les bx, [bp + 6]
    les bx, [es:bx + 0x300]
    mov al, byte [es:bx + si]
    mov byte [bp - 1], al
    cmp byte [bp - 1], 0x50
    jb short L_0031
    cmp byte [bp - 1], 0x7f
    ja short L_0031
    mov al, byte [bp - 1]
    add al, 0x50
    mov byte [bp - 1], al
    jmp short L_0045
L_0031:
    cmp byte [bp - 1], 0x80
    jb short L_0045
    cmp byte [bp - 1], 0xcf
    ja short L_0045
    mov al, byte [bp - 1]
    add al, 0xd0
    mov byte [bp - 1], al
L_0045:
    les bx, [bp + 6]
    les bx, [es:bx + 0x300]
    mov al, byte [bp - 1]
    mov byte [es:bx + si], al
    inc si
L_0054:
    cmp si, 0xfa00
    jb short L_000d
    push 0x300
    push word [bp + 8]
    push word [bp + 6]
    push ss
    lea ax, [bp - 0x302]
    push ax
    call 0x0000:0x26d7   ; [reloc]
    add sp, 0xa
    TRR 0x33, si, si
    jmp near L_00ff
L_0076:
    TRR 0x8b, di, si
    cmp si, 0x50
    jb short L_008c
    cmp si, 0x9f
    ja short L_008c
    TRR 0x8b, ax, si
    add ax, strict word 0x30
    TRR 0x8b, di, ax
    jmp short L_009f
L_008c:
    cmp si, 0xa0
    jb short L_009f
    cmp si, 0xcf
    ja short L_009f
    TRR 0x8b, ax, si
    sub ax, strict word 0x50
    TRR 0x8b, di, ax
L_009f:
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, bx, di
    lea ax, [bp - 0x302]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    TRR 0x8b, dx, si
    shl dx, 1
    TRR 0x03, dx, si
    les bx, [bp + 6]
    TRR 0x03, bx, dx
    mov byte [es:bx], al
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, bx, di
    inc bx
    lea ax, [bp - 0x302]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    TRR 0x8b, dx, si
    shl dx, 1
    TRR 0x03, dx, si
    inc dx
    les bx, [bp + 6]
    TRR 0x03, bx, dx
    mov byte [es:bx], al
    TRR 0x8b, bx, di
    shl bx, 1
    TRR 0x03, bx, di
    add bx, 2
    lea ax, [bp - 0x302]
    TRR 0x03, bx, ax
    mov al, byte [ss:bx]
    TRR 0x8b, dx, si
    shl dx, 1
    TRR 0x03, dx, si
    add dx, 2
    les bx, [bp + 6]
    TRR 0x03, bx, dx
    mov byte [es:bx], al
    inc si
L_00ff:
    cmp si, 0x100
    jae short L_0108
    jmp near L_0076
L_0108:
    pop di
    pop si
    leave
    retf
L_010c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    TRR 0x33, si, si
    mov ax, word [0x47fc]
    mov dx, word [0x47fa]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_016a
L_0124:
    les bx, [bp - 4]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    les bx, [bp - 4]
    push word [es:bx + 3]
    push word [es:bx + 1]
    les bx, [bp - 4]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push si
    push word [bp - 2]
    push word [bp - 4]
    push ds
    push 0x4802
    call 0x0000:0x2747   ; [reloc]
    add sp, 0x16
    inc si
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xb]
    mov dx, word [es:bx + 9]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_016a:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_0124
    push si
    push ds
    push 0x481d
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12bb:0x007a   ; [reloc]
    TRR 0x33, si, si
    mov ax, word [0x47f8]
    mov dx, word [0x47f6]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    jmp short L_01db
L_0195:
    les bx, [bp - 4]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    les bx, [bp - 4]
    push word [es:bx + 3]
    push word [es:bx + 1]
    les bx, [bp - 4]
    push word [es:bx + 7]
    push word [es:bx + 5]
    push si
    push word [bp - 2]
    push word [bp - 4]
    push ds
    push 0x4829
    call 0x0000:0x2747   ; [reloc]
    add sp, 0x16
    inc si
    les bx, [bp - 4]
    mov ax, word [es:bx + 0xf]
    mov dx, word [es:bx + 0xd]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
L_01db:
    mov ax, word [bp - 4]
    or ax, word [bp - 2]
    jne short L_0195
    push si
    push ds
    push 0x4847
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12bb:0x007a   ; [reloc]
    pop si
    leave
    retf
L_01f8:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push 0
    push 0
    push word [bp + 6]
    call 0x12cb:0x0020   ; [reloc]
    add sp, 6
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push 0
    push 0x14
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12a6:0x010b   ; [reloc]
    add sp, 8
    push 0
    push 0xff
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12a6:0x010b   ; [reloc]
    add sp, 8
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_024e:
    push bp
    TRR 0x8b, bp, sp
    les bx, [bp + 6]
    push word [es:bx + 0x306]
    push word [es:bx + 0x304]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    pop bp
    retf
L_0276:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov cx, word [bp + 6]
    TRR 0x33, di, di
    jmp near L_0320
L_0283:
    TRR 0x33, si, si
    jmp near L_0317
L_0288:
    TRR 0x8b, ax, cx
    TRR 0x03, ax, di
    mov dx, 0xc
    imul dx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    mov ax, word [bp + 8]
    TRR 0x03, ax, di
    mov bx, 0xc
    push dx
    imul bx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, cx
    TRR 0x03, ax, di
    mov dx, 0xc
    imul dx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4232]
    mov dx, word [es:bx + 0x4230]
    push ax
    mov ax, word [bp + 8]
    TRR 0x03, ax, di
    mov bx, 0xc
    push dx
    imul bx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    inc si
L_0317:
    cmp si, 3
    jge short L_031f
    jmp near L_0288
L_031f:
    inc di
L_0320:
    cmp di, 3
    jge short L_0328
    jmp near L_0283
L_0328:
    pop di
    pop si
    pop bp
    retf
L_032c:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
    mov cx, word [bp + 8]
    TRR 0x33, si, si
    jmp near L_03c1
L_033c:
    TRR 0x8b, ax, di
    mov dx, 0xc
    imul dx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dd2]
    mov dx, word [es:bx + 0x4dd0]
    push ax
    TRR 0x8b, ax, cx
    mov bx, 0xc
    push dx
    imul bx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4dd2], dx
    mov word [es:bx + 0x4dd0], ax
    TRR 0x8b, ax, di
    mov dx, 0xc
    imul dx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4232]
    mov dx, word [es:bx + 0x4230]
    push ax
    TRR 0x8b, ax, cx
    mov bx, 0xc
    push dx
    imul bx
    TRR 0x8b, dx, si
    shl dx, 2
    TRR 0x03, ax, dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    pop ax
    pop dx
    mov word [es:bx + 0x4232], dx
    mov word [es:bx + 0x4230], ax
    inc si
L_03c1:
    cmp si, 3
    jge short L_03c9
    jmp near L_033c
L_03c9:
    pop di
    pop si
    pop bp
    retf
L_03cd:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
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
    pop si
    pop bp
    retf
L_04a7:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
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
    mov ax, word [es:bx + 0x4de2]
    mov dx, word [es:bx + 0x4de0]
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
    mov word [es:bx + 0x4dde], dx
    mov word [es:bx + 0x4ddc], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4de2]
    mov dx, word [es:bx + 0x4de0]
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
    mov word [es:bx + 0x4de6], dx
    mov word [es:bx + 0x4de4], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dee]
    mov dx, word [es:bx + 0x4dec]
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
    mov word [es:bx + 0x4dea], dx
    mov word [es:bx + 0x4de8], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4dee]
    mov dx, word [es:bx + 0x4dec]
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
    mov word [es:bx + 0x4df2], dx
    mov word [es:bx + 0x4df0], ax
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
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4242]
    mov dx, word [es:bx + 0x4240]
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
    mov word [es:bx + 0x423e], dx
    mov word [es:bx + 0x423c], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x4242]
    mov dx, word [es:bx + 0x4240]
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
    mov word [es:bx + 0x4246], dx
    mov word [es:bx + 0x4244], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x424e]
    mov dx, word [es:bx + 0x424c]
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
    mov word [es:bx + 0x424a], dx
    mov word [es:bx + 0x4248], ax
    TRR 0x8b, ax, si
    mov dx, 0xc
    imul dx
    mov dx, 0x95d   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov ax, word [es:bx + 0x424e]
    mov dx, word [es:bx + 0x424c]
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
    mov word [es:bx + 0x4252], dx
    mov word [es:bx + 0x4250], ax
    pop si
    pop bp
    retf
L_0721:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
L_0729:
    cmp word [bp + 0xe], 0
    jg short L_073d
    jl short L_0738
    cmp word [bp + 0xc], 0xc000
    jae short L_073d
L_0738:
    mov si, word [bp + 0xc]
    jmp short L_0740
L_073d:
    mov si, 0xc000
L_0740:
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp + 0xa], dx
    mov word [bp + 8], ax
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    push di
    call 0x0000:0x2fa8   ; [reloc]
    add sp, 8
    add word [bp + 8], si
    sub word [bp + 0xc], si
    sbb word [bp + 0xe], 0
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    jne short L_0729
    pop di
    pop si
    pop bp
    retf
L_077a:
    push bp
    TRR 0x8b, bp, sp
    push si
    push di
    mov di, word [bp + 6]
L_0782:
    cmp word [bp + 0xe], 0
    jg short L_0796
    jl short L_0791
    cmp word [bp + 0xc], 0xc000
    jae short L_0796
L_0791:
    mov si, word [bp + 0xc]
    jmp short L_0799
L_0796:
    mov si, 0xc000
L_0799:
    push word [bp + 0xa]
    push word [bp + 8]
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp + 0xa], dx
    mov word [bp + 8], ax
    push si
    push word [bp + 0xa]
    push word [bp + 8]
    push di
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    add word [bp + 8], si
    sub word [bp + 0xc], si
    sbb word [bp + 0xe], 0
    mov ax, word [bp + 0xc]
    or ax, word [bp + 0xe]
    jne short L_0782
    pop di
    pop si
    pop bp
    retf
L_07d3:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 6
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x9088], 0x4f
    jae short L_081d
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x9088]
    inc word [es:0x9088]
    mov dx, 0xb0
    imul dx
    mov dx, 0x1410   ; [reloc]
    mov es, dx
    mov dx, word [es:0x908a]
    TRR 0x03, dx, ax
    push word [es:0x908c]
    push dx
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 4], dx
    mov word [bp - 6], ax
    jmp short L_0827
L_081d:
    push 0x36
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0827:
    push 0
    push 0xb0
    push word [bp - 4]
    push word [bp - 6]
    call 0x0000:0x2642   ; [reloc]
    add sp, 8
    TRR 0x33, di, di
    jmp near L_08dc
L_083f:
    TRR 0x8b, ax, di
    mov dx, 0x1e
    imul dx
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_0858
    jmp near L_08e4
L_0858:
    TRR 0x8b, ax, di
    mov dx, 0x1e
    imul dx
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx]
    mov ah, 0
    mov word [bp - 2], ax
    TRR 0x8b, ax, di
    mov dx, 0x1e
    imul dx
    mov dx, word [bp + 8]
    mov bx, word [bp + 6]
    TRR 0x03, bx, ax
    mov ax, word [bp - 2]
    shl ax, 2
    mov es, word [bp - 4]
    push dx
    push bx
    mov bx, word [bp - 6]
    TRR 0x03, bx, ax
    pop ax
    pop dx
    mov word [es:bx + 2], dx
    mov word [es:bx], ax
    TRR 0x33, si, si
    jmp short L_08c5
L_0898:
    TRR 0x0b, si, si
    jne short L_08bf
    call 0x13ed:0x0020   ; [reloc]
    mov bx, word [bp - 2]
    shl bx, 2
    mov es, word [bp - 4]
    push ax
    push dx
    push bx
    mov bx, word [bp - 6]
    pop ax
    TRR 0x03, bx, ax
    pop ax
    mov word [es:bx + 0x5a], ax
    pop ax
    mov word [es:bx + 0x58], ax
    jmp short L_08c4
L_08bf:
    call 0x13ed:0x0020   ; [reloc]
L_08c4:
    inc si
L_08c5:
    TRR 0x8b, ax, di
    mov dx, 0x1e
    imul dx
    les bx, [bp + 6]
    TRR 0x03, bx, ax
    mov al, byte [es:bx + 0x1b]
    mov ah, 0
    TRR 0x3b, ax, si
    ja short L_0898
    inc di
L_08dc:
    cmp di, word [bp + 0xa]
    jae short L_08e4
    jmp near L_083f
L_08e4:
    mov dx, word [bp - 4]
    mov ax, word [bp - 6]
    pop di
    pop si
    leave
    retf
L_08ee:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    cmp word [0x90b6], 0xd93
    jae short L_0932
    mov bx, word [0x90b6]
    inc word [0x90b6]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x15
    call 0x0000:0x0938   ; [reloc]
    push ax
    push dx
    mov dx, word [0x90be]
    mov ax, word [0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_093c
L_0932:
    push 0x24
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_093c:
    les bx, [bp - 4]
    mov ax, word [bp + 0xc]
    mov dx, word [bp + 0xa]
    mov word [es:bx + 7], ax
    mov word [es:bx + 5], dx
    les bx, [bp - 4]
    mov byte [es:bx], 0
    les bx, [bp - 4]
    mov ax, word [0x4800]
    mov dx, word [0x47fe]
    mov word [es:bx + 3], ax
    mov word [es:bx + 1], dx
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    mov ax, word [bp + 0xc]
    mov dx, word [bp + 0xa]
    add word [0x47fe], dx
    adc word [0x4800], ax
    les bx, [bp - 4]
    mov word [es:bx + 0xb], 0
    mov word [es:bx + 9], 0
    les bx, [bp - 4]
    mov word [es:bx + 0xf], 0
    mov word [es:bx + 0xd], 0
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push word [0x90b4]
    push cs
    call L_0721
    add sp, 0xa
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
    leave
    retf
L_09ce:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 8
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    TRR 0x8b, bx, ax
    cmp bx, 5
    ja short L_09ea
    shl bx, 1
    db 0x2e,0xff,0xa7,0x69,0x0b   ; jmp word ptr cs:[bx + 0xb69]
L_09ea:
    push 0x18
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
    mov dx, word [bp + 8]
    mov ax, word [bp + 6]
    jmp near L_0b67
    db 0xc4,0x5e,0x06,0x26,0x8b,0x47,0x03,0x26,0x8b,0x57,0x01,0x83,0xc2,0x09,0x15,0x00,0x00,0x89,0x46,0xfa,0x89,0x56,0xf8,0xeb,0x46,0xc4,0x5e,0x06,0x26,0x8b,0x47,0x08,0x26,0x8b,0x57,0x06,0x83,0xc2,0x0e,0x15,0x00,0x00,0x89,0x46,0xfa,0x89,0x56,0xf8,0xeb,0x2d,0xc4,0x5e,0x06,0x26,0x8b,0x47,0x05,0x05,0x0d,0x00,0xc7,0x46,0xfa,0x00,0x00,0x89,0x46,0xf8,0xeb,0x19,0xc4,0x5e,0x06,0x26,0x8b,0x47,0x0e,0x26,0x8b,0x57,0x0c,0x83,0xc2,0x14,0x15,0x00,0x00,0x89,0x46,0xfa,0x89,0x56,0xf8,0xeb,0x00,0x81,0x3e,0xb6,0x90,0x93,0x0d,0x73,0x36,0x8b,0x1e,0xb6,0x90,0xff,0x06,0xb6,0x90,0x33,0xc9,0x33,0xd2,0xb8,0x15,0x00,0x9a,0x38,0x09,0x00,0x00,0x50,0x52,0x8b,0x16,0xbe,0x90,0xa1,0xbc,0x90,0x59,0x5b,0x9a,0xd4,0x0a,0x00,0x00,0x52,0x50,0x9a,0x25,0x00,0xa6,0x12,0x83,0xc4,0x04,0x89,0x56,0xfe,0x89,0x46,0xfc,0xeb,0x0a,0x6a,0x24,0x9a,0x20,0x00,0xce,0x12,0x83,0xc4,0x02,0xc4,0x5e,0xfc,0x8b,0x46,0xfa,0x8b,0x56,0xf8,0x26,0x89,0x47,0x07,0x26,0x89,0x57,0x05,0xc4,0x5e,0xfc,0x26,0xc6,0x07,0x00,0xc4,0x5e,0xfc,0xa1,0x00,0x48,0x8b,0x16,0xfe,0x47,0x26,0x89,0x47,0x03,0x26,0x89,0x57,0x01,0xc4,0x5e,0xfc,0x26,0xc7,0x47,0x13,0x00
L_0ad6:
    add byte [0x47c7], ah
    adc word [bx + si], ax
    add byte [bx + di + 0x4800], ah
    mov dx, word [0x47fe]
    add dx, word [bp - 8]
    adc ax, word [bp - 6]
    mov word [0x4800], ax
    mov word [0x47fe], dx
    les bx, [bp - 4]
    mov word [es:bx + 0xb], 0
    mov word [es:bx + 9], 0
    les bx, [bp - 4]
    mov word [es:bx + 0xf], 0
    mov word [es:bx + 0xd], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0b3c
    push word [bp - 6]
    push word [bp - 8]
    les bx, [bp + 6]
    mov al, byte [es:bx]
    mov ah, 0
    push ax
    push ds
    push 0x4855
    call 0x0000:0x2747   ; [reloc]
    add sp, 0xa
    call 0x12a6:0x0057   ; [reloc]
L_0b3c:
    push word [bp - 6]
    push word [bp - 8]
    push word [bp + 8]
    push word [bp + 6]
    push word [0x90b4]
    push cs
    call L_0721
    add sp, 0xa
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov dx, word [bp - 2]
    mov ax, word [bp - 4]
L_0b67:
    leave
    retf
    db 0xf4,0x09,0xfd,0x09,0x16,0x0a,0x2f,0x0a,0x43,0x0a,0x5c,0x0a
L_0b75:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 2
    mov al, byte [bp + 6]
    mov ah, 0
    push ax
    mov ax, 0x100
    pop dx
    TRR 0x2b, ax, dx
    cwd
    push dx
    push ax
    push 0xf
    push 0x4240
    call 0x0000:0x09c4   ; [reloc]
    mov word [bp - 2], ax
    mov ax, word [bp - 2]
    leave
    retf
L_0b9c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x28
    push si
    push di
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7aa], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x7ab], 1
    mov word [bp - 6], 0
    mov word [bp - 8], 0
    TRR 0x33, si, si
    jmp near L_0ecd
L_0bc9:
    push ds
    push 0x4867
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x9f,0x00,0x00   ; mov bx, word ptr es:[bx]
    shl bx, 2
    mov ax, 0xef4   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x0000:0x2deb   ; [reloc]
    add sp, 8
    TRR 0x0b, ax, dx
    je short L_0c0b
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x114], 0
    jmp short L_0c1b
L_0c0b:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    mov word [es:bx + 0x114], 1
L_0c1b:
    cmp byte [bp + 6], 0
    jne short L_0c24
    jmp near L_0eb3
L_0c24:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    cmp word [es:bx + 0x114], 0
    jne short L_0c38
    jmp near L_0d8d
L_0c38:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1337:0x002a   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    push 0
    push 0x20
    push ss
    lea ax, [bp - 0x28]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_0c70
    push 0x20
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0c70:
    mov al, byte [bp - 0xd]
    mov ah, 0
    TRR 0x33, dx, dx
    mov bl, byte [bp - 0xc]
    mov bh, 0
    push ax
    push dx
    TRR 0x33, dx, dx
    mov cl, 8
    TRR 0x8b, ax, bx
    call 0x0000:0x0a72   ; [reloc]
    pop bx
    pop cx
    TRR 0x03, cx, ax
    TRR 0x13, bx, dx
    mov al, byte [bp - 0xb]
    mov ah, 0
    add cx, 0
    TRR 0x13, bx, ax
    sub cx, 2
    sbb bx, 0
    mov word [bp - 2], bx
    mov word [bp - 4], cx
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    add dx, 0xd
    adc ax, strict word 0
    push ax
    push dx
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x703   ; [reloc]
    mov es, cx
    db 0x26,0x89,0x97,0x02,0x00   ; mov word ptr es:[bx + 2], dx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx], 3
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 3], 0
    mov word [es:bx + 1], 0
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 4]
    mov word [es:bx + 5], ax
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    cmp ax, word [bp - 6]
    jb short L_0d37
    jne short L_0d25
    cmp dx, word [bp - 8]
    jb short L_0d37
L_0d25:
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    add dx, 0xd
    adc ax, strict word 0
    mov word [bp - 6], ax
    mov word [bp - 8], dx
L_0d37:
    push word [bp - 2]
    push word [bp - 4]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, strict word 0xd
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_0d6c
    push 0x20
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0d6c:
    mov al, byte [bp - 0xa]
    push ax
    push cs
    call L_0b75
    add sp, 2
    TRR 0x8b, bx, si
    shl bx, 2
    mov dx, 0x703   ; [reloc]
    mov es, dx
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0xb], ax
    jmp near L_0e79
L_0d8d:
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1337:0x0057   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    add dx, 0xd
    adc ax, strict word 0
    push ax
    push dx
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x703   ; [reloc]
    mov es, cx
    db 0x26,0x89,0x97,0x02,0x00   ; mov word ptr es:[bx + 2], dx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov byte [es:bx], 3
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 3], 0
    mov word [es:bx + 1], 0
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov ax, word [bp - 4]
    mov word [es:bx + 5], ax
    TRR 0x8b, bx, si
    shl bx, 1
    mov ax, 0x118e   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    call 0x1337:0x002a   ; [reloc]
    add sp, 2
    TRR 0x8b, di, ax
    push word [bp - 2]
    push word [bp - 4]
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0x8b,0x87,0x00,0x00   ; mov ax, word ptr es:[bx]
    add ax, strict word 0xd
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    push ax
    push di
    call 0x1337:0x0039   ; [reloc]
    add sp, 0xa
    TRR 0x0b, ax, dx
    je short L_0e64
    push 0x20
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0e64:
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xc4,0x9f,0x00,0x00   ; les bx, ptr es:[bx]
    mov word [es:bx + 0xb], 0
L_0e79:
    push di
    call 0x1337:0x002f   ; [reloc]
    add sp, 2
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x703   ; [reloc]
    mov es, ax
    db 0x26,0xff,0xb7,0x02,0x00   ; push word ptr es:[bx + 2]
    db 0x26,0xff,0xb7,0x00,0x00   ; push word ptr es:[bx]
    push cs
    call L_09ce
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x703   ; [reloc]
    mov es, cx
    db 0x26,0x89,0x97,0x02,0x00   ; mov word ptr es:[bx + 2], dx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
    jmp short L_0ecc
L_0eb3:
    call 0x13ed:0x0020   ; [reloc]
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x703   ; [reloc]
    mov es, cx
    db 0x26,0x89,0x97,0x02,0x00   ; mov word ptr es:[bx + 2], dx
    db 0x26,0x89,0x87,0x00,0x00   ; mov word ptr es:[bx], ax
L_0ecc:
    inc si
L_0ecd:
    cmp si, 0x8a
    jge short L_0ed6
    jmp near L_0bc9
L_0ed6:
    pop di
    pop si
    leave
    retf
L_0eda:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    cmp word [0x90b6], 0xd93
    jae short L_0f1e
    mov bx, word [0x90b6]
    inc word [0x90b6]
    TRR 0x33, cx, cx
    TRR 0x33, dx, dx
    mov ax, 0x15
    call 0x0000:0x0938   ; [reloc]
    push ax
    push dx
    mov dx, word [0x90be]
    mov ax, word [0x90bc]
    pop cx
    pop bx
    call 0x0000:0x0ad4   ; [reloc]
    push dx
    push ax
    call 0x12a6:0x0025   ; [reloc]
    add sp, 4
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    jmp short L_0f28
L_0f1e:
    push 0x24
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0f28:
    les bx, [bp - 4]
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [es:bx + 7], ax
    mov word [es:bx + 5], dx
    les bx, [bp - 4]
    mov byte [es:bx], 0
    les bx, [bp - 4]
    mov ax, word [0x4800]
    mov dx, word [0x47fe]
    mov word [es:bx + 3], ax
    mov word [es:bx + 1], dx
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    add word [0x47fe], dx
    adc word [0x4800], ax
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
L_0f95:
    push bp
    TRR 0x8b, bp, sp
    mov ax, word [bp + 0xa]
    or ax, word [bp + 0xc]
    jne short L_0faa
    push 0x58
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0faa:
    push word [bp + 0xc]
    push word [bp + 0xa]
    push word [bp + 8]
    push word [bp + 6]
    push word [0x90b4]
    push cs
    call L_0721
    add sp, 0xa
    push word [bp + 0xc]
    push word [bp + 0xa]
    push cs
    call L_0eda
    add sp, 4
    pop bp
    retf
L_0fd0:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x10
    push si
    push di
    push word [bp + 8]
    push word [bp + 6]
    call 0x1337:0x0066   ; [reloc]
    add sp, 4
    TRR 0x8b, di, ax
    TRR 0x0b, di, di
    jge short L_0ff6
    push 0x23
    call 0x12ce:0x0020   ; [reloc]
    add sp, 2
L_0ff6:
    push di
    call 0x0000:0x238b   ; [reloc]
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    mov ax, word [bp - 2]
    mov dx, word [bp - 4]
    mov word [bp - 6], ax
    mov word [bp - 8], dx
    cmp byte [bp + 0xa], 0
    je short L_101f
    add word [bp - 8], 0xf
    adc word [bp - 6], 0
L_101f:
    push word [bp - 6]
    push word [bp - 8]
    push cs
    call L_0eda
    add sp, 4
    mov word [bp - 0xe], dx
    mov word [bp - 0x10], ax
    cmp word [bp - 6], 0
    jl short L_1056
    jne short L_1041
    cmp word [bp - 8], 0xc000
    jb short L_1056
L_1041:
    push 0
    push 0xc000
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    jmp short L_10c1
L_1056:
    push word [bp - 6]
    push word [bp - 8]
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    jmp short L_10c1
    db 0xeb,0x53
L_106e:
    cmp word [bp - 6], 0
    jl short L_1082
    jne short L_107d
    cmp word [bp - 8], 0xc000
    jb short L_1082
L_107d:
    mov si, 0xc000
    jmp short L_1085
L_1082:
    mov si, word [bp - 8]
L_1085:
    push si
    push 0
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x0000:0x2666   ; [reloc]
    add sp, 8
    push si
    push word [bp - 0xa]
    push word [bp - 0xc]
    push di
    call 0x0000:0x0d07   ; [reloc]
    add sp, 8
    push 0
    push si
    push word [bp - 0xa]
    push word [bp - 0xc]
    push word [0x90b4]
    push cs
    call L_0721
    add sp, 0xa
    sub word [bp - 8], si
    sbb word [bp - 6], 0
L_10c1:
    mov ax, word [bp - 8]
    or ax, word [bp - 6]
    jne short L_106e
    push di
    call 0x0000:0x2225   ; [reloc]
    add sp, 2
    push word [bp - 0xa]
    push word [bp - 0xc]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    mov dx, word [bp - 0xe]
    mov ax, word [bp - 0x10]
    pop di
    pop si
    leave
    retf
L_10ea:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp - 4]
    mov ax, word [es:bx + 0x11]
    or ax, word [es:bx + 0x13]
    je short L_112b
    les bx, [bp - 4]
    push word [es:bx + 0x13]
    push word [es:bx + 0x11]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
L_112b:
    leave
    retf
L_112d:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    mov ax, word [bp + 8]
    mov dx, word [bp + 6]
    mov word [bp - 2], ax
    mov word [bp - 4], dx
    les bx, [bp - 4]
    mov word [es:bx + 0x13], 0
    mov word [es:bx + 0x11], 0
    leave
    retf
L_1150:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 0x30c
    push si
    push di
    push word [0x90d2]
    push word [0x90d0]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 6], dx
    mov word [bp - 8], ax
    push ss
    lea ax, [bp - 0x30c]
    push ax
    push word [bp - 6]
    push word [bp - 8]
    call 0x13c2:0x002f   ; [reloc]
    add sp, 8
    push dx
    push ax
    push cs
    call L_10ea
    add sp, 4
    push ss
    lea ax, [bp - 0x30c]
    push ax
    call 0x12a6:0x011f   ; [reloc]
    add sp, 4
    push word [0x90d2]
    push word [0x90d0]
    push cs
    call L_10ea
    add sp, 4
    push word [0x90ce]
    push word [0x90cc]
    call 0x1337:0x0020   ; [reloc]
    add sp, 4
    mov word [bp - 0xa], dx
    mov word [bp - 0xc], ax
    push 8
    push word [bp - 0xa]
    push word [bp - 0xc]
    push 0x1410   ; [reloc]
    push 0x89a1
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    push word [0x90ce]
    push word [0x90cc]
    push cs
    call L_10ea
    add sp, 4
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
    TRR 0x8b, di, dx
    push di
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push di
    push 0
    push word [0x90ca]
    push word [0x90c8]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push word [0x90ca]
    push word [0x90c8]
    push cs
    call L_10ea
    add sp, 4
    push di
    push 0
    call 0x12c4:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a27], dx
    mov word [es:0x8a25], ax
    push di
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push di
    push 0
    push word [0x90c6]
    push word [0x90c4]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push word [0x90c6]
    push word [0x90c4]
    push cs
    call L_10ea
    add sp, 4
    push di
    push 0
    call 0x12c4:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a23], dx
    mov word [es:0x8a21], ax
    push di
    push 0
    push 0xc7
    push 0x13f
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push di
    push 0
    push word [0x90c2]
    push word [0x90c0]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    push word [0x90c2]
    push word [0x90c0]
    push cs
    call L_10ea
    add sp, 4
    push di
    push 0
    call 0x12c4:0x0025   ; [reloc]
    add sp, 4
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a1f], dx
    mov word [es:0x8a1d], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8a1f]
    mov dx, word [es:0x8a1d]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8a1b], ax
    mov word [es:0x8a19], dx
    TRR 0x33, si, si
    jmp near L_13b9
L_1318:
    push di
    push 0
    push 0x11
    push 0x11
    push 0
    push 0
    call 0x12a6:0x00f2   ; [reloc]
    add sp, 0xc
    push di
    push 0
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7460]
    push word [es:bx - 0x7462]
    call 0x12d3:0x002a   ; [reloc]
    add sp, 8
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7460]
    push word [es:bx - 0x7462]
    push cs
    call L_10ea
    add sp, 4
    push 0
    push 0
    push di
    call 0x03aa:0x0266   ; [reloc]
    add sp, 6
    push 0
    push 0x121
    call 0x1337:0x0043   ; [reloc]
    add sp, 4
    TRR 0x8b, bx, si
    shl bx, 2
    mov cx, 0x1410   ; [reloc]
    mov es, cx
    mov word [es:bx - 0x7470], dx
    mov word [es:bx - 0x7472], ax
    push 0x121
    push 0x124a   ; [reloc]
    db 0x68,0x00,0x00   ; push 0
    TRR 0x8b, bx, si
    shl bx, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:bx - 0x7470]
    push word [es:bx - 0x7472]
    call 0x0000:0x261e   ; [reloc]
    add sp, 0xa
    inc si
L_13b9:
    cmp si, 4
    jge short L_13c1
    jmp near L_1318
L_13c1:
    push word [bp - 2]
    push word [bp - 4]
    call 0x1337:0x0070   ; [reloc]
    add sp, 4
    pop di
    pop si
    leave
    retf
L_13d3:
    push bp
    TRR 0x8b, bp, sp
    cmp byte [bp + 6], 0
    jne short L_13df
    jmp near L_1644
L_13df:
    push 0
    push ds
    push 0x486c
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f9a], dx
    mov word [es:0x8f98], ax
    push 1
    push ds
    push 0x4876
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f96], dx
    mov word [es:0x8f94], ax
    push 1
    push ds
    push 0x4882
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fca], dx
    mov word [es:0x8fc8], ax
    push 1
    push ds
    push 0x488d
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fce], dx
    mov word [es:0x8fcc], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8fd2], 0
    mov word [es:0x8fd0], 0
    push 1
    push ds
    push 0x489a
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fd6], dx
    mov word [es:0x8fd4], ax
    push 1
    push ds
    push 0x48a6
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fda], dx
    mov word [es:0x8fd8], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8fda]
    mov dx, word [es:0x8fd8]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fde], ax
    mov word [es:0x8fdc], dx
    push 1
    push ds
    push 0x48b0
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fe2], dx
    mov word [es:0x8fe0], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8fce]
    mov dx, word [es:0x8fcc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fe6], ax
    mov word [es:0x8fe4], dx
    push 1
    push ds
    push 0x48bb
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fea], dx
    mov word [es:0x8fe8], ax
    push 1
    push ds
    push 0x48c5
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fee], dx
    mov word [es:0x8fec], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8ff2], 0
    mov word [es:0x8ff0], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8f9e], 0
    mov word [es:0x8f9c], 0
    push 1
    push ds
    push 0x48d0
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fa2], dx
    mov word [es:0x8fa0], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8fa6], 0
    mov word [es:0x8fa4], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8faa], 0
    mov word [es:0x8fa8], 0
    push 1
    push ds
    push 0x48d9
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fae], dx
    mov word [es:0x8fac], ax
    push 1
    push ds
    push 0x48e4
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fb2], dx
    mov word [es:0x8fb0], ax
    push 1
    push ds
    push 0x48ef
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fb6], dx
    mov word [es:0x8fb4], ax
    push 1
    push ds
    push 0x48f9
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fba], dx
    mov word [es:0x8fb8], ax
    push 1
    push ds
    push 0x4904
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fbe], dx
    mov word [es:0x8fbc], ax
    push 1
    push ds
    push 0x490e
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fc2], dx
    mov word [es:0x8fc0], ax
    push 1
    push ds
    push 0x4919
    push cs
    call L_0fd0
    add sp, 6
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fc6], dx
    mov word [es:0x8fc4], ax
    jmp near L_181e
L_1644:
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f9a], dx
    mov word [es:0x8f98], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8f96], dx
    mov word [es:0x8f94], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fca], dx
    mov word [es:0x8fc8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fce], dx
    mov word [es:0x8fcc], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8fd2], 0
    mov word [es:0x8fd0], 0
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fd6], dx
    mov word [es:0x8fd4], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fda], dx
    mov word [es:0x8fd8], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8fda]
    mov dx, word [es:0x8fd8]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fde], ax
    mov word [es:0x8fdc], dx
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fe2], dx
    mov word [es:0x8fe0], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x8fce]
    mov dx, word [es:0x8fcc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fe6], ax
    mov word [es:0x8fe4], dx
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fea], dx
    mov word [es:0x8fe8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fee], dx
    mov word [es:0x8fec], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8ff2], 0
    mov word [es:0x8ff0], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8f9e], 0
    mov word [es:0x8f9c], 0
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fa2], dx
    mov word [es:0x8fa0], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8fa6], 0
    mov word [es:0x8fa4], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8faa], 0
    mov word [es:0x8fa8], 0
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fae], dx
    mov word [es:0x8fac], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fb2], dx
    mov word [es:0x8fb0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fb6], dx
    mov word [es:0x8fb4], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fba], dx
    mov word [es:0x8fb8], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fbe], dx
    mov word [es:0x8fbc], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fc2], dx
    mov word [es:0x8fc0], ax
    call 0x13ed:0x0020   ; [reloc]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8fc6], dx
    mov word [es:0x8fc4], ax
L_181e:
    pop bp
    retf
L_1820:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    push si
    push di
    mov di, word [bp + 8]
    mov si, word [bp + 0xa]
    push word [bp + 6]
    push cs
    call L_01f8
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4dde], ax
    pop ax
    mov word [es:bx + 0x4ddc], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4de2], ax
    pop ax
    mov word [es:bx + 0x4de0], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4de6], ax
    pop ax
    mov word [es:bx + 0x4de4], ax
    push -1
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4dea], ax
    pop ax
    mov word [es:bx + 0x4de8], ax
    push -1
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4dee], ax
    pop ax
    mov word [es:bx + 0x4dec], ax
    push -1
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4df2], ax
    pop ax
    mov word [es:bx + 0x4df0], ax
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_024e
    add sp, 4
    TRR 0x0b, di, di
    jne short L_1ada
    jmp near L_1d7d
L_1ada:
    push di
    push cs
    call L_01f8
    add sp, 2
    mov word [bp - 2], dx
    mov word [bp - 4], ax
    push -1
    push 0x1a
    push 0xc2
    push 0x63
    push 0x82
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    push -1
    push 0x1a
    push 0xc2
    push 0x12b
    push 0x82
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x423e], ax
    pop ax
    mov word [es:bx + 0x423c], ax
    push -1
    push 0x1a
    push 0x81
    push 0xc7
    push 0x41
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4242], ax
    pop ax
    mov word [es:bx + 0x4240], ax
    push -1
    push 0x1a
    push 0x81
    push 0x12b
    push 0x41
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4246], ax
    pop ax
    mov word [es:bx + 0x4244], ax
    push -1
    push 0x1a
    push 0x40
    push 0x63
    push 0
    push 0
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x424a], ax
    pop ax
    mov word [es:bx + 0x4248], ax
    push -1
    push 0x1a
    push 0x40
    push 0xc7
    push 0
    push 0x64
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x424e], ax
    pop ax
    mov word [es:bx + 0x424c], ax
    push -1
    push 0x1a
    push 0x40
    push 0x12b
    push 0
    push 0xc8
    les bx, [bp - 4]
    push word [es:bx + 0x302]
    push word [es:bx + 0x300]
    call 0x12d3:0x0025   ; [reloc]
    add sp, 0x10
    push dx
    push ax
    push cs
    call L_09ce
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
    mov word [es:bx + 0x4252], ax
    pop ax
    mov word [es:bx + 0x4250], ax
    push word [bp - 2]
    push word [bp - 4]
    push cs
    call L_024e
    add sp, 4
L_1d7d:
    pop di
    pop si
    leave
    retf
