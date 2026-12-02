#include "ghidra.h"
extern u32 FAR g_015b;
extern char FAR g_1bea[];
extern char FAR g_1c05[];
extern char FAR g_23fc[];
extern char FAR g_2402[];
extern u8 FAR g_78e1;
extern u8 FAR g_8baf;
extern int FN f_12a6_0061();
extern int FN f_12bb_007a();
extern int FN f_12de_003e();
extern int FN f_1315_0034();


char * FN x_5c75_0000(uint param_1,uint param_2)
{
  uint uVar1;
  uint uVar2;
  char cVar3;
  char NP *pcVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  
  uVar1 = ((uint FAR*)g_015b)[1];
  uVar2 = *g_015b;
  g_78e1 = 1;
  uVar7 = uVar2;
  do {
    cVar3 = f_12a6_0061();
    if (cVar3 != '\0') {
      pcVar4 = (char FAR*)f_12bb_007a();
      if (pcVar4 == ((char FAR*)MK_DG(0x11b))) {
        return ((char FAR*)MK_DG(0x102));
      }
      if (pcVar4 == (char FAR*)g_1c05 + 8) {
        return (char FAR*)g_1bea + 0x17;
      }
    }
    iVar5 = f_12de_003e();
    if ((iVar5 != 0) || (g_8baf != '\0')) {
      if (g_8baf == '\0') {
        return (char FAR*)g_23fc + 5;
      }
      return (char FAR*)g_2402;
    }
    uVar6 = f_1315_0034(uVar2,uVar1);
  } while ((uVar7 < param_2) || ((uVar7 == param_2 && (uVar6 < param_1))));
  return ((char FAR*)MK_DG(uVar6 & 0xff00));
}

