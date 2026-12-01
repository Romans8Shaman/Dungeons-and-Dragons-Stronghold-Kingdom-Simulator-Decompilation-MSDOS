#include "ghidra.h"
extern u16 FAR g_8840;
extern u16 FAR g_8842;
extern int __near __cdecl n_0c98();


uint FN x_0000_0ce1(void)
{
  long lVar1;
  
  lVar1 = n_0c98();
  g_8842 = (uint)((ulong)(lVar1 + 1) >> 0x10);
  g_8840 = (int)(lVar1 + 1);
  return g_8842 & 0x7fff;
}

