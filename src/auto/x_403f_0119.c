#include "ghidra.h"
extern char FAR g_55d8[];


char * FN x_403f_0119(byte param_1)
{
  byte bVar1;
  char NP *pcVar2;
  
  bVar1 = *(byte FAR*)((int)*(undefined4 FAR*)((uint)param_1 << 2) + 0x2f);
  if (bVar1 < 7) {
    pcVar2 = (char FAR*)*(undefined2 FAR*)((uint)bVar1 * 4 + 0x123);
  }
  else {
    pcVar2 = (char FAR*)g_55d8;
  }
  return pcVar2;
}

