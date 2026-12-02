#include "ghidra.h"
extern u8 FAR g_2a4e;
extern u16 FAR g_47fa;
extern u16 FAR g_47fc;
extern u16 FAR g_9266;
extern int FN f_12ce_0020();
extern int FN f_12f8_0039();
extern int FN f_375a_0718();
extern int FN f_375a_1133();


undefined2 FN x_375a_1196(void)
{
  int NP *piVar1;
  int iVar2;
  char cVar3;
  undefined2 uVar4;
  int local_6;
  int iStack_4;
  
  cVar3 = f_12f8_0039(0);
  if (cVar3 == '\0') {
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
        return 1;
      }
      piVar1 = ((int FAR*)MK_DG(local_6 + 0xb));
      local_6 = *((int FAR*)MK_DG(local_6 + 9));
      iStack_4 = *piVar1;
    }
    cVar3 = f_12f8_0039(1);
    if (cVar3 == '\0') {
      if (g_2a4e == '\0') {
        f_12ce_0020(0x15);
        uVar4 = 1;
      }
      else {
        uVar4 = 0;
      }
    }
    else {
      uVar4 = 1;
    }
  }
  else {
    uVar4 = 1;
  }
  return uVar4;
}

