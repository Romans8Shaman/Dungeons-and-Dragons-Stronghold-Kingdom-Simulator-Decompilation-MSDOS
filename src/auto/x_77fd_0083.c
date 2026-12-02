#include "ghidra.h"
extern char FAR g_240d[];
extern int FN f_1337_0020();
extern int FN f_77fd_0000();


void FN x_77fd_0083(byte param_1)
{
  int iVar1;
  undefined4 uVar2;
  int iVar3;
  char NP *pcVar4;
  
  pcVar4 = DGSEG;
  iVar3 = f_1337_0020(*((undefined2 FAR*)MK_DG((uint)param_1 * 4 + -0x6c70)),
                              *((undefined2 FAR*)MK_DG((uint)param_1 * 4 + -0x6c6e)));
  uVar2 = *((undefined4 FAR*)MK_DG((uint)param_1 * 4 + -0x6c70));
  iVar1 = *((int FAR*)MK_FP((u16)((u32)(uVar2)>>16),(u16)((int)uVar2 + 5)));
  if (iVar1 != 0) {
    *((undefined1 FAR*)MK_DG(iVar3 + iVar1 + -1)) = 0;
    f_77fd_0000(iVar3,pcVar4);
  }
  return;
}

