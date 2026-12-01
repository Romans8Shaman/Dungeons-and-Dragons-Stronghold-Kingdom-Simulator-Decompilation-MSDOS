#include "ghidra.h"
extern u16 FAR g_042c;
extern int FN f_20bf_028c();


uint FN x_20bf_0634(char *param_1,undefined4 param_2,int param_3,undefined1 param_4)
{
  char *pcVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  uint local_6;
  
  if (*param_1 == '\0') {
    local_6 = 0;
  }
  else {
    local_6 = 0;
    iVar3 = 0;
    iVar5 = g_042c;
    while( true ) {
      uVar6 = (undefined2)((ulong)param_1 >> 0x10);
      pcVar1 = (char FAR*)param_1;
      iVar2 = (int)param_2;
      uVar7 = (undefined2)((ulong)param_2 >> 0x10);
      if (((pcVar1[iVar3] == '\0') || (pcVar1[iVar3] == '\n')) ||
         (param_3 + 1U < iVar5 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar2 + (uint)(byte)pcVar1[iVar3] + 0xa1))))) break;
      local_6 = iVar3 + 1;
      iVar5 = iVar5 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar2 + (uint)(byte)pcVar1[iVar3] + 0xa1)));
      iVar3 = iVar3 + 1;
    }
    for (uVar4 = 0; uVar4 < local_6; uVar4 = uVar4 + 1) {
      f_20bf_028c(pcVar1[uVar4],(void FAR*)MK_FP((u16)((u32)(param_2)>>16),(u16)(iVar2)),param_4);
    }
  }
  return local_6;
}

