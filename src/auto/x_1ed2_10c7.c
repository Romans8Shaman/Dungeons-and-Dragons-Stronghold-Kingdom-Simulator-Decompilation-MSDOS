#include "ghidra.h"
extern u16 FAR g_0430;
extern char FAR g_22a3[];
extern u8 FAR g_8980;
extern u8 FAR g_89a1;
extern u8 FAR g_89a2;
extern u8 FAR g_89a3;
extern u8 FAR g_89a4;
extern u8 FAR g_89a5;
extern u8 FAR g_89a6;
extern int FN f_12a6_00a2();
extern int FN f_12a6_00f2();
extern int FN f_12a6_0101();


void FN x_1ed2_10c7(int param_1,int param_2)
{
  if (param_1 < 0) {
    param_1 = 0;
  }
  if (param_2 < 0) {
    param_2 = 0;
  }
  if (0x38 < param_1) {
    param_1 = 0x38;
  }
  if (0x1c < param_2) {
    param_2 = 0x1c;
  }
  if ((param_1 < 0x1d) || (param_1 + -0x1c <= param_2)) {
    if ((param_1 < 0x1c) && (param_2 < 0x1c - param_1)) {
      param_1 = (int)*((char FAR*)MK_DG(g_8980 + 0x9078));
      param_2 = (int)*((char FAR*)MK_DG(g_8980 + 0x907d));
    }
  }
  else {
    param_1 = (int)*((char FAR*)MK_DG(g_8980 + 0x9078));
    param_2 = (int)*((char FAR*)MK_DG(g_8980 + 0x907d));
  }
  *((undefined1 FAR*)MK_DG(g_8980 + 0x9078)) = (undefined1)param_1;
  *((undefined1 FAR*)MK_DG(g_8980 + 0x907d)) = (undefined1)param_2;
  f_12a6_00a2(0x10f,0x3b,param_1 + 0xf3,param_2 + 0x3b,0xf3,0x57,g_89a1,g_0430
                     );
  f_12a6_00a2(0x10f,0x3b,param_1 + 0xf3,param_2 + 0x3b,299,0x57,g_89a2,g_0430)
  ;
  f_12a6_00a2(param_1 + 0xf3,param_2 + 0x3b,0xf3,0x57,299,0x57,g_89a3,g_0430);
  f_12a6_0101(0x10f,0x3b,param_1 + 0xf3,param_2 + 0x3b,g_89a4,g_0430);
  f_12a6_0101(param_1 + 0xf3,param_2 + 0x3b,299,0x57,g_89a5,g_0430);
  f_12a6_0101(param_1 + 0xf3,param_2 + 0x3b,0xf3,0x57,g_89a6,g_0430);
  f_12a6_00f2(param_1 + 0xf3,param_2 + 0x3b,param_1 + 0xf3,param_2 + 0x3b,0x6c,g_0430
                     );
  func_0x0003fc1d((char FAR*)g_22a3 + 3,g_8980);
  return;
}

