#include "ghidra.h"
extern int FN f_1322_004d();


void FN x_59bd_002e(undefined4 param_1)
{
  uint uVar1;
  char cVar2;
  int NP *piVar3;
  int iVar4;
  uint NP *puVar5;
  int iVar6;
  undefined2 uVar7;
  byte local_7;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  iVar6 = (int)param_1;
  local_7 = *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)*(byte *)(iVar6 + 0xd) * 0x95 + 0x271c)));
  if (local_7 == 0xff) {
    local_7 = 0;
  }
  piVar3 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)local_7 * 0x94 + (uint)*(byte *)(iVar6 + 0xf) * 4)));
  if (*piVar3 == 0 && piVar3[1] == 0) {
    iVar4 = (uint)local_7 * 0x94 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0xf))) * 4;
    uVar1 = *((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + -4)));
    *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x12))) = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + -2))) + (uint)(0xfffe < uVar1);
    *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x10))) = uVar1 + 1;
  }
  else {
    puVar5 = ((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)local_7 * 0x94 + (uint)*(byte *)(iVar6 + 0xf) * 4)));
    uVar1 = puVar5[1];
    if ((uVar1 <= *((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x12)))) &&
       ((uVar1 != *((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x12))) || (*puVar5 <= *((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x10))))))) {
      puVar5 = ((uint FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)local_7 * 0x94 + (uint)*(byte *)(iVar6 + 0xf) * 4)));
      uVar1 = *puVar5;
      *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x12))) = puVar5[1] + (uint)(0xfffe < uVar1);
      *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x10))) = uVar1 + 1;
      *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0xf))) = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0xf))) + '\x01';
      cVar2 = f_1322_004d((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6)));
      *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x31))) = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x31))) + cVar2;
      *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x32))) = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar6 + 0x32))) + cVar2;
    }
  }
  return;
}

