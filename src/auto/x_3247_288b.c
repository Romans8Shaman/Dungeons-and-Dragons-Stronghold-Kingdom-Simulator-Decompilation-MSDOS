#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a09;
extern int FN f_1379_0043();




bool FN x_3247_288b(void)
{
  int iVar1;
  uint uVar2;
  byte local_3;
  
  uVar2 = 0;
  iVar1 = f_1379_0043(g_899f);
  for (local_3 = 0; local_3 < 4; local_3 = local_3 + 1) {
    uVar2 = uVar2 | *((uint FAR*)MK_DG((int)g_8a09 + g_899d * 0x128 +
                              (iVar1 + (uint)local_3) * 2 + -4)) & 0x3000;
  }
  return uVar2 == 0x3000;
}

