#include "ghidra.h"


uint FN x_0000_0e04(uint param_1)
{
  if (param_1 == 0xffff) {
    param_1 = 0xffff;
  }
  else if ((*((byte FAR*)MK_DG((param_1 & 0xff) + 0x8519)) & 4) == 0) {
    param_1 = param_1 & 0xff;
  }
  else {
    param_1 = (param_1 & 0xff) + 0x20;
  }
  return param_1;
}

