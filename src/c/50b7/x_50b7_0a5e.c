#include "ghidra.h"
extern u32 FAR g_8a0d;
extern int FN f_1337_005c();
extern int FN f_13f1_006b();


void FN x_50b7_0a5e(int param_1,int param_2)
{
  char cVar1;
  byte bVar2;
  int iVar3;
  int local_6;
  
  for (local_6 = -0xc; local_6 < 0xd; local_6 = local_6 + 1) {
    for (iVar3 = -8; iVar3 < 9; iVar3 = iVar3 + 1) {
      cVar1 = f_1337_005c(2);
      if (cVar1 == '\0') {
        cVar1 = f_13f1_006b(param_1 + local_6,param_2 + iVar3);
        if (cVar1 != '\0') {
          bVar2 = f_1337_005c(9);
          *((int FAR*)MK_FP((u16)((u32)(g_8a0d)>>16),(u16)((int)g_8a0d + (param_1 + local_6) * 0x78 + (param_2 + iVar3) * 2))) =
               bVar2 + 0xef;
        }
      }
    }
  }
  return;
}

