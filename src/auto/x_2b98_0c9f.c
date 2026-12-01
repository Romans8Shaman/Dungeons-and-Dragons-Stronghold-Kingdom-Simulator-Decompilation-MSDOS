#include "ghidra.h"


byte FN x_2b98_0c9f(undefined4 param_1)
{
  undefined4 uVar1;
  byte bVar2;
  
  uVar1 = *(undefined4 FAR*)((int)param_1 + 0x17);
  bVar2 = *(byte FAR*)((int)uVar1 + 0x36) % 6;
  if (3 < bVar2) {
    bVar2 = bVar2 - 6;
  }
  return bVar2;
}

