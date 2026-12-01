#include "ghidra.h"
extern u32 FAR g_050a;


void FN x_223c_08ba(byte *param_1,int param_2)
{
  while (param_2 != 0) {
    *param_1 = *(byte FAR*)((int)g_050a + (uint)*param_1);
    param_1 = (byte FAR*)CONCAT22((*(u16 FAR*)((u8 FAR*)&param_1 + 2)),(byte FAR*)param_1 + 1);
    param_2 = param_2 + -1;
  }
  return;
}

