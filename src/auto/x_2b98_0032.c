#include "ghidra.h"


undefined2 FN x_2b98_0032(int param_1)
{
  if (param_1 < 0xc) {
    param_1 = 0xc;
  }
  if (0xde < param_1) {
    param_1 = 0xde;
  }
  return *((undefined2 FAR*)MK_DG((param_1 + -0xc) * 2 + 0x34c));
}

