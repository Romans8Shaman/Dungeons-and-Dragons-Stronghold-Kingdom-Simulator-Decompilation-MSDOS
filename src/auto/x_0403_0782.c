#include "ghidra.h"
extern char FAR g_0004[];
extern u16 FAR g_0120;
extern u16 FAR g_0126;
extern u16 FAR g_012c;


int __near __cdecl x_0403_0782(void)
{
  int iVar1;
  
  if ((g_012c == 0) ||
     (iVar1 = *(uint FAR*)((char FAR*)g_0004 + 0xc) - g_0120,
     *(uint FAR*)((char FAR*)g_0004 + 0xc) < g_0120)) {
    iVar1 = g_0126 - g_0120;
  }
  return iVar1;
}

