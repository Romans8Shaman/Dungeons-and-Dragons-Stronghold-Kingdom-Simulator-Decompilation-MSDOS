#include "ghidra.h"


char FN x_1e00_014b(char param_1,byte param_2,char param_3)
{
  byte bVar1;
  
  bVar1 = (byte)(CONCAT11(CARRY1(param_3 + param_1,param_2),param_3 + param_1 + param_2) >> 7);
  if (2 < bVar1) {
    bVar1 = 2;
  }
  return bVar1 * '\x05' + -0xe;
}

