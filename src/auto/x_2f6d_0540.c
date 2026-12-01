#include "ghidra.h"
extern u16 FAR g_9014;
extern int FN f_2f6d_0451();


undefined2 FN x_2f6d_0540(int param_1)
{
  sdword sVar1;
  sdword b;
  
  g_9014 = f_2f6d_0451();
  b = 0x51;
  sVar1 = LXMUL((ulong)(g_9014 + 1),(long)param_1);
  sVar1 = LDIV(sVar1,b);
  return (int)sVar1;
}

