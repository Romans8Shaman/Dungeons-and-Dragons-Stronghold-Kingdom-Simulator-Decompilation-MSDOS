/* sks: ret=al near=0 */
/* r15: hand-fixed (deep-suspect). Index of the first unit (far pointer table s_117a,
   g_90e6 units) whose byte +0x86 is set, else 0xff. */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FAR g_90e6;

u8 FN x_3ce8_1b1d(void)
{
  u8 i;
  for (i = 0; i < g_90e6; i++)
    if (((u8 FAR* FAR*)s_117a)[i][0x86] != 0) return i;
  return 0xff;
}
