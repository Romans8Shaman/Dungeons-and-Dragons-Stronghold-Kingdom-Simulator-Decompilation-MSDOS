#include "ghidra.h"
extern char FAR g_2240[];
extern int FN f_0000_261e();


void FN x_03aa_0266(undefined2 param_1,int param_2,int param_3)
{
  int iVar1;
  int iVar2;
  uint local_8;
  uint local_6;
  uint local_4;
  
  iVar1 = 0;
  iVar2 = 0;
  local_4 = 0x140 - param_2;
  local_6 = 200 - param_3;
  if (0x11 < local_4) {
    local_4 = 0x11;
  }
  if (0x11 < local_6) {
    local_6 = 0x11;
  }
  for (local_8 = 0; local_8 < local_6; local_8 = local_8 + 1) {
    f_0000_261e(iVar2,(char FAR*)g_2240 + 10,param_2 + param_3 * 0x140 + iVar1,
                  param_1,local_4);
    iVar1 = iVar1 + 0x140;
    iVar2 = iVar2 + 0x11;
  }
  return;
}

