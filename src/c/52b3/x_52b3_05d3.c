/* sks: ret=ax near=0 */
#include "ghidra.h"
extern char FAR s_095d[];
extern u16 FN f_12ff_0057();
extern u16 FN f_12ff_003e();

u16 FN x_52b3_05d3(u8 FAR *obj)
{
  u8 k = obj[0xd];
  u16 t = (u16)k * 0x95;
  u8 r, v;
  u16 r2;
  if ((u8)s_095d[(u16)(t + 0x271c)] == 0xff)
    return (t & 0xff00) | (u8)s_095d[(u16)(t + 0x271d)];
  r = (u8)f_12ff_0057(obj);
  v = (u8)s_095d[(u16)(t + 0x271d)] - r;
  r2 = f_12ff_003e((t & 0xff00) | obj[0x1a], 3);
  return (r2 & 0xff00) | (u8)(v - (u8)r2);
}
