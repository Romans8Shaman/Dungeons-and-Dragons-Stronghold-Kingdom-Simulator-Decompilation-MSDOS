#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern u8 FAR g_8ffd;
extern int FN f_1337_005c();
extern int FN f_136f_0066();
extern int FN f_2f6d_0c2a();
extern int FN f_2f6d_23ab();


void FN x_2f6d_2430(int *param_1,byte param_2)
{
  byte bVar1;
  char cVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  int local_8;
  int local_6;
  int local_4;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  piVar4 = (int FAR*)param_1;
  if (param_2 == 0xff) {
    bVar1 = f_1337_005c(4,*(undefined1 FAR*)
                                   ((uint)*((byte FAR*)MK_S095d((int)piVar4 + 0xd)) * 0x95 + 0x26d6));
    param_2 = bVar1;
    do {
      local_8 = *param_1;
      cVar2 = f_2f6d_23ab(&local_8);
      if (cVar2 == '\0') goto LAB_3f6d_24bf;
      param_2 = param_2 + 1 & 3;
    } while (param_2 != bVar1);
  }
  else {
    local_8 = *param_1;
    param_2 = param_2 ^ 2;
LAB_3f6d_24bf:
    local_4 = *param_1;
    local_6 = piVar4[1];
    piVar4[1] = piVar4[1] + (int)*((char FAR*)MK_S095d(param_2 + 0x889));
    iVar3 = f_136f_0066(local_8 + *((char FAR*)MK_S095d(param_2 + 0x885)),piVar4[1]);
    *param_1 = iVar3;
    f_2f6d_0c2a();
    g_8ffd = 1;
  }
  return;
}

