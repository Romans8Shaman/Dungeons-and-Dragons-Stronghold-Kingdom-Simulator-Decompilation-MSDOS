#include "ghidra.h"
extern u8 FAR g_00d9;
extern u8 FAR g_02f2;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern u8 FAR g_7144;
extern u16 FAR g_8a25;
extern u16 FAR g_8a27;
extern int FN f_12c4_0034();
extern int FN f_12c4_0057();
extern int FN f_13e3_0025();


void FN x_58f5_0000(int param_1,int param_2,int param_3,int param_4,byte param_5,undefined1 param_6)
{
  int iVar1;
  
  g_00d9 = 1;
  g_0430 = 0xa000;
  if (g_7144 == '\0') {
    g_042c = 0;
    g_042e = (uint)param_5 * 0xb + 0x98;
    iVar1 = f_12c4_0034(param_1,param_2,g_8a25,g_8a27);
    if ((param_3 == 0 && param_4 == 0) || (iVar1 < 0x140)) {
      g_042c = g_042c + (0x140U - iVar1 >> 1);
    }
    else {
      param_2 = param_4;
      param_1 = param_3;
      iVar1 = f_12c4_0034(param_3,param_4,g_8a25,g_8a27);
      if (iVar1 < 0x140) {
        g_042c = g_042c + (0x140U - iVar1 >> 1);
      }
    }
    g_02f2 = 1;
    f_12c4_0057(param_1,param_2,g_8a25,g_8a27,0x13f,CONCAT11(0x24,param_6));
    g_02f2 = 0;
  }
  else {
    f_13e3_0025(param_1,param_2,CONCAT11(0x24,param_5));
  }
  return;
}

