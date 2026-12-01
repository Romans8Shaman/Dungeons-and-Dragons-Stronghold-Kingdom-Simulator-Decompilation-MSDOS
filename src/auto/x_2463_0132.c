#include "ghidra.h"
extern int FN f_0000_2d9b();


int FN x_2463_0132(undefined4 param_1)
{
  int iVar1;
  
  iVar1 = f_0000_2d9b((int)param_1,param_1._2_2_);
  if ((iVar1 == 0) || (*(char FAR*)((int)param_1 + iVar1 + -1) != '\\')) {
    *(undefined1 FAR*)((int)param_1 + iVar1) = 0x5c;
    *(undefined1 FAR*)((int)param_1 + iVar1 + 1) = 0;
  }
  return (int)param_1;
}

