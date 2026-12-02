/* sks: ret=ax near=0 */
/* r16z: map cell lookup at screen-relative (x, y): column a = x + g_899f, row
   b = g_899d - y; outside 0 <= a < 0x94, 0 <= b < 0x3c gives 0 (the sign tests use the true sums,
   as the original's jl/jge after add/sub do). Else w = g_8a0d[a*0x3c + b] (words, 0x78 per
   column), entry g_8995 + w*9: g_8f22 = entry[1], returns entry[0]. Both reads done twice like
   the original. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_8995;
extern volatile s16 FAR g_899d;
extern volatile s16 FAR g_899f;
extern u8 FAR * volatile FAR g_8a0d;
extern volatile u16 __near g_8f22;
#define ENT (g_8995 + *(volatile u16 FAR*)(g_8a0d + (x + g_899f) * 0x78 + (g_899d - y) * 2) * 9)
u16 FN x_2786_0159(int x, int y)
{
  if ((int)(x + g_899f) >= 0x94 || (s32)x + g_899f < 0 ||
      (int)(g_899d - y) >= 0x3c || (s32)g_899d - y < 0)
    return 0;
  g_8f22 = ENT[1];
  return ENT[0];
}
