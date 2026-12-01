#include "ghidra.h"
extern int FN f_038e_01a6();


void FN x_03aa_02ec(undefined2 param_1,int param_2,undefined2 param_3,int param_4,int param_5)
{
  int iVar1;
  int iVar2;
  uint local_8;
  uint local_6;
  uint local_4;
  
  iVar1 = 0;
  iVar2 = 0;
  local_4 = 0x140 - param_4;
  local_6 = 200 - param_5;
  if (0x11 < local_4) {
    local_4 = 0x11;
  }
  if (0x11 < local_6) {
    local_6 = 0x11;
  }
  for (local_8 = 0; local_8 < local_6; local_8 = local_8 + 1) {
    f_038e_01a6(param_4 + param_5 * 0x140 + iVar1,param_1,param_2 + iVar2,param_3,local_4);
    iVar1 = iVar1 + 0x140;
    iVar2 = iVar2 + 0x11;
  }
  return;
}

