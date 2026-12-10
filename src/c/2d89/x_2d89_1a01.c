/* sks: ret=ax near=0 */
/* Mandate run (2026-12-09, part 122): header added on re-admission; this is the configuration the clean re-screen used (manual_one defaults). */
#include "ghidra.h"
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a01;
extern u16 FAR g_8a03;
extern u16 FAR g_900a;
extern u16 FAR g_900c;
extern s8 FAR g_9096;
extern int FN f_12d3_002a();
extern int FN f_1315_0020();
extern int FN f_13d5_0075();


void FN x_2d89_1a01(int param_1,int param_2,char param_3)
{
  uint uVar1;
  int iVar2;
  
  uVar1 = g_900c + param_1 + 2U & 0xfffc;
  iVar2 = (param_2 + -2) / 3 + g_900a;
  if (iVar2 < 0) {
    iVar2 = 0;
  }
  if ((int)uVar1 < 4) {
    uVar1 = 4;
  }
  if (0x93 < (int)(uVar1 + 3)) {
    uVar1 = 0x90;
  }
  if (0x39 < iVar2) {
    iVar2 = 0x39;
  }
  if (((param_3 != '\0') || (g_899f != uVar1)) || (g_899d != iVar2)) {
    f_12d3_002a(g_8a01,g_8a03,0xc31d,0xa000);
    f_1315_0020();
    g_9096 = 0;
    g_899d = iVar2;
    g_899f = uVar1;
    f_13d5_0075(1);
  }
  return;
}

