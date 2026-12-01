#include "ghidra.h"


uint FN x_403f_015c(byte param_1,uint param_2)
{
  if (*(char FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x2f) == '\x04') {
    param_2 = param_2 >> 1;
  }
  return param_2;
}

