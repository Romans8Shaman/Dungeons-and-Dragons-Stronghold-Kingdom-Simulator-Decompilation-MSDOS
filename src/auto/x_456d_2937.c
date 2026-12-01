#include "ghidra.h"
extern u16 FAR g_91df;


uint FN x_456d_2937(int param_1,int param_2)
{
  int iVar1;
  uint uVar2;
  
  uVar2 = 0;
  while( true ) {
    if (g_91df <= uVar2) {
      return 0xffff;
    }
    if (((*(int FAR*)(uVar2 * 0x12 + 4) == param_2) &&
        (iVar1 = *(int FAR*)(uVar2 * 0x12 + 2),
        param_1 <= (int)(iVar1 + (uint)*(byte FAR*)(uVar2 * 0x12 + 7) + -1))) && (iVar1 <= param_1))
    break;
    uVar2 = uVar2 + 1;
  }
  return uVar2;
}

