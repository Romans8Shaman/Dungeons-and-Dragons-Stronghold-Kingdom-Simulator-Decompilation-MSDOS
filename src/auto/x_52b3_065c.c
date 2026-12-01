#include "ghidra.h"
extern int FN f_0000_2d9b();
extern int FN f_1356_0043();


int FN x_52b3_065c(undefined4 param_1,uint param_2,int param_3)
{
  int iVar1;
  sdword sVar2;
  
  if ((param_3 < 0x10) && ((param_3 < 0xf || (param_2 < 0x4240)))) {
    (*(u16 FAR*)((u8 FAR*)&param_1 + 0)) = f_1356_0043((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),param_2,param_3);
  }
  else {
    sVar2 = LDIV(CONCAT22(param_3,param_2),1000);
    f_1356_0043((int)param_1,(*(u16 FAR*)((u8 FAR*)&param_1 + 2)),(int)sVar2,(int)((ulong)sVar2 >> 0x10));
    iVar1 = f_0000_2d9b();
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar1))) = 0x4b;
    *((undefined1 FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar1 + 1))) = 0;
  }
  return (int)param_1;
}

