/* sks: ret=al near=0 */
/* r16z: input pending? 1 when DS byte 0x7ad is set and f_12a6_00bb() returns nonzero (AL),
   or DS byte 0x7ac is set and f_12a6_00b1() returns 1 (AX); else 0. Only AL is set, as in the
   original (AH is whatever the last callee or the caller left). The flags are DS-relative. */
#include "ghidra.h"
extern u8 FN f_12a6_00bb();
extern u16 FN f_12a6_00b1();
extern u8 __near g_07ad;
extern u8 __near g_07ac;
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void set_al(u8 v);
#pragma aux set_al = parm [al] modify exact [];
u8 FN x_2ad5_034e(void)
{
  if (g_07ad) { f_12a6_00bb(); if (rd_al()) { set_al(1); goto out; } }
  if (g_07ac && f_12a6_00b1() == 1) { set_al(1); goto out; }
  set_al(0);
out:
  return rd_al();
}
