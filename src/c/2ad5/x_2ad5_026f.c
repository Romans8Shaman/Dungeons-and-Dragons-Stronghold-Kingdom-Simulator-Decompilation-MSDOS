/* sks: ret=al near=0 */
/* Mandate run (2026-12-09, part 123): re-admitted from the auto C (the counted r7 version; the src/demoted file is a different, headerless manual attempt). Header records the configuration the clean re-screen used. */
#include "ghidra.h"
extern u16 FAR g_079e;
extern u16 FAR g_07a0;
extern u16 FAR g_07a2;
extern u16 FAR g_07a4;
extern u8 FAR g_07a8;
extern u8 FAR g_07a9;
extern u8 FAR g_07ac;
extern u8 FAR g_07ad;
extern int FN f_12a6_00b1();
extern int FN f_12a6_00bb();
extern int FN f_12a6_00de();
extern int FN f_12a6_00e3();
extern int FN f_1337_0070();


undefined1 FN x_2ad5_026f(char param_1)
{
  char cVar1;
  int iVar2;
  undefined1 local_3;
  
  local_3 = 0;
  if ((((g_07ad != '\0') && (g_079e != 0 || g_07a0 != 0)) &&
      ((param_1 != '\0' || (cVar1 = f_12a6_00bb(), cVar1 == '\0')))) &&
     (g_07a8 == '\0')) {
    cVar1 = f_12a6_00bb();
    if (cVar1 != '\0') {
      f_12a6_00e3();
    }
    f_1337_0070(g_079e,g_07a0);
    g_07a0 = 0;
    g_079e = 0;
    local_3 = 1;
  }
  if (((g_07ac != '\0') && (g_07a2 != 0 || g_07a4 != 0)) &&
     (g_07a9 == '\0')) {
    if ((param_1 == '\0') && (iVar2 = f_12a6_00b1(), iVar2 == 1)) {
      return local_3;
    }
    iVar2 = f_12a6_00b1();
    if (iVar2 == 1) {
      f_12a6_00de();
    }
    f_1337_0070(g_07a2,g_07a4);
    g_07a4 = 0;
    g_07a2 = 0;
    local_3 = 1;
  }
  return local_3;
}

