/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
extern u16 FN f_1379_0043();
/* DX always ends up holding the map segment, as in the original */
#define RET(v) return ((u32)(u16)((u32)g_8a09 >> 16) << 16) | (u16)(v)
u32 FN x_456d_2da3(int x, int y)
{
  int d, i;
  if (!(*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2 + 0x128) & 3)) RET(x);
  d = f_1379_0043(x);
  for (i = 0; i < 4; i++)
    if (!(*(u16 FAR*)(g_8a09 + y * 0x128 + (d + i) * 2 + 0x124) & 3)) RET(d + i - 2);
  RET(0xffff);
}
