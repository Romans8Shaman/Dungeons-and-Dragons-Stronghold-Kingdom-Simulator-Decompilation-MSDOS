/* sks: ret=al near=0 */
/* r16z: wait for a key while the mouse/input loop runs. DGROUP 0x8baf = 0. If
   f_12f8_0043() reports nothing: save the timer dword (*g_015b) at 0x898a, f_20bf_072b(a) (as a
   long) and return 0. Else: if DGROUP 0x78e1, hide the cursor (f_12de_0025(0x1410:0x44a)) and
   remember it; flush keys (f_12bb_0034 until 0); then while f_12f8_0043(): when the timer moved
   since 0x8986, store it there and call f_12bb_0020; k = f_12bb_0034(); stop on k != 0. Show the
   cursor again if hidden (f_12de_0020) and return k (as the original, k is left unset when the
   loop ends at once). */
#include "ghidra.h"
extern volatile u8 __near g_8baf, g_78e1;
extern volatile u16 FAR * __near g_015b;
extern volatile u16 __near g_898a, g_898c, g_8986, g_8988;
extern u8 FN f_12f8_0043();
extern int FN f_20bf_072b();
extern int FN f_12de_0025();
extern int FN f_12de_0020();
extern u8 FN f_12bb_0034();
extern int FN f_12bb_0020();
#define MASK ((void FAR*)MK_FP(DGSEG, 0x44a))
u8 FN x_20bf_080b(volatile u8 a)
{
  volatile struct { u8 had, k; } L;
  g_8baf = 0;
  if (f_12f8_0043() == 0) {
    { volatile u16 FAR *t = g_015b; u16 hi = t[1], lo = t[0]; g_898c = hi; g_898a = lo; }
    f_20bf_072b((long)a);
    return 0;
  }
  if (g_78e1 != 0) { f_12de_0025(MASK); L.had = 1; }
  else L.had = 0;
  while (f_12bb_0034() != 0) ;
  while (f_12f8_0043() != 0) {
    volatile u16 FAR *t = g_015b;
    if (t[1] != g_8988 || t[0] != g_8986) {
      t = g_015b; { u16 hi = t[1], lo = t[0]; g_8988 = hi; g_8986 = lo; }
      f_12bb_0020();
    }
    L.k = f_12bb_0034();
    if (L.k != 0) break;
  }
  if (L.had != 0) f_12de_0020(MASK);
  return L.k;
}
