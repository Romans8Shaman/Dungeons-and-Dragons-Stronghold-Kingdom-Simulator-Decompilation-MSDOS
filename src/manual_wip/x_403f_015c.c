/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"


uint FN x_403f_015c(byte param_1,uint param_2)
{
  if (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x2f) == '\x04') {
    param_2 = param_2 >> 1;
  }
  return param_2;
}

