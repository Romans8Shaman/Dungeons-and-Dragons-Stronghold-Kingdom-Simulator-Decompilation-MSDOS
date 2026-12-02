#include "ghidra.h"
extern char FAR s_095d[];
#define MK_S095d(x) ((void FAR*)(s_095d + (u16)(x)))
extern int FN f_1356_0034();
extern int FN f_566f_05ac();


undefined2 FN x_566f_0393(undefined1 param_1,char param_2)
{
  byte bVar1;
  char cVar2;
  undefined2 uVar3;
  
  bVar1 = f_566f_05ac(param_1);
  if (*((char FAR*)MK_S095d((uint)bVar1 * 0x27 + 0x133)) == '\x17') {
    cVar2 = f_1356_0034();
    if (cVar2 == param_2) {
      uVar3 = 1;
    }
    else {
      uVar3 = 0;
    }
  }
  else {
    uVar3 = 1;
  }
  return uVar3;
}

