#include "ghidra.h"


void FN x_038e_01a6(char *param_1,char *param_2,int param_3)
{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  char *pcVar4;
  
  pcVar3 = (char FAR*)param_2;
  pcVar4 = (char FAR*)param_1;
  do {
    while( true ) {
      pcVar1 = pcVar3;
      pcVar3 = pcVar3 + 1;
      if (*pcVar1 == '\0') break;
      pcVar2 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar2 = *pcVar1;
      param_3 = param_3 + -1;
      if (param_3 == 0) {
        return;
      }
    }
    pcVar4 = pcVar4 + 1;
    param_3 = param_3 + -1;
  } while (param_3 != 0);
  return;
}

