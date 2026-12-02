/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u8 FAR * FN f_223c_0000();

u8 FAR * FN x_223c_0168(u16 a, u16 b, u16 c, u16 d, u16 e, u16 f, u16 g, u16 h)
{
  u8 FAR *p = f_223c_0000(a, b, c, d, e, f, 0xf);
  *(u16 FAR*)(p + 1) = g;
  *(u16 FAR*)(p + 3) = h;
  *p = 2;
  return p;
}
