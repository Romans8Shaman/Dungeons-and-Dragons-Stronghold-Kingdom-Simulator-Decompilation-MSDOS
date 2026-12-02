/* sks: ret=al near=0 */
/* r16z: map cell class at (x, y): 2 when outside the 0x93 x 0x3b map (x < 0, y < 0,
   x + 1 >= 0x94 or y + 1 >= 0x3c) or when the low two bits of the map word are both set; else 1
   when either is set, 0 when none. The map is the far array at DGROUP 0x8a09, rows of 0x128 bytes
   (0x94 words). */
#include "ghidra.h"
u8 FN x_663c_215a(int x, int y)
{
  u16 w;
  if (x < 0 || y < 0 || x + 1 >= 0x94 || y + 1 >= 0x3c) return 2;
  w = *(u16 FAR*)(*(u8 FAR* FAR*)MK_DG(0x8a09) + (u16)(y * 0x128) + (u16)(x * 2));
  if ((w & 3) == 3) return 2;
  return (w & 3) ? 1 : 0;
}
