/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
/* 1 if map cell (x, y+1) has both low flag bits set. Callers use AL only. */
u8 FN x_663c_0708(int x, int y)
{
  return ((*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2 + 0x128) & 3) == 3) ? 1 : 0;
}
