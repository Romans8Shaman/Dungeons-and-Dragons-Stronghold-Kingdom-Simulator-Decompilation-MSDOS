#include "ghidra.h"


byte FN x_2b98_1bc1(byte param_1)
{
  if (8 < param_1) {
    if ((param_1 < 9) || (0x10 < param_1)) {
      param_1 = (char)((int)(param_1 - 0x11) >> 2) + 0xd;
    }
    else {
      param_1 = (char)((int)(param_1 - 9) >> 1) + 9;
    }
  }
  return param_1;
}

