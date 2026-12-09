/* sks: ret=al near=0 */
/* Manual port (2026-12-08 continuation) of x_73f0_0000 (73f0:0000),
   a grid search: find a spawn cell for the unit described by the
   struct at far pointer p1, writing the found cell id through the
   far pointer p2 and returning it (0 = none).
   Q = far pointer at p1+0x1d; if Q byte[+0x1f] == 0: *p2 = 0,
   return 0. c1 = p1 byte[+0x2f]. R = far pointer at p1+0x13;
   T = far pointer at R + p1 byte[+0x12]*4. cnt = clamp(p1
   word[+2] >> 1 (signed), 0, 9). The scan centre: if p1
   byte[+0xf] == 0 (flag byte = 1): v8 = ((s8)Q[+0x1e] + T
   word[+0x17] + p1 word[0]) / 2 - 1, va = v8 + ((s8)Q[+0x1f] -
   (s8)Q[+0x1e]) / 2; else (flag = -1): v8 = (-(s8)Q[+0x1e] - T
   word[+0x17] + p1 word[0]) / 2 + 1, va = v8 - ((s8)Q[+0x1f] -
   (s8)Q[+0x1e]) / 2 (all divisions signed sar). v8 and va are
   clamped to [0, 0x68]. DI (register mirror) walks from v8 to va
   in flag steps; for each column, i6 in 0..(s8)Q[+0x20]/2 and
   the byte offset offc in -1, +1, +3, ... probe
   si = cnt + i6 * (s8)offc (valid range 0..9) against two byte
   grids in segment 0x1726 (stride 0x69, bases +0x8fa and +0x4e0):
   a cell g passes when g != 0, g <= (u8)g_8ffe, and its record
   (1-based, stride 0x34 at segment base -0x34) has byte[+0x2f]
   != c1 and byte[+0x24] == 0. A grid-1 pass writes *p2 = g and
   calls f_12ff_007a(p2); if that returns nonzero, return *p2.
   A grid-2 pass writes *p2 = g and returns it at once. When a
   column is exhausted, DI steps; when DI reaches va, *p2 = 0 and
   return 0. Frame is the original's sub sp,0x14 as one array:
   W(K) = word at [bp-K] (0x04 cnt, 0x06 i6, 0x08 v8, 0x0a va,
   0x0e/0x10 R seg/off, 0x12/0x14 T seg/off); the bytes c1, flag
   and offc sit at [bp-1], [bp-0xb], [bp-0xc]. All far derefs go
   through the ld8/ld16/st8 aux helpers so Watcom never caches a
   pointer in SI/DI; SI/DI themselves are the register mirror. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR g_8ffe;
extern int FN f_12ff_007a();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];
void st8(u16 seg, u16 off, u8 v);
#pragma aux st8 = "mov es,ax" "mov bx,dx" "mov byte ptr es:[bx],cl" parm [ax] [dx] [cx] modify exact [es bx];

#define W(K) F[(0x14-(K))/2]
#define cnt W(0x04)
#define i6 W(0x06)
#define v8 W(0x08)
#define va W(0x0a)
#define rseg W(0x0e)
#define roff W(0x10)
#define tseg W(0x12)
#define toff W(0x14)
#define p1seg G[0]
#define p1off G[1]
#define p2seg G[2]
#define p2off G[3]
#define qseg G[4]
#define qoff G[5]
#define c1 (((u8 *)F)[0x13])
#define flagb (((u8 *)F)[9])
#define offc (((u8 *)F)[8])

u8 FN x_73f0_0000(u8 FAR *p1, u8 FAR *p2)
{
  volatile u16 F[0xa];
  volatile u16 G[6];
  u8 g;

  G[1] = *(u16 *)&p1; G[0] = *((u16 *)&p1 + 1);
  G[3] = *(u16 *)&p2; G[2] = *((u16 *)&p2 + 1);
  rm_save_sidi();
  qoff = ld16(p1seg, p1off + 0x1d);
  qseg = ld16(p1seg, p1off + 0x1f);
  if (ld8(qseg, qoff + 0x1f) == 0) {
    st8(p2seg, p2off, 0);
    rm_rest_sidi();
    return 0;
  }
  c1 = ld8(p1seg, p1off + 0x2f);
  roff = ld16(p1seg, p1off + 0x13);
  rseg = ld16(p1seg, p1off + 0x15);
  toff = ld16(rseg, roff + (u16)(ld8(p1seg, p1off + 0x12) * 4));
  tseg = ld16(rseg, roff + (u16)(ld8(p1seg, p1off + 0x12) * 4) + 2);
  cnt = (s16)ld16(p1seg, p1off + 2) >> 1;
  if ((s16)cnt < 0) cnt = 0;
  if ((s16)cnt > 9) cnt = 9;
  if (ld8(p1seg, p1off + 0xf) == 0) {
    flagb = 1;
    v8 = (u16)(((s16)((s16)(s8)ld8(qseg, qoff + 0x1e) + (s16)ld16(tseg, toff + 0x17)
                + (s16)ld16(p1seg, p1off))) >> 1) - 1;
    va = (u16)(s16)((s16)v8 + (((s16)(s8)ld8(qseg, qoff + 0x1f)
                           - (s16)(s8)ld8(qseg, qoff + 0x1e)) >> 1));
  } else {
    flagb = 0xff;
    v8 = (u16)(((s16)((s16)(-(s8)ld8(qseg, qoff + 0x1e)) - (s16)ld16(tseg, toff + 0x17)
                + (s16)ld16(p1seg, p1off))) >> 1) + 1;
    va = (u16)(s16)((s16)v8 - (((s16)(s8)ld8(qseg, qoff + 0x1f)
                           - (s16)(s8)ld8(qseg, qoff + 0x1e)) >> 1));
  }
  if ((s16)v8 < 0) v8 = 0;
  if ((s16)va < 0) va = 0;
  if ((s16)v8 >= 0x69) v8 = 0x68;
  if ((s16)va >= 0x69) va = 0x68;
  rm_set_di(v8);
  for (;;) {
    if (rm_get_di() == va) {
      st8(p2seg, p2off, 0);
      rm_rest_sidi();
      return 0;
    }
    i6 = 0;
    goto check;
  body:
    offc = 0xff;
    goto advchk;
  inner:
    rm_set_si((u16)((s16)cnt + (s16)i6 * (s8)offc));
    if ((s16)rm_get_si() >= 0 && rm_get_si() < 0xa) {
      g = ld8(0x1726, (u16)(rm_get_si() * 0x69 + rm_get_di() + 0x8fa));
      if (g != 0 && g <= (u8)g_8ffe
          && ld8(0x1726, (u16)(g * 0x34 - 5)) != c1
          && ld8(0x1726, (u16)(g * 0x34 - 0x10)) == 0) {
        st8(p2seg, p2off, g);
        if ((u8)f_12ff_007a(p2) != 0) {
          g = ld8(p2seg, p2off);
          rm_rest_sidi();
          return g;
        }
      }
      g = ld8(0x1726, (u16)(rm_get_si() * 0x69 + rm_get_di() + 0x4e0));
      if (g != 0 && g <= (u8)g_8ffe
          && ld8(0x1726, (u16)(g * 0x34 - 5)) != c1
          && ld8(0x1726, (u16)(g * 0x34 - 0x10)) == 0) {
        st8(p2seg, p2off, g);
        g = ld8(p2seg, p2off);
        rm_rest_sidi();
        return g;
      }
    }
    goto adv;
  adv:
    offc = (u8)(offc + 2);
  advchk:
    if (((s8)offc > 1 || i6 == 0) && !(offc == 0xff && i6 == 0)) {
      i6++;
      goto check;
    }
    goto inner;
  check:
    if ((s16)((s8)ld8(qseg, qoff + 0x20) >> 1) < (s16)i6) {
      rm_set_di((u16)(rm_get_di() + (s8)flagb));
      continue;
    }
    goto body;
  }
}
