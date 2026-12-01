#include "ghidra.h"
extern int FN f_0000_0e04();


void FN x_2463_2e9a(undefined4 param_1)
{
  undefined1 uVar1;
  int iVar2;
  int iVar3;
  
  if ((int)param_1 != 0 || param_1._2_2_ != 0) {
    iVar3 = 0;
    for (iVar2 = 0; *(char FAR*)((int)param_1 + iVar2) != '\0'; iVar2 = iVar2 + 1) {
      if (*(char FAR*)((int)param_1 + iVar2) != ' ') {
        uVar1 = f_0000_0e04((int)*(char FAR*)((int)param_1 + iVar2));
        *(undefined1 FAR*)((int)param_1 + iVar3) = uVar1;
        iVar3 = iVar3 + 1;
      }
    }
    *(undefined1 FAR*)((int)param_1 + iVar3) = 0;
  }
  return;
}

