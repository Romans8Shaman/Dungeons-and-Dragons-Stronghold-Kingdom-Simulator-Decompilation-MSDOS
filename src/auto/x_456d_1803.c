#include "ghidra.h"
extern char FAR g_21e5[];
extern u16 FAR g_91df;
extern int FN f_0000_26d7();
extern int FN f_456d_0000();


void FN x_456d_1803(int param_1)
{
  if (param_1 + 1U < g_91df) {
    f_0000_26d7(param_1 * 0x12,(char FAR*)g_21e5 + 0xd,param_1 * 0x12 + 0x12,
                  (char FAR*)g_21e5 + 0xd,((g_91df - param_1) + -1) * 0x12)
    ;
  }
  g_91df = g_91df - 1;
  f_456d_0000();
  return;
}

