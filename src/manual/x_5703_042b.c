/* sks: ret=void near=0 */
/* r16u: rewritten from the disassembly. The r7 C read the unit pointer table at segment 0
   instead of s_117a (deep test caught it). f_5703_030a(); k = current unit (f_1356_0034, 0xff = none);
   if unit k's byte 0x86 < 9 and f_1356_003e() >= (u8)f_5703_04e5() and f_5703_048f() <= g_92ca,
   then g_92cc++ when f_5703_004d(1) is true. */
#include "ghidra.h"
extern char FAR s_117a[];
extern u16 FAR g_92ca;
extern u8 FAR g_92cc;
extern void FN f_5703_030a();
extern u8 FN f_1356_0034();
extern u16 FN f_1356_003e();
extern u8 FN f_5703_04e5();
extern u16 FN f_5703_048f();
extern u8 FN f_5703_004d();
void FN x_5703_042b(void)
{
  u8 k;
  u16 v;
  f_5703_030a();
  k = f_1356_0034();
  if (k == 0xff) return;
  if ((((u8 FAR* FAR*)s_117a)[k])[0x86] >= 9) return;
  v = f_1356_003e();
  if (v < (u16)f_5703_04e5()) return;
  v = f_5703_048f();
  if (v > g_92ca) return;
  if (f_5703_004d(1)) g_92cc++;
}
