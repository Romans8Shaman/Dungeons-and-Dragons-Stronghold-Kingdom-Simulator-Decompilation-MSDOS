/* sks: ret=ax near=0 */
#include "ghidra.h"
/* pixel read: surface segment at obj+8, offset x + y*320; AH = high byte of y*320 */
u16 FN x_2d89_0186(u16 x, u16 y, u8 FAR *obj)
{
  u16 t = y * 0x140;
  u16 sg = *(u16 FAR*)(obj + 8);
  return (t & 0xff00) | *(u8 FAR*)MK_FP(sg, x + t);
}
