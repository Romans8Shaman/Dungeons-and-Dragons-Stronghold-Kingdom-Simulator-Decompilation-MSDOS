#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


uint FN x_403f_015c(byte param_1,uint param_2)
{
  if (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x2f) == '\x04') {
    param_2 = param_2 >> 1;
  }
  return param_2;
}

