/* sks: ret=void near=0 */
/* Mandate run (2026-12-09, part 124): re-admitted from the auto C (the counted r7 version) under CHANGES.md deviation D20. Header added; body unchanged. */
#include "ghidra.h"
extern u16 FAR g_0430;
extern u8 FAR g_0438;
extern u8 FAR g_0439;
extern char FAR g_240d[];
extern u8 FAR g_7144;
extern u16 FAR g_898e;
extern u8 FAR g_899b;
extern u8 FAR g_899c;
extern u8 FAR g_8c27;
extern u8 FAR g_90ae;
extern int FN f_0000_2747();
extern int FN f_12bb_002f();
extern int FN f_12bb_0039();
extern int FN f_12bb_0048();
extern int FN f_12bb_005c();
extern int FN f_12bb_007f();
extern int FN f_12c4_0048();
extern int FN f_12d3_004d();
extern int FN f_12ef_0048();
extern int FN f_12f8_0020();
extern int FN f_12f8_002a();
extern int FN f_1315_0025();
extern int FN f_1322_0093();
extern int FN f_1342_0020();
extern int FN f_1391_0034();
extern int FN f_1391_0052();
extern int FN f_13b6_0020();
extern int FN f_59bd_1a4c();
extern int FN f_59bd_1aa1();


void FN x_59bd_11d2(char param_1)
{
  char cVar1;
  int iVar2;
  
  f_12bb_0039();
  f_12f8_002a();
  if (((param_1 != '\0') && (g_8c27 != '1')) && (g_8c27 != '4')) {
    f_12f8_0020(6,0);
  }
  f_13b6_0020();
  g_899c = g_899b;
  if (g_899b == '\0') {
    cVar1 = f_12bb_002f();
    if (cVar1 == '\0') {
      g_899c = '\x01';
    }
  }
  f_1391_0034();
  f_12d3_004d();
  g_898e = 9;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,9);
  }
  f_12c4_0048();
  g_898e = 10;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,10);
  }
  f_1322_0093();
  g_898e = 0xb;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0xb);
  }
  f_12ef_0048();
  g_898e = 0xc;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0xc);
  }
  f_1315_0025();
  g_898e = 0xd;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0xd);
  }
  g_0430 = 0xa000;
  if (g_7144 == '\0') {
    for (iVar2 = 0; iVar2 < 5; iVar2 = iVar2 + 1) {
      f_12bb_007f(iVar2);
      f_12bb_0048(iVar2,0xa000);
    }
    g_898e = 0xe;
    if (g_0438 != '\0') {
      f_0000_2747(0x6f3d,DGSEG,0xe);
    }
  }
  g_898e = 0xf;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0xf);
  }
  f_1342_0020();
  g_898e = 0x10;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0x10);
  }
  f_59bd_1a4c();
  g_898e = 0x11;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0x11);
  }
  if (g_90ae == '\0') {
    f_59bd_1aa1(8);
  }
  g_898e = 0x12;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0x12);
  }
  g_898e = 0x13;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0x13);
  }
  f_12bb_005c();
  g_898e = 0x14;
  if (g_0438 != '\0') {
    f_0000_2747(0x6f3d,DGSEG,0x14);
  }
  if ((g_0439 != '\0') && (g_899c == '\0')) {
    f_1391_0052();
  }
  return;
}

