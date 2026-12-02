/* sks: ret=al near=0 */
/* r16: map cell state: 2 if (x, y) is off the 0x94 x 0x3c map or both low flag bits are
   set, 1 if one is set, else 0 (grid at far g_8a09, 0x128 bytes per row). */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
u8 FN x_663c_215a(int x, int y)
{
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) return 2;
  if ((*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2) & 3) == 3) return 2;
  if (*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2) & 3) return 1;
  return 0;
}
