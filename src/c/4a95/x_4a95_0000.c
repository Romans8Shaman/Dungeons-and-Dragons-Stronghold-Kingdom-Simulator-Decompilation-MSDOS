#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


uint FN x_4a95_0000(char param_1,undefined2 param_2,int param_3,undefined2 param_4,int param_5)
{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined2 uVar5;
  
  iVar1 = f_1379_0043(param_4);
  iVar2 = f_1379_0043(param_2);
  uVar4 = 0;
  do {
    if (g_9097 <= uVar4) {
      return 0xffff;
    }
    uVar5 = (undefined2)((ulong)g_908e >> 0x10);
    iVar3 = (int)g_908e;
    if ((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 0x1a))) == param_1) &&
       ((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37 + 0x33))) & 2) == 0)) {
      iVar3 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar3 + uVar4 * 0x37))));
      uVar5 = (undefined2)((ulong)g_908e >> 0x10);
      if (((iVar3 == iVar2) && (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 2))) == param_3)) ||
         ((iVar3 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 8)))),
          iVar3 != iVar1 || (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar4 * 0x37 + 10))) != param_5)))) {
        return uVar4;
      }
    }
    uVar4 = uVar4 + 1;
  } while( true );
}

