/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FAR g_8b85;
extern u16 FAR g_8b87;
extern int FN f_12d3_0034();

void FN x_3ce8_0166(void)
{
  u8 buf[10];
  SCOPY(MK_DG(0x493b), (u8 FAR*)buf, 10);
  f_12d3_0034(g_8b85, g_8b87, 0, 0, (u8 FAR*)buf, 0x10, 0);
}
