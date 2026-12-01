#include "ghidra.h"


undefined2 FN x_1e00_07ce(void)
{
  int iVar1;
  undefined2 uVar2;
  
  uVar2 = (undefined2)((ulong)uRam00000198 >> 0x10);
  iVar1 = (int)uRam00000198;
  if (((iVar1 == 0) || (*((int FAR*)MK_DG(iVar1 + -6)) != 0x494d)) || (*((int FAR*)MK_DG(iVar1 + -4)) != 0x4944)) {
    uVar2 = 0;
  }
  else {
    uVar2 = 1;
  }
  return uVar2;
}

