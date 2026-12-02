/* sks: ret=ax near=0 */
/* r15: hand-fixed (deep-suspect): terrain record lives in far segment s_095d. */
#include "ghidra.h"
extern u8 FAR * FAR g_8995;
extern u8 FAR * FAR g_8a0d;
extern char FAR s_095d[];
extern int FN f_136f_0039();

u16 FN x_403f_3d25(int x, int y)
{
  u16 c, t;
  c = *(u16 FAR*)(g_8a0d + x * 0x78 + y * 2);
  if (c >= 0xf8) return 0;
  if (f_136f_0039(x, y) != -1) return 0;
  t = g_8995[c * 9];
  if ((*(u16 FAR*)(s_095d + t * 0x27 + 0x121) & 2) || (*(u16 FAR*)(s_095d + t * 0x27 + 0x121) & 0x20)) return t;
  return 0;
}
