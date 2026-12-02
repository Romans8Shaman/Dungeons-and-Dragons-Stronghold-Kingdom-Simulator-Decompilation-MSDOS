#include "ghidra.h"
extern char FAR s_06b3[];
#define MK_S06b3(x) ((void FAR*)(s_06b3 + (u16)(x)))
extern int FN f_12ff_0039();


int FN x_3247_1f5b(undefined2 *param_1)
{
  undefined2 uVar1;
  int NP *piVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  undefined2 *puVar6;
  undefined2 uVar7;
  int local_c;
  undefined4 local_6;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar6 = (undefined2 FAR*)param_1;
  uVar1 = *((undefined2 FAR*)MK_S06b3((int)puVar6 + 0x15));
  piVar2 = (int FAR*)*((int FAR*)MK_S06b3((int)puVar6 + 0x13));
  local_6 = (int FAR*)CONCAT22(uVar1,piVar2);
  if (*((char FAR*)MK_S06b3((int)puVar6 + 0x11)) == '\0') {
    iVar3 = piVar2[1];
    iVar4 = *local_6;
    iVar5 = f_12ff_0039(*param_1);
    local_c = (*((int FAR*)MK_S06b3(iVar4 + 0xd)) - *((int FAR*)MK_S06b3(iVar5 * 2 + 0x34c))) + 0x93;
  }
  else {
    iVar3 = piVar2[9];
    iVar4 = piVar2[8];
    iVar5 = f_12ff_0039(*param_1);
    local_c = (*((int FAR*)MK_S06b3(iVar4 + 0xd)) - *((int FAR*)MK_S06b3(iVar5 * 2 + 0x34c))) + 0xac;
  }
  return local_c;
}

