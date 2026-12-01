#include "ghidra.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern char FAR g_2092[];
extern u16 FAR g_89c5;
extern u16 FAR g_89c7;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern int FN f_12c4_002f();
extern int FN f_12d3_002a();


void FN x_354f_0664(undefined4 param_1,int param_2)
{
  int *piVar1;
  undefined2 *puVar2;
  int iVar3;
  undefined2 uVar4;
  
  for (iVar3 = 0; iVar3 < param_2; iVar3 = iVar3 + 1) {
    uVar4 = (undefined2)((ulong)param_1 >> 0x10);
    piVar1 = ((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3 * 4)));
    if (*piVar1 != 0 || piVar1[1] != 0) {
      f_12d3_002a(g_89c5,g_89c7,
                          (char FAR*)g_2092 + 4 + iVar3 * 0x12c0,0xa000);
      g_042c = 0x2a;
      g_042e = iVar3 * 0xf + 0x1d;
      puVar2 = ((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar3 * 4)));
      f_12c4_002f(*puVar2,puVar2[1],g_8a25,g_8a27,0xde,0xf);
    }
  }
  return;
}

