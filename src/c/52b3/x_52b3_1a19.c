#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;


undefined1 FN x_52b3_1a19(byte param_1)
{
  int iVar1;
  int iVar2;
  undefined1 local_3;
  
  local_3 = 0xff;
  iVar2 = -1;
  for (iVar1 = 0; iVar1 < (int)(uint)g_8ffe; iVar1 = iVar1 + 1) {
    if ((*((uint FAR*)MK_S0726(iVar1 * 0x34 + 0x1b)) < *((uint FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1b))) &&
       (iVar2 < *((int FAR*)MK_S0726(iVar1 * 0x34 + 0x1b)))) {
      iVar2 = *((int FAR*)MK_S0726(iVar1 * 0x34 + 0x1b));
      local_3 = (undefined1)iVar1;
    }
  }
  return local_3;
}

