#include "ghidra.h"
extern u16 FAR g_9088;
extern u16 FAR g_908a;
extern u16 FAR g_908c;
extern int FN f_0000_2642();
extern int FN f_12a6_0025();
extern int FN f_12ce_0020();
extern int FN f_13ed_0020();


int FN x_3aff_07d3(undefined4 param_1,uint param_2)
{
  uint uVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  int iVar4;
  int NP *piVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  int iVar9;
  int local_8;
  int local_6;
  
  if (g_9088 < 0x4f) {
    local_6 = g_908a + g_9088 * 0xb0;
    g_9088 = g_9088 + 1;
    local_8 = f_12a6_0025(local_6,g_908c);
  }
  else {
    f_12ce_0020(0x36);
  }
  f_0000_2642(local_8,local_6,0xb0,0);
  uVar8 = 0;
  while( true ) {
    if (param_2 <= uVar8) {
      return local_8;
    }
    iVar9 = (int)((ulong)param_1 >> 0x10);
    iVar4 = (int)param_1;
    if (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + uVar8 * 0x1e + 0x1b))) == '\0') break;
    uVar1 = (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + uVar8 * 0x1e)));
    piVar5 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(local_8 + uVar1 * 4)));
    piVar5[1] = iVar9;
    *piVar5 = iVar4 + uVar8 * 0x1e;
    for (uVar7 = 0; uVar3 = (undefined2)((ulong)((long)(int)uVar8 * 0x1e) >> 0x10),
        uVar7 < *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + (int)((long)(int)uVar8 * 0x1e) + 0x1b))); uVar7 = uVar7 + 1) {
      if (uVar7 == 0) {
        uVar2 = f_13ed_0020();
        iVar6 = local_8 + uVar1 * 4;
        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x5a))) = uVar3;
        *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x58))) = uVar2;
      }
      else {
        f_13ed_0020();
      }
    }
    uVar8 = uVar8 + 1;
  }
  return local_8;
}

