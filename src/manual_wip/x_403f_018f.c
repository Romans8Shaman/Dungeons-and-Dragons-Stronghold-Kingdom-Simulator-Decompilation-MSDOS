/* sks: ret=ax near=0 */
/* r14: r7 g2c C with far-pointer truncation fixed: (int)*(undefined4 FAR*)p -> (char FAR*)*(char FAR* FAR*)p */
#include "ghidra.h"


int FN x_403f_018f(byte param_1,int param_2)
{
  if (*(uint FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87) < 10) {
    if (*(int FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87) != 0) {
      param_2 = (int)(((long)param_2 *
                       (long)(*(int FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x87) + 10) &
                      0xffffU) / 10);
    }
  }
  else {
    param_2 = param_2 << 1;
  }
  if (*(char FAR*)((char FAR*)*(char FAR* FAR*)((uint)param_1 << 2) + 0x2f) == '\x06') {
    param_2 = (int)(((long)param_2 * 0x96 & 0xffffU) / 100);
  }
  return param_2;
}

