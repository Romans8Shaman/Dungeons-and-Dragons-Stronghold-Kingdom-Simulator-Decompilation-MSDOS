#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;


void FN x_3247_0b88(void)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < (int)(uint)g_8ffe; iVar1 = iVar1 + 1) {
    *((undefined1 FAR*)MK_S0726(iVar1 * 0x34 + 0x2d)) = 0;
  }
  return;
}

