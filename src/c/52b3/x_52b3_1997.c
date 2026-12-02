#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;


undefined1 FN x_52b3_1997(byte param_1)
{
  int iVar1;
  uint uVar2;
  undefined1 local_3;
  
  local_3 = 0xff;
  uVar2 = 0x7fff;
  for (iVar1 = 0; iVar1 < (int)(uint)g_8ffe; iVar1 = iVar1 + 1) {
    if ((*((uint FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1b)) < *((uint FAR*)MK_S0726(iVar1 * 0x34 + 0x1b))) &&
       (*((uint FAR*)MK_S0726(iVar1 * 0x34 + 0x1b)) < uVar2)) {
      uVar2 = *((uint FAR*)MK_S0726(iVar1 * 0x34 + 0x1b));
      local_3 = (undefined1)iVar1;
    }
  }
  return local_3;
}

