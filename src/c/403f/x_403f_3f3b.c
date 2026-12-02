/* sks: ret=al near=0 */
/* r16: 1 if (x, y) is a valid cell (f_403f_0000) whose grid word (far g_8a09, 0x128 bytes
   per row) has none of the mask bits. */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
extern u8 FN f_403f_0000();
u8 FN x_403f_3f3b(int x, int y, u16 mask)
{
  if (!f_403f_0000(x, y)) return 0;
  if (*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2) & mask) return 0;
  return 1;
}
