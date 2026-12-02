/* sks: ret=void near=0 */
#include "ghidra.h"
extern s8 FAR g_9016;
extern u16 FAR g_92c8;
extern int FN f_12d3_002a();
extern int FN f_130c_0039();


void FN x_2f6d_2997(void)
{
  int iVar1;
  uint uVar2;
  
  g_9016 = 1;
  if (g_92c8 < 0xf) {
    uVar2 = g_92c8;
  }
  else {
    uVar2 = g_92c8 - 0xf;
  }
  if (0xe < uVar2) {
    uVar2 = 0xe;
  }
  iVar1 = (int)(((long)(int)uVar2 * 0xc & 0xffffU) / 0xf) * 4;
  f_12d3_002a(*((undefined2 FAR*)MK_DG(iVar1 + -0x6fcd)),*((undefined2 FAR*)MK_DG(iVar1 + -0x6fcb)),0xc510,
                      0xa000);
  f_130c_0039();
  return;
}

