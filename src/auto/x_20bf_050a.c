#include "ghidra.h"
extern u16 FAR g_042c;
extern int FN f_20bf_028c();
extern int FN f_20bf_04eb();


uint FN x_20bf_050a(char *param_1,undefined2 param_2,undefined2 param_3,int param_4,undefined1 param_5)
{
  byte bVar1;
  uint uVar2;
  char NP *pcVar3;
  uint uVar4;
  undefined2 uVar5;
  int local_6;
  uint local_4;
  
  if (*param_1 == '\0') {
    uVar2 = 0;
  }
  else {
    uVar2 = 0;
    local_4 = 0;
    local_6 = g_042c;
    uVar4 = 0;
    while( true ) {
      uVar5 = (undefined2)((ulong)param_1 >> 0x10);
      pcVar3 = (char FAR*)param_1;
      if ((((pcVar3[uVar4] == '\0') || (pcVar3[uVar4] == '\n')) || (pcVar3[uVar4] == '\x1a')) ||
         (bVar1 = f_20bf_04eb(param_2,param_3,pcVar3[uVar4]), param_4 + 1U < local_6 + (uint)bVar1
         )) break;
      if (pcVar3[uVar4] == ' ') {
        uVar2 = uVar4 + 1;
      }
      local_4 = uVar4 + 1;
      bVar1 = f_20bf_04eb(param_2,param_3,CONCAT11((char)(uVar4 >> 8),pcVar3[uVar4]));
      local_6 = local_6 + (uint)bVar1;
      uVar4 = uVar4 + 1;
    }
    if (((pcVar3[uVar4] == '\0') || (pcVar3[uVar4] == '\n')) ||
       ((pcVar3[uVar4] == ' ' || (pcVar3[uVar4] == '\x1a')))) {
      uVar2 = uVar4;
    }
    if (uVar2 == 0) {
      uVar2 = local_4;
    }
    for (uVar4 = 0; uVar4 < uVar2; uVar4 = uVar4 + 1) {
      f_20bf_028c(pcVar3[uVar4],param_2,param_3,param_5);
    }
    for (; pcVar3[uVar2] == '\r'; uVar2 = uVar2 + 1) {
    }
    if (pcVar3[uVar2] == '\n') {
      uVar2 = uVar2 + 1;
    }
    else {
      for (; pcVar3[uVar2] == ' '; uVar2 = uVar2 + 1) {
      }
    }
    for (; pcVar3[uVar2] == '\x1a'; uVar2 = uVar2 + 1) {
    }
  }
  return uVar2;
}

