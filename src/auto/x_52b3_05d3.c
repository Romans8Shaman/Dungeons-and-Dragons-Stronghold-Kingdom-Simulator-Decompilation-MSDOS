#include "ghidra.h"
extern int FN f_12ff_003e();
extern int FN f_12ff_0057();


char FN x_52b3_05d3(undefined4 param_1)
{
  byte bVar1;
  char cVar2;
  char cVar3;
  int iVar4;
  undefined2 uVar5;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  iVar4 = (int)param_1;
  bVar1 = *((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + 0xd)));
  if (*((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)bVar1 * 0x95 + 0x271c))) == -1) {
    cVar2 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)bVar1 * 0x95 + 0x271d)));
  }
  else {
    cVar2 = f_12ff_0057((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4)));
    cVar2 = *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((uint)bVar1 * 0x95 + 0x271d))) - cVar2;
    cVar3 = f_12ff_003e(CONCAT11((char)((uint)bVar1 * 0x95 >> 8),
                                         *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(iVar4 + 0x1a)))),3);
    cVar2 = cVar2 - cVar3;
  }
  return cVar2;
}

