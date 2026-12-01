#include "ghidra.h"




int FN x_2ad5_0afd(int *param_1)
{
  uint uVar1;
  
  uVar1 = (uint)(((long)*param_1 * 0x7f & 0xffffU) / 0xd2);
  if (0x7f < uVar1) {
    uVar1 = 0x7f;
  }
  return 0x7f - uVar1;
}

