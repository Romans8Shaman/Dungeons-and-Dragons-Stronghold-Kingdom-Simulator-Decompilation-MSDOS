#include "ghidra.h"
extern int FN f_2463_23b5();


undefined2 FN x_2463_2452(int param_1,int param_2,byte param_3)
{
  char cVar1;
  byte local_3;
  
  local_3 = 0;
  while( true ) {
    if (3 < local_3) {
      return 1;
    }
    if ((local_3 != (param_3 ^ 2)) &&
       (cVar1 = f_2463_23b5(param_1 + *((char FAR*)MK_DG(local_3 + 0x885)),
                              param_2 + *((char FAR*)MK_DG(local_3 + 0x889))), cVar1 != '\0')) break;
    local_3 = local_3 + 1;
  }
  return 0;
}

