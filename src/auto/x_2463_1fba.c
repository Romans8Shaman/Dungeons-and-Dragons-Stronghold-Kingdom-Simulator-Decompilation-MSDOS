#include "ghidra.h"
extern char FAR s_117a[];
#define MK_S117a(x) ((void FAR*)(s_117a + (u16)(x)))
extern u16 FAR g_0434;
extern u16 FAR g_0436;
extern u16 FAR g_07e3;
extern u16 FAR g_07e5;
extern u16 FAR g_07e7;
extern u16 FAR g_07e9;
extern u16 FAR g_1d05;
extern u16 FAR g_1d07;
extern s8 FAR g_90e6;
extern int FN f_12de_0039();
extern int FN f_1337_006b();
extern int FN f_1337_0070();


void FN x_2463_1fba(void)
{
  int iVar1;
  
  for (iVar1 = 0; iVar1 < (int)(uint)g_90e6; iVar1 = iVar1 + 1) {
    f_1337_0070(*((undefined2 FAR*)MK_S117a(iVar1 * 4)),(((undefined2 FAR*)MK_S117a(iVar1 * 4)))[1]);
  }
  g_90e6 = 0;
  if (g_07e3 != 0 || g_07e5 != 0) {
    f_1337_0070(g_07e3,g_07e5);
  }
  if (g_07e7 != 0 || g_07e9 != 0) {
    f_1337_0070(g_07e7,g_07e9);
  }
  if (g_1d05 != 0 || g_1d07 != 0) {
    f_1337_0070(g_1d05,g_1d07);
  }
  g_1d07 = 0;
  g_1d05 = 0;
  g_07e5 = 0;
  g_07e3 = 0;
  g_07e9 = 0;
  g_07e7 = 0;
  f_1337_006b();
  if (g_0434 != 0 || g_0436 != 0) {
    f_1337_0070(g_0434,g_0436);
  }
  g_0436 = 0;
  g_0434 = 0;
  f_12de_0039();
  return;
}

