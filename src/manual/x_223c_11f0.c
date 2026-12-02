/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern char FAR s_0529[];
extern int FN f_0000_0730();     /* seed the RNG with a long */
extern u8 FN f_1337_005c();      /* random(n) */

void FN x_223c_11f0(void)
{
  int i;
  f_0000_0730((s32)(s16)g_899d + (s32)(s16)(u16)(g_899f << 8));
  for (i = 0; i < 0x100; i++)
    ((u8 FAR*)s_0529)[i] = f_1337_005c(0x100);
}
