/* sks: ret=void near=0 */
/* Mandate run (2026-12-09, part 125): re-admitted from the auto C (the counted r7 version) under CHANGES.md deviation D22. Header added; body unchanged. */
#include "ghidra.h"
extern u16 FAR g_0430;
extern u8 FAR g_07a6;
extern u8 FAR g_4926;
extern u8 FAR g_896f;
extern u8 FAR g_8970;
extern u8 FAR g_8971;
extern u8 FAR g_8980;
extern int FN f_12bb_0039();
extern int FN f_12f8_002a();
extern int FN f_1315_0020();
extern int FN f_13ac_003e();
extern int FN f_13d5_0089();
extern int FN f_3ce8_1bee();


void FN x_3ce8_17c7(undefined1 param_1)
{
  f_1315_0020();
  f_12bb_0039();
  f_12f8_002a();
  g_07a6 = 0xff;
  g_8971 = g_8980;
  g_8970 = g_896f;
  g_0430 = 0xa000;
  f_3ce8_1bee(CONCAT11(0x24,param_1));
  if (g_4926 == '\0') {
    f_13ac_003e();
    f_13d5_0089();
  }
  return;
}

