/* sks: ret=ax near=0 args= */
/* r16z: is cell (x, y) inside the visible diamond? y must lie in [rows-2, rows] (rows-1 when
   the flag byte g_899c is set); then x must lie in [g_899f + lo[rows-y], g_899f + hi[rows-y]]
   (word tables at DS:0x8c13 / 0x8c01). All compares signed, as in the original (the auto C had
   them unsigned through u16 globals). Returns 0/1 (AH is 0 on every path of the original). */
#include "ghidra.h"
extern u8 FAR g_899c;
extern int FAR g_899d;
extern int FAR g_899f;
extern int FAR g_8c13[];
extern int FAR g_8c01[];
int FN x_403f_510e(u8 x, u8 y)
{
  int k;
  if (g_899c == 0) {
    if ((int)y < g_899d - 2 || g_899d < (int)y) return 0;
  } else {
    if ((int)y < g_899d - 1 || g_899d < (int)y) return 0;
  }
  k = g_899d - y;
  if ((int)x < g_899f + g_8c13[k] || g_899f + g_8c01[k] < (int)x) return 0;
  return 1;
}
