#include "ghidra.h"
extern char FAR s_0ef4[];
#define MK_S0ef4(x) ((void FAR*)(s_0ef4 + (u16)(x)))


undefined2 FN x_375a_06fe(int param_1)
{
  return *((undefined2 FAR*)MK_S0ef4(param_1 * 4 + 0x1320));
}

