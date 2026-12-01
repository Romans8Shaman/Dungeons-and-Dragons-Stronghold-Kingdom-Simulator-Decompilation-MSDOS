#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;


void FN x_3ce8_22b3(char param_1,byte param_2,byte param_3,int *param_4,int *param_5)
{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  
  *param_4 = 0;
  *param_5 = 0;
  for (uVar2 = 0; uVar2 < g_9097; uVar2 = uVar2 + 1) {
    iVar1 = (int)g_908e;
    uVar3 = (undefined2)((ulong)g_908e >> 0x10);
    if (param_1 == -1) {
      if (((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar1 + uVar2 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0') &&
          (param_2 <= *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0xf))))) &&
         (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0xf))) <= param_3)) {
        *param_4 = *param_4 + 1;
        *param_5 = *param_5 + (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar2 * 0x37 + 0xe)));
      }
    }
    else if (((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x1a))) == param_1) &&
             (param_2 <= *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0xf))))) &&
            (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0xf))) <= param_3)) {
      *param_4 = *param_4 + 1;
      *param_5 = *param_5 + (uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar2 * 0x37 + 0xe)));
    }
  }
  return;
}

