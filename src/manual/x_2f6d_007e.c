/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
/* 1 if the cell below (x,y) has no low-two-bit flags; 0 outside the map. Callers use AL only. */
u8 FN x_2f6d_007e(int x, int y)
{
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) return 0;
  if (*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2 + 0x128) & 3) return 0;
  return 1;
}
