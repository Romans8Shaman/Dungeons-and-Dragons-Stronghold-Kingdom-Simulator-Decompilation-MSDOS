#include "ghidra.h"
extern int FN f_12ef_0070();


int FN x_456d_0768(int param_1,int param_2)
{
  int iVar1;
  int iVar2;
  int local_12;
  undefined1 local_10 [2];
  undefined1 local_e [2];
  undefined1 local_c [2];
  undefined1 local_a [2];
  int local_8;
  int local_6;
  int local_4;
  
  if (param_2 == 4) {
    iVar1 = f_12ef_0070(param_1 + 1,0xffff,local_a);
    local_4 = f_12ef_0070(param_1 + 1,0,local_e);
    local_6 = f_12ef_0070(param_1 + 2,0xffff,local_c);
    local_8 = f_12ef_0070(param_1 + 2,0,local_10);
  }
  else {
    iVar1 = f_12ef_0070(param_1,0xffff,local_a);
    local_4 = f_12ef_0070(param_1,0,local_e);
    local_6 = f_12ef_0070(param_1 + param_2,0xffff,local_c);
    local_8 = f_12ef_0070(param_1 + param_2,0,local_10);
  }
  local_12 = local_4 + iVar1 + local_6 + local_8 >> 2;
  if (iVar1 < local_6) {
    iVar2 = iVar1;
  }
  else {
    iVar2 = local_6;
  }
  if (local_12 < iVar2) {
    if (iVar1 < local_6) {
      local_6 = iVar1;
    }
    local_12 = local_6;
  }
  return local_12;
}

