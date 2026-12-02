/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
extern u8 FAR * FAR g_8a0d;
extern u8 FAR * FAR g_8995;
extern u16 FN f_1379_0043();
/* DX ends as the DGROUP segment and AH as the last index byte, as in the original */
u32 FN x_403f_3c93(int x, int y, u8 kind, u16 mask)
{
  u16 cell, t, a, acc;
  int d, i;
  cell = *(u16 FAR*)(g_8a0d + x * 0x78 + y * 2);
  t = cell * 9;
  if (g_8995[t + 2] != kind) return ((u32)DGSEG << 16) | (t & 0xff00);
  d = f_1379_0043(x);
  acc = 0;
  for (i = -2; i <= 1; i++) {
    a = (u16)(d + i) << 1;
    acc |= *(u16 FAR*)(g_8a09 + y * 0x128 + a);
  }
  return ((u32)DGSEG << 16) | (a & 0xff00) | ((mask & acc) ? 0 : 1);
}
