/* sks: ret=ax near=0 */
#include "ghidra.h"
extern int FAR g_9010;
extern int FAR g_900e;
extern u8 FAR * FAR g_8a05;
/* signed map byte at (x + scroll_x, y + scroll_y); 0 outside the map */
int FN x_2d89_01a4(int x, int y)
{
  if (x + g_9010 >= 0x94 || x + g_9010 < 0 || g_900e + y >= 0x3c || g_900e + y < 0) return 0;
  return (s8)(g_8a05 + (g_900e + y) * 0x94)[(u16)(x + g_9010)];
}
