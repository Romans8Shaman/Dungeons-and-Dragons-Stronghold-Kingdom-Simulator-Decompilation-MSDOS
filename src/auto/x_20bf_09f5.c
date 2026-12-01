#include "ghidra.h"
extern s8 FAR g_02f3;
extern int FN f_20bf_072b();
extern int FN f_20bf_08ef();


void FN x_20bf_09f5(undefined2 param_1,undefined2 param_2,undefined2 param_3)
{
  f_20bf_072b((uint)g_02f3 << 1,0);
  f_20bf_08ef(param_1,param_2,param_3);
  return;
}

