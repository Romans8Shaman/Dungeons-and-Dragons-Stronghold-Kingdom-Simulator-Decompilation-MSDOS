#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_13f1_0020();
extern int FN f_13f1_0025();


undefined2 FN x_5833_0111(int param_1,undefined2 param_2)
{
  byte bVar1;
  undefined2 uVar2;
  byte local_4;
  
  local_4 = 0;
  while( true ) {
    if (3 < local_4) {
      return 0;
    }
    bVar1 = f_13f1_0025(param_1 - (uint)local_4,param_2);
    if ((bVar1 != 0) && (local_4 < *((byte FAR*)MK_S095d((uint)bVar1 * 0x27 + 0x11b)))) break;
    local_4 = local_4 + 1;
  }
  uVar2 = f_13f1_0020(param_1 - (uint)local_4,param_2);
  return uVar2;
}

