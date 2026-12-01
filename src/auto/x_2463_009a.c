#include "ghidra.h"
extern char FAR g_240d[];
extern s8 FAR g_8bb0;
extern int FN f_0000_2cc2();
extern int FN f_0000_2d31();
extern int FN f_0000_2d9b();


undefined2 FN x_2463_009a(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)
{
  int iVar1;
  
  f_0000_2d31(0x8bb1,(char FAR*)g_240d + 3,param_1,param_2);
  for (iVar1 = f_0000_2d9b(0x8bb1,(char FAR*)g_240d + 3);
      (0 < iVar1 && (((undefined1 FAR*)&g_8bb0)[iVar1] != '\\')); iVar1 = iVar1 + -1) {
  }
  *((undefined1 FAR*)MK_DG(iVar1 + -0x744f)) = 0;
  f_0000_2cc2(0x8bb1,(char FAR*)g_240d + 3,param_3,param_4);
  return 0x8bb1;
}

