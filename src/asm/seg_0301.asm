; reconstructed from STRONG.EXE flat seg 0301 (2258 bytes)
bits 16
%include "tasm.inc"
org 0
    db 0x46,0xfc,0x14,0x0b,0xf6,0x75,0xe1,0x5e,0x8b,0xe5,0x5d,0xcb
L_000c:
    push bp
    TRR 0x8b, bp, sp
    sub sp, 4
    les bx, [bp + 8]
    mov ax, word [es:bx + 2]
    mov dx, word [es:bx]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8978], ax
    mov word [es:0x8976], dx
    cmp word [bp + 6], 2
    jl short L_004b
    les bx, [bp + 8]
    mov ax, word [es:bx + 6]
    mov dx, word [es:bx + 4]
    mov bx, 0x1410   ; [reloc]
    mov es, bx
    mov word [es:0x8974], ax
    mov word [es:0x8972], dx
    jmp short L_005c
L_004b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x8974], ds
    mov word [es:0x8972], 0x94
L_005c:
    call 0x12e3:0x0025   ; [reloc]
L_0061:
    call 0x13e3:0x0020   ; [reloc]
    mov ah, 0
    TRR 0x0b, ax, ax
    je short L_0061
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4757], 1
    push 0
    call 0x1347:0x0020   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4757], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x899c], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x899b], 0
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x897a], 1
    call 0x13d5:0x008e   ; [reloc]
    push 0
    push 7
    call 0x12f8:0x0020   ; [reloc]
    add sp, 4
L_00d4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x4e0], 1
    call 0x12bb:0x0052   ; [reloc]
    mov word [bp - 4], ax
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x430], 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x21
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_0122
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x95
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_0122:
    cmp word [bp - 4], -1
    jne short L_012d
    call 0x12bb:0x0057   ; [reloc]
L_012d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x16
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    je short L_015c
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x95
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
L_015c:
    mov ax, word [bp - 4]
    cmp ax, 0x2f56
    jne short L_0167
    jmp near L_0529
L_0167:
    jbe short L_016c
    jmp near L_027d
L_016c:
    cmp ax, 0x1454
    jne short L_0174
    jmp near L_070e
L_0174:
    jbe short L_0179
    jmp near L_01fb
L_0179:
    cmp ax, 0xd2b
    jne short L_0181
    jmp near L_082b
L_0181:
    ja short L_01c3
    cmp ax, 0x433
    jne short L_018b
    jmp near L_053e
L_018b:
    ja short L_01a8
    cmp ax, 0x11b
    jne short L_0195
    jmp near L_0531
L_0195:
    cmp ax, 0x231
    jne short L_019d
    jmp near L_053e
L_019d:
    cmp ax, 0x332
    jne short L_01a5
    jmp near L_053e
L_01a5:
    jmp near L_0886
L_01a8:
    cmp ax, 0x534
    jne short L_01b0
    jmp near L_053e
L_01b0:
    cmp ax, 0x635
    jne short L_01b8
    jmp near L_053e
L_01b8:
    cmp ax, 0xc2d
    jne short L_01c0
    jmp near L_07cb
L_01c0:
    jmp near L_0886
L_01c3:
    cmp ax, 0xf09
    jne short L_01cb
    jmp near L_038e
L_01cb:
    ja short L_01e8
    cmp ax, 0xd3b
    jne short L_01d5
    jmp near L_082b
L_01d5:
    cmp ax, 0xd3d
    jne short L_01dd
    jmp near L_082b
L_01dd:
    cmp ax, 0xf00
    jne short L_01e5
    jmp near L_038e
L_01e5:
    jmp near L_0886
L_01e8:
    cmp ax, 0x1352
    jne short L_01f0
    jmp near L_074d
L_01f0:
    cmp ax, 0x1372
    jne short L_01f8
    jmp near L_074d
L_01f8:
    jmp near L_0886
L_01fb:
    cmp ax, 0x1e61
    jne short L_0203
    jmp near L_0678
