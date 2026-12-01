#include "ghidra.h"


void FN x_2d89_0883(int param_1,int param_2,byte param_3,byte param_4,undefined2 param_5)
{
  undefined1 NP *puVar1;
  undefined4 local_6;
  
  puVar1 = ((undefined1 FAR*)MK_DG(param_1 + param_2 * 0x140));
  local_6 = (undefined1 FAR*)CONCAT22(param_5,puVar1);
  if ((param_3 & 1) != 0) {
    puVar1[0x140] = 0xfd;
    puVar1[0x141] = 0xfd;
  }
  if ((param_3 & 2) != 0) {
    *local_6 = 0xfd;
    puVar1[0x140] = 0xfd;
  }
  if (((param_4 & 2) != 0) && (puVar1[0x280] = 0xfd, (param_4 & 1) != 0)) {
    puVar1[0x281] = 0xfd;
  }
  return;
}

