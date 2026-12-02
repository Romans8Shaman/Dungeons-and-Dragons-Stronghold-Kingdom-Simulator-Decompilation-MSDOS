#include "ghidra.h"
extern u32 FAR g_015b;
extern u8 FAR g_02f2;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern char FAR g_240d[];
extern u16 FAR g_898a;
extern u16 FAR g_898c;
extern u16 FAR g_937c;
extern u16 FAR g_937e;
extern int FN f_12c4_0057();
extern int FN f_1337_0020();


void FN x_5c75_0850(undefined2 param_1,undefined2 param_2,byte param_3)
{
  undefined2 uVar1;
  char NP *pcVar2;
  
  g_02f2 = 1;
  g_042e = (uint)param_3 * 0xd + 0x9c;
  pcVar2 = DGSEG;
  g_042c = 0xb;
  uVar1 = f_1337_0020(g_937c,g_937e);
  f_12c4_0057(param_1,param_2,uVar1,pcVar2,0x13f,0xe0);
  g_898c = ((undefined2 FAR*)g_015b)[1];
  g_898a = *g_015b;
  g_02f2 = 0;
  return;
}