L_0203:
    ja short L_0245
    cmp ax, 0x1950
    jne short L_020d
    jmp near L_0521
L_020d:
    ja short L_022a
    cmp ax, 0x1474
    jne short L_0217
    jmp near L_070e
L_0217:
    cmp ax, 0x184f
    jne short L_021f
    jmp near L_06b4
L_021f:
    cmp ax, 0x186f
    jne short L_0227
    jmp near L_06b4
L_0227:
    jmp near L_0886
L_022a:
    cmp ax, 0x1970
    jne short L_0232
    jmp near L_0521
L_0232:
    cmp ax, 0x1c0d
    jne short L_023a
    jmp near L_03f1
L_023a:
    cmp ax, 0x1e41
    jne short L_0242
    jmp near L_0678
L_0242:
    jmp near L_0886
L_0245:
    cmp ax, 0x266c
    jne short L_024d
    jmp near L_078c
L_024d:
    ja short L_026a
    cmp ax, 0x2247
    jne short L_0257
    jmp near L_04fe
L_0257:
    cmp ax, 0x2267
    jne short L_025f
    jmp near L_04fe
L_025f:
    cmp ax, 0x2646
    jne short L_0267
    jmp near L_078c
L_0267:
    jmp near L_0886
L_026a:
    cmp ax, 0x2e43
    jne short L_0272
    jmp near L_06cf
L_0272:
    cmp ax, 0x2e63
    jne short L_027a
    jmp near L_06cf
L_027a:
    jmp near L_0886
L_027d:
    cmp ax, 0x4800
    jne short L_0285
    jmp near L_0452
L_0285:
    jbe short L_028a
    jmp near L_030c
L_028a:
    cmp ax, 0x3920
    jne short L_0292
    jmp near L_05f4
L_0292:
    ja short L_02d4
    cmp ax, 0x332c
    jne short L_029c
    jmp near L_070e
L_029c:
    ja short L_02b9
    cmp ax, 0x2f76
    jne short L_02a6
    jmp near L_0529
L_02a6:
    cmp ax, 0x3042
    jne short L_02ae
    jmp near L_078c
L_02ae:
    cmp ax, 0x3062
    jne short L_02b6
    jmp near L_078c
L_02b6:
    jmp near L_0886
L_02b9:
    cmp ax, 0x333c
    jne short L_02c1
    jmp near L_07cb
L_02c1:
    cmp ax, 0x342e
    jne short L_02c9
    jmp near L_074d
L_02c9:
    cmp ax, 0x343e
    jne short L_02d1
    jmp near L_082b
L_02d1:
    jmp near L_0886
L_02d4:
    cmp ax, 0x4100
    jne short L_02dc
    jmp near L_04e4
L_02dc:
    ja short L_02f9
    cmp ax, 0x3b00
    jne short L_02e6
    jmp near L_0531
L_02e6:
    cmp ax, 0x3f00
    jne short L_02ee
    jmp near L_04ca
L_02ee:
    cmp ax, 0x4000
    jne short L_02f6
    jmp near L_04d7
L_02f6:
    jmp near L_0886
L_02f9:
    cmp ax, 0x4200
    jne short L_0301
    jmp near L_04f1
L_0301:
    cmp ax, 0x4700
    jne short L_0309
    jmp near L_049d
L_0309:
    jmp near L_0886
L_030c:
    cmp ax, 0x4e2b
    jne short L_0314
    jmp near L_082b
L_0314:
    ja short L_0356
    cmp ax, 0x4b00
    jne short L_031e
    jmp near L_0461
L_031e:
    ja short L_033b
    cmp ax, 0x4900
    jne short L_0328
    jmp near L_048e
L_0328:
    cmp ax, 0x492d
    jne short L_0330
    jmp near L_07cb
L_0330:
    cmp ax, 0x4a2d
    jne short L_0338
    jmp near L_07cb
L_0338:
    jmp near L_0886
L_033b:
    cmp ax, 0x4b34
    jne short L_0343
    jmp near L_053e
L_0343:
    cmp ax, 0x4c35
    jne short L_034b
    jmp near L_053e
