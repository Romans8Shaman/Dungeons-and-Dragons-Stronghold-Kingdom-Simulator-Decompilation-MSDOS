#include "ghidra.h"


int FN x_1ed2_018a(int param_1)
{
  int iVar1;
  int iVar2;
  
  iVar1 = (*((char FAR*)MK_DG(param_1 + -0x6f83)) * 0x12) / 0x39;
  iVar2 = (*((char FAR*)MK_DG(param_1 + -0x6f88)) * 0x12) / 0x39;
  if ((iVar2 < 9) || (iVar2 + -8 <= iVar1)) {
    if ((iVar2 < 8) && (iVar1 < 8 - iVar2)) {
      iVar2 = iVar2 + 1;
    }
  }
  else {
    iVar2 = iVar2 + -1;
  }
  return iVar2 + 0x124;
}

