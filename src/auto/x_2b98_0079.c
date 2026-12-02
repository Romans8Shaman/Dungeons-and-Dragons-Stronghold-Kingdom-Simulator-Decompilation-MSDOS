#include "ghidra.h"
extern int FN f_1408_002a();


undefined1 FN x_2b98_0079(int *param_1)
{
  undefined1 uVar1;
  int *piVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  piVar2 = (int FAR*)param_1;
  if ((((piVar2[1] < 0x15) || (*((char FAR*)MK_DG((int)piVar2 + 0x25)) == '\x01')) && (*param_1 < 0xd3)) &&
     (-1 < *param_1)) {
    uVar1 = f_1408_002a((void FAR*)MK_FP((u16)((u32)(param_1)>>16),(u16)(piVar2)));
  }
  else {
    uVar1 = 1;
  }
  return uVar1;
}

