#include "ghidra.h"
extern u32 FAR g_015b;
extern s8 FAR g_043a;
extern char FAR g_240d[];
extern s8 FAR g_78e1;
extern u16 FAR g_8986;
extern u16 FAR g_8988;
extern u16 FAR g_898a;
extern u16 FAR g_898c;
extern s8 FAR g_8baf;
extern int FN f_12bb_0020();
extern int FN f_12bb_0034();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_1315_0034();


undefined2 FN x_20bf_072b(uint param_1,uint param_2)
{
  undefined1 uVar1;
  char cVar2;
  uint uVar3;
  uint uVar4;
  undefined2 uVar5;
  bool bVar6;
  
  g_8baf = 0;
  bVar6 = g_78e1 != '\0';
  if (bVar6) {
    f_12de_0025(0x44a,(char FAR*)g_240d + 3);
  }
  uVar1 = g_043a;
  g_043a = 0;
  do {
    cVar2 = f_12bb_0034();
  } while (cVar2 != '\0');
  do {
    uVar5 = (undefined2)((ulong)g_015b >> 0x10);
    uVar4 = *g_015b;
    if ((((uint FAR*)g_015b)[1] != g_8988) || (uVar4 != g_8986)) {
      g_8988 = ((uint FAR*)g_015b)[1];
      uVar4 = *g_015b;
      g_8986 = uVar4;
      f_12bb_0020();
    }
    cVar2 = f_12bb_0034();
    if (cVar2 != '\0') break;
    uVar3 = f_1315_0034(g_898a,g_898c);
  } while ((uVar4 < param_2) || ((uVar4 == param_2 && (uVar3 < param_1))));
  if (bVar6) {
    f_12de_0020(0x44a,(char FAR*)g_240d + 3);
  }
  g_043a = uVar1;
  return CONCAT11(0x24,cVar2);
}

