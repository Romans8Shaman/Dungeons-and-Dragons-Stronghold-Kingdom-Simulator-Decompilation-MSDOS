#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


uint FN x_3247_0ff0(undefined2 param_1,uint param_2)
{
  undefined4 uVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  uint uVar5;
  undefined2 uVar6;
  
  uVar2 = f_1379_0043(param_1);
  uVar5 = 0;
  uVar3 = uVar2;
  do {
    if (g_9097 <= uVar5) {
      return uVar3 & 0xff00;
    }
    uVar3 = uVar5 * 0x37;
    uVar6 = (undefined2)((ulong)g_908e >> 0x10);
    iVar4 = (int)g_908e;
    if ((((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar3 + 0x33))) & 2) != 0) &&
        (uVar3 = *((uint FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 6))), uVar3 == param_2)) &&
       (uVar3 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar4 + uVar5 * 0x37 + 4)))), uVar3 == uVar2)) {
      uVar3 = uVar5 * 0x37;
      uVar6 = (undefined2)((ulong)g_908e >> 0x10);
      if ((*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 + 0x1a))) != -1) &&
         (uVar1 = *((undefined4 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)((int)g_908e + uVar5 * 0x37 + 0x1a) << 2))),
         uVar3 = (uint)*((byte FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 0x3f))), uVar3 == 0)) {
        return 1;
      }
    }
    uVar5 = uVar5 + 1;
  } while( true );
}

