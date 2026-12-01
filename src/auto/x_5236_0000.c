#include "ghidra.h"
extern char FAR g_240d[];
extern char FAR g_61b1[];
extern u16 FAR g_9262;
extern u16 FAR g_9264;
extern int FN f_0000_2747();
extern int FN f_12a6_0057();


undefined1 FN x_5236_0000(int param_1,uint param_2)
{
  undefined1 uVar1;
  
  if (((param_1 == 4) && (g_9264 <= param_2)) && (param_2 < g_9262)) {
    uVar1 = 0;
  }
  else {
    f_12a6_0057();
    f_0000_2747((char FAR*)g_61b1,DGSEG,param_2);
    f_12a6_0057();
    uVar1 = 1;
  }
  return uVar1;
}

