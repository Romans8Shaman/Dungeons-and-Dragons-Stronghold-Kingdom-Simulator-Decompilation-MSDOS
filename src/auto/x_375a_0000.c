#include "ghidra.h"
extern char FAR s_0ef4[];
#define MK_S0ef4(x) ((void FAR*)(s_0ef4 + (u16)(x)))
extern char FAR g_2419[];
extern int FN f_375a_0b70();


int FN x_375a_0000(int param_1)
{
  undefined2 uVar1;
  
  uVar1 = f_375a_0b70(*((undefined2 FAR*)MK_S0ef4(param_1 * 4)),(((undefined2 FAR*)MK_S0ef4(param_1 * 4)))[1]);
  *(undefined2 FAR*)((char FAR*)g_2419 + 7 + param_1 * 2) = uVar1;
  *((undefined2 FAR*)MK_S0ef4(param_1 * 4 + 0x1322)) = 0;
  *((undefined2 FAR*)MK_S0ef4(param_1 * 4 + 0x1320)) = 0;
  return param_1;
}

