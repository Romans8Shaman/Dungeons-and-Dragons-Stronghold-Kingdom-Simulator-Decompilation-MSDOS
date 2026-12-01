#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern s8 FAR g_90de;


int FN x_2f6d_0451(byte param_1)
{
  int iVar1;
  uint uVar2;
  int iVar3;
  undefined2 uVar4;
  
  iVar3 = 0;
  if (((undefined1 FAR*)&g_90de)[param_1] == -1) {
    iVar3 = 0;
  }
  else {
    for (uVar2 = 0; uVar2 < g_9097; uVar2 = uVar2 + 1) {
      uVar4 = (undefined2)((ulong)g_908e >> 0x10);
      iVar1 = (int)g_908e;
      if (((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x1a))) == ((undefined1 FAR*)&g_90de)[param_1]) &&
          (((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37))) < g_899f - 2U ||
            (g_899f + 1U < *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37))))) ||
           (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 2))) != g_899d)))) &&
         ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x33))) & 2) == 0)) {
        iVar3 = iVar3 + 1;
      }
    }
    if (0x50 < iVar3) {
      iVar3 = 0x50;
    }
  }
  return iVar3;
}

