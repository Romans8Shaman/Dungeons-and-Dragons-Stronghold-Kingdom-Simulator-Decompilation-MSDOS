#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();
extern int FN f_4a95_028d();


void FN x_4a95_038d(char param_1,byte param_2,undefined2 param_3,int param_4,char param_5)
{
  byte *pbVar1;
  char cVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 uVar6;
  uint local_4;
  
  if (param_2 != 0) {
    iVar5 = 0;
    for (local_4 = 0; local_4 < g_9097; local_4 = local_4 + 1) {
      uVar6 = (undefined2)((ulong)g_908e >> 0x10);
      if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 0x1a))) == param_1) {
        iVar3 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37))));
        iVar4 = f_1379_0043(param_3);
        uVar6 = (undefined2)((ulong)g_908e >> 0x10);
        if ((iVar3 != iVar4) || (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 2))) != param_4)) {
          iVar3 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 8))));
          iVar4 = f_1379_0043(param_3);
          if ((iVar3 != iVar4) || (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 10))) != param_4))
          goto LAB_5a95_0482;
        }
        iVar5 = iVar5 + 1;
        if (param_5 != '\0') {
          pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 0x33)));
          *pbVar1 = *pbVar1 | 8;
        }
      }
LAB_5a95_0482:
    }
    while ((iVar5 < (int)(uint)param_2 && (cVar2 = f_4a95_028d(&local_4), cVar2 != '\0'))) {
      *((undefined1 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 0x30))) = 0;
      *((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 8))) = param_3;
      *((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 10))) = param_4;
      if (param_5 != '\0') {
        pbVar1 = ((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + local_4 * 0x37 + 0x33)));
        *pbVar1 = *pbVar1 | 8;
      }
      iVar5 = iVar5 + 1;
    }
  }
  return;
}

