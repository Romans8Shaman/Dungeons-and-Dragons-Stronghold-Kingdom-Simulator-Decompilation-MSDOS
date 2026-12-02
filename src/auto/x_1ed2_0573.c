#include "ghidra.h"
extern u8 FAR g_015f;
extern u16 FAR g_0434;
extern u16 FAR g_0436;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern int FN f_12d3_002a();
extern int FN f_1337_0070();


void FN x_1ed2_0573(void)
{
  if ((g_015f != '\0') && (g_0434 != 0 || g_0436 != 0)) {
    g_015f = '\0';
    f_12d3_002a(g_0434,g_0436,g_897e + g_897c * 0x140,0xa000);
    f_1337_0070(g_0434,g_0436);
    g_0436 = 0;
    g_0434 = 0;
  }
  return;
}

