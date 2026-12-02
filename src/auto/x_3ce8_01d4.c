#include "ghidra.h"
extern int FN f_1337_005c();
extern int FN f_3ce8_01a3();


void FN x_3ce8_01d4(undefined4 param_1)
{
  char cVar1;
  char cVar2;
  int iVar3;
  undefined2 uVar4;
  byte local_3;
  
  for (local_3 = 0; iVar3 = (int)param_1, uVar4 = (undefined2)((ulong)param_1 >> 0x10), local_3 < 6;
      local_3 = local_3 + 1) {
    cVar1 = f_3ce8_01a3(3,6);
    cVar2 = f_1337_005c(4);
    *((char FAR*)MK_DG(iVar3 + (uint)local_3 + 0x29)) = cVar1 + cVar2;
    if (0x11 < *((byte FAR*)MK_DG(iVar3 + (uint)local_3 + 0x29))) {
      *((undefined1 FAR*)MK_DG(iVar3 + (uint)local_3 + 0x29)) = 0x12;
    }
  }
  *((byte FAR*)MK_DG(iVar3 + 0x28)) = *((byte FAR*)MK_DG(iVar3 + 0x28)) | 0x20;
  return;
}

