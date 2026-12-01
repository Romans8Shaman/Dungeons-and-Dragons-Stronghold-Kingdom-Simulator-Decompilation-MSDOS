#include "ghidra.h"
extern char FAR g_4228[];
extern char FAR g_4da2[];


void FN x_3aff_03cd(int param_1)
{
  undefined2 uVar1;
  
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x32 + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x30 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x34 + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x2e + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)
           ((char FAR*)g_4da2 + 0x32 + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x38 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4da2 + 0x34 + param_1 * 0xc)
  ;
  *(undefined2 FAR*)((char FAR*)g_4da2 + 0x36 + param_1 * 0xc) =
       uVar1;
  uVar1 = *(undefined2 FAR*)((char FAR*)g_4228 + 0xc + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 10 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4228 + 0xe + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 8 + param_1 * 0xc) = uVar1;
  uVar1 = *(undefined2 FAR*)((char FAR*)g_4228 + 0xc + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 0x12 + param_1 * 0xc) =
       *(undefined2 FAR*)((char FAR*)g_4228 + 0xe + param_1 * 0xc);
  *(undefined2 FAR*)((char FAR*)g_4228 + 0x10 + param_1 * 0xc) = uVar1;
  return;
}

