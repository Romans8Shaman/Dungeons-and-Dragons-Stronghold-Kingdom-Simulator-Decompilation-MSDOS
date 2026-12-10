/* sks: ret=void near=0 */
/* Mandate run (2026-12-09, part 125): re-admitted from the auto C (the counted r7 version) under CHANGES.md deviation D23. Header added; body unchanged. */
#include "ghidra.h"
extern u16 FAR g_0432;
extern char FAR g_240d[];
extern u16 FAR g_8b8a;
extern u16 FAR g_8b8c;
extern int FN f_0000_2747();
extern int FN f_038e_014b();
extern int FN f_12ce_0020();


void FN x_240e_034a(void)
{
  char cVar1;
  
  f_0000_2747(0x4e1,DGSEG);
  if (g_0432 != 0) {
    cVar1 = f_038e_014b();
    if (cVar1 != '\0') {
      f_12ce_0020(0x84);
    }
    g_8b8c = 0;
    g_8b8a = 0;
  }
  return;
}

