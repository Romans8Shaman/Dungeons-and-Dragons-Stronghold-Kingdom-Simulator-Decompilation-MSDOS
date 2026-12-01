#include "ghidra.h"
extern u16 FAR g_0091;
extern int FN f_0000_0b31();


uint FN x_0000_1b63(void)
{
  int iVar1;
  uint local_6;
  
  iVar1 = g_0091;
  local_6 = f_0000_0b31(0);
  if ((iVar1 != 0) || (0x10 < local_6)) {
    local_6 = local_6 - 0x10;
  }
  return local_6 & 0xfff0;
}

