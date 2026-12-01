#include "ghidra.h"
extern s8 FAR g_0744;
extern char FAR g_240d[];
extern s8 FAR g_4756;
extern u16 FAR g_4a12;
extern u16 FAR g_4a14;
extern s8 FAR g_693a;
extern u16 FAR g_6a86;
extern s8 FAR g_6a88;
extern s8 FAR g_7144;
extern s8 FAR g_8990;
extern u16 FAR g_8991;
extern u16 FAR g_8993;
extern u16 FAR g_8999;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern s8 FAR g_8bb0;
extern u16 FAR g_9067;
extern u16 FAR g_9069;
extern u16 FAR g_906b;
extern s8 FAR g_906d;
extern s8 FAR g_906e;
extern s8 FAR g_906f;
extern s8 FAR g_9096;
extern s8 FAR g_909d;
extern u16 FAR g_90d0;
extern u16 FAR g_90d2;
extern s8 FAR g_90e3;
extern s8 FAR g_90e4;
extern s8 FAR g_90e5;
extern s8 FAR g_90e6;
extern u16 FAR g_91df;
extern s8 FAR g_91e2;
extern u16 FAR g_91e4;
extern s8 FAR g_91e6;
extern s8 FAR g_9210;
extern s8 FAR g_92c6;
extern u16 FAR g_92c8;
extern u16 FAR g_92ca;
extern s8 FAR g_92cc;
extern int FN f_0000_2666();
extern int FN f_12a6_011f();
extern int FN f_1315_002a();
extern int FN f_1337_0020();
extern int FN f_1337_005c();
extern int FN f_1356_004d();
extern int FN f_1379_0020();
extern int FN f_13c2_002f();
extern int FN f_2463_08dc();
extern int FN f_2463_1697();
extern int FN f_2463_1fa9();
extern int FN f_2463_20ee();


void FN x_2463_2101(void)
{
  byte bVar1;
  int iVar2;
  undefined1 local_306 [768];
  undefined2 local_6;
  int local_4;
  
  g_8999 = 0xf8;
  f_2463_1697();
  g_9096 = 0;
  f_2463_20ee();
  g_90e6 = 0;
  g_90e5 = 0;
  g_90e3 = 5;
  g_90e4 = 0;
  g_91df = 0;
  g_906f = 0;
  g_906e = 0;
  g_906d = 0;
  g_906b = 0;
  g_9069 = 0;
  g_9210 = 0;
  bVar1 = f_1337_005c(3);
  iVar2 = (uint)bVar1 * 3;
  g_0744 = (undefined1)iVar2;
  if (g_7144 == '\0') {
    g_8bb0 = f_1337_005c(0x14);
  }
  else {
    g_0744 = 0;
    g_8bb0 = 0x14;
  }
  f_2463_08dc();
  f_1315_002a();
  f_2463_1fa9();
  f_1379_0020();
  g_899f = 0x48;
  g_899d = 0x1e;
  g_4756 = 1;
  g_4a14 = 0;
  g_4a12 = 0;
  g_9067 = 0;
  f_0000_2666(0x92cd,(char FAR*)g_240d + 3,0,2);
  g_92cc = 0;
  g_6a86 = 0;
  g_6a88 = 0;
  g_92ca = 0;
  g_8993 = 0;
  g_8991 = 0;
  g_8990 = 0;
  g_693a = 0;
  g_92c8 = 0;
  if (2 < g_909d) {
    g_91e6 = 2;
  }
  g_91e4 = 0;
  g_92c6 = 0;
  g_91e2 = 0;
  local_6 = f_1337_0020(g_90d0,g_90d2);
  local_4 = iVar2;
  f_13c2_002f(local_6,iVar2,local_306);
  if (g_7144 == '\0') {
    f_12a6_011f(local_306);
  }
  f_1356_004d();
  return;
}

