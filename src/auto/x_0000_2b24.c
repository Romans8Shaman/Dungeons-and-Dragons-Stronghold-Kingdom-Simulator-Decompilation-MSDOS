#include "ghidra.h"
extern u16 FAR g_861a;
extern u16 FAR g_861c;
extern u16 FAR g_890a;
extern u16 FAR g_890c;
extern int FN f_0000_172e();
extern int FN f_0000_1838();
extern int FN f_0000_2490();


undefined2 FN x_0000_2b24(int *param_1,int param_2,int param_3,int param_4,uint param_5)
{
  undefined2 uVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  
  iVar4 = (int)((ulong)param_1 >> 0x10);
  piVar3 = (int FAR*)param_1;
  if (((((int FAR*)MK_DG(piVar3))[9] == piVar3) && (param_4 < 3)) && (param_5 < 0x8000)) {
    if ((g_890c == 0) && (piVar3 == ((int FAR*)MK_DG(0x863a)))) {
      g_890c = 1;
    }
    else if ((g_890a == 0) && (piVar3 == ((int FAR*)MK_DG(0x8626)))) {
      g_890a = 1;
    }
    if (*param_1 != 0) {
      f_0000_2490(piVar3,iVar4,0,0,1);
    }
    if ((piVar3[1] & 4U) != 0) {
      f_0000_172e(piVar3[4],piVar3[5]);
    }
    piVar3[1] = piVar3[1] & 0xfff3;
    piVar3[3] = 0;
    iVar2 = (int)piVar3 + 5;
    piVar3[5] = iVar4;
    piVar3[4] = iVar2;
    piVar3[7] = iVar4;
    piVar3[6] = iVar2;
    if ((param_4 != 2) && (param_5 != 0)) {
      g_861c = 0x1000;
      g_861a = 0x2fe4;
      if (param_2 == 0 && param_3 == 0) {
        param_2 = f_0000_1838(param_5);
        if (param_2 == 0 && iVar2 == 0) goto LAB_1000_2b46;
        piVar3[1] = piVar3[1] | 4;
        param_3 = iVar2;
      }
      piVar3[7] = param_3;
      piVar3[6] = param_2;
      piVar3[5] = param_3;
      piVar3[4] = param_2;
      piVar3[3] = param_5;
      if (param_4 == 1) {
        piVar3[1] = piVar3[1] | 8;
      }
    }
    uVar1 = 0;
  }
  else {
LAB_1000_2b46:
    uVar1 = 0xffff;
  }
  return uVar1;
}

