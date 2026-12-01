#include "ghidra.h"
extern char FAR g_0004[];
extern char FAR g_240d[];


void __near __cdecl x_0000_16ce(void)
{
  undefined2 uVar1;
  
  uVar1 = g_0004._2_2_;
  (*(u8 FAR*)MK_FP(0x0000,0x15f2)) = g_0004._0_2_;
  if ((char FAR*)g_0004._2_2_ ==
      (char FAR*)g_240d + 3) {
    (*(u8 FAR*)MK_FP(0x0000,0x15f2)) = 0;
    return;
  }
  *(undefined2 FAR*)((char FAR*)g_0004 + 2) =
       g_0004._2_2_;
  *(undefined2 FAR*)(char FAR*)g_0004 = (*(u8 FAR*)MK_FP(0x0000,0x15f2));
  return;
}

