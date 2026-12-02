/* sks: ret=void near=0 */
#include "ghidra.h"
extern u16 FAR g_9262;
extern u16 FAR g_9264;
extern u16 FAR g_9266;
extern u8 FAR g_61b0;
extern u32 FN f_0000_1412();   /* coreleft */
extern u32 FN f_0000_1842();   /* farmalloc */

/* grab all free far memory (less 4 bytes) and set up the game's own heap arena header */
void FN x_5236_00b1(void)
{
  u32 p = f_0000_1842(f_0000_1412() - 4);
  u16 s = (u16)(p >> 16);
  g_9264 = s + 1;
  *(u16 FAR*)MK_FP(g_9264, 0) = *(u16 FAR*)MK_FP(s, 0) - 1;
  *(u16 FAR*)MK_FP(g_9264, 2) = 0;
  *(u16 FAR*)MK_FP(g_9264, 8) = g_9264;
  g_9262 = g_9264 + *(u16 FAR*)MK_FP(g_9264, 0);
  g_9266 = g_9262;
  g_61b0 = 1;
}
