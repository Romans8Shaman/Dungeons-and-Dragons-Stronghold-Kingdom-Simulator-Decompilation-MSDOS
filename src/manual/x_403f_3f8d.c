/* sks: ret=al near=0 */
/* r16z: can a walker go from (x, y) to (tx, ty) in single steps? 1 at once if `any`, or if
   already there. Step signs sx/sy (f_12da_002f = sign); each round a step into a blocked cell
   (map g_8a09, 0x94 words per row, bits 0-1) is dropped; none left -> 0. X and y steps alternate
   when both are possible; reaching tx (or ty) stops that axis; reaching both -> 1. */
#include "ghidra.h"
extern u16 FAR * volatile FAR g_8a09;
extern int FN f_12da_002f();
#define CELL(x, y) (*(u16 FAR*)((u8 FAR*)g_8a09 + (y) * 0x128 + (x) * 2))
u8 FN x_403f_3f8d(u8 any, int x, int y, int tx, int ty)
{
  volatile int sy, sx, dy, dx;
  volatile u8 alt;
  if (any) return 1;
  dx = f_12da_002f(tx - x);
  dy = f_12da_002f(ty - y);
  if (dx == 0 && dy == 0) return 1;
  alt = 0;
  for (;;) {
    sx = dx;
    sy = dy;
    if (dx != 0 && (CELL(x + dx, y) & 3)) sx = 0;
    if (dy != 0 && (CELL(x, y + dy) & 3)) sy = 0;
    if (sx == 0 && sy == 0) return 0;
    if (sy == 0 || (sx != 0 && alt != 0)) {
      x += sx;
      if (x == tx) {
        if (y == ty) return 1;
        dx = 0;
      }
    } else {
      y += sy;
      if (y == ty) {
        if (x == tx) return 1;
        dy = 0;
      }
    }
    alt = !alt;
  }
}
