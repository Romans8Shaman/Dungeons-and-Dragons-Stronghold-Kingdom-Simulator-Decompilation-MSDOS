/* sks: ret=al near=0 */
/* r16z: wait until a key or until the timer f_1315_0034(g_898a[0], g_898a[1]) reaches t: g_8baf = 0;
   if g_78e1, f_12de_0025(&g_044a) (and f_12de_0020 at the end); g_043a is cleared and restored;
   pending keys are drained (f_12bb_0034 until 0); then loop: when the far pointer *g_015b
   changed from g_8986/g_8988, store it and f_12bb_0020(); key = f_12bb_0034(), stop on a key.
   Returns the key byte. Locals as one struct in the original's frame layout; DX at the key test as the original. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR * FAR g_015b;
extern volatile u8 FAR g_043a;
extern char FAR g_044a[];
extern volatile u8 FAR g_78e1;
extern volatile u8 FAR g_8baf;
extern volatile u16 __near g_8986;
extern volatile u16 __near g_8988;
extern volatile u16 __near g_898a[2];
extern int FN f_12bb_0020();
extern int FN f_12bb_0034();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern u32 FN f_1315_0034();
u8 FN x_20bf_072b(volatile u32 t)
{
  volatile struct { u8 pad; u8 k; u8 had; u8 save; } L;
  u16 lo;
  g_8baf = 0;
  if (g_78e1 != 0) { f_12de_0025((char FAR*)g_044a); L.had = 1; }
  else L.had = 0;
  L.save = g_043a;
  g_043a = 0;
  while ((u8)f_12bb_0034() != 0) ;
  do {
    lo = g_015b[0];
    if (g_015b[1] != g_8988 || lo != g_8986) {
      g_8988 = g_015b[1];
      g_8986 = g_015b[0];
      f_12bb_0020();
    } else rm_set_dx(lo);   /* the original leaves the pointer's offset in DX */
    L.k = (u8)f_12bb_0034();
    if (L.k != 0) break;
  } while (f_1315_0034(g_898a[0], g_898a[1]) < t);
  if (L.had != 0) f_12de_0020((char FAR*)g_044a);
  g_043a = L.save;
  return L.k;
}
