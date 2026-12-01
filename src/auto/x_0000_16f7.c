#include "ghidra.h"
extern char FAR g_0004[];
extern char FAR g_240d[];


void __near __cdecl x_0000_16f7(void)
{
  undefined2 uVar1;
  
  g_0004._0_2_ = (*(u8 FAR*)MK_FP(0x0000,0x15f2));
  if ((*(u8 FAR*)MK_FP(0x0000,0x15f2)) == ((char FAR*)MK_DG(0x0))) {
    (*(u8 FAR*)MK_FP(0x0000,0x15f2)) = (char FAR*)g_240d + 3;
    g_0004._0_2_ = (int)(char FAR*)g_240d + 3;
    g_0004._2_2_ = (int)(char FAR*)g_240d + 3;
    return;
  }
  uVar1 = *(undefined2 FAR*)((char FAR*)g_0004 + 2);
  *(char **)((char FAR*)g_0004 + 2) =
       (char FAR*)g_240d + 3;
  *(char **)(char FAR*)g_0004 =
       (char FAR*)g_240d + 3;
  g_0004[2] = (char)uVar1;
  g_0004[3] = SUB21(uVar1,1);
  return;
}

