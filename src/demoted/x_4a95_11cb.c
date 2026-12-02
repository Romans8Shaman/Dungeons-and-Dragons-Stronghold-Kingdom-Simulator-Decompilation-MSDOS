#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


int FN x_4a95_11cb(undefined2 param_1,int param_2,char param_3,undefined1 *param_4)
{
  int iVar1;
  int iVar2;
  uint uVar3;
  undefined2 uVar4;
  int local_4;
  
  iVar1 = f_1379_0043(param_1);
  local_4 = 0;
  *param_4 = 0;
  uVar3 = 0;
  do {
    if (g_9097 <= uVar3) {
      return local_4;
    }
    uVar4 = (undefined2)((ulong)g_908e >> 0x10);
    if ((((*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 0x33))) & 2) != 0) &&
        (iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 4)))),
        iVar2 == iVar1)) && (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 6))) == param_2)) {
      *param_4 = 1;
    }
    iVar2 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37))));
    if (iVar2 == iVar1) {
      uVar4 = (undefined2)((ulong)g_908e >> 0x10);
      if (*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar3 * 0x37 + 2))) == param_2) {
        if (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)((int)g_908e + uVar3 * 0x37 + 0xd) * 0x95 + 0x26d6))) !=
            param_3) {
          return 0xff;
        }
        local_4 = local_4 + 1;
      }
    }
    uVar3 = uVar3 + 1;
  } while( true );
}

