#include "ghidra.h"
extern char FAR g_240d[];
extern u16 FAR g_87b6;
extern int FN f_0000_22be();


int FN x_0000_23cc(void)
{
  int iVar1;
  int iVar2;
  int local_6;
  
  iVar2 = 0;
  local_6 = -0x79da;
  iVar1 = g_87b6;
  while (iVar1 != 0) {
    if ((*((uint FAR*)MK_DG(local_6 + 2)) & 3) != 0) {
      f_0000_22be(local_6,(char FAR*)g_240d + 3);
      iVar2 = iVar2 + 1;
    }
    local_6 = local_6 + 0x14;
    iVar1 = iVar1 + -1;
  }
  return iVar2;
}

