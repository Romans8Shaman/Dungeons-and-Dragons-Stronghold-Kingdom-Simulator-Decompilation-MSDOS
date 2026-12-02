/* sks: ret=al near=0 */
/* r16: error check: kind 4 with v in [g_9264, g_9262) is fine (0). Otherwise reports v with
   the message at DGROUP:61b1 (f_0000_2747), bracketed by f_12a6_0057, and returns 1. */
#include "ghidra.h"
/* Borland keeps v in SI and the DOS calls in the callees see SI: load it there too. */
void si_from_arg(void);
#pragma aux si_from_arg = 0x8b 0x76 0x08 modify exact [si];
extern uint FAR g_9264;
extern uint FAR g_9262;
extern void FN f_12a6_0057();
extern void FN f_0000_2747();
u8 FN x_5236_0000(int kind, uint v)
{
  si_from_arg();
  if (kind == 4 && v >= g_9264 && v < g_9262) return 0;
  f_12a6_0057();
  f_0000_2747(MK_DG(0x61b1), v);
  f_12a6_0057();
  return 1;
}
