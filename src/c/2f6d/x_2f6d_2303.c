#include "ghidra.h"


void FN x_2f6d_2303(undefined4 param_1,byte param_2,byte *param_3,char *param_4,char *param_5)
{
  int iVar1;
  int iVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  iVar2 = (int)param_1;
  *param_3 = (byte)(((0x1c - *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + (uint)param_2 + 9)))) * 100) / 0x1c);
  iVar1 = (int)*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + (uint)param_2 + 9))) << 1;
  if (iVar1 == 0) {
    *param_5 = '\0';
    *param_4 = '\0';
  }
  else {
    *param_5 = (char)((int)((100 - (uint)*param_3) *
                           ((int)*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + (uint)param_2 + 4))) + iVar1 / 2 + -0x1c)) / iVar1)
    ;
    *param_4 = ('d' - *param_3) - *param_5;
  }
  return;
}

