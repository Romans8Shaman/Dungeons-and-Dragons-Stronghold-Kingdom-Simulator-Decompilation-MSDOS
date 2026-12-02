#include "ghidra.h"
extern u32 FAR g_015b;
extern u8 FAR g_7144;
extern u8 FAR g_896f;
extern u8 FAR g_8970;
extern u8 FAR g_8971;
extern u8 FAR g_8980;
extern u16 FAR g_9070;
extern u16 FAR g_9072;
extern u8 FAR g_90de;
extern int FN f_12bb_0025();
extern int FN f_12bb_005c();
extern int FN f_12bb_0061();
extern int FN f_59bd_11d2();


void FN x_59bd_18c6(void)
{
  f_12bb_0025();
  g_8980 = g_8971;
  g_896f = g_8970;
  f_59bd_11d2(0);
  if (5 < g_8980) {
    g_8980 = 5;
  }
  while ((g_8980 != 5 && (((undefined1 FAR*)&g_90de)[g_8980] == -1))) {
    if (g_8980 == 0) {
      g_8980 = 5;
    }
    else {
      g_8980 = g_8980 - 1;
    }
  }
  if (g_7144 == '\0') {
    f_12bb_005c();
  }
  f_12bb_0061();
  g_9072 = ((undefined2 FAR*)g_015b)[1];
  g_9070 = *g_015b;
  return;
}

