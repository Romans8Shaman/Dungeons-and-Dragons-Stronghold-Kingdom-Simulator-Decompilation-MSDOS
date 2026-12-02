/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FAR g_90d0;
extern u16 FAR g_90d2;
extern u32 FN f_1337_0020();
extern int FN f_13c2_002f();
extern int FN f_58f5_011e();
extern int FN f_58f5_01ac();

void FN x_58f5_0317(u8 mode)
{
  u8 pal[0x300];
  u32 h = f_1337_0020(g_90d0, g_90d2);
  f_13c2_002f(h, (u8 FAR*)pal);
  if (mode != 0) f_58f5_01ac((u8 FAR*)pal);
  else f_58f5_011e((u8 FAR*)pal);
}
