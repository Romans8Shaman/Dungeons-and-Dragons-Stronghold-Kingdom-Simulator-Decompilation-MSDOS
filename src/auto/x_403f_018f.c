#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))


int FN x_403f_018f(byte param_1,int param_2)
{
  if (*(uint FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x87) < 10) {
    if (*(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x87) != 0) {
      param_2 = (int)(((long)param_2 *
                       (long)(*(int FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x87) + 10) &
                      0xffffU) / 10);
    }
  }
  else {
    param_2 = param_2 << 1;
  }
  if (*(char FAR*)((int)*((undefined4 FAR*)MK_S117a((uint)param_1 << 2)) + 0x2f) == '\x06') {
    param_2 = (int)(((long)param_2 * 0x96 & 0xffffU) / 100);
  }
  return param_2;
}

