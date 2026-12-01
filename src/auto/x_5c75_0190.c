#include "ghidra.h"
extern s8 FAR g_07a6;
extern s8 FAR g_07a7;
extern char FAR g_240d[];
extern s8 FAR g_4756;
extern s8 FAR g_7144;
extern char FAR g_7165[];
extern u16 FAR g_89f1;
extern u16 FAR g_89f3;
extern s8 FAR g_9016;
extern s8 FAR g_9096;
extern u16 FAR g_909f;
extern u16 FAR g_90a1;
extern u16 FAR g_90a3;
extern u16 FAR g_90a5;
extern int FN f_12c4_004d();
extern int FN f_12d3_002a();
extern int FN f_12d3_0034();
extern int FN f_12de_0020();
extern int FN f_12e3_0034();
extern int FN f_12e3_0043();
extern int FN f_12f8_002a();
extern int FN f_13d0_002a();
extern int FN f_13d0_002f();
extern int FN f_5c75_078f();


void FN x_5c75_0190(char param_1,int param_2,int param_3)
{
  if ((param_1 != '\0') && (param_1 != '\x03')) {
    f_5c75_078f((char FAR*)g_7165,DGSEG,0);
    f_12c4_004d(9,0);
  }
  if (param_1 != '\x02') {
    if (param_2 == 0 && param_3 == 0) {
      f_13d0_002f(0);
    }
    else {
      f_13d0_002a(param_2,param_3);
    }
  }
  f_12de_0020(0x44a,DGSEG);
  f_12e3_0043();
  g_7144 = 0;
  f_12d3_0034(g_90a3,g_90a5,0,0,0x44a,DGSEG,0x10
                      ,0);
  f_12d3_002a(g_909f,g_90a1,0x9af,0xa000);
  f_12d3_002a(g_89f1,g_89f3,0xc51d,0xa000);
  g_9016 = 0;
  g_4756 = 0;
  g_9096 = 0;
  f_12e3_0034();
  g_07a6 = 0xff;
  g_07a7 = 0xff;
  f_12f8_002a();
  if (param_1 != '\0') {
    f_13d0_002f(1);
  }
  return;
}

