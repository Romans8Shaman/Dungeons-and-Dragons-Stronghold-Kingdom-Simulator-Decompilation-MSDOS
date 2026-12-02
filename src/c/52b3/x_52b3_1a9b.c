#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern int FN f_1322_0075();


void FN x_52b3_1a9b(byte param_1)
{
  f_1322_0075(*((undefined2 FAR*)MK_S0726((uint)param_1 * 0x34 + 0x1b)));
  return;
}

