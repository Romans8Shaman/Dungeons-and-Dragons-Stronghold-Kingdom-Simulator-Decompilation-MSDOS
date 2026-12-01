#include "ghidra.h"
extern u32 FAR g_908e;


void FN x_403f_1ca4(int param_1)
{
  char *pcVar1;
  uint *puVar2;
  byte bVar3;
  undefined4 uVar4;
  int iVar5;
  undefined2 uVar6;
  
  uVar6 = (undefined2)((ulong)g_908e >> 0x10);
  iVar5 = (int)g_908e;
  if (((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + param_1 * 0x37 + 0x1a))) != -1) &&
      ((*((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + param_1 * 0x37 + 0x14))) & 2) == 0)) &&
     (bVar3 = *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar5 + param_1 * 0x37 + 0x1a))), uVar4 = *((undefined4 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)bVar3 << 2))),
     *((char FAR*)MK_FP((u16)((u32)(uVar4)>>16),(u16)((int)uVar4 + 0xa7))) != '\0')) {
    uVar4 = *((undefined4 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)bVar3 << 2)));
    pcVar1 = ((char FAR*)MK_FP((u16)((u32)(uVar4)>>16),(u16)((int)uVar4 + 0xa7)));
    *pcVar1 = *pcVar1 + -1;
    puVar2 = ((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_1 * 0x37 + 0x14)));
    *puVar2 = *puVar2 | 2;
  }
  return;
}

