#include "ghidra.h"
extern u16 FAR g_0430;
extern u8 FAR g_8971;
extern u8 FAR g_8980;
extern u8 FAR g_90ae;
extern int FN f_12bb_0048();
extern int FN f_12bb_005c();
extern int FN f_12bb_007f();
extern int FN f_12c4_0048();
extern int FN f_12d3_004d();
extern int FN f_1315_0025();
extern int FN f_1322_0093();
extern int FN f_1342_0020();
extern int FN f_59bd_1a4c();
extern int FN f_59bd_1aa1();


void FN x_59bd_1520(void)
{
  int iVar1;
  
  f_12d3_004d();
  f_12c4_0048();
  f_1322_0093();
  f_1315_0025();
  g_0430 = 0xa000;
  for (iVar1 = 0; iVar1 < 5; iVar1 = iVar1 + 1) {
    f_12bb_007f(iVar1);
    f_12bb_0048(iVar1,0xa000);
  }
  f_1342_0020();
  f_59bd_1a4c();
  if (g_90ae == '\0') {
    f_59bd_1aa1(8);
  }
  g_8980 = g_8971;
  f_12bb_005c();
  return;
}

