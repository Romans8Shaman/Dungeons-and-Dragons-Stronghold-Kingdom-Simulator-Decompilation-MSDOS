#include "ghidra.h"
extern int FN f_134c_0025();


void FN x_3247_1cae(undefined4 param_1,undefined4 param_2,int param_3)
{
  int iVar1;
  bool bVar2;
  uint uVar3;
  undefined2 uVar4;
  int iVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  undefined2 uVar10;
  int local_8;
  int iStack_6;
  
  for (iVar9 = 0; iVar9 < param_3; iVar9 = iVar9 + 1) {
    uVar3 = (uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)((int)param_2 + iVar9 * 0x1e)));
    uVar10 = (undefined2)((ulong)param_1 >> 0x10);
    iVar6 = (int)param_1;
    iVar7 = iVar6 + uVar3 * 4;
    if (*((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0x58))) != 0 || *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0x5a))) != 0) {
      iVar7 = iVar6 + uVar3 * 4;
      bVar2 = true;
      local_8 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0x58)));
      iStack_6 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar7 + 0x5a)));
      while (local_8 != 0 || iStack_6 != 0) {
        iVar7 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(local_8 + 3)));
        iVar1 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(local_8 + 1)));
        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(local_8 + 3))) = 0;
        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(local_8 + 1))) = 0;
        if (bVar2) {
          iVar5 = iVar1;
          uVar4 = f_134c_0025(local_8,iStack_6);
          iVar8 = iVar6 + uVar3 * 4;
          *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar8 + 0x5a))) = iVar5;
          *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar8 + 0x58))) = uVar4;
        }
        else {
          f_134c_0025(local_8,iStack_6);
        }
        bVar2 = false;
        local_8 = iVar1;
        iStack_6 = iVar7;
      }
    }
  }
  return;
}

