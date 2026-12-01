#include "ghidra.h"


void FN x_1e00_0b8b(void)
{
  byte bVar1;
  
  do {
    bVar1 = in(0x3da);
  } while ((bVar1 & 8) == 0);
  return;
}

