/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;   /* map grid, 0x94 x 0x3c cells of 2 bytes */
/* low two bits of map cell (x,y); 0 outside the map. Callers use AL only. */
u8 FN x_2463_23b5(int x, int y)
{
  if (x >= 0x94 || x < 0 || y >= 0x3c || y < 0) return 0;
  return g_8a09[y * 0x128 + x * 2] & 3;
}
