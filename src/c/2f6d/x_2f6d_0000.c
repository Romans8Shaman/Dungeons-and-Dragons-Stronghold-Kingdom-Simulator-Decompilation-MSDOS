/* sks: ret=al near=0 */
/* r16z: is the 2x2 block at map cell (x, y) free? The map (far g_8a09) is 0x3c rows of 0x94
   words; 0 if (x, y) or (x+1, y+1) is off the map or cell (x, y) or (x, y+1) has bits 0-1 set. */
#include "ghidra.h"
extern u16 FAR * volatile FAR g_8a09;
u8 FN x_2f6d_0000(int x, int y)
{
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) return 0;
  if (*(u16 FAR*)((u8 FAR*)g_8a09 + y * 0x128 + x * 2) & 3) return 0;
  if (*(u16 FAR*)((u8 FAR*)g_8a09 + y * 0x128 + x * 2 + 0x128) & 3) return 0;
  return 1;
}
