/* sks: ret=ax near=0 args=--plant d9097=0-40 --budget 2000000 */
/* r16z: for every record i < DGROUP 0x9097 of the table at far pointer 0x908e (0x37 bytes
   each) whose far pointer at +0 passes f_136f_0034, up to k = f_2f6d_0894(i) times:
   f_1322_003e(i, b, 0) with b = record byte 0x0c - 2 when its bit 0 is set, else 0; stop early when
   it returns 0 (low byte). Address taken: AX = DGROUP's segment (the loop test), as the original.
   As in the original: i in SI, k in DI (the callees see both, DI keeps the last k), the byte b
   in the 2-byte local at bp-1, SI/DI saved below it; the record address is formed with
   AX = i*0x37 and DX = DGROUP as the original leaves them. Test: record count planted at a random
   0..0x40 per trial; --budget 2000000 on both sides. */
#include "ghidra.h"
extern u8 FN f_136f_0034();
extern int FN f_2f6d_0894();
extern u8 FN f_1322_003e();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void zero_si(void);
#pragma aux zero_si = 0x33 0xf6 modify exact [];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void dec_di(void);
#pragma aux dec_di = 0x4f modify exact [];
u16 si_val(void);
#pragma aux si_val = value [si] modify exact [];
u16 di_val(void);
#pragma aux di_val = value [di] modify exact [];
void set_di(u16 v);
#pragma aux set_di = 0x8b 0xf8 parm [ax] modify exact [];
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
/* mov ax,si; mov dx,37h; imul dx; mov dx,bx; mov es,dx; les bx,es:[908e]; add bx,ax
   (DGROUP comes in BX, which the les overwrites: no stack traffic, AX/DX as the original) */
u8 FAR *rec(u16 dg);
#pragma aux rec = 0x8b 0xc6 0xba 0x37 0x00 0xf7 0xea 0x8b 0xd3 0x8e 0xc2 \
    0x26 0xc4 0x1e 0x8e 0x90 0x03 0xd8 parm [bx] value [es bx] modify exact [ax dx es bx];
/* mov es,ax; cmp si,es:[9097]; sbb ax,ax  (AX = -1 while i < count; AX ends 0 = DGROUP? no:
   the original leaves AX = DGROUP, restored below) */
u16 FN x_2f6d_26bd(void)
{
  volatile u8 b[2];                            /* b[1] at bp-1 */
  save_sidi();
  zero_si();
  while (si_val() < *(u16 FAR*)MK_DG(0x9097)) {
    if (f_136f_0034(*(u32 FAR*)rec(DGSEG))) {
      push_si(); set_di(f_2f6d_0894()); drop2();
      while (di_val()) {
        if (rec(DGSEG)[0x0c] & 1) b[1] = rec(DGSEG)[0x0c] - 2; else b[1] = 0;
        if (!f_1322_003e(si_val(), (u16)b[1], 0)) break;
        dec_di();
      }
    }
    inc_si();
  }
  rest_sidi();
  return DGSEG;
}
