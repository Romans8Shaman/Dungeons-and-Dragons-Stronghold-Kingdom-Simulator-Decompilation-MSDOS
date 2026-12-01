#include "ghidra.h"
extern s8 FAR g_89a7;
extern s8 FAR g_89a8;
extern s8 FAR g_90de;
extern int FN f_12a6_00f2();
extern int FN f_1315_003e();


void FN x_1ed2_0000(int param_1,undefined2 param_2)
{
  byte bVar1;
  uint uVar2;
  int iVar3;
  
  if ((param_1 < 5) && (((undefined1 FAR*)&g_90de)[param_1] != -1)) {
    bVar1 = f_1315_003e(CONCAT11(0x24,(undefined1)param_1));
    uVar2 = ((uint)bVar1 * 0x17) / 0x51;
    iVar3 = param_1 * 0xd + 0x91;
    if (uVar2 != 0) {
      f_12a6_00f2(0x124,iVar3,uVar2 + 0x123,iVar3,g_89a7,param_2);
    }
    if (uVar2 < 0x16) {
      f_12a6_00f2(uVar2 + 0x124,iVar3,0x139,iVar3,g_89a8,param_2);
    }
  }
  return;
}

