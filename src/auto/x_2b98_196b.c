#include "ghidra.h"
extern s8 FAR g_8ffe;


void FN x_2b98_196b(int param_1,int param_2)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < (int)(uint)g_8ffe; iVar1 = iVar1 + 1) {
    if ((*((int FAR*)MK_DG(iVar1 * 0x34 + 0x19)) == param_2) && (*((int FAR*)MK_DG(iVar1 * 0x34 + 0x17)) == param_1)) {
      if (*((byte FAR*)MK_DG(iVar1 * 0x34 + 0x25)) < 2) {
        *((undefined1 FAR*)MK_DG(iVar1 * 0x34 + 0x25)) = 1;
      }
      *((undefined1 FAR*)MK_DG(iVar1 * 0x34 + 4)) = 0;
    }
  }
  return;
}

