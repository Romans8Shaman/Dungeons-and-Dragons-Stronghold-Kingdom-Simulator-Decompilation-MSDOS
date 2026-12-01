#include "ghidra.h"
extern u32 FAR g_908e;
extern int FN f_12ff_0048();
extern int FN f_13ac_0048();


char FN x_488d_0196(int param_1)
{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  char local_3;
  
  cVar1 = f_12ff_0048((int)g_908e + param_1 * 0x37,(*(u16 FAR*)((u8 FAR*)&g_908e + 2)));
  uVar3 = (undefined2)((ulong)g_908e >> 0x10);
  iVar2 = (int)g_908e;
  local_3 = *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + param_1 * 0x37 + 0xf))) + cVar1 +
            *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar2 + param_1 * 0x37 + 0xd) * 0x95 + 0x2718))) +
            *((char FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)((uint)*(byte *)(iVar2 + param_1 * 0x37 + 0xd) * 0x95 + 0x271a))) + '\t';
  cVar1 = f_13ac_0048((void FAR*)MK_FP((u16)((u32)(g_908e)>>16),(u16)(iVar2 + param_1 * 0x37)));
  local_3 = local_3 - cVar1;
  if (local_3 < '\0') {
    local_3 = '\0';
  }
  return local_3;
}

