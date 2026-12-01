#include "ghidra.h"


undefined1 FN x_3ce8_118b(byte param_1)
{
  undefined1 uVar1;
  
  if (param_1 < 4) {
    uVar1 = 0xfd;
  }
  else if (param_1 < 6) {
    uVar1 = 0xfe;
  }
  else if (param_1 < 9) {
    uVar1 = 0xff;
  }
  else if (param_1 < 0xd) {
    uVar1 = 0;
  }
  else if (param_1 < 0x10) {
    uVar1 = 1;
  }
  else if (param_1 < 0x12) {
    uVar1 = 2;
  }
  else {
    uVar1 = 3;
  }
  return uVar1;
}

