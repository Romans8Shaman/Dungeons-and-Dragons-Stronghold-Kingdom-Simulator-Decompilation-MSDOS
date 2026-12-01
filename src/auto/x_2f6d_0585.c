#include "ghidra.h"
extern u16 FAR g_0881;


int FN x_2f6d_0585(int param_1,int param_2)
{
  uint uVar1;
  
  uVar1 = 0;
  while( true ) {
    if (g_0881 <= uVar1) {
      return 0x86e;
    }
    if ((*((int FAR*)MK_DG(uVar1 * 0x13)) == param_1) && (*((int FAR*)MK_DG(uVar1 * 0x13 + 2)) == param_2)) break;
    uVar1 = uVar1 + 1;
  }
  return uVar1 * 0x13;
}

