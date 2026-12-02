/* sks: ret=dxax near=0 */
/* r16z: screen x of unit p's label: q = far pointer p+0x13; base = the far pointer at q+0x10
   when p[0x11] is set, else the one at q+0; k = f_12ff_0039(p's word 0);
   v = base's word 0x0d + 0x96 - s_06b3 word (k*2 + 0x34c), + 0x16 (first case) or - 3 (second).
   Returns v (AL is what callers use; AH and DX = s_06b3's segment as the original leaves them).
   Frame as the original's (0x0a bytes: q at bp-4, base at bp-8, v at bp-0xa). */
#include "ghidra.h"
extern char FAR s_06b3[];
extern u16 FN f_12ff_0039();
/* p read through [bp+6] with BX only, so no SI/DI is saved and the frame depth matches */
u8 FAR *pq(void);
#pragma aux pq = 0xc4 0x5e 0x06 0x26 0xc4 0x5f 0x13 value [es bx] modify exact [bx es];
u8 p11(void);
#pragma aux p11 = 0xc4 0x5e 0x06 0x26 0x8a 0x47 0x11 value [al] modify exact [ax bx es];
u16 pw0(void);
#pragma aux pw0 = 0xc4 0x5e 0x06 0x26 0x8b 0x07 value [ax] modify exact [ax bx es];
struct fr1f { u16 v; u8 FAR *b; u8 FAR *q; };
u32 FN x_3247_1f5b(u8 FAR *p)
{
  volatile struct fr1f f;
  u16 k;
  f.q = pq();
  if (p11()) {
    f.b = *(u8 FAR* FAR*)(f.q + 0x10);
    k = f_12ff_0039(pw0());
    f.v = *(u16 FAR*)(f.b + 0x0d) + 0x96 - *(u16 FAR*)(s_06b3 + (u16)(k * 2) + 0x34c) + 0x16;
  } else {
    f.b = *(u8 FAR* FAR*)f.q;
    k = f_12ff_0039(pw0());
    f.v = *(u16 FAR*)(f.b + 0x0d) + 0x96 - *(u16 FAR*)(s_06b3 + (u16)(k * 2) + 0x34c) - 3;
  }
  return ((u32)(u16)((u32)(void FAR*)s_06b3 >> 16) << 16) | f.v;
}
