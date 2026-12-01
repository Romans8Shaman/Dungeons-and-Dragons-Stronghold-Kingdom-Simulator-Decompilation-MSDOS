#include "ghidra.h"
extern u32 FAR g_015b;


int FN x_2f6d_082f(uint param_1,uint param_2)
{
  uint uVar1;
  int iVar2;
  
  uVar1 = *g_015b;
  if ((param_2 < ((uint FAR*)g_015b)[1]) ||
     ((param_2 <= ((uint FAR*)g_015b)[1] && (param_1 <= uVar1)))) {
    iVar2 = uVar1 - param_1;
  }
  else {
    iVar2 = (uVar1 + 0xb0) - param_1;
  }
  return iVar2;
}

