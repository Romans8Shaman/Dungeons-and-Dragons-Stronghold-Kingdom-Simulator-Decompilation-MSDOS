#include "ghidra.h"
extern int FN f_1322_0052();
extern int FN f_59bd_002e();
extern int FN f_59bd_29ea();


void FN x_59bd_016b(undefined2 param_1,undefined2 param_2,byte param_3,undefined4 param_4)
{
  uint *puVar1;
  uint uVar2;
  undefined2 uVar3;
  uint uVar4;
  undefined2 uVar5;
  int iVar6;
  int iVar7;
  undefined2 uVar8;
  sdword sVar9;
  
  if (param_3 != 0) {
    uVar8 = (undefined2)((ulong)param_4 >> 0x10);
    iVar7 = (int)param_4;
    uVar5 = 0x195d;
    if (*((char FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)((uint)*(byte *)(iVar7 + 0xd) * 0x95 + 0x271c))) != -1) {
      uVar3 = f_59bd_29ea(param_1,param_2);
      sVar9 = LXMUL((ulong)param_3,CONCAT22(uVar5,uVar3));
      iVar6 = (int)((ulong)sVar9 >> 0x10);
      uVar4 = f_1322_0052((void FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)(iVar7)),sVar9);
      puVar1 = ((uint FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)(iVar7 + 0x10)));
      uVar2 = *puVar1;
      *puVar1 = *puVar1 + uVar4;
      *((int FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)(iVar7 + 0x12))) = *((int FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)(iVar7 + 0x12))) + iVar6 + (uint)CARRY2(uVar2,uVar4);
      f_59bd_002e((void FAR*)MK_FP((u16)((u32)(param_4)>>16),(u16)(iVar7)));
    }
  }
  return;
}

