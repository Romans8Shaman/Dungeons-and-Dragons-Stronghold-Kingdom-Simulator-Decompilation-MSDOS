; Open Watcom 16-bit long-arithmetic helpers (register ABI), far procs.
; __U4M/__I4M: DX:AX = DX:AX * CX:BX
; __U4D: DX:AX = DX:AX / CX:BX (unsigned), CX:BX = remainder
; __I4D: signed, remainder has sign of dividend
segment wch_TEXT class=CODE public align=1
global __U4M, __I4M, __U4D, __I4D
__U4M:
__I4M:
    push si
    push di
    mov si, ax          ; a.lo
    mov di, dx          ; a.hi
    mul bx              ; DX:AX = a.lo*b.lo
    push ax
    push dx
    mov ax, di
    mul bx              ; a.hi*b.lo -> AX (low part)
    mov di, ax
    mov ax, si
    mul cx              ; a.lo*b.hi
    add di, ax
    pop dx
    add dx, di
    pop ax
    pop di
    pop si
    retf
; unsigned 32/32 divide, shift-subtract
__U4D:
    push bp
    push si
    push di
    ; dividend DX:AX, divisor CX:BX
    or cx, cx
    jnz .long
    ; divisor fits 16 bits
    mov si, ax
    mov ax, dx
    xor dx, dx
    div bx              ; hi / b
    mov di, ax          ; q.hi
    mov ax, si
    div bx              ; (rem:lo)/b
    mov bx, dx          ; remainder lo
    xor cx, cx
    mov dx, di
    pop di
    pop si
    pop bp
    retf
.long:
    ; generic: 32 iterations
    mov si, cx          ; divisor SI:DI? keep divisor in CX:BX, use BP:DI as remainder
    xor bp, bp
    xor di, di
    mov si, 32
.loop:
    shl ax, 1
    rcl dx, 1
    rcl di, 1
    rcl bp, 1
    cmp bp, cx
    jb .next
    ja .sub
    cmp di, bx
    jb .next
.sub:
    sub di, bx
    sbb bp, cx
    inc ax
.next:
    dec si
    jnz .loop
    mov bx, di
    mov cx, bp
    pop di
    pop si
    pop bp
    retf
__I4D:
    push si
    xor si, si
    or dx, dx
    jns .p1
    neg dx
    neg ax
    sbb dx, 0
    xor si, 3           ; bit0: quotient sign, bit1: remainder sign
.p1:
    or cx, cx
    jns .p2
    neg cx
    neg bx
    sbb cx, 0
    xor si, 1
.p2:
    push cs
    call __U4D
    test si, 1
    jz .q
    neg dx
    neg ax
    sbb dx, 0
.q:
    test si, 2
    jz .r
    neg cx
    neg bx
    sbb cx, 0
.r:
    pop si
    retf

; Borland PADD@ (huge pointer + long, normalized offset 0..15), exact copy of
; RTL 0000:0AD4 semantics, as a far cdecl function: sks_PADD(void far *p, long n)
global sks_PADD, _sks_PADD
sks_PADD:
_sks_PADD:
    push bp
    mov bp, sp
    mov ax, [bp+6]
    mov dx, [bp+8]
    mov bx, [bp+10]
    mov cx, [bp+12]
    or cx, cx
    jge .add
    not bx
    not cx
    add bx, 1
    adc cx, 0
    sub ax, bx
    jae .s1
    sub dx, 0x1000
.s1: mov bh, cl
    mov cl, 4
    shl bh, cl
    xor bl, bl
    sub dx, bx
    jmp .norm
.add: add ax, bx
    jae .a1
    add dx, 0x1000
.a1: mov ch, cl
    mov cl, 4
    shl ch, cl
    add dh, ch
.norm: mov ch, al
    shr ax, cl
    add dx, ax
    mov al, ch
    and ax, 0xf
    pop bp
    retf
