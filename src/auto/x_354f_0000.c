#include "ghidra.h"
extern u16 FAR g_00e4;
extern u16 FAR g_00e6;
extern u16 FAR g_00e8;
extern s8 FAR g_00ea;
extern u32 FAR g_015b;
extern s8 FAR g_04e0;
extern char FAR g_240d[];
extern s8 FAR g_78e0;
extern s8 FAR g_8baf;
extern int FN f_12a6_0061();
extern int FN f_12bb_0020();
extern int FN f_12bb_0025();
extern int FN f_12bb_007a();
extern int FN f_12c4_0048();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_12de_002f();
extern int FN f_12de_0034();
extern int FN f_130c_004d();


undefined2 FN x_354f_0000(void)
{
  bool bVar1;
  int iVar2;
  int iVar3;
  char cVar4;
  int iVar5;
  undefined2 uVar6;
  int local_8;
  int local_6;
  
  g_04e0 = 0;
  f_12de_0034();
  g_78e0 = 0;
  f_12de_0025(0x44a,(char FAR*)g_240d + 3);
  iVar3 = g_00e6;
  iVar2 = g_00e4;
  bVar1 = false;
  g_00e8 = 0;
  while( true ) {
    uVar6 = (undefined2)((ulong)g_015b >> 0x10);
    if ((((int FAR*)g_015b)[1] != local_6) || (*g_015b != local_8)) {
      local_6 = ((int FAR*)g_015b)[1];
      local_8 = *g_015b;
      f_12bb_0020();
      f_130c_004d();
    }
    cVar4 = f_12a6_0061();
    if (cVar4 != '\0') break;
    iVar5 = f_12de_002f(0xe4,(char FAR*)g_240d + 3,0xe6,
                                (char FAR*)g_240d + 3);
    if (iVar5 == 0) {
      bVar1 = true;
    }
    else if (((bVar1) || (g_00e4 != iVar2)) || (g_00e6 != iVar3)) {
      if (!bVar1) {
        g_00e8 = 1;
      }
      f_12de_0020(0x44a,(char FAR*)g_240d + 3);
      g_00ea = *(undefined1 FAR*)(g_00e6 * 0x140 + g_00e4);
      f_12bb_0025();
      f_12c4_0048();
      return 0xffff;
    }
    if (g_8baf != '\0') {
      f_12de_0020(0x44a,(char FAR*)g_240d + 3);
      g_00ea = *(undefined1 FAR*)(g_00e6 * 0x140 + g_00e4);
      f_12bb_0025();
      f_12c4_0048();
      return 0xfffe;
    }
  }
  f_12de_0020(0x44a,(char FAR*)g_240d + 3);
  f_12bb_0025();
  f_12c4_0048();
  uVar6 = f_12bb_007a();
  return uVar6;
}

