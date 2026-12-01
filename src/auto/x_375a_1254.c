#include "ghidra.h"
extern u16 FAR g_47fa;
extern u16 FAR g_47fc;
extern u16 FAR g_9266;
extern int FN f_12f8_0039();
extern int FN f_375a_0718();
extern int FN f_375a_1133();


void FN x_375a_1254(void)
{
  int NP *piVar1;
  int iVar2;
  int local_6;
  int iStack_4;
  
  f_12f8_0039(1);
  iStack_4 = g_47fc;
  local_6 = g_47fa;
  while (local_6 != 0 || iStack_4 != 0) {
    if (*((int FAR*)MK_DG(local_6 + 0x11)) != 0 || *((int FAR*)MK_DG(local_6 + 0x13)) != 0) {
      f_375a_0718(*((undefined2 FAR*)MK_DG(local_6 + 0x11)),*((undefined2 FAR*)MK_DG(local_6 + 0x13)));
      iVar2 = *((int FAR*)MK_DG(local_6 + 0x13));
      *((undefined2 FAR*)MK_DG(local_6 + 0x13)) = 0;
      *((undefined2 FAR*)MK_DG(local_6 + 0x11)) = 0;
      if (g_9266 == iVar2) {
        f_375a_1133();
      }
    }
    piVar1 = ((int FAR*)MK_DG(local_6 + 0xb));
    local_6 = *((int FAR*)MK_DG(local_6 + 9));
    iStack_4 = *piVar1;
  }
  return;
}

