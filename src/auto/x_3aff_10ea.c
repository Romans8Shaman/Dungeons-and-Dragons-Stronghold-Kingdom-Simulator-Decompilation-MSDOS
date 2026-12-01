#include "ghidra.h"
extern int FN f_1337_0070();


void FN x_3aff_10ea(int param_1,undefined2 param_2)
{
  if (*((int FAR*)MK_DG(param_1 + 0x11)) != 0 || *((int FAR*)MK_DG(param_1 + 0x13)) != 0) {
    f_1337_0070(*((undefined2 FAR*)MK_DG(param_1 + 0x11)),*((undefined2 FAR*)MK_DG(param_1 + 0x13)));
    *((undefined2 FAR*)MK_DG(param_1 + 0x13)) = 0;
    *((undefined2 FAR*)MK_DG(param_1 + 0x11)) = 0;
  }
  return;
}

