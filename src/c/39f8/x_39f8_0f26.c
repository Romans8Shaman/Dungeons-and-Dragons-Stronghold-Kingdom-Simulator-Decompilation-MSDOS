/* sks: ret=void near=0 */
#include "ghidra.h"
extern int FN f_12c4_005c();
extern u32 FN f_1337_004d();
extern int FN f_0000_0e5c();

void FN x_39f8_0f26(u8 slot)
{
  f_12c4_005c(MK_DG(0x47d9), 0xa000);
  f_0000_0e5c(f_1337_004d(MK_DG(0x47a9), MK_DG(0x8c6c), (u16)slot));
  f_12c4_005c(MK_DG(0x47e5), 0xa000);
}
