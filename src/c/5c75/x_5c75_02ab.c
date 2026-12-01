#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;


void FN x_5c75_02ab(void)
{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  
  for (uVar2 = 0; uVar2 < g_9097; uVar2 = uVar2 + 1) {
    uVar3 = (undefined2)((ulong)g_908e >> 0x10);
    iVar1 = (int)g_908e;
    if ((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x1a))) != -1) &&
       (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar1 + uVar2 * 0x37 + 0xd) * 0x95 + 0x26d6))) != '\0')) {
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37))) = 0;
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar2 * 0x37 + 2))) = 0;
    }
  }
  return;
}

