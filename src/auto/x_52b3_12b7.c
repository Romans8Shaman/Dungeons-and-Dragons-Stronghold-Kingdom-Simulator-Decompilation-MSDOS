#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern char FAR g_240d[];
extern char FAR g_638d[];
extern char FAR g_63a2[];
extern int FN f_1322_0025();
extern int FN f_1337_007a();


void FN x_52b3_12b7(byte param_1,undefined2 param_2,undefined2 param_3)
{
  undefined4 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 uVar4;
  
  uVar1 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x17));
  if ((*((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x33))) & 1) == 0) {
    uVar2 = 0x1726;
    uVar1 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1d));
    uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar3 = (int)uVar1;
    uVar4 = f_1322_0025(*((undefined2 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)(iVar3 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)(iVar3 + 0x26))));
    f_1337_007a(param_2,param_3,(char FAR*)g_638d,
                        (void FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)(DGSEG)),uVar2);
  }
  else {
    uVar2 = 0x1726;
    uVar1 = *((undefined4 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1d));
    uVar4 = (undefined2)((ulong)uVar1 >> 0x10);
    iVar3 = (int)uVar1;
    uVar4 = f_1322_0025(*((undefined2 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)(iVar3 + 0x24))),*((undefined2 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)(iVar3 + 0x26))));
    f_1337_007a(param_2,param_3,(char FAR*)g_63a2,
                        (void FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)(DGSEG)),uVar2);
  }
  return;
}

