#include "ghidra.h"
extern char FAR g_4da2[];
extern u16 FAR g_8ed8;
extern u16 FAR g_8eea;
extern int FN f_12d3_0034();
extern int FN f_2786_0159();


void FN x_2786_08ee(undefined2 param_1,undefined2 param_2)
{
  int iVar1;
  int iVar2;
  
  for (iVar2 = g_8eea; iVar2 < g_8ed8; iVar2 = iVar2 + 1) {
    iVar1 = *((int FAR*)MK_DG(iVar2 * 2 + 0x360));
    if ((0xb < iVar1 + 0x2f) && (iVar1 < 0xdf)) {
      iVar1 = f_2786_0159(iVar1,0);
      if ((*((byte FAR*)MK_DG(iVar1 * 0x27 + 0x11e)) & 5) != 0) {
        f_12d3_0034(*(undefined2 FAR*)
                             ((char FAR*)g_4da2 + 0x36 +
                             iVar1 * 0xc),
                            *(undefined2 FAR*)
                             ((char FAR*)g_4da2 + 0x38 +
                             iVar1 * 0xc),*((undefined2 FAR*)MK_DG(iVar2 * 2 + 0xa20)),0x90,param_1,param_2,
                            0x10,0);
      }
    }
  }
  return;
}

