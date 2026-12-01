#include "ghidra.h"
extern int FN f_0000_06f8();


uint FN x_375a_0b26(int param_1)
{
  byte bVar1;
  
  bVar1 = f_0000_06f8();
  return (uint)bVar1 * param_1 >> 8;
}

