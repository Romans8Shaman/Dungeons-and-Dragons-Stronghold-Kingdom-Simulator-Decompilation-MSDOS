#include "ghidra.h"
extern int FN f_1337_005c();


undefined2 FN x_566f_05c3(byte param_1)
{
  byte bVar1;
  int iVar2;
  
  bVar1 = f_1337_005c(*(undefined1 FAR*)*((undefined4 FAR*)MK_DG((uint)param_1 * 4 + 0x6601)));
  iVar2 = (uint)bVar1 + *((int FAR*)MK_DG((uint)param_1 * 4 + 0x6601));
  return CONCAT11((char)((uint)iVar2 >> 8),*((undefined1 FAR*)MK_DG(iVar2 + 1)));
}

