#include "ghidra.h"
extern u16 FAR g_47fa;
extern u16 FAR g_47fc;
extern u16 FAR g_9266;


void FN x_375a_1133(void)
{
  int NP *piVar1;
  int local_6;
  int iStack_4;
  
  g_9266 = 0xffff;
  iStack_4 = g_47fc;
  local_6 = g_47fa;
  while (local_6 != 0 || iStack_4 != 0) {
    if ((*((int FAR*)MK_DG(local_6 + 0x11)) != 0 || *((int FAR*)MK_DG(local_6 + 0x13)) != 0) &&
       (*((uint FAR*)MK_DG(local_6 + 0x13)) < g_9266)) {
      g_9266 = *((uint FAR*)MK_DG(local_6 + 0x13));
    }
    piVar1 = ((int FAR*)MK_DG(local_6 + 0xb));
    local_6 = *((int FAR*)MK_DG(local_6 + 9));
    iStack_4 = *piVar1;
  }
  return;
}

