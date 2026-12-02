/* sks: ret=dxax near=0 */
/* r16x: screen/mouse init sequence: f_12d3_004d, f_12c4_0048, f_1322_0093, f_1315_0025,
   DGROUP 0x430 = 0xa000, pages 0..4 through f_12bb_007f(i) and f_12bb_0048(i, 0xa000), f_1342_0020,
   f_59bd_1a4c, f_59bd_1aa1(8) unless DGROUP 0x90ae is set, 0x8980 = 0x8971, then f_12bb_005c,
   whose DX:AX is returned (address taken). The loop counter lives in SI, and the mouse calls in
   the later callees see SI = 5, so SI is set to 5 before them. */
#include "ghidra.h"
extern void FN f_12d3_004d(), f_12c4_0048(), f_1322_0093(), f_1315_0025();
extern void FN f_12bb_007f(), f_12bb_0048(), f_1342_0020(), f_59bd_1a4c(), f_59bd_1aa1();
extern u32 FN f_12bb_005c();
void set_si(u16 v);
#pragma aux set_si = parm [si] modify exact [];
u32 FN x_59bd_1520(void)
{
  int i;
  f_12d3_004d();
  f_12c4_0048();
  f_1322_0093();
  f_1315_0025();
  *(u16 FAR*)MK_DG(0x430) = 0xa000;
  for (i = 0; i <= 4; i++) {
    f_12bb_007f(i);
    f_12bb_0048(i, 0xa000);
  }
  set_si(5);
  f_1342_0020();
  f_59bd_1a4c();
  if (*(u8 FAR*)MK_DG(0x90ae) == 0) f_59bd_1aa1(8);
  *(u8 FAR*)MK_DG(0x8980) = *(u8 FAR*)MK_DG(0x8971);
  return f_12bb_005c();
}
