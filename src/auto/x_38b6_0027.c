#include "ghidra.h"
extern u8 FAR g_7144;
extern u16 FAR g_90a8;
extern u16 FAR g_90aa;
extern int FN f_12d3_002a();


void FN x_38b6_0027(void)
{
  if (g_7144 == '\0') {
    f_12d3_002a(g_90a8,g_90aa,0xc306,0xa000);
  }
  return;
}

