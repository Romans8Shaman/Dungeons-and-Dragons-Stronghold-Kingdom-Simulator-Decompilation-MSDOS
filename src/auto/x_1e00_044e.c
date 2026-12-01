#include "ghidra.h"


void FN x_1e00_044e(char *param_1,int param_2,char param_3,byte param_4,undefined4 param_5,uint param_6)
{
  byte NP *pbVar1;
  char *pcVar2;
  char cVar3;
  char NP *pcVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  uVar5 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar4 = (char FAR*)param_1;
  uVar6 = (undefined2)((ulong)param_5 >> 0x10);
  if (param_3 == '\0') {
    do {
      while (cVar3 = *pcVar4, cVar3 == '\0') {
        pcVar4 = pcVar4 + 1;
        param_2 = param_2 + -1;
        if (param_2 == 0) {
          return;
        }
      }
      pbVar1 = (byte FAR*)(param_6 + (int)param_5);
      param_6 = param_6 + 1 & 0xff;
      if (param_4 <= *pbVar1) {
        cVar3 = '\0';
      }
      pcVar2 = pcVar4;
      pcVar4 = pcVar4 + 1;
      *pcVar2 = cVar3;
      param_2 = param_2 + -1;
    } while (param_2 != 0);
  }
  else {
    do {
      while (*pcVar4 != '\0') {
        param_6 = param_6 + 1 & 0xff;
        if (*(byte FAR*)(param_6 + (int)param_5) < param_4) {
          *pcVar4 = param_3;
          break;
        }
        pcVar2 = pcVar4;
        pcVar4 = pcVar4 + 1;
        *pcVar2 = '\0';
        param_2 = param_2 + -1;
        if (param_2 == 0) {
          return;
        }
      }
      param_2 = param_2 + -1;
      pcVar4 = pcVar4 + 1;
    } while (param_2 != 0);
  }
  return;
}

