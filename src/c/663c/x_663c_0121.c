/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a0d;   /* 0x94 x 0x3c word grid (column-major, 0x78 bytes per column) */
extern u8 FAR * FAR g_8995;   /* 9-byte records */

u16 FN x_663c_0121(int x, int y)
{
  u16 k;
  if (x >= 0x94 || x < 0 || y >= 0x3c || y < 0) return 0;
  k = *(u16 FAR*)(g_8a0d + x * 0x78 + y * 2);
  return g_8995[k * 9];
}
