#include "ghidra.h"
extern int FN f_375a_0718();


void FN x_375a_0a10(void)
{
  byte local_3;
  
  for (local_3 = 0; local_3 < 8; local_3 = local_3 + 1) {
    if (*((int FAR*)MK_DG((uint)local_3 * 4 + 0x2a5b)) != 0 || *((int FAR*)MK_DG((uint)local_3 * 4 + 0x2a5d)) != 0) {
      f_375a_0718(*((undefined2 FAR*)MK_DG((uint)local_3 * 4 + 0x2a5b)),
                    *((undefined2 FAR*)MK_DG((uint)local_3 * 4 + 0x2a5d)));
    }
    *((undefined2 FAR*)MK_DG((uint)local_3 * 4 + 0x2a5d)) = 0;
    *((undefined2 FAR*)MK_DG((uint)local_3 * 4 + 0x2a5b)) = 0;
  }
  return;
}

