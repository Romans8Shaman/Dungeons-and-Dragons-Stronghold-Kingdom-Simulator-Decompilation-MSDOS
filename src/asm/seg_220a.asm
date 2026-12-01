; reconstructed from STRONG.EXE flat seg 220a (288 bytes)
bits 16
%include "tasm.inc"
org 0
L_0000:
    push bp
    TRR 0x8b, bp, sp
    push si
    mov si, word [bp + 6]
    TRR 0x0b, si, si
    je short L_0023
    cmp si, 0x80
    jge short L_0023
    push si
    push ds
    push 0x3ef
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    call 0x12a6:0x0057   ; [reloc]
L_0023:
    push 3
    call 0x12a6:0x002f   ; [reloc]
    add sp, 2
    cmp si, 0x80
    jl short L_004e
    TRR 0x8b, bx, si
    shl bx, 2
    push word [bx + 0x140]
    push word [bx + 0x13e]
    push ds
    push 0x3fb
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
    jmp short L_0063
L_004e:
    TRR 0x0b, si, si
    je short L_0063
    push si
    push word [0x898e]
    push ds
    push 0x3ff
    call 0x0000:0x2747   ; [reloc]
    add sp, 8
L_0063:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x432], 0
    je short L_0075
    call 0x12a6:0x0034   ; [reloc]
L_0075:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x7ac], 0
    je short L_0087
    call 0x12a6:0x00de   ; [reloc]
L_0087:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7c2]
    or ax, word [es:0x7c4]
    je short L_00a9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7c4]
    call 0x0000:0x0295   ; [reloc]
    add sp, 2
L_00a9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov ax, word [es:0x7ba]
    or ax, word [es:0x7bc]
    je short L_00cb
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x7bc]
    call 0x0000:0x0295   ; [reloc]
    add sp, 2
L_00cb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp word [es:0x4e4], 0
    jl short L_00ea
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x4e4]
    call 0x1337:0x002f   ; [reloc]
    add sp, 2
L_00ea:
    call 0x0000:0x044f   ; [reloc]
    call 0x0000:0x069f   ; [reloc]
    push 0x1410   ; [reloc]
    push 0x8c28
    call 0x12e3:0x0039   ; [reloc]
    add sp, 4
    TRR 0x0b, si, si
    je short L_0113
    push 0x80
    call 0x0000:0x08fd   ; [reloc]
    add sp, 2
    jmp short L_011d
L_0113:
    push 0
    call 0x0000:0x08fd   ; [reloc]
    add sp, 2
L_011d:
    pop si
    pop bp
    retf