L_034b:
    cmp ax, 0x4d00
    jne short L_0353
    jmp near L_047f
L_0353:
    jmp near L_0886
L_0356:
    cmp ax, 0x5032
    jne short L_035e
    jmp near L_053e
L_035e:
    ja short L_037b
    cmp ax, 0x4f00
    jne short L_0368
    jmp near L_04bb
L_0368:
    cmp ax, 0x4f31
    jne short L_0370
    jmp near L_053e
L_0370:
    cmp ax, 0x5000
    jne short L_0378
    jmp near L_0470
L_0378:
    jmp near L_0886
L_037b:
    cmp ax, 0x5100
    jne short L_0383
    jmp near L_04ac
L_0383:
    cmp ax, 0x5133
    jne short L_038b
    jmp near L_053e
L_038b:
    jmp near L_0886
L_038e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 0
    je short L_03a7
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    dec byte [es:0x8980]
    jmp short L_03b2
L_03a7:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 5
L_03b2:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 5
    je short L_03d9
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    je short L_038e
L_03d9:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 0
    call 0x12bb:0x005c   ; [reloc]
    call 0x12bb:0x0061   ; [reloc]
    jmp near L_0886
L_03f1:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    inc byte [es:0x8980]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 6
    jb short L_0413
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 0
L_0413:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 5
    je short L_043a
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    je short L_03f1
L_043a:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 0
    call 0x12bb:0x005c   ; [reloc]
    call 0x12bb:0x0061   ; [reloc]
    jmp near L_0886
L_0452:
    push 0
    push 0
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_0461:
    push 0
    push 3
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_0470:
    push 0
    push 2
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_047f:
    push 0
    push 1
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_048e:
    push 1
    push 0
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_049d:
    push 1
    push 3
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_04ac:
    push 1
    push 2
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_04bb:
    push 1
    push 1
    call 0x13d5:0x007f   ; [reloc]
    add sp, 4
    jmp near L_0886
L_04ca:
    push 0
    call 0x1400:0x0020   ; [reloc]
    add sp, 2
    jmp near L_0886
L_04d7:
    push 1
    call 0x1400:0x0020   ; [reloc]
    add sp, 2
    jmp near L_0886
L_04e4:
    push 2
    call 0x1400:0x0020   ; [reloc]
    add sp, 2
    jmp near L_0886
L_04f1:
    push 3
    call 0x1400:0x0020   ; [reloc]
    add sp, 2
    jmp near L_0886
L_04fe:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x8980], 5
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
    call 0x12bb:0x005c   ; [reloc]
    call 0x12bb:0x0061   ; [reloc]
    jmp near L_0886
L_0521:
    call 0x1391:0x002f   ; [reloc]
    jmp near L_0886
L_0529:
    call 0x13d5:0x0084   ; [reloc]
    jmp near L_0886
L_0531:
    call 0x1315:0x0020   ; [reloc]
    call 0x13d5:0x008e   ; [reloc]
    jmp near L_0886
L_053e:
    mov al, byte [bp - 4]
    and al, 0xf
    dec al
    mov byte [bp - 1], al
    mov al, byte [bp - 1]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    cmp byte [es:bx - 0x6f22], 0xff
    jne short L_055f
    jmp near L_0886
L_055f:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    cmp al, byte [bp - 1]
    jne short L_0587
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x896f], 1
    jne short L_0587
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 2
    jmp short L_0592
L_0587:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
L_0592:
    mov ax, 0x1410   ; [reloc]
    mov dl, byte [bp - 1]
    mov es, ax
    mov byte [es:0x8980], dl
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x896f], 2
    jne short L_05c2
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    push ax
    call 0x1315:0x0039   ; [reloc]
    add sp, 4
L_05c2:
    call 0x12bb:0x005c   ; [reloc]
    call 0x12bb:0x0061   ; [reloc]
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x896f], 1
    je short L_05dc
    jmp near L_0886
L_05dc:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    jmp near L_0886
    db 0xe9,0x92,0x02
