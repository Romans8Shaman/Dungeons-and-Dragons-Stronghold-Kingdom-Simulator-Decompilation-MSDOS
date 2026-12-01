#include "ghidra.h"
extern int FN f_0000_26d7();
extern int FN f_0000_2d9b();


char * FN x_3ce8_217a(char *param_1,int param_2,int param_3)
{
  bool bVar1;
  uint uVar2;
  int iVar3;
  char *pcVar4;
  undefined2 uVar5;
  bool bVar6;
  sdword sVar7;
  sdword a;
  
  if ((param_3 < 1) && (param_3 < 0)) {
    bVar1 = true;
    bVar6 = param_2 != 0;
    param_2 = -param_2;
    param_3 = -(uint)bVar6 - param_3;
  }
  else {
    bVar1 = false;
  }
  a = CONCAT22(param_3,param_2);
  sVar7 = LMOD(a,10);
  *param_1 = (char)sVar7 + '0';
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char FAR*)param_1;
  pcVar4[1] = '\0';
  while (sVar7 = LDIV(a,10), sVar7 != 0) {
    uVar2 = f_0000_2d9b((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)));
    if ((uVar2 & 3) == 3) {
      iVar3 = f_0000_2d9b((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)));
      f_0000_26d7((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4 + 1)),(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)),iVar3 + 1);
      *param_1 = ',';
    }
    iVar3 = f_0000_2d9b((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)));
    f_0000_26d7((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4 + 1)),(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)),iVar3 + 1);
    a = LDIV(a,10);
    sVar7 = LMOD(a,10);
    *param_1 = (char)sVar7 + '0';
  }
  if (bVar1) {
    iVar3 = f_0000_2d9b((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)));
    f_0000_26d7((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4 + 1)),(void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(pcVar4)),iVar3 + 1);
    *param_1 = '-';
  }
  return pcVar4;
}

