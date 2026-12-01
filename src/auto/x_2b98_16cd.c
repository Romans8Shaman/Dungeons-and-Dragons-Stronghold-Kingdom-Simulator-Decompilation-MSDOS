#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern s8 FAR g_8ffe;


void FN x_2b98_16cd(int param_1)
{
  char *pcVar1;
  int iVar2;
  int iVar3;
  
  for (iVar3 = 0; iVar3 < 10; iVar3 = iVar3 + 1) {
    for (iVar2 = 0; iVar2 < 0x69; iVar2 = iVar2 + 1) {
      if ((*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)) <= g_8ffe) &&
         (param_1 <= (int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa)))) {
        pcVar1 = ((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x8fa));
        *pcVar1 = *pcVar1 + '\x01';
      }
      if ((*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)) <= g_8ffe) &&
         (param_1 <= (int)(uint)*((byte FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0)))) {
        pcVar1 = ((char FAR*)MK_S0726(iVar3 * 0x69 + iVar2 + 0x4e0));
        *pcVar1 = *pcVar1 + '\x01';
      }
    }
  }
  return;
}

