#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern s8 FAR g_8ffe;


int FN x_03aa_005b(int param_1,int param_2)
{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int NP *piVar4;
  int iVar5;
  
  iVar5 = 0;
  while( true ) {
    if ((int)(uint)g_8ffe <= iVar5) {
      return -1;
    }
    uVar1 = *(undefined2 FAR*)(iVar5 * 0x34 + 0x15);
    piVar4 = (int FAR*)(*(int FAR*)(iVar5 * 0x34 + 0x13) + (uint)*(byte FAR*)(iVar5 * 0x34 + 0x12) * 4);
    iVar2 = piVar4[1];
    iVar3 = *piVar4;
    if (((((*(int FAR*)(iVar5 * 0x34 + 0x26) - *((int FAR*)MK_S0726(iVar3 + 0x17))) + -0xc <= param_1) &&
         (param_1 <= *(int FAR*)(iVar5 * 0x34 + 0x26) + *((int FAR*)MK_S0726(iVar3 + 0x17)) + -0xc)) &&
        ((*(int FAR*)(iVar5 * 0x34 + 0x28) - *((int FAR*)MK_S0726(iVar3 + 0xd))) + -7 <= param_2)) &&
       (param_2 <= *(int FAR*)(iVar5 * 0x34 + 0x28) + -7)) break;
    iVar5 = iVar5 + 1;
  }
  return iVar5;
}

