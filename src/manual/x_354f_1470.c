/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u32 FAR g_8a25;
extern int FN f_354f_144e();
extern int FN f_12c4_002f();

void FN x_354f_1470(void)
{
  f_354f_144e();
  g_042c = 0x1d;
  g_042e = 0xb7;
  f_12c4_002f(MK_DG(0x27e4), g_8a25, 0xcf, 0xf);
}
