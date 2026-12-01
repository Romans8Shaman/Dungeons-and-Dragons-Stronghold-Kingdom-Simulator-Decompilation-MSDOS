#include "ghidra.h"
extern u16 FAR g_8a09;




int FN x_663c_0742(int param_1,int param_2)
{
  int iVar1;
  byte bVar2;
  
  iVar1 = param_2 * 0x128 + g_8a09 + param_1 * 2;
  bVar2 = (byte)((uint)iVar1 >> 8);
  if ((*(uint FAR*)(iVar1 + 0x128) & 3) == 0) {
    iVar1 = (uint)bVar2 << 8;
  }
  else {
    iVar1 = CONCAT11(bVar2,1);
  }
  return iVar1;
}

