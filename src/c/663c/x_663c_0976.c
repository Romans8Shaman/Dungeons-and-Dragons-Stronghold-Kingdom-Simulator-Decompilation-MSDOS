#include "ghidra.h"


int FN x_663c_0976(byte param_1)
{
  int iVar1;
  
  if (*(uint FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x87) < 0xb) {
    iVar1 = *(int FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x87) * 10;
  }
  else {
    iVar1 = 100;
  }
  return iVar1;
}

