/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern u8 FAR * FN f_12cb_0020();
extern int FN f_12a6_010b();

u8 FAR * FN x_3aff_01f8(u16 id)
{
  u8 FAR *p = f_12cb_0020(id, 0, 0);
  f_12a6_010b(*(u16 FAR*)(p + 0x300), *(u16 FAR*)(p + 0x302), 0x14, 0);
  f_12a6_010b(*(u16 FAR*)(p + 0x300), *(u16 FAR*)(p + 0x302), 0xff, 0);
  return p;
}
