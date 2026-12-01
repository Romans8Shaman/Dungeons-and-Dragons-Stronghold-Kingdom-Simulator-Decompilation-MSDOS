#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern char FAR g_240d[];
extern char FAR g_61c3[];
extern char FAR g_61d0[];
extern u16 FAR g_9262;
extern u16 FAR g_9264;
extern int FN f_0000_2747();
extern int FN f_12a6_0057();


uint FN x_5236_0121(int param_1)
{
  uint uVar1;
  
  if (param_1 == 0) {
    uVar1 = g_9264;
  }
  else {
    uVar1 = param_1 + *((int FAR*)MK_DG(0x0));
    if (uVar1 == g_9262) {
      uVar1 = 0;
    }
    else if ((uVar1 < g_9264) || (g_9262 < uVar1)) {
      f_0000_2747((char FAR*)g_61c3,DGSEG,param_1,
                    *((undefined2 FAR*)MK_DG(0x0)),uVar1);
      f_12a6_0057();
      f_0000_2747((char FAR*)g_61d0,DGSEG
                    ,param_1,*((undefined2 FAR*)MK_DG(0x0)),*(undefined2 FAR*)&g_0002,
                    *(undefined2 FAR*)((char FAR*)g_0004 + 4));
      f_12a6_0057();
      uVar1 = 0;
    }
  }
  return uVar1;
}

