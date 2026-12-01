#include "ghidra.h"


undefined2 FN x_1ed2_1759(byte param_1)
{
  if (param_1 != 0x37) {
    if (param_1 < 0x38) {
      if (param_1 != 0x1e) {
        if (param_1 < 0x1f) {
          if (((param_1 != 9) && (param_1 != 0xe)) && (param_1 != 0x1c)) {
            return 0;
          }
        }
        else if ((param_1 != 0x1f) && (param_1 != 0x20)) {
          return 0;
        }
      }
    }
    else if (param_1 != 0x44) {
      if (param_1 < 0x45) {
        if ((param_1 != 0x38) && (param_1 != 0x39)) {
          return 0;
        }
      }
      else if ((param_1 != 0x45) && (param_1 != 0x55)) {
        return 0;
      }
    }
  }
  return 1;
}

