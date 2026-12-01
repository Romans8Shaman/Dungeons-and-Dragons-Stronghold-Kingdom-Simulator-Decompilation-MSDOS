#include "ghidra.h"
extern char FAR g_23fc[];
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


char * FN x_2f6d_1a2f(uint *param_1,int param_2,char param_3,undefined2 param_4,int param_5)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  char NP *pcVar4;
  uint uVar5;
  uint uVar6;
  int iVar7;
  uint uVar8;
  undefined2 uVar9;
  uint local_4;
  
  local_4 = 0xffff;
  iVar1 = f_1379_0043(param_4);
  for (uVar8 = 0; uVar8 < g_9097; uVar8 = uVar8 + 1) {
    uVar9 = (undefined2)((ulong)g_908e >> 0x10);
    if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar8 * 0x37 + 0x1a))) == param_3) {
      iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar8 * 0x37))));
      uVar5 = iVar2 - iVar1 >> 0xf;
      uVar9 = (undefined2)((ulong)g_908e >> 0x10);
      uVar3 = *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar8 * 0x37 + 2))) - param_5;
      uVar6 = (int)uVar3 >> 0xf;
      uVar3 = ((iVar2 - iVar1 ^ uVar5) - uVar5) + ((uVar3 ^ uVar6) - uVar6) * 2;
      if ((uVar3 != 0) && (uVar3 < local_4)) {
        iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar8 * 0x37 + 8))));
        iVar7 = (int)g_908e;
        uVar9 = (undefined2)((ulong)g_908e >> 0x10);
        if (((iVar2 != iVar1) || (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 10))) != param_5)) &&
           ((((param_2 == 0 && ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x33))) & 2) == 0)) ||
             ((param_2 == 1 &&
              (((*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 8))) == 0 &&
                (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 10))) == 0)) &&
               ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x33))) & 2) == 0)))))) ||
            (((param_2 == 2 && ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x33))) & 1) != 0)) ||
             ((param_2 == 3 && ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar7 + uVar8 * 0x37 + 0x33))) & 4) != 0)))))))) {
          *param_1 = uVar8;
          local_4 = uVar3;
        }
      }
    }
  }
  if (local_4 == 0xffff) {
    pcVar4 = (char FAR*)g_23fc + 4;
  }
  else {
    pcVar4 = (char FAR*)g_23fc + 5;
  }
  return pcVar4;
}

