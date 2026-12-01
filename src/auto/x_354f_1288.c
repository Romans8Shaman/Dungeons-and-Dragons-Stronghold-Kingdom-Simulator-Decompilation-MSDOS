#include "ghidra.h"
extern u16 FAR g_26a9;
extern u16 FAR g_26ab;
extern int FN f_0000_2d01();
extern int FN f_1337_0070();


void FN x_354f_1288(undefined4 param_1,uint param_2)
{
  int iVar1;
  int iVar2;
  int NP *piVar3;
  undefined2 NP *puVar4;
  uint uVar5;
  undefined2 uVar6;
  
  for (uVar5 = 0; uVar5 < param_2; uVar5 = uVar5 + 1) {
    uVar6 = (undefined2)((ulong)param_1 >> 0x10);
    iVar2 = (int)param_1;
    piVar3 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + uVar5 * 4)));
    if (*piVar3 != 0 || piVar3[1] != 0) {
      puVar4 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + uVar5 * 4)));
      iVar1 = f_0000_2d01(*puVar4,puVar4[1],g_26a9,g_26ab);
      if (iVar1 != 0) {
        puVar4 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + uVar5 * 4)));
        f_1337_0070(*puVar4,puVar4[1]);
      }
    }
    puVar4 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar2 + uVar5 * 4)));
    puVar4[1] = 0;
    *puVar4 = 0;
  }
  return;
}

