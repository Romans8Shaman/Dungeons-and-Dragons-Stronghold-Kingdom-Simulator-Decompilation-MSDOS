/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u8 FAR * FN f_12cb_0020();
extern int FN f_12ce_0020();
extern u32 FN f_20bf_0035();
extern int FN f_1337_0070();     /* free */

u32 FN x_20bf_021a(u16 id)
{
  u8 FAR *p; u32 r;
  p = f_12cb_0020(id, 0, 0);
  if ((u32)p == 0) f_12ce_0020(6);
  r = f_20bf_0035(*(u32 FAR*)(p + 0x300));
  f_1337_0070(*(u32 FAR*)(p + 0x304));
  f_1337_0070(p);
  return r;
}
