#include "ghidra.h"


int FN x_20bf_06ea(undefined4 param_1,undefined4 param_2)
{
  int iVar1;
  int iVar2;
  
  if ((int)param_1 == 0 && (*(u16 FAR*)((u8 FAR*)&param_1 + 2)) == 0) {
    iVar1 = 0;
  }
  else {
    iVar1 = 0;
    for (iVar2 = 0; *((char FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar2))) != '\0'; iVar2 = iVar2 + 1) {
      iVar1 = iVar1 + (uint)*(byte FAR*)((int)param_2 + (uint)*((byte FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)((int)param_1 + iVar2))) + 0xa1);
    }
  }
  return iVar1;
}

