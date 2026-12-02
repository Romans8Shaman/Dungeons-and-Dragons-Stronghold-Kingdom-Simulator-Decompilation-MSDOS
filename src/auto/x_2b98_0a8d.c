#include "ghidra.h"
extern u8 FAR g_07e2;


void FN x_2b98_0a8d(undefined4 param_1)
{
  *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 0x10))) = 0;
  g_07e2 = 0;
  return;
}