L_05f4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_061e
    call 0x1322:0x0057   ; [reloc]
    TRR 0x0a, al, al
    je short L_061e
    push 0xa000
    push ds
    push 0x9a
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    jmp near L_0886
L_061e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x161], 1
    push 0xa000
    push ds
    push 0xc8
    call 0x12c4:0x005c   ; [reloc]
    add sp, 6
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x439], 0
    jne short L_0648
    jmp near L_0886
L_0648:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x439], 0
    call 0x1391:0x0052   ; [reloc]
    push 3
    call 0x1391:0x0048   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x439], 1
    call 0x1391:0x0052   ; [reloc]
    jmp near L_0886
    db 0xe9,0x0e,0x02
L_0678:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    jbe short L_0688
    jmp near L_0886
L_0688:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x899c]
    mov ah, 0
    TRR 0x0b, ax, ax
    jne short L_069c
    call 0x13d5:0x0084   ; [reloc]
L_069c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    call 0x13b6:0x0025   ; [reloc]
    add sp, 2
    jmp near L_0886
    db 0xe9,0xd2,0x01
L_06b4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x90ae], 0
    jne short L_06c4
    jmp near L_0886
L_06c4:
    call 0x1356:0x0020   ; [reloc]
    jmp near L_0886
    db 0xe9,0xb7,0x01
L_06cf:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    jbe short L_06df
    jmp near L_0886
L_06df:
    push 0xe
    push 0x1c
    call 0x12bb:0x0084   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
    jmp near L_0886
    db 0xe9,0x78,0x01
L_070e:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    jbe short L_071e
    jmp near L_0886
L_071e:
    push 0x1c
    push 0
    call 0x12bb:0x0084   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
    jmp near L_0886
    db 0xe9,0x39,0x01
L_074d:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    jbe short L_075d
    jmp near L_0886
L_075d:
    push 0x1c
    push 0x38
    call 0x12bb:0x0084   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
    jmp near L_0886
    db 0xe9,0xfa,0x00
L_078c:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    jbe short L_079c
    jmp near L_0886
L_079c:
    push 0
    push 0x1c
    call 0x12bb:0x0084   ; [reloc]
    add sp, 4
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    push ax
    call 0x13d5:0x005c   ; [reloc]
    add sp, 2
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 1
    jmp near L_0886
    db 0xe9,0xbb,0x00
L_07cb:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    jbe short L_07db
    jmp near L_0886
L_07db:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 2
    push 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f7e]
    mov ah, 0
    dec ax
    push ax
    call 0x12bb:0x0043   ; [reloc]
    add sp, 4
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    push ax
    call 0x1315:0x0039   ; [reloc]
    add sp, 4
    call 0x12bb:0x0061   ; [reloc]
    jmp short L_0886
    db 0xeb,0x5b
L_082b:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8980], 4
    ja short L_0886
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov byte [es:0x896f], 2
    push 0xa000
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    mov dx, 0x1410   ; [reloc]
    TRR 0x8b, bx, ax
    mov es, dx
    mov al, byte [es:bx - 0x6f7e]
    mov ah, 0
    inc ax
    push ax
    call 0x12bb:0x0043   ; [reloc]
    add sp, 4
    push 1
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov al, byte [es:0x8980]
    mov ah, 0
    push ax
    call 0x1315:0x0039   ; [reloc]
    add sp, 4
    call 0x12bb:0x0061   ; [reloc]
    jmp short L_0886
L_0886:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x8990], 0
    je short L_0898
    call 0x13d5:0x008e   ; [reloc]
L_0898:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    mov word [es:0x898e], 0x17
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    cmp byte [es:0x438], 0
    jne short L_08b4
    jmp near L_00d4
L_08b4:
    mov ax, 0x1410   ; [reloc]
    mov es, ax
    push word [es:0x898e]
    push ds
    push 0x95
    call 0x0000:0x2747   ; [reloc]
    add sp, 6
    jmp near L_00d4
    db 0xe9,0x04,0xf8,0xc9,0xcb
