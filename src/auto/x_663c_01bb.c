#include "ghidra.h"
extern u32 FAR g_908e;
extern u16 FAR g_9097;
extern int FN f_1379_0043();


uint FN x_663c_01bb(int param_1,int param_2,int param_3,uint *param_4)
{
  int iVar1;
  uint uVar2;
  undefined2 uVar3;
  byte local_3;
  
  local_3 = 0xff;
  for (uVar2 = 0; uVar2 < g_9097; uVar2 = uVar2 + 1) {
    iVar1 = f_1379_0043(*((undefined2 FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((int)g_908e + uVar2 * 0x37))));
    if (iVar1 == param_2) {
      uVar3 = (undefined2)((ulong)g_908e >> 0x10);
      iVar1 = (int)g_908e;
      if ((((*((int FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 2))) == param_3) &&
           (*((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar1 + uVar2 * 0x37 + 0xd) * 0x95 + 0x26d6))) == '\0')) &&
          (param_1 < (int)(uint)*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x1a))))) &&
         (*((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x1a))) < local_3)) {
        local_3 = *((byte FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar1 + uVar2 * 0x37 + 0x1a)));
        *param_4 = uVar2;
      }
    }
  }
  if (local_3 == 0xff) {
    uVar2 = 0xffff;
  }
  else {
    uVar2 = (uint)local_3;
  }
  return uVar2;
}

