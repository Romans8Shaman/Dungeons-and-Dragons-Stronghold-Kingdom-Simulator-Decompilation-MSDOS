/* sks: ret=al near=0 */
/* r15: hand-fixed (deep-suspect): selected unit via FAR pointer table s_117a. */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FAR g_909d;
extern int FN f_1356_0034();

u8 FN x_5703_04e5(void)
{
  u8 s = (u8)f_1356_0034();
  u8 v;
  if (s == 0xff) return 0x64;
  v = ((u8 FAR* FAR*)s_117a)[s][0x86];
  if (v >= 9) return 0x64;
  if (g_909d == 1) {
    if (v <= 4) return v * 2 + 0x35;
    return v + 0x39;
  }
  if (g_909d == 2) return v * 2 + 0x35;
  return v * 3 + 0x34;
}
