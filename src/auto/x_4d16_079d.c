#include "ghidra.h"
extern int FN f_1337_005c();


undefined2 FN x_4d16_079d(byte param_1,byte param_2)
{
  char cVar1;
  undefined2 uVar2;
  
  if (param_1 < param_2) {
    uVar2 = 0;
  }
  else if (param_1 == param_2) {
    cVar1 = f_1337_005c(8);
    if (cVar1 == '\0') {
      uVar2 = 1;
    }
    else {
      uVar2 = 0;
    }
  }
  else {
    uVar2 = 1;
  }
  return uVar2;
}

