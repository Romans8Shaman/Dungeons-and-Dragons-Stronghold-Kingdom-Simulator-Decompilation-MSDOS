#include "ghidra.h"




int FN x_1e00_032d(char *param_1,char *param_2,int param_3)
{
  char *pcVar1;
  uint uVar2;
  int iVar3;
  char NP *pcVar4;
  char NP *pcVar5;
  char NP *pcVar6;
  char NP *pcVar7;
  char NP *pcVar8;
  undefined2 uVar9;
  undefined2 uVar10;
  
  uVar10 = (undefined2)((ulong)param_1 >> 0x10);
  pcVar5 = (char FAR*)param_1;
  pcVar4 = pcVar5 + param_3;
  uVar9 = (undefined2)((ulong)param_2 >> 0x10);
  pcVar7 = pcVar5;
  pcVar8 = (char FAR*)param_2;
LAB_2e00_0343:
  do {
    uVar2 = (int)pcVar4 - (int)pcVar7;
    if (0x7f < uVar2) {
      uVar2 = 0x80;
    }
    pcVar6 = pcVar7;
    do {
      pcVar6 = pcVar6 + 1;
      if (pcVar7 + uVar2 <= pcVar6) break;
    } while (*pcVar7 == *pcVar6);
    uVar2 = (int)pcVar6 - (int)pcVar7;
    if (uVar2 < 3) {
      pcVar7 = pcVar7 + 1;
      iVar3 = (int)pcVar7 - (int)pcVar5;
      if (((byte)iVar3 < 0x80) && (pcVar7 < pcVar4)) goto LAB_2e00_0343;
      *pcVar8 = (byte)iVar3 - 1;
      for (; pcVar8 = pcVar8 + 1, iVar3 != 0; iVar3 = iVar3 + -1) {
        pcVar1 = pcVar5;
        pcVar5 = pcVar5 + 1;
        *pcVar8 = *pcVar1;
      }
    }
    else {
      if (pcVar5 != pcVar7) {
        iVar3 = (int)pcVar7 - (int)pcVar5;
        *pcVar8 = (char)iVar3 + -1;
        for (; pcVar8 = pcVar8 + 1, pcVar7 = pcVar5, iVar3 != 0; iVar3 = iVar3 + -1) {
          pcVar1 = pcVar5;
          pcVar5 = pcVar5 + 1;
          *pcVar8 = *pcVar1;
        }
      }
      pcVar5 = pcVar8 + 1;
      *pcVar8 = '\x01' - (char)uVar2;
      pcVar8 = pcVar8 + 2;
      *pcVar5 = *pcVar7;
      pcVar5 = pcVar7 + uVar2;
    }
    pcVar7 = pcVar5;
    if (pcVar4 <= pcVar5) {
      return (int)pcVar8 - (int)(char FAR*)param_2;
    }
  } while( true );
}

