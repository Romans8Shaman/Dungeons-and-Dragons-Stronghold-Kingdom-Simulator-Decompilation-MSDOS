/* sks: ret=void near=0 args= */
/* r16z: release the four cached far blocks (g_07e3, g_07e7, g_1d05, then after
   f_1337_006b g_0434) with farfree f_1337_0070 when non-null, clear each pointer, then
   f_12de_0039. Pointers volatile so each is re-read after the previous free, as in the original. */
#include "ghidra.h"
extern void FAR * volatile FAR g_07e3;
extern void FAR * volatile FAR g_07e7;
extern void FAR * volatile FAR g_1d05;
extern void FAR * volatile FAR g_0434;
extern int FN f_1337_0070();
extern int FN f_1337_006b();
extern int FN f_12de_0039();
void FN x_1ed2_1662(void)
{
  if (g_07e3) f_1337_0070(g_07e3);
  g_07e3 = 0;
  if (g_07e7) f_1337_0070(g_07e7);
  g_07e7 = 0;
  if (g_1d05) f_1337_0070(g_1d05);
  g_1d05 = 0;
  f_1337_006b();
  if (g_0434) f_1337_0070(g_0434);
  g_0434 = 0;
  f_12de_0039();
}

/* MANDATE RUN (2026-12-09, part 105): deep gate fully clean (378/0/22);
   default 398/2/0, both DIFFs (trials 9, 109) traced: wild-pointer free()
   trials -- the original burns the budget wandering the corrupted heap,
   the candidate crashes into zeroed memory (analysis/deviation/1662/run1/).
   Promoted under CHANGES.md deviation D5 into the FUNCTIONAL count only. */
