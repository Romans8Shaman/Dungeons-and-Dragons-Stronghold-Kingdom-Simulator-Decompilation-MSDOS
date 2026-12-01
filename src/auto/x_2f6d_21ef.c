#include "ghidra.h"
extern char FAR g_3f5e[];
extern u16 FAR g_9014;
extern int FN f_0000_0938();
extern int FN f_0000_09c4();


uint FN x_2f6d_21ef(undefined1 param_1)
{
  undefined2 uVar1;
  undefined2 uVar2;
  uint local_4;
  
  g_9014 = func_0x0004fb21((char FAR*)g_3f5e + 0xf,param_1);
  if (g_9014 == 0) {
    local_4 = 0;
  }
  else {
    uVar2 = 0;
    uVar1 = f_0000_0938(g_9014,0);
    local_4 = f_0000_09c4(0x1000,uVar1,uVar2);
  }
  if (0x50 < local_4) {
    local_4 = 0x50;
  }
  return local_4 & 0xff;
}

