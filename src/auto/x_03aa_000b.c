#include "ghidra.h"
extern char FAR s_06b3[];
#define MK_S06b3(x) ((void FAR*)(s_06b3 + (u16)(x)))


undefined2 FN x_03aa_000b(int param_1,int param_2)
{
  undefined2 uVar1;
  
  if ((((param_2 + 7U < *((uint FAR*)MK_S06b3((param_1 + -0xc) * 2 + 0x34c))) &&
       (*((uint FAR*)MK_S06b3((param_1 + -0xc) * 2 + 0x34c)) <= param_2 + 0x39U)) && (8 < param_1)) &&
     (param_1 < 0xc9)) {
    uVar1 = 0x1601;
  }
  else {
    uVar1 = 0x1600;
  }
  return uVar1;
}

