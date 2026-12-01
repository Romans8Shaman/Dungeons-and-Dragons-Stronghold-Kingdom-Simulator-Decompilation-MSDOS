#include "ghidra.h"


void FN x_1e00_0292(char *param_1,char param_2,char param_3)
{
  int iVar1;
  char NP *pcVar2;
  undefined2 uVar3;
  
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar2 = (char FAR*)param_1;
  iVar1 = -0x600;
  do {
    if (*pcVar2 == param_2) {
      *pcVar2 = param_3;
    }
    pcVar2 = pcVar2 + 1;
    iVar1 = iVar1 + -1;
  } while (iVar1 != 0);
  return;
}

