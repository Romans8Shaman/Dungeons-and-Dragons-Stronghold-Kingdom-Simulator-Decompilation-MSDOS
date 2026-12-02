/* sks: ret=void near=0 */
/* r16q: map-view clip check; redraws the frame via f_03aa_02ec when the rect at param
   (word +8 == 0xa000) lies inside the view. The r7 C compared against u16 globals, which made the
   bounds checks unsigned; the original uses signed jge/jg (found by hand-reading, confirmed with
   difftest --deep --plant p8=a000,d0432=1). The 3rd argument is the
   segment value 124a (relocated), not a far pointer: the r7 C pushed one word too many. */
#include "ghidra.h"
extern volatile u16 FAR g_0432;
extern volatile u16 FAR g_04b8;
extern volatile int FAR g_04de;
extern char FAR s_124a[];
extern volatile s8 FAR g_78e0;
extern volatile s8 FAR g_78e1;
extern volatile int FAR g_8b8a;
extern volatile int FAR g_8b8c;
extern int FN f_03aa_02ec();
#define TW(o) (*((volatile int FAR*)MK_DG(g_04de * 2 + (o))))
void FN x_240e_0000(int FAR *p)
{
  int x, y;
  if (g_0432 == 0) return;
  if (p[4] != (int)0xa000) return;
  g_78e1 = 1;
  if (g_8b8c + TW(0x4be) - TW(0x4ce) < p[0]) return;
  if (g_8b8a + TW(0x4c6) - TW(0x4d6) < p[1]) return;
  if (g_8b8c - TW(0x4ce) > p[2]) return;
  if (g_8b8a - TW(0x4d6) > p[3]) return;
  g_04b8 = 0;
  if (g_78e0 == 0) return;
  x = g_8b8c - TW(0x4ce);
  y = g_8b8a - TW(0x4d6);
  if (x < 0) x = 0;
  if (y < 0) y = 0;
  f_03aa_02ec(0xa000, 0, (u16)((u32)(void FAR*)s_124a >> 16), x, y);
  g_78e0 = 0;
}
