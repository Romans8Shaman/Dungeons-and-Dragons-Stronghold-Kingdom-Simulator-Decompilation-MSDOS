#include "ghidra.h"
extern char FAR g_0004[];
extern u16 FAR g_0120;
extern u16 FAR g_0124;
extern u16 FAR g_0126;
extern u16 FAR g_012c;
extern int __near __cdecl n_06e1();
extern int __near __cdecl n_079e();


void __near __cdecl x_0403_0634(void)
{
  int iVar1;
  int iVar2;
  int iVar3;
  
  iVar1 = 0;
  do {
    iVar3 = g_012c;
    iVar1 = iVar1 + 1;
    g_012c = *(int FAR*)((char FAR*)g_0004 + 0x18);
  } while (g_012c != 0);
  g_0120 = g_0126;
  do {
    iVar2 = iVar1;
    *(int FAR*)((char FAR*)g_0004 + 0x18) = g_012c;
    g_012c = iVar3;
    iVar1 = n_079e();
    g_0120 = g_0120 - iVar1;
    n_06e1();
    iVar1 = iVar2 + -1;
    iVar3 = iVar2;
  } while (iVar1 != 0);
  g_0120 = g_0124;
  return;
}

