#include "ghidra.h"


int FN x_1e00_02fe(char *param_1,uint param_2,uint param_3)
{
  char NP *pcVar1;
  char NP *pcVar2;
  
  if (param_3 < param_2) {
    param_2 = param_3;
  }
  pcVar1 = (char FAR*)param_1;
  pcVar2 = pcVar1;
  do {
    pcVar2 = pcVar2 + 1;
    if (pcVar1 + param_2 <= pcVar2) break;
  } while (*param_1 == *pcVar2);
  return (int)pcVar2 - (int)pcVar1;
}

