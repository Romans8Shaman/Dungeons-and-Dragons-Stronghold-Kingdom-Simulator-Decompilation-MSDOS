/* sks: ret=void near=0 */
/* r15: hand-fixed (deep-suspect). Around the view origin (g_899f,g_899d), every map cell that
   passes f_12ef_002a and whose terrain record (s_095d, +0x12c) has a non-zero step gets the cell value
   t + step, where t is the cell's terrain byte from g_8995. */
#include "ghidra.h"
extern u8 FAR * FAR g_8995;
extern u8 FAR * FAR g_8a0d;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern char FAR s_095d[];
extern int FN f_12ef_002a();

void FN x_5c75_0643(void)
{
  int dy, dx, x, y;
  u8 t, st;
  for (dy = -10; dy <= 10; dy++) {
    for (dx = -0x14; dx <= 2; dx++) {
      x = g_899f + dy;
      y = g_899d + dx;
      if ((u8)f_12ef_002a(x, y) == 0) continue;
      t = g_8995[*(int FAR*)(g_8a0d + x * 0x78 + y * 2) * 9];
      st = ((u8 FAR*)s_095d)[t * 0x27 + 0x12c];
      if (st == 0) continue;
      *(u16 FAR*)(g_8a0d + x * 0x78 + y * 2) = t + st;
    }
  }
}
