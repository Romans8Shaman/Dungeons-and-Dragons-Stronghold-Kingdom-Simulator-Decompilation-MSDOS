#include "ghidra.h"


char FN x_1e00_0107(char param_1,byte param_2,char param_3)
{
  byte bVar1;
  byte bVar2;
  
  bVar1 = (byte)(CONCAT11(CARRY1(param_3 + param_1,param_2),param_3 + param_1 + param_2) >> 7);
  if (2 < bVar1) {
    bVar1 = 2;
  }
  bVar2 = ((char)(param_2 - param_1) >> 2) + 2;
  if ((char)bVar2 < '\0') {
    bVar2 = 0;
  }
  else if (4 < bVar2) {
    bVar2 = 4;
  }
  return (bVar1 * '\x05' + -0xc) - bVar2;
}

