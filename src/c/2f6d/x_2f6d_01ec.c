/* sks: ret=ax near=0 */
/* r15: hand-fixed (deep-suspect). Map cell (x,y) passes two checks, then its terrain
   record (far grid g_8a0d -> 9-byte table g_8995 -> 0x27-byte record in s_095d) must not have
   both low flag bits set. */
#include "ghidra.h"
extern u8 FAR * FAR g_8995;
extern u8 FAR * FAR g_8a0d;
extern char FAR s_095d[];
extern int FN f_2f6d_007e();
extern int FN f_2f6d_00d8();

u16 FN x_2f6d_01ec(int x, int y)
{
  u8 t;
  if ((u8)f_2f6d_007e(x, y) == 0) return 0;
  if ((u8)f_2f6d_00d8(x, y) == 0) return 0;
  t = g_8995[*(int FAR*)(g_8a0d + x * 0x78 + y * 2) * 9];
  if ((((u8 FAR*)s_095d)[t * 0x27 + 0x11e] & 3) == 3) return 0;
  return 1;
}
