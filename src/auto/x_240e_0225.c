#include "ghidra.h"
extern u8 FAR g_78e1;
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern int FN f_12a6_0048();


void FN x_240e_0225(void)
{
  if (g_78e1 != '\0') {
    f_12a6_0048(g_8b8c << 1,g_8b8a);
    g_78e1 = '\0';
  }
  return;
}

