/* sks: ret=ax near=0 */
#include "ghidra.h"
extern int FAR g_9010;
extern int FAR g_900e;
extern u8 FAR * FAR g_8a09;
/* map cell word at (x + scroll_x, y + scroll_y); 0 outside the map */
u16 FN x_2d89_01fb(int x, int y)
{
  if (x + g_9010 >= 0x94 || x + g_9010 < 0 || g_900e + y >= 0x3c || g_900e + y < 0) return 0;
  return *(u16 FAR*)(g_8a09 + (g_900e + y) * 0x128 + (u16)((x + g_9010) << 1));
}
