#include "ghidra.h"
extern char FAR s_0726[];
#define MK_S0726(x) ((void FAR*)(s_0726 + (u16)(x)))
extern s8 FAR g_0438;


void FN x_59bd_05ad(void)
{
  int iVar1;
  int iVar2;
  
  if (g_0438 != '\0') {
    for (iVar2 = 0; iVar2 < 10; iVar2 = iVar2 + 1) {
      for (iVar1 = 0; iVar1 < 0x69; iVar1 = iVar1 + 1) {
        *((char FAR*)MK_S0726(iVar2 * 0x140 + iVar1 + -0x1280)) = *((char FAR*)MK_S0726(iVar2 * 0x69 + iVar1 + 0x8fa)) + '@';
      }
    }
    for (iVar2 = 0; iVar2 < 10; iVar2 = iVar2 + 1) {
      for (iVar1 = 0; iVar1 < 0x69; iVar1 = iVar1 + 1) {
        *((char FAR*)MK_S0726(iVar2 * 0x140 + iVar1 + -0x120d)) = *((char FAR*)MK_S0726(iVar2 * 0x69 + iVar1 + 0x4e0)) + '@';
      }
    }
  }
  return;
}

