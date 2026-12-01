#include "ghidra.h"
extern int FN f_12a6_0110();
extern int FN f_223c_01b2();


void FN x_223c_0239(undefined4 param_1,int param_2,undefined2 param_3,char param_4)
{
  int iVar1;
  int iVar2;
  int local_6;
  
  if (param_4 == '\0') {
    f_223c_01b2((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),param_2,param_3);
  }
  else if ((int)param_1 != 0 || (*(u16 FAR*)((u8 FAR*)&param_1 + 2)) != 0) {
    local_6 = (int)param_1 + 9;
    for (iVar2 = *((int FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 7))); iVar2 != 0; iVar2 = iVar2 + -1) {
      iVar1 = f_12a6_0110(local_6,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),param_2,param_3,
                                  *((undefined2 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + 5))));
      local_6 = local_6 + iVar1;
      param_2 = param_2 + 0x140;
    }
  }
  return;
}

