#include "ghidra.h"
extern u32 FAR g_908e;
extern int FN f_1315_007a();


void FN x_5520_12ce(char param_1,int param_2,undefined2 param_3,undefined2 param_4)
{
  byte *pbVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  
  pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_2 * 0x37 + 0x33)));
  *pbVar1 = *pbVar1 & 0xf8;
  if (param_1 != '\x02') {
    uVar3 = (undefined2)((ulong)g_908e >> 0x10);
    if (param_1 == '\x03') {
      pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_2 * 0x37 + 0x33)));
      *pbVar1 = *pbVar1 | 1;
      f_1315_007a(param_2,0,0,param_3,param_4);
    }
    else if (param_1 == '\x04') {
      pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_2 * 0x37 + 0x33)));
      *pbVar1 = *pbVar1 | 2;
      uVar4 = (undefined2)((ulong)g_908e >> 0x10);
      iVar2 = (int)g_908e;
      uVar3 = *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + param_2 * 0x37 + 2)));
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + param_2 * 0x37 + 4))) = *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + param_2 * 0x37)));
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_2 * 0x37 + 6))) = uVar3;
      pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + param_2 * 0x37 + 0x33)));
      *pbVar1 = *pbVar1 & 0xfa;
      f_1315_007a(param_2,0,0,param_3,param_4);
    }
  }
  return;
}

