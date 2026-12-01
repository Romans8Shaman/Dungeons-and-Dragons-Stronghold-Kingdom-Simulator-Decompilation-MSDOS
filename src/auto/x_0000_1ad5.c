#include "ghidra.h"
extern u16 FAR g_008b;
extern int FN f_0000_0a6f();
extern int FN f_0000_0ad1();
extern int __near __cdecl n_0caf();
extern int __near __cdecl n_1a20();


undefined4 __near __cdecl x_0000_1ad5(uint param_1,int param_2)
{
  uint uVar1;
  int iVar2;
  undefined1 uVar3;
  undefined1 uVar4;
  undefined4 uVar5;
  
  uVar5 = f_0000_0a6f();
  uVar1 = (uint)uVar5 + g_008b;
  iVar2 = uVar1 + param_1;
  uVar1 = (int)((ulong)uVar5 >> 0x10) + (uint)CARRY2((uint)uVar5,g_008b) + param_2 +
          (uint)CARRY2(uVar1,param_1);
  uVar3 = uVar1 < 0xf;
  uVar4 = uVar1 == 0xf;
  if (0xe < (int)uVar1) {
    if (0xf < (int)uVar1) {
      return 0xffffffff;
    }
    uVar3 = iVar2 != -1;
    uVar4 = iVar2 == -1;
  }
  uVar5 = f_0000_0ad1();
  n_0caf();
  if (((!(bool)uVar3) && (n_0caf(), (bool)uVar3 || (bool)uVar4)) &&
     (iVar2 = n_1a20(uVar5), iVar2 != 0)) {
    return uVar5;
  }
  return 0xffffffff;
}

