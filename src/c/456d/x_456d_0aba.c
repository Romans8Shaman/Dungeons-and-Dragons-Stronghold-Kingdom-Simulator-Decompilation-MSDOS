#include "ghidra.h"
extern s8 FAR g_564c;
extern u16 FAR g_899d;
extern u16 FAR g_899f;


void FN x_456d_0aba(int param_1,int param_2)
{
  if (((g_899d == param_2) && (g_899f + -2 <= param_1)) &&
     (param_1 <= g_899f + 1)) {
    g_564c = 1;
  }
  return;
}

