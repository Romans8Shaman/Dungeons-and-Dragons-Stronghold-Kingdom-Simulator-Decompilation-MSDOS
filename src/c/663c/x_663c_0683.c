/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a09;
extern u8 FAR * FAR g_8995;
extern char FAR s_095d[];
extern u16 FN f_663c_0179();
/* Callers use AL only. */
u8 FN x_663c_0683(int x, int y)
{
  u16 k; u8 b;
  if (*(u16 FAR*)(g_8a09 + y * 0x128 + x * 2 + 0x128) & 3) return 1;
  k = f_663c_0179(x, y);
  b = g_8995[k * 9];
  return (*(u16 FAR*)(s_095d + (u16)((u16)b * 0x27 + 0x121)) & 0x18) ? 1 : 0;
}
