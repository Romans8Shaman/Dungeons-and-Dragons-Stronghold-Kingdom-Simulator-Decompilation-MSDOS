#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern u8 FAR g_8ffe;
extern int FN f_12da_002f();


bool FN x_2b98_093e(int *param_1,undefined2 *param_2,undefined2 *param_3,uint *param_4)
{
  char cVar1;
  uint uVar2;
  uint uVar3;
  undefined2 uVar4;
  uint uVar5;
  uint uVar6;
  int *piVar7;
  undefined2 uVar8;
  byte local_4;
  
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  piVar7 = (int FAR*)param_1;
  cVar1 = *((char FAR*)MK_S0726((int)piVar7 + 0x2f));
  *param_4 = 0xffff;
  for (local_4 = 0; local_4 < g_8ffe; local_4 = local_4 + 1) {
    if ((*((char FAR*)MK_S0726((uint)local_4 * 0x34 + 0x2f)) != cVar1) &&
       (uVar2 = *((int FAR*)MK_S0726((uint)local_4 * 0x34)) - *param_1, uVar5 = (int)uVar2 >> 0xf,
       uVar3 = *((int FAR*)MK_S0726((uint)local_4 * 0x34 + 2)) - piVar7[1], uVar6 = (int)uVar3 >> 0xf,
       uVar2 = ((uVar2 ^ uVar5) - uVar5) + ((uVar3 ^ uVar6) - uVar6), uVar2 < *param_4)) {
      *param_4 = uVar2;
      uVar4 = f_12da_002f(*((int FAR*)MK_S0726((uint)local_4 * 0x34)) - *param_1);
      *param_2 = uVar4;
      uVar4 = f_12da_002f(*((int FAR*)MK_S0726((uint)local_4 * 0x34 + 2)) - piVar7[1]);
      *param_3 = uVar4;
    }
  }
  return *param_4 != 0xffff;
}

