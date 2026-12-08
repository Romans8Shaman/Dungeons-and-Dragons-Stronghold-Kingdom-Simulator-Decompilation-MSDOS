/* sks: ret=ax near=0 */
/* Manual port (2026-12-07 continuation) of the mouse/keyboard wait loop; the g2c auto
   draft does not compile and reads its locals uninitialised without reproducing the
   frame (the export part 30 skip). The original: g_04e0 = 0, f_12de_0034(), g_78e0 = 0,
   f_12de_0025(0x44a, DGSEG), flag = 0, SI = g_00e4, DI = g_00e6, g_00e8 = 0; then loop:
   if the mouse position *g_015b changed since the last iteration, remember it and call
   f_12bb_0020() / f_130c_004d(); if a key waits (f_12a6_0061) leave via f_12de_0020 /
   f_12bb_0025 / f_12c4_0048 and return f_12bb_007a(); else poll f_12de_002f(&g_00e4,
   &g_00e6): 0 sets the flag, nonzero with the flag set or the position moved since the
   snapshot leaves with g_00ea = the video byte at g_00e6*0x140 + g_00e4 and returns
   0xffff (setting g_00e8 = 1 first if the flag was clear); g_8baf set leaves the same
   way returning 0xfffe. The frame is sub sp,6 / push si / push di: [bp-1] flag byte
   (the high byte of fr0), [bp-4] last mouse Y, [bp-6] last mouse X -- both uninitialised
   on the first iteration, exactly as the original reads them. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR g_04e0;
extern volatile u8 FAR g_78e0;
extern volatile u16 FAR g_00e4;
extern volatile u16 FAR g_00e6;
extern volatile u16 FAR g_00e8;
extern volatile u8 FAR g_00ea;
extern volatile u8 FAR g_8baf;
extern volatile u16 FAR * FAR g_015b;
extern int FN f_12de_0034();
extern int FN f_12de_0025();
extern int FN f_12de_0020();
extern int FN f_12de_002f();
extern int FN f_12bb_0020();
extern int FN f_130c_004d();
extern int FN f_12a6_0061();
extern int FN f_12bb_0025();
extern int FN f_12c4_0048();
extern u16 FN f_12bb_007a();
void set_ax_dx(u16 a, u16 d);
#pragma aux set_ax_dx = "" parm [ax] [dx] modify exact [];
u16 FN x_354f_0000(void)
{
  volatile u16 fr0;
  volatile u16 lasty;
  volatile u16 lastx;
  u16 r;
  rm_save_sidi();
  g_04e0 = 0;
  f_12de_0034();
  g_78e0 = 0;
  f_12de_0025(0x44a, DGSEG);
  ((volatile u8 *)&fr0)[1] = 0;
  rm_set_si(g_00e4);
  rm_set_di(g_00e6);
  g_00e8 = 0;
  for (;;) {
    if (g_015b[1] != lasty || g_015b[0] != lastx) {
      lasty = g_015b[1];
      lastx = g_015b[0];
      set_ax_dx(lasty, lastx);
      f_12bb_0020();
      f_130c_004d();
    }
    if ((u8)f_12a6_0061() != 0) {
      f_12de_0020(0x44a, DGSEG);
      f_12bb_0025();
      f_12c4_0048();
      r = f_12bb_007a();
      rm_rest_sidi();
      return r;
    }
    if (f_12de_002f(0xe4, DGSEG, 0xe6, DGSEG) == 0) {
      ((volatile u8 *)&fr0)[1] = 1;
    } else if (((volatile u8 *)&fr0)[1] != 0 || g_00e4 != rm_get_si() || g_00e6 != rm_get_di()) {
      u16 sum;
      if (((volatile u8 *)&fr0)[1] == 0) g_00e8 = 1;
      f_12de_0020(0x44a, DGSEG);
      sum = (u16)(g_00e6 * 0x140 + g_00e4);
      g_00ea = *(u8 FAR*)MK_FP(0xa000, sum);
      set_ax_dx((u16)((sum & 0xff00) | g_00ea), DGSEG);
      f_12bb_0025();
      f_12c4_0048();
      rm_rest_sidi();
      return 0xffff;
    }
    if (g_8baf != 0) {
      u16 sum;
      f_12de_0020(0x44a, DGSEG);
      sum = (u16)(g_00e6 * 0x140 + g_00e4);
      g_00ea = *(u8 FAR*)MK_FP(0xa000, sum);
      set_ax_dx((u16)((sum & 0xff00) | g_00ea), DGSEG);
      f_12bb_0025();
      f_12c4_0048();
      rm_rest_sidi();
      return 0xfffe;
    }
  }
}
