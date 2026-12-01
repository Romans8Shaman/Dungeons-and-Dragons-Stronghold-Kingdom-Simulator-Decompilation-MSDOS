#include "ghidra.h"
extern int FN f_1337_0070();


void FN x_3aff_024e(undefined4 param_1)
{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  f_1337_0070(*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x304))),*((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1 + 0x306))));
  f_1337_0070((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar1)));
  return;
}

