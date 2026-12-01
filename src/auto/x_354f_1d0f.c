#include "ghidra.h"


int FN x_354f_1d0f(char *param_1)
{
  int iVar1;
  
  iVar1 = 0;
  while (*param_1 != '\0') {
    if ((*(byte FAR*)(*param_1 + -0x7ae7) & 2) != 0) {
      iVar1 = (int)*param_1 + iVar1 * 10 + -0x30;
    }
    param_1 = (char FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_1 + 2)),(char FAR*)param_1 + 1);
  }
  return iVar1;
}

