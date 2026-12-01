#include "ghidra.h"


undefined2 FN x_3ce8_023a(int param_1)
{
  int iVar1;
  undefined2 local_6;
  
  iVar1 = param_1 % 10;
  if ((iVar1 == 1) && (param_1 != 0xb)) {
    local_6 = 0x4baa;
  }
  else if ((iVar1 == 2) && (param_1 != 0xc)) {
    local_6 = 0x4bad;
  }
  else if ((iVar1 == 3) && (param_1 != 0xd)) {
    local_6 = 0x4bb0;
  }
  else {
    local_6 = 0x4bb3;
  }
  return local_6;
}

