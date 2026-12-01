#include "ghidra.h"
extern int FN f_12a6_0043();
extern int FN f_12de_0020();
extern int FN f_12de_0025();


void FN x_2786_0345(undefined2 *param_1)
{
  undefined2 uVar1;
  undefined2 *puVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 FAR*)param_1;
  uVar1 = puVar2[4];
  puVar2[4] = 0xa000;
  f_12de_0020((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(puVar2)));
  f_12a6_0043(*param_1,puVar2[1],puVar2[2],puVar2[3],0xa000,uVar1);
  f_12de_0025((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(puVar2)));
  puVar2[4] = uVar1;
  return;
}

