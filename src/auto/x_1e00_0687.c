#include "ghidra.h"


void FN x_1e00_0687(int param_1,byte param_2,undefined1 param_3,undefined1 param_4,undefined2 param_5)
{
  undefined2 *puVar1;
  
  puVar1 = (undefined2 FAR*)(param_1 + (uint)param_2 * 0x140);
  *puVar1 = CONCAT11(param_3,param_3);
  *(undefined1 FAR*)((int)puVar1 + 0x141) = param_3;
  *((undefined1 FAR*)MK_DG(puVar1 + 0xa0)) = param_4;
  puVar1[0x140] = CONCAT11(param_4,param_4);
  return;
}

