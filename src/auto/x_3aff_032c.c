#include "ghidra.h"
extern char FAR g_4228[];
extern char FAR g_4da2[];


void FN x_3aff_032c(int param_1,int param_2)
{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  
  for (iVar4 = 0; iVar4 < 3; iVar4 = iVar4 + 1) {
    iVar2 = param_1 * 0xc + iVar4 * 4;
    uVar1 = *(undefined2 FAR*)((char FAR*)g_4da2 + 0x2e + iVar2);
    iVar3 = param_2 * 0xc + iVar4 * 4;
    *(undefined2 FAR*)((char FAR*)g_4da2 + 0x30 + iVar3) =
         *(undefined2 FAR*)((char FAR*)g_4da2 + 0x30 + iVar2);
    *(undefined2 FAR*)((char FAR*)g_4da2 + 0x2e + iVar3) = uVar1;
    iVar2 = param_1 * 0xc + iVar4 * 4;
    uVar1 = *(undefined2 FAR*)((char FAR*)g_4228 + 8 + iVar2);
    iVar3 = param_2 * 0xc + iVar4 * 4;
    *(undefined2 FAR*)((char FAR*)g_4228 + 10 + iVar3) =
         *(undefined2 FAR*)((char FAR*)g_4228 + 10 + iVar2);
    *(undefined2 FAR*)((char FAR*)g_4228 + 8 + iVar3) = uVar1;
  }
  return;
}

