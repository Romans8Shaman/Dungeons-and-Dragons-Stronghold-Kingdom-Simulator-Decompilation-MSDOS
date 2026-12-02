/* sks: ret=ax near=0 */
#include "ghidra.h"
extern char FAR s_0ef4[];
extern int FN f_1337_002a();
extern u8 FN f_5e8c_01a9();
extern u16 FN f_1337_002f();

u16 FN x_5e8c_035f(u16 a, u16 b, u16 c)
{
  int h; u8 r;
  h = f_1337_002a(a);
  if (*(int FAR*)(s_0ef4 + (u16)(0x2420 + (h << 1))) < 0)
    return ((u16)((u32)(void FAR*)s_0ef4 >> 16) & 0xff00) | 1;   /* AH = segment high byte, as original */
  r = f_5e8c_01a9(h, b, c, 4);
  return (f_1337_002f(h) & 0xff00) | r;
}
