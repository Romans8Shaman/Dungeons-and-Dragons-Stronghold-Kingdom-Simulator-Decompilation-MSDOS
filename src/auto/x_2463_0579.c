#include "ghidra.h"
extern u32 FAR g_015b;
extern s8 FAR g_043a;
extern u16 FAR g_04e4;
extern char FAR g_240d[];
extern u16 FAR g_8972;
extern u16 FAR g_8974;
extern int FN f_0000_0730();
extern int FN f_0000_13e9();
extern int FN f_0000_2d01();
extern int FN f_0403_08e8();
extern int FN f_0403_0ab2();
extern int FN f_12a6_002f();
extern int FN f_12d3_004d();
extern int FN f_12de_002a();
extern int FN f_12f8_0020();
extern int FN f_12f8_0025();
extern int FN f_12f8_005c();
extern int FN f_1337_002a();
extern int FN f_1337_0034();
extern int FN f_1337_0043();
extern int FN f_1337_006b();
extern int FN f_134c_0084();
extern int FN f_13a0_0020();
extern int FN f_13a6_0020();
extern int FN f_13ed_0025();
extern int FN f_2463_01c8();
extern int FN f_2463_024d();
extern int FN f_2463_16ef();
extern int FN f_2463_2d9e();


void FN x_2463_0579(void)
{
  int iVar1;
  
  f_0403_0ab2(0,0,0,0);
  f_0403_08e8(0,0,0);
  f_13a0_0020();
  f_2463_01c8();
  f_2463_024d();
  f_0000_13e9();
  f_0000_0730(*g_015b,((undefined2 FAR*)g_015b)[1]);
  f_1337_0043(0xfa0f,0);
  iVar1 = f_0000_2d01(g_8972,g_8974,0x5c7,(char FAR*)g_240d + 3);
  if (iVar1 == 0) {
    g_043a = 1;
  }
  iVar1 = f_0000_2d01(g_8972,g_8974,0x5cd,(char FAR*)g_240d + 3);
  if (iVar1 == 0) {
    g_043a = 1;
    f_13ed_0025(1);
  }
  else {
    f_13ed_0025(0);
  }
  f_1337_0034();
  g_04e4 = f_1337_002a(0);
  f_12f8_0025();
  f_12f8_005c();
  f_12d3_004d();
  f_12de_002a();
  f_12a6_002f(0x13);
  f_2463_2d9e();
  f_134c_0084();
  f_2463_16ef();
  f_1337_006b();
  f_13a6_0020();
  f_12f8_0020(0x53,0);
  return;
}

