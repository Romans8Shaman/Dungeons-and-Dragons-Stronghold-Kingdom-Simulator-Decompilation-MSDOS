#include "ghidra.h"
extern u16 FAR g_0432;
extern s8 FAR g_78e2;
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern u16 FAR g_938c;
extern u16 FAR g_938e;
extern int FN f_12f8_003e();
extern int FN f_240e_0415();


byte FN x_240e_0388(undefined2 *param_1,undefined2 *param_2)
{
  byte bVar1;
  byte local_3;
  
  f_12f8_003e();
  if (g_0432 == 0) {
    bVar1 = 0;
  }
  else {
    bVar1 = f_240e_0415();
    if (g_78e2 == '\0') {
      *param_1 = g_8b8c;
      *param_2 = g_8b8a;
    }
    else {
      *param_1 = g_938e;
      *param_2 = g_938c;
      bVar1 = bVar1 | 1;
      g_78e2 = '\0';
    }
  }
  return bVar1;
}

