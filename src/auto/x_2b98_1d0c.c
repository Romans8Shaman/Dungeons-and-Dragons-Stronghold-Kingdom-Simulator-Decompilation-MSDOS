#include "ghidra.h"
extern u8 FAR g_015f;
extern u8 FAR g_896c;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern u16 FAR g_8ff7;
extern int FN f_12d3_002a();


void FN x_2b98_1d0c(void)
{
  if (((g_896c != '\0') && (g_015f != 0)) && (g_015f < 5)) {
    f_12d3_002a(*((undefined2 FAR*)MK_DG((uint)g_015f * 4 + -0x748f)),
                        *((undefined2 FAR*)MK_DG((uint)g_015f * 4 + -0x748d)),
                        g_897e + g_897c * 0x140,g_8ff7);
    g_015f = g_015f + 1;
    if (4 < g_015f) {
      g_015f = 0;
    }
  }
  return;
}

