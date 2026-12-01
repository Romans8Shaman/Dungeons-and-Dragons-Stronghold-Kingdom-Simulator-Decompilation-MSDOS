#include "ghidra.h"


void FN x_1e00_02b5(char *param_1,char *param_2,int param_3,int param_4,int param_5,uint param_6)
{
  char NP *pcVar1;
  char NP *pcVar2;
  char NP *pcVar3;
  char NP *pcVar4;
  
  pcVar3 = (char FAR*)param_2;
  pcVar2 = pcVar3 + param_4;
  pcVar4 = (char FAR*)param_1;
  pcVar1 = pcVar4 + param_5;
  for (; (pcVar4 < pcVar1 && (pcVar3 < pcVar2)); pcVar3 = pcVar3 + 1) {
    if ((param_6 & 1) != 0) {
      if (param_3 == 0) {
        if (*pcVar3 != '\0') {
          *pcVar4 = *pcVar3;
        }
        pcVar4 = pcVar4 + 1;
      }
      else {
        param_3 = param_3 + -1;
      }
    }
    param_6 = param_6 >> 1 | (uint)((param_6 & 1) != 0) << 0xf;
  }
  return;
}

