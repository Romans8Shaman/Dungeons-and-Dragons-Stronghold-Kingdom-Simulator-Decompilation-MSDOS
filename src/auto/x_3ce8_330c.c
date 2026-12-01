#include "ghidra.h"
extern char FAR g_216e[];
extern char FAR g_240d[];
extern s8 FAR g_26a8;
extern s8 FAR g_4b6d;
extern s8 FAR g_4b6e;
extern char FAR g_5564[];
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_90d8;
extern u16 FAR g_90da;
extern int FN f_12c4_003e();
extern int FN f_130c_0020();
extern int FN f_1337_007a();
extern int FN f_1363_003e();
extern int FN f_13ac_003e();


void FN x_3ce8_330c(char param_1,int param_2)
{
  undefined2 uVar1;
  undefined2 uVar2;
  char NP *pcVar3;
  undefined1 local_106 [256];
  undefined2 local_6;
  undefined2 local_4;
  
  g_4b6d = (undefined1)param_2;
  g_4b6e = param_1;
  if (g_26a8 != '\0') {
    f_13ac_003e();
  }
  local_4 = g_899f;
  local_6 = g_899d;
  g_899f = g_90da;
  g_899d = g_90d8;
  f_130c_0020();
  g_899f = local_4;
  g_899d = local_6;
  g_4b6d = 0xff;
  g_4b6e = 0xff;
  if (param_2 == 0xfe) {
    if (param_1 == -1) {
      f_12c4_003e((char FAR*)g_5564,
                          DGSEG);
    }
    else {
      f_1363_003e(CONCAT11(0x24,param_1));
      pcVar3 = (char FAR*)g_216e + 0xc;
      uVar1 = f_1337_007a(local_106);
      f_12c4_003e(uVar1,pcVar3);
    }
  }
  else if (param_1 == -1) {
    uVar1 = local_6;
    uVar2 = f_1337_007a(local_106);
    f_12c4_003e(uVar2,uVar1);
  }
  else {
    f_1363_003e(CONCAT11(0x24,param_1));
    pcVar3 = (char FAR*)g_216e + 0xc;
    uVar1 = f_1337_007a(local_106);
    f_12c4_003e(uVar1,pcVar3);
  }
  return;
}

