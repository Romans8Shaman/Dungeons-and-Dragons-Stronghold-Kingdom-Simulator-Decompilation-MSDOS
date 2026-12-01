#include "ghidra.h"


void FN x_2ad5_07c2(int param_1,undefined2 param_2,char param_3)
{
  if (param_3 != '0') {
    if (*((char FAR*)MK_DG(param_1 + 0x108)) != -1) {
      if ((*((byte FAR*)MK_DG(param_3 + -0x7ae7)) & 2) == 0) {
        *((char FAR*)MK_DG(param_1 + 0x108)) = param_3 + -0x37;
      }
      else {
        *((char FAR*)MK_DG(param_1 + 0x108)) = param_3 + -0x30;
      }
      *((undefined1 FAR*)MK_DG(param_1 + 0x109)) = 0;
    }
  }
  return;
}

