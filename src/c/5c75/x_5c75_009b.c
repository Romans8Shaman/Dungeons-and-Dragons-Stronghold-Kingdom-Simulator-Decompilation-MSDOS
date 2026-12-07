/* sks: ret=al near=0 */
/* r16z: wait until a key or until the timer reaches a. The timer far pointer *g_015b is
   saved at g_898a/g_898c; g_8baf = 0; if g_78e1, hide the cursor f_12de_0025(&g_044a) and remember
   it; drain keys (f_12bb_0034 until 0); then loop: when *g_015b changed from g_8986/g_8988 store it
   and call f_12bb_003e; k = f_12bb_0034(), stop on a key; else stop when
   f_1315_0034(g_898a, g_898c) >= a. Show the cursor again (f_12de_0020) and return k.
   Register mirror: at the f_12de_0025 call the original has AX = DGROUP segment and
   DX = the timer low word (its last loads before the call); Watcom instead leaves
   AX = the low word and DX = a segment temp, and the cursor callee's mouse ints see it
   (first default diff was DX = 0x2410 vs 0 at the first int 33h). The same
   AX/DX pair (segment, low word) holds at the first drain call on the no-cursor path.
   set_ax_dx loads both with no code of its own; no SI/DI is used anywhere (wdis-checked),
   since the callees' ints also see SI. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR * FAR g_015b;
extern char FAR g_044a[];
extern volatile u8 FAR g_78e1;
extern volatile u8 FAR g_8baf;
extern volatile u16 FAR g_8986;
extern volatile u16 FAR g_8988;
extern volatile u16 FAR g_898a;
extern volatile u16 FAR g_898c;
extern int FN f_12bb_003e();
extern int FN f_12bb_0034();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern u32 FN f_1315_0034();
/* load AX and DX together, no code of its own */
void set_ax_dx(u16 axv, u16 dxv);
#pragma aux set_ax_dx = parm [ax] [dx] modify exact [];
u8 FN x_5c75_009b(volatile u8 a)
{
  volatile struct { u8 k; u8 had; } L;
  u16 lo;
  { u16 hi = g_015b[1]; lo = g_015b[0]; g_898c = hi; g_898a = lo; }
  g_8baf = 0;
  if (g_78e1 != 0) { set_ax_dx(DGSEG, lo); f_12de_0025((char FAR*)g_044a); L.had = 1; }
  else { L.had = 0; set_ax_dx(DGSEG, lo); }   /* the original still has AX = segment, DX = low word */
  while ((u8)f_12bb_0034() != 0) ;
  do {
    lo = g_015b[0];
    if (g_015b[1] != g_8988 || lo != g_8986) {
      g_8988 = g_015b[1];
      g_8986 = g_015b[0];
      f_12bb_003e();
    } else rm_set_dx(lo);
    L.k = (u8)f_12bb_0034();
    if (L.k != 0) break;
  } while (f_1315_0034(g_898a, g_898c) < (u32)a);
  if (L.had != 0) f_12de_0020((char FAR*)g_044a);
  return L.k;
}
