#include "ghidra.h"
extern u32 FAR g_015b;
extern s8 FAR g_0161;
extern s8 FAR g_0166;
extern s8 FAR g_0438;
extern char FAR g_240d[];
extern u16 FAR g_898e;
extern s8 FAR g_8990;
extern u16 FAR g_9067;
extern u16 FAR g_9069;
extern u16 FAR g_906b;
extern s8 FAR g_906d;
extern s8 FAR g_906e;
extern s8 FAR g_906f;
extern u16 FAR g_9070;
extern u16 FAR g_9072;
extern s8 FAR g_909b;
extern int FN f_0000_2747();
extern int FN f_1363_0020();
extern int FN f_1363_002a();
extern int FN f_137f_0025();
extern int FN f_13b6_0020();
extern int FN f_13c2_0048();
extern int FN f_13c2_004d();
extern int FN f_2f6d_1082();


void FN x_2f6d_251d(void)
{
  bool bVar1;
  
  g_909b = 1;
  g_9067 = g_9067 + 1;
  g_898e = 3;
  if (g_0438 != '\0') {
    f_0000_2747(0x8da,(char FAR*)g_240d + 3,3);
  }
  g_0161 = 0;
  f_2f6d_1082();
  if (g_8990 == '\0') {
    g_906f = g_906f + 1;
    if (9 < g_906f) {
      g_906f = 0;
      g_898e = 7;
      if (g_0438 != '\0') {
        f_0000_2747(0x8da,(char FAR*)g_240d + 3,7);
      }
      f_137f_0025();
    }
    g_906e = g_906e + 1;
    if (0xe < g_906e) {
      g_906e = 0;
      g_898e = 5;
      if (g_0438 != '\0') {
        f_0000_2747(0x8da,(char FAR*)g_240d + 3,5);
      }
      f_1363_0020();
      f_13c2_0048();
      f_13b6_0020();
      f_13c2_004d();
    }
    if (g_0166 != '\0') {
      f_13c2_004d();
    }
    g_906d = g_906d + 1;
    if (4 < g_906d) {
      g_906d = 0;
      g_898e = 0x20;
      if (g_0438 != '\0') {
        f_0000_2747(0x8da,(char FAR*)g_240d + 3,0x20);
      }
      f_1363_002a();
      g_898e = 0x3c;
      if (g_0438 != '\0') {
        f_0000_2747(0x8da,(char FAR*)g_240d + 3,0x3c);
      }
    }
    bVar1 = 0xfffe < g_9069;
    g_9069 = g_9069 + 1;
    g_906b = g_906b + (uint)bVar1;
    g_9072 = ((undefined2 FAR*)g_015b)[1];
    g_9070 = *g_015b;
  }
  return;
}

