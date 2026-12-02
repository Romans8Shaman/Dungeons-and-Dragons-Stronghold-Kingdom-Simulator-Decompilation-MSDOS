#include "ghidra.h"
extern u8 FAR g_2a7b;
extern int FN f_0000_2ca1();
extern int FN f_0000_2d31();
extern int FN f_375a_0822();


undefined2 FN x_375a_0953(undefined2 param_1,undefined2 param_2,undefined1 param_3)
{
  undefined2 uVar1;
  int iVar2;
  uint uVar3;
  undefined1 local_d0 [200];
  int local_8;
  undefined1 NP *local_6;
  
  g_2a7b = g_2a7b + 1 & 7;
  local_6 = &param_3;
  local_8 = f_0000_2ca1(local_d0);
  iVar2 = local_8 + 1 >> 0xf;
  uVar1 = f_375a_0822(*((undefined2 FAR*)MK_DG((uint)g_2a7b * 4 + 0x2a5b)),
                        *((undefined2 FAR*)MK_DG((uint)g_2a7b * 4 + 0x2a5d)),local_8 + 1,iVar2,local_d0
                       );
  uVar1 = f_0000_2d31(uVar1,iVar2);
  uVar3 = (uint)g_2a7b;
  *((int FAR*)MK_DG(uVar3 * 4 + 0x2a5d)) = iVar2;
  *((undefined2 FAR*)MK_DG(uVar3 * 4 + 0x2a5b)) = uVar1;
  return *((undefined2 FAR*)MK_DG((uint)g_2a7b * 4 + 0x2a5b));
}

