#include "ghidra.h"
extern u16 FAR g_00e4;
extern u16 FAR g_00e6;
extern u16 FAR g_00e8;
extern s8 FAR g_00ea;
extern u32 FAR g_015b;
extern s8 FAR g_0438;
extern char FAR g_240d[];
extern u16 FAR g_898e;
extern s8 FAR g_8990;
extern int FN f_0000_2747();
extern int FN f_12a6_0061();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_12de_002f();
extern int FN f_1ed2_0938();
extern int FN f_1ed2_0ad1();
extern int FN f_1ed2_0adf();


undefined2 FN x_1ed2_0d35(void)
{
  bool bVar1;
  int iVar2;
  int iVar3;
  char cVar4;
  int iVar5;
  undefined2 uVar6;
  int local_a;
  int local_8;
  
  local_8 = -1;
  local_a = -1;
  f_12de_0025(0x44a,(char FAR*)g_240d + 3);
  iVar3 = g_00e6;
  iVar2 = g_00e4;
  bVar1 = false;
  g_00e8 = 0;
  while( true ) {
    uVar6 = (undefined2)((ulong)g_015b >> 0x10);
    if ((((int FAR*)g_015b)[1] != local_8) || (*g_015b != local_a)) {
      local_8 = ((int FAR*)g_015b)[1];
      local_a = *g_015b;
      f_1ed2_0938();
      if (g_8990 != '\0') {
        f_12de_0020(0x44a,(char FAR*)g_240d + 3);
        f_1ed2_0ad1();
        return 0;
      }
    }
    cVar4 = f_12a6_0061();
    if (cVar4 != '\0') break;
    iVar5 = f_12de_002f(0xe4,(char FAR*)g_240d + 3,0xe6,
                                (char FAR*)g_240d + 3);
    if (iVar5 == 0) {
      bVar1 = true;
    }
    else if (((bVar1) || (iVar2 != g_00e4)) || (iVar3 != g_00e6)) {
      if (!bVar1) {
        g_00e8 = 1;
      }
      f_12de_0020(0x44a,(char FAR*)g_240d + 3);
      g_00ea = *(undefined1 FAR*)(g_00e6 * 0x140 + g_00e4);
      f_1ed2_0ad1();
      g_898e = 0x36;
      if (g_0438 != '\0') {
        f_0000_2747(0x24c,(char FAR*)g_240d + 3,0x36);
      }
      return 0xffff;
    }
  }
  g_898e = 0x3b;
  if (g_0438 != '\0') {
    f_0000_2747(0x24c,(char FAR*)g_240d + 3,0x3b);
  }
  f_12de_0020(0x44a,(char FAR*)g_240d + 3);
  f_1ed2_0ad1();
  uVar6 = f_1ed2_0adf();
  while (cVar4 = f_12a6_0061(), cVar4 != '\0') {
    uVar6 = f_1ed2_0adf();
  }
  g_898e = 0x35;
  if (g_0438 != '\0') {
    f_0000_2747(0x24c,(char FAR*)g_240d + 3,0x35);
  }
  return uVar6;
}

