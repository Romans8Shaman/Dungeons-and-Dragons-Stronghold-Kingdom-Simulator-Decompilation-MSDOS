/* sks: ret=void near=0 */
/* r16: draws image 0xdf (8, DGROUP:044a, 0x10, 0) from the far resource g_89ad with
   f_12d3_0034, then calls f_4f37_0000(3) and f_4f37_01af(). */
#include "ghidra.h"
extern u16 FAR g_89ad;
extern u16 FAR g_89af;
extern void FN f_12d3_0034();
extern void FN f_4f37_0000();
extern void FN f_4f37_01af();
void FN x_4f37_0176(void)
{
  f_12d3_0034(g_89ad, g_89af, 0xdf, 8, MK_DG(0x44a), 0x10, 0);
  f_4f37_0000(3);
  f_4f37_01af();
}
