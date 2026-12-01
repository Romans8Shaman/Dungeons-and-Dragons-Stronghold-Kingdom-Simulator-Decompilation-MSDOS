#include "ghidra.h"
extern u16 FAR g_0081;
extern u16 FAR g_0083;
extern u16 FAR g_0128;
extern char FAR g_240d[];
extern int FN f_0403_013d();


void FN x_0403_0190(void)
{
  undefined2 uVar1;
  
  uVar1 = entry;
  if (*(int FAR*)&g_0128 != 0) {
    f_0403_013d(DGSEG);
  }
  (*(code FAR*)*(undefined2 FAR*)((int)(undefined2 FAR*)&g_0083 + 1))(0x1000);
  (*(code FAR*)*(undefined2 FAR*)((int)(undefined2 FAR*)&g_0081 + 1))(0x1000);
  return;
}

