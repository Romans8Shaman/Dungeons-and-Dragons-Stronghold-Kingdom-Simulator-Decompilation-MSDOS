#include "ghidra.h"
extern int FN f_1337_0070();


void FN x_57ca_00fd(undefined4 param_1)
{
  int *piVar1;
  undefined2 *puVar2;
  int iVar3;
  
  for (iVar3 = 0; iVar3 < 6; iVar3 = iVar3 + 1) {
    piVar1 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3 * 4)));
    if (*piVar1 != 0 || piVar1[1] != 0) {
      puVar2 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3 * 4)));
      f_1337_0070(*puVar2,puVar2[1]);
    }
  }
  f_1337_0070((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)));
  return;
}

