#include "ghidra.h"
extern u32 FAR g_8995;
extern u16 FAR g_8a09;
extern int FN f_663c_0179();




int FN x_663c_0683(int param_1,int param_2)
{
  int iVar1;
  byte bVar2;
  
  iVar1 = param_2 * 0x128 + g_8a09 + param_1 * 2;
  if ((*(uint FAR*)(iVar1 + 0x128) & 3) == 0) {
    iVar1 = f_663c_0179(param_1,param_2);
    iVar1 = (uint)*((byte FAR*)MK_FP((u16)((u32)(g_8995)>>16),(u16)((int)g_8995 + iVar1 * 9))) * 0x27;
    bVar2 = (byte)((uint)iVar1 >> 8);
    if ((*(uint FAR*)(iVar1 + 0x121) & 0x18) == 0) {
      iVar1 = (uint)bVar2 << 8;
    }
    else {
      iVar1 = CONCAT11(bVar2,1);
    }
  }
  else {
    iVar1 = CONCAT11((char)((uint)iVar1 >> 8),1);
  }
  return iVar1;
}

