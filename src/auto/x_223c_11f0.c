#include "ghidra.h"
extern char FAR s_0529[];
#define MK_S0529(x) ((void FAR*)(s_0529 + (u16)(x)))
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern int FN f_0000_0730();
extern int FN f_1337_005c();


void FN x_223c_11f0(void)
{
  undefined1 uVar1;
  uint uVar2;
  undefined1 NP *puVar3;
  
  uVar2 = g_899f * 0x100;
  f_0000_0730(g_899d + uVar2,
                ((int)g_899d >> 0xf) + ((int)uVar2 >> 0xf) +
                (uint)CARRY2(g_899d,uVar2));
  for (puVar3 = ((undefined1 FAR*)MK_S0529(0x0)); (int)puVar3 < 0x100; puVar3 = puVar3 + 1) {
    uVar1 = f_1337_005c(0x100);
    *puVar3 = uVar1;
  }
  return;
}

