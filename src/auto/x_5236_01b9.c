#include "ghidra.h"
extern u16 FAR g_0002;
extern char FAR g_0004[];
extern int FN f_5236_0121();


void FN x_5236_01b9(undefined2 param_1)
{
  int iVar1;
  
  iVar1 = f_5236_0121(param_1);
  if (iVar1 != 0) {
    if (*(int FAR*)&g_0002 == 0) {
      *(undefined2 FAR*)((char FAR*)g_0004 + 4) = param_1;
    }
    else {
      *(undefined2 FAR*)&g_0002 = param_1;
    }
  }
  return;
}

