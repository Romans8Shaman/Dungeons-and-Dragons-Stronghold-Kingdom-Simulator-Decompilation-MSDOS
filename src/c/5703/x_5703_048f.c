/* sks: ret=ax near=0 */
/* r15: hand-fixed (deep-suspect): selected unit via FAR pointer table s_117a. */
#include "ghidra.h"
extern char FAR s_117a[];
extern u16 FAR g_92ca;
extern u8 FAR g_92cc;
extern int FN f_1356_0034();

u16 FN x_5703_048f(void)
{
  u8 s = (u8)f_1356_0034();
  if (s == 0xff) return 0;
  if (((u8 FAR* FAR*)s_117a)[s][0x86] >= 9) return g_92ca;
  return g_92cc * 0x32 + 0x32;
}
