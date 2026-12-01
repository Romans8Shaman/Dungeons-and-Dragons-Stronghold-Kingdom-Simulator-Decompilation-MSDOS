#include "ghidra.h"
extern u16 FAR g_89c5;
extern u16 FAR g_89c7;
extern s8 FAR g_90ae;
extern int FN f_12d3_002a();


void FN x_38b6_0000(void)
{
  f_12d3_002a(g_89c5,g_89c7,0xc306,0xa000);
  g_90ae = 1;
  return;
}

