/* sks: ret=ax near=0 args=--budget 2000000 */
#include "ghidra.h"
extern char FAR s_11f2[];
#define MK_S11f2(x) ((void FAR*)(s_11f2 + (u16)(x)))
extern u8 FAR * FAR g_8a09;     /* far pointer to the map flag grid (0x128 bytes per row) */
extern u16 FAR g_91df;
extern int FN f_1379_0043();

/* Finds the first entry in the 0x12-byte table at s_11f2 of kind param_3 whose
   5-cell neighbourhood in the grid has none of the param_4 flags; returns its
   position through param_1/param_2. AL = 1 if found, else 0. */
uint FN x_403f_40ad(int FAR *param_1,int FAR *param_2,char param_3,uint param_4)
{
  int x, y, k;
  uint flags;
  uint i;

  for (i = 0; i < g_91df; i++) {
    if (*((char FAR*)MK_S11f2(i * 0x12 + 9)) == param_3) {
      x = f_1379_0043(*((undefined2 FAR*)MK_S11f2(i * 0x12 + 2)));
      y = *((int FAR*)MK_S11f2(i * 0x12 + 4));
      flags = 0;
      for (k = -2; k < 2; k++)
        flags |= *(uint FAR*)(g_8a09 + y * 0x128 + (x + k) * 2);
      if ((param_4 & flags) == 0) {
        *param_1 = x;
        *param_2 = y;
        return ((uint)y & 0xff00) | 1;
      }
    }
  }
  return g_91df & 0xff00;
}
