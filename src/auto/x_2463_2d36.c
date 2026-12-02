#include "ghidra.h"
extern u16 FAR g_8a09;
extern int FN f_136f_0048();




void FN x_2463_2d36(void)
{
  uint *puVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  byte local_3;
  
  for (iVar4 = 0; iVar4 < 0x94; iVar4 = iVar4 + 1) {
    for (iVar3 = 0; iVar3 < 0x3c; iVar3 = iVar3 + 1) {
      for (local_3 = 0; local_3 < 4; local_3 = local_3 + 1) {
        cVar2 = f_136f_0048(iVar4,iVar3,local_3);
        if (cVar2 != '\0') {
          puVar1 = ((uint FAR*)MK_DG((int)g_8a09 + iVar3 * 0x128 + iVar4 * 2));
          *puVar1 = *puVar1 | 0x10 << (local_3 & 0x1f);
        }
      }
    }
  }
  return;
}

