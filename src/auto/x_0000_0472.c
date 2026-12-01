#include "ghidra.h"


void FN x_0000_0472(uint param_1,int param_2)
{
  uint uVar1;
  int iVar2;
  uint uVar3;
  
  (*(u8 FAR*)MK_FP(0x0000,0x02b5)) = param_1 + 0x3ff;
  uVar3 = param_2 + (uint)(0xfc00 < param_1);
  iVar2 = 10;
  do {
    uVar1 = uVar3 & 1;
    uVar3 = uVar3 >> 1;
    (*(u8 FAR*)MK_FP(0x0000,0x02b5)) = (int)(CONCAT12(uVar1 != 0,(*(u8 FAR*)MK_FP(0x0000,0x02b5))) >> 1);
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  (*(*(u8 FAR*)MK_FP(0x0000,0x02b1)))(0x1000);
  return;
}

