#include "ghidra.h"
extern s8 FAR g_00d9;
extern u32 FAR g_015b;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern s8 FAR g_7144;
extern u16 FAR g_898a;
extern u16 FAR g_898c;
extern u16 FAR g_8a01;
extern u16 FAR g_8a03;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern int FN f_0000_2d9b();
extern int FN f_12a6_0043();
extern int FN f_12d3_002a();
extern int FN f_1337_006b();
extern int FN f_20bf_050a();


void FN x_20bf_08ef(int param_1,undefined2 param_2,int param_3)
{
  uint uVar1;
  uint uVar2;
  
  if (g_7144 == '\0') {
    g_00d9 = 1;
    g_0430 = param_3;
    g_898c = ((undefined2 FAR*)g_015b)[1];
    g_898a = *g_015b;
    f_12d3_002a(g_8a01,g_8a03,0xc31d,param_3);
    for (g_042e = 0x9c; g_042c = 0x1d, g_042e + 9U < 200;
        g_042e = g_042e + 0xb) {
      uVar1 = f_20bf_050a(param_1,param_2,g_8a25,g_8a27,0xcf,0xed);
      uVar2 = f_0000_2d9b(param_1,param_2);
      if (uVar2 <= uVar1) {
        f_1337_006b();
        return;
      }
      param_1 = param_1 + uVar1;
    }
  }
  else if (param_3 != -0x6000) {
    f_12a6_0043(0x1d,0x9c,0xcf,199,0xa000,param_3);
  }
  return;
}

