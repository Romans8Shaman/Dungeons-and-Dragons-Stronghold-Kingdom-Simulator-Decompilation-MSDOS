#include "ghidra.h"


undefined2 FN x_566f_05ac(byte param_1)
{
  undefined4 uVar1;
  
  uVar1 = *((undefined4 FAR*)MK_DG((uint)param_1 * 4 + 0x6601));
  return CONCAT11((char)((uint)param_1 * 4 >> 8),*((undefined1 FAR*)MK_FP((u16)((u32)(uVar1)>>16),(u16)((int)uVar1 + 1))));
}

