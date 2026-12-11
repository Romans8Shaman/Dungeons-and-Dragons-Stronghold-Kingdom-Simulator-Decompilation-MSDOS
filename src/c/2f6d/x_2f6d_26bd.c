/* sks: ret=ax near=0 args=--plant d9097=0-40 --budget 2000000 */
/* r16z: for every record i < DGROUP 0x9097 of the table at far pointer 0x908e (0x37 bytes
   each) whose far pointer at +0 passes f_136f_0034, up to k = f_2f6d_0894(i) times:
   f_1322_003e(i, b, 0) with b = record byte 0x0c - 2 when its bit 0 is set, else 0; stop early when
   it returns 0 (low byte). Address taken: AX = DGROUP's segment (the loop test), as the original.
   Register structure (mandate part 157): the original keeps i in SI and k in DI
   and reaches every callee with codegen leftovers Watcom does not reproduce
   (at f_136f_0034: AX = (i*0x37) low, DX = DGROUP, BX = table base + i*0x37,
   ES = table segment; DI = k). the export demoted the function for exactly this
   (deep, randomized plant d9097=0-40, 2M budget: 376/4/20, "SI/DI seen by
   callees likely differ"). The port mirrors the structure with regmirror.h
   and per-call aux sequences that reproduce the original's own push/leftover
   setup byte for byte; the callees are then called with no C arguments (the
   bare lcall) and the stack is cleaned with dropN, the x_20bf_0000 idiom. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FN f_136f_0034();
extern int FN f_2f6d_0894();
extern u8 FN f_1322_003e();
/* push_rec34: the original's f_136f_0034 setup (2f6d:26ca-26f4):
   mov ax,si; mov dx,0x37; imul dx; push ds; pop es; les bx,[0x908e];
   add bx,ax; push es:[bx+2]; mov ax,si; mov dx,0x37; imul dx; mov dx,ds;
   push ds; pop es; les bx,[0x908e]; add bx,ax; push es:[bx]
   (DGROUP is the candidate's DS; the original loads it as an immediate). */
void push_rec34(void);
#pragma aux push_rec34 = 0x8b 0xc6 0xba 0x37 0x00 0xf7 0xea 0x1e 0x07 \
  0xc4 0x1e 0x8e 0x90 0x03 0xd8 0x26 0xff 0x77 0x02 \
  0x8b 0xc6 0xba 0x37 0x00 0xf7 0xea 0x8c 0xda 0x1e 0x07 \
  0xc4 0x1e 0x8e 0x90 0x03 0xd8 0x26 0xff 0x37 modify exact [ax bx dx es sp];
void push_i(void);       /* push si (the f_2f6d_0894 argument) */
#pragma aux push_i = 0x56 modify exact [sp];
/* recbyte: the record byte at i + 0x0c (i in SI), via the original's own
   sequence (2f6d:270f-2722): mov ax,si; mov dx,0x37; imul dx; mov dx,ds;
   push ds; pop es; les bx,[0x908e]; add bx,ax; mov al,es:[bx+0x0c]. */
u8 recbyte(void);
#pragma aux recbyte = 0x8b 0xc6 0xba 0x37 0x00 0xf7 0xea 0x8c 0xda 0x1e 0x07 \
  0xc4 0x1e 0x8e 0x90 0x03 0xd8 0x26 0x8a 0x47 0x0c value [al] \
  modify exact [ax bx dx es];
/* push_003e: the original's f_1322_003e entry state and pushes
   (2f6d:270f-2753): BX/DX/ES as in recbyte, then push 0; mov al,[bp-1];
   mov ah,0; push ax; push si. */
void push_003e(void);
#pragma aux push_003e = 0x8b 0xc6 0xba 0x37 0x00 0xf7 0xea 0x8c 0xda 0x1e 0x07 \
  0xc4 0x1e 0x8e 0x90 0x03 0xd8 0x6a 0x00 0x8a 0x46 0xff 0xb4 0x00 0x50 0x56 \
  modify exact [ax bx dx es sp];
void drop2(void);        /* add sp, 2 */
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void drop4(void);        /* add sp, 4 */
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void drop6(void);        /* add sp, 6 */
#pragma aux drop6 = 0x83 0xc4 0x06 modify exact [sp];
u16 FN x_2f6d_26bd(void)
{
  volatile u8 b[2];                            /* b[1] at bp-1 */
  rm_save_sidi();
  rm_set_si(0);
  for (;;) {
    if (*(u16 FAR*)MK_DG(0x9097) <= rm_get_si()) break;
    push_rec34();
    if (!f_136f_0034()) { drop4(); goto next; }
    drop4();
    push_i();
    rm_set_di(f_2f6d_0894());
    drop2();
    while (rm_get_di() != 0) {
      if (recbyte() & 1) b[1] = recbyte() - 2; else b[1] = 0;
      push_003e();
      if (!f_1322_003e()) { drop6(); break; }
      drop6();
      rm_set_di(rm_get_di() - 1);
    }
    next: rm_set_si(rm_get_si() + 1);
  }
  rm_rest_sidi();
  return DGSEG;
}
