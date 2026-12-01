#include "ghidra.h"
extern s8 FAR g_015f;
extern u16 FAR g_0434;
extern u16 FAR g_0436;
extern s8 FAR g_896c;
extern s8 FAR g_897b;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern u16 FAR g_8b75;
extern u16 FAR g_8b77;
extern int FN f_12d3_002a();
extern int FN f_12de_0020();
extern int FN f_12de_0025();




void FN x_1ed2_046b(void)
{
  int local_c;
  int local_a;
  int local_8;
  int local_6;
  undefined2 local_4;
  
  if (g_896c == '\0') {
    if ((((g_0434 != 0 || g_0436 != 0) &&
         (g_897b = g_897b + 1, 2 < g_897b)) &&
        (g_897b = 0, g_015f != 0)) && (g_015f < 5)) {
      local_c = g_897e;
      local_a = g_897c;
      local_8 = g_897e + *((int FAR*)MK_DG(g_0434 + 5)) + -1;
      local_6 = g_897c + *((int FAR*)MK_DG(g_0434 + 7)) + -1;
      local_4 = 0xa000;
      f_12de_0020(&local_c);
      f_12d3_002a(g_0434,g_0436,g_897e + g_897c * 0x140,0xa000);
      if (g_015f < 4) {
        f_12d3_002a(((undefined2 FAR*)&g_8b75)[(uint)g_015f * 2],
                            ((undefined2 FAR*)&g_8b77)[(uint)g_015f * 2],
                            g_897e + g_897c * 0x140,0xa000);
      }
      f_12de_0025(&local_c);
      g_015f = g_015f + 1;
    }
  }
  return;
}

