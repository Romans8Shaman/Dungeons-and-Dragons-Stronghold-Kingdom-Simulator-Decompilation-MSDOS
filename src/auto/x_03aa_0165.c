#include "ghidra.h"
extern u16 FAR g_00e4;
extern u16 FAR g_00e6;
extern s8 FAR g_04e0;
extern char FAR g_23fc[];
extern char FAR g_2402[];
extern s8 FAR g_899c;
extern int FN f_03aa_000b();
extern int FN f_03aa_005b();


char * FN x_03aa_0165(void)
{
  char cVar1;
  char NP *pcVar2;
  int iVar3;
  
  if (g_04e0 == '\0') {
    pcVar2 = ((char FAR*)MK_DG(0x0));
  }
  else if ((((g_00e4 < 0xc) || (0xde < g_00e4)) || (g_00e6 < 7)) ||
          (0x96 < g_00e6)) {
    if (((g_00e4 < 0xef) || (0x134 < g_00e4)) ||
       ((g_00e6 < 7 || (0x36 < g_00e6)))) {
      pcVar2 = (char FAR*)g_23fc + 4;
    }
    else {
      pcVar2 = (char FAR*)g_2402 + 1;
    }
  }
  else if (g_899c == '\0') {
    iVar3 = f_03aa_005b(g_00e4 - 0xc,g_00e6 - 7);
    if (iVar3 == -1) {
      cVar1 = f_03aa_000b(g_00e4 - 0xc,g_00e6 - 7);
      if (cVar1 == '\0') {
        pcVar2 = ((char FAR*)MK_DG(0x3));
      }
      else {
        pcVar2 = ((char FAR*)MK_DG(0x1));
      }
    }
    else {
      pcVar2 = ((char FAR*)MK_DG(0x2));
    }
  }
  else {
    pcVar2 = (char FAR*)g_2402 + 1;
  }
  return pcVar2;
}

