#include "ghidra.h"
extern u32 FAR g_015b;
extern s8 FAR g_02f3;
extern u16 FAR g_0470;
extern char FAR g_240d[];
extern s8 FAR g_78e1;
extern u16 FAR g_898a;
extern u16 FAR g_898c;
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_12de_0043();
extern int FN f_12ef_003e();
extern int FN f_20bf_072b();
extern int FN f_20bf_08ef();


void FN x_20bf_0a41(undefined2 param_1,undefined2 param_2,int param_3)
{
  bool bVar1;
  
  f_20bf_072b((uint)g_02f3 << 1,0);
  g_898c = ((undefined2 FAR*)g_015b)[1];
  g_898a = *g_015b;
  g_0470 = param_3;
  bVar1 = g_78e1 == '\0';
  if (bVar1) {
    f_12de_0020(0x468,(char FAR*)g_240d + 3);
  }
  f_20bf_08ef(param_1,param_2,param_3);
  if (bVar1) {
    f_12de_0025(0x468,(char FAR*)g_240d + 3);
  }
  if (param_3 != -0x6000) {
    f_12ef_003e(0x468,(char FAR*)g_240d + 3);
    f_12de_0043();
  }
  g_0470 = 0xa000;
  return;
}

