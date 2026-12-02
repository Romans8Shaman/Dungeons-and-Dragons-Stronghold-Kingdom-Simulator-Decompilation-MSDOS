/* sks: ret=ax near=0 */
#include "ghidra.h"
extern u8 FAR * FAR g_8a0d;
extern u8 FAR * FAR g_8995;
extern char FAR s_095d[];

u16 FN x_456d_0a56(int x, int y)
{
  u16 cell = *(u16 FAR*)(g_8a0d + x * 0x78 + y * 2 - 0x78);
  u8 k = g_8995[cell * 9];
  u16 t = (u16)k * 0x27;
  return (t & 0xff00) | (((u8)s_095d[(u16)(t + 0x11b)] >= 2) ? 1 : 0);
}
