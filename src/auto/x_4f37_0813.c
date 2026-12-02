#include "ghidra.h"
extern u8 FAR g_02f2;
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern char FAR g_240d[];
extern u16 FAR g_8a19;
extern u16 FAR g_8a1b;
extern u16 FAR g_8a1d;
extern u16 FAR g_8a1f;
extern u16 FAR g_927c;
extern u16 FAR g_927e;
extern u16 FAR g_9280;
extern u16 FAR g_9282;
extern int FN f_12c4_002f();
extern int FN f_12c4_0057();
extern int FN f_12d3_002a();
extern int FN f_13f1_0039();
extern int FN f_4f37_0000();


void FN x_4f37_0813(int param_1,int param_2,char *param_3)
{
  undefined2 uVar1;
  char NP *pcVar2;
  undefined2 uVar3;
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined1 local_52 [80];
  
  f_12d3_002a(g_9280,g_9282,param_1 + param_2 * 0x140,0xa000);
  g_042c = param_1 + 6;
  g_042e = param_2 + 2;
  pcVar2 = DGSEG;
  if (*param_3 == '%') {
    g_02f2 = 2;
    uVar6 = 8;
    uVar5 = 0x13f;
    uVar3 = g_8a1d;
    uVar4 = g_8a1f;
    uVar1 = f_13f1_0039(local_52);
    f_12c4_0057(uVar1,pcVar2,uVar3,uVar4,uVar5,uVar6);
    g_02f2 = 0;
  }
  else if (*param_3 == '@') {
    uVar6 = 8;
    uVar5 = 0x13f;
    uVar3 = g_8a1d;
    uVar4 = g_8a1f;
    uVar1 = f_13f1_0039(local_52);
    f_12c4_0057(uVar1,pcVar2,uVar3,uVar4,uVar5,uVar6);
  }
  else {
    uVar6 = 8;
    uVar5 = 0x13f;
    uVar3 = g_8a1d;
    uVar4 = g_8a1f;
    uVar1 = f_13f1_0039(local_52);
    f_12c4_002f(uVar1,pcVar2,uVar3,uVar4,uVar5,uVar6);
  }
  f_4f37_0000(3);
  f_12d3_002a(g_927c,g_927e,param_1 + param_2 * 0x140,0xa000);
  g_042c = param_1 + 6;
  g_042e = param_2 + 2;
  pcVar2 = DGSEG;
  if (*param_3 == '%') {
    g_02f2 = 2;
    uVar6 = 8;
    uVar5 = 0x13f;
    uVar3 = g_8a19;
    uVar4 = g_8a1b;
    uVar1 = f_13f1_0039(local_52);
    f_12c4_0057(uVar1,pcVar2,uVar3,uVar4,uVar5,uVar6);
    g_02f2 = 0;
  }
  else if (*param_3 == '@') {
    uVar6 = 8;
    uVar5 = 0x13f;
    uVar3 = g_8a19;
    uVar4 = g_8a1b;
    uVar1 = f_13f1_0039(local_52);
    f_12c4_0057(uVar1,pcVar2,uVar3,uVar4,uVar5,uVar6);
  }
  else {
    uVar6 = 8;
    uVar5 = 0x13f;
    uVar3 = g_8a19;
    uVar4 = g_8a1b;
    uVar1 = f_13f1_0039(local_52);
    f_12c4_002f(uVar1,pcVar2,uVar3,uVar4,uVar5,uVar6);
  }
  return;
}

