#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;


void FN x_52b3_1353(char param_1)
{
  byte *pbVar1;
  uint uVar2;
  undefined2 uVar3;
  
  for (uVar2 = 0; uVar2 < g_9097; uVar2 = uVar2 + 1) {
    uVar3 = (undefined2)((ulong)g_908e >> 0x10);
    if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar2 * 0x37 + 0x1a))) == param_1) {
      pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar2 * 0x37 + 0x33)));
      *pbVar1 = *pbVar1 & 0xfb;
    }
  }
  return;
}

