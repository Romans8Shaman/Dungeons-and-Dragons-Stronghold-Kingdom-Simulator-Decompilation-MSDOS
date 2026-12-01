#include "ghidra.h"
extern s8 FAR g_8ffe;


void FN x_3247_0b88(void)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < (int)(uint)g_8ffe; iVar1 = iVar1 + 1) {
    *((undefined1 FAR*)MK_DG(iVar1 * 0x34 + 0x2d)) = 0;
  }
  return;
}

