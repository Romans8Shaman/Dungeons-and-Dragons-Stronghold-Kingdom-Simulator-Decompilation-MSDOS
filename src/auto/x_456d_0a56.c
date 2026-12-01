#include "ghidra.h"
extern u32 FAR g_8995;
extern u32 FAR g_8a0d;


int FN x_456d_0a56(int param_1,int param_2)
{
  int iVar1;
  byte bVar2;
  
  iVar1 = (uint)*(byte FAR*)((int)g_8995 +
                         *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)(param_1 * 0x78 + (int)g_8a0d + param_2 * 2 + -0x78))) * 9) *
          0x27;
  bVar2 = (byte)((uint)iVar1 >> 8);
  if (*(byte FAR*)(iVar1 + 0x11b) < 2) {
    iVar1 = (uint)bVar2 << 8;
  }
  else {
    iVar1 = CONCAT11(bVar2,1);
  }
  return iVar1;
}

