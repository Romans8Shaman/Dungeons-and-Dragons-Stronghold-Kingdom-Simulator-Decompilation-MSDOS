#include "ghidra.h"
extern u32 FAR g_015b;


void FN x_4f37_0000(int param_1)
{
  int iVar1;
  undefined2 uVar2;
  
  do {
    iVar1 = param_1 + -1;
    if (param_1 == 0) {
      return;
    }
    uVar2 = (undefined2)((ulong)g_015b >> 0x10);
    do {
      param_1 = iVar1;
      if (((int FAR*)g_015b)[1] != ((int FAR*)g_015b)[1]) break;
    } while (*g_015b == *g_015b);
  } while( true );
}

