/* sks: ret=void near=0 */
/* r16z: for each of the g_8ffe records (s_0726 + i*0x34) set its words +0 / +2 from the
   kind byte +1 of the object its far pointer +0x1d points at: kind 2 -> 0x2b/2 for the first such
   record and 0x6e/0x0b for later ones; kind 1 -> 0x3d/0x12; kind 0x0b -> 0x56/0x14; others are
   left alone. Then f_12ff_0020() four times (DX = s_0726 segment as left by the loop). Register mirror: i in SI as in the original (DI is
   not used); the flag at the original's [bp-1]. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR s_0726[];
extern volatile u8 FAR g_8ffe;
extern int FN f_12ff_0020();
/* the original leaves DX = segment of s_0726 from the loop body (every path ends with it) and
   f_12ff_0020 runs differently with another DX, so the first call gets it explicitly */
extern int __far f_12ff_0020d(u16 dxv);
#pragma aux f_12ff_0020d "_f_12ff_0020" parm [dx] modify [ax bx cx dx es];
void rm_save_si_(void);
#pragma aux rm_save_si_ = 0x56 modify exact [sp];
void rm_rest_si_(void);
#pragma aux rm_rest_si_ = 0x5e modify exact [sp];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
#define R(o) (*(volatile u16 FAR*)(s_0726 + rm_get_si() * 0x34 + (o)))
u8 rd_kind(u16 off, u16 seg);
#pragma aux rd_kind = 0x8e 0xc2 0x8b 0xd8 0x26 0x8a 0x47 0x01 parm [ax] [dx] value [al] modify exact [es bx al];
#define PW(o) (*(volatile u16 FAR*)(s_0726 + rm_get_si() * 0x34 + (o)))
#define K rd_kind(PW(0x1d), PW(0x1f))
void FN x_5c75_1f25(void)
{
  volatile struct { u8 pad, flag; } L;
  rm_save_si_();
  L.flag = 0;
  for (rm_set_si(0); (int)rm_get_si() < (int)(u16)g_8ffe; inc_si()) {
    if (K == 2) {
      if (L.flag == 0) { R(0) = 0x2b; R(2) = 2; }
      else { R(0) = 0x6e; R(2) = 0xb; }
      L.flag = 1;
    } else if (K == 1) { R(0) = 0x3d; R(2) = 0x12; }
    else if (K == 0xb) { R(0) = 0x56; R(2) = 0x14; }
  }
  if (g_8ffe != 0) f_12ff_0020d((u16)((u32)(void FAR*)s_0726 >> 16)); else f_12ff_0020();
  f_12ff_0020();
  f_12ff_0020();
  f_12ff_0020();
  rm_rest_si_();
}
/* PARKED r16z: deep 0 DIFF; default 4 DIFF: call traces equal for the first 4000 events, total
   31425 vs 31427 events inside the f_12ff_0020 (=2b98:1ad8) calls. Next: trialtrace with a bigger
   LOGMAX to see whether it is a timer/instruction-count artifact or real. */
/* r16z retry (17:44 ET) with the screen segment planted (d0430=a000): default 385/4/11, deep
   394/1/5: both sides crash (invalid instruction) at different places inside the f_12ff_0020
   calls. Still parked; next: trialtrace with a large LOGMAX. */
/* Update r16z (19:04 ET): DX fix - the original enters the first f_12ff_0020 call with DX = s_0726's
   segment (left by every loop path); now passed explicitly (f_12ff_0020d). Screen b51: deep 397/0/3
   (was failing), default 384/4/12. Traced default trial 181 (trialtrace OWN=1, CX now logged):
   AX/BX/CX/DX/SI/DI/ES/BP/SP identical at all four calls and at the retf; the DIFF is only the
   callee's event count (31425 vs 31427 int events inside f_12ff_0020 = 2b98:1ad8, mock trial).
   Next: trace with OWN covering 2b98:1ad8 to find what it reads that differs (stack below SP or the
   return address). */
/* Update r16z (19:12 ET): traced trial 181 again with OWNX="x_2b98_1ad8" (f_12ff_0020's own code
   too): its 154 instructions are identical on both sides, registers included, through its retf.
   So the 2 extra events come from deeper callees of 2b98:1ad8 (or the default-mode mock RNG
   order), not from this function or its direct callee. Next: OWNX over the callees of 2b98:1ad8. */
