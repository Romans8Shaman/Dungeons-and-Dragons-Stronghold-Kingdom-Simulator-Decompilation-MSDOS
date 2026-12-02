/* sks: ret=void near=0 */
#include "ghidra.h"
extern int FN f_1337_0070();    /* free */
void FN x_3aff_10ea(u8 FAR *obj)
{
  if (*(u32 FAR*)(obj + 0x11) == 0) return;
  f_1337_0070(*(u32 FAR*)(obj + 0x11));
  *(u16 FAR*)(obj + 0x13) = 0;
  *(u16 FAR*)(obj + 0x11) = 0;
}
