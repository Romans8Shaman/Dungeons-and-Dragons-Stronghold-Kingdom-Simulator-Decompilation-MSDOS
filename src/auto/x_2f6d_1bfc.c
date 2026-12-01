#include "ghidra.h"
extern char FAR g_23fc[];
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


char * FN x_2f6d_1bfc(uint *param_1,char param_2,undefined2 param_3,int param_4)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  char NP *pcVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  undefined2 uVar8;
  uint local_4;
  
  local_4 = 0;
  iVar1 = f_1379_0043(param_3);
  for (uVar7 = 0; uVar7 < g_9097; uVar7 = uVar7 + 1) {
    uVar8 = (undefined2)((ulong)g_908e >> 0x10);
    if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 0x1a))) == param_2) {
      iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37))));
      uVar5 = iVar2 - iVar1 >> 0xf;
      uVar8 = (undefined2)((ulong)g_908e >> 0x10);
      uVar3 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 2))) - param_4;
      uVar6 = (int)uVar3 >> 0xf;
      uVar3 = ((iVar2 - iVar1 ^ uVar5) - uVar5) + ((uVar3 ^ uVar6) - uVar6) * 2;
      if (((local_4 < uVar3) &&
          (iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 8)))),
          iVar2 == iVar1)) && (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar7 * 0x37 + 10))) == param_4)) {
        *param_1 = uVar7;
        local_4 = uVar3;
      }
    }
  }
  if (local_4 == 0) {
    pcVar4 = (char FAR*)g_23fc + 4;
  }
  else {
    pcVar4 = (char FAR*)g_23fc + 5;
  }
  return pcVar4;
}

