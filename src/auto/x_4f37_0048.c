#include "ghidra.h"
extern u8 FAR g_26a8;
extern u16 FAR g_8a01;
extern u16 FAR g_8a03;
extern int FN f_12d3_002a();
extern int FN f_1342_0043();


void FN x_4f37_0048(void)
{
  if (g_26a8 == '\0') {
    f_1342_0043();
    f_12d3_002a(g_8a01,g_8a03,0xc31d,0xa000);
  }
  return;
}

