#include "ghidra.h"
extern char FAR s_06b3[];
#define MK_S06b3(x) ((void FAR*)(s_06b3 + (u16)(x)))


undefined2 FN x_2b98_0032(int param_1)
{
  if (param_1 < 0xc) {
    param_1 = 0xc;
  }
  if (0xde < param_1) {
    param_1 = 0xde;
  }
  return *((undefined2 FAR*)MK_S06b3((param_1 + -0xc) * 2 + 0x34c));
}

