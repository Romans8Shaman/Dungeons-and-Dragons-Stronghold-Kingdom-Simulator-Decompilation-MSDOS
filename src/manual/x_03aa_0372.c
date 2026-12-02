/* sks: ret=void near=0 args=--plant r0=0-7,r1=0-3,r2=0|1,d8b8c=0-3,d8b8a=0-3,d78e0=0|1,d04de=0|1|2 */
/* r16z: mouse handler (x, y, buttons): button 2 only records the position (g_938c/g_938e
   = g_8b8a/g_8b8c, g_78e2 = 1). Else, unless busy (g_78e1), move the cursor: position
   g_8b8c = x/2, g_8b8a = y clamped to 0..0x13f / 0..0xc7; shape = f_03aa_0165(); when the cursor
   is shown (g_78e0) and neither position nor shape changed, done. Else g_04b8 = 1; if shown,
   restore the background under the old cursor (f_03aa_02ec(a000, s_124a, x0, y0), hot spot
   g_04ce/g_04d6[shape], clamped at 0); g_04de = shape; save the background at the new place
   (f_03aa_0266) and draw the cursor g_8b8e[shape] there (f_03aa_02ec); g_78e0 = 1.
   Register mirror: the corner in SI/DI as in the original; locals in its frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 __near g_938c;
extern volatile u16 __near g_938e;
extern volatile u8 __near g_78e0;
extern volatile u8 __near g_78e1;
extern volatile u8 __near g_78e2;
extern volatile s16 __near g_8b8a;
extern volatile s16 __near g_8b8c;
extern volatile u16 __near g_04b8;
extern volatile u16 __near g_04de;
extern volatile s16 FAR g_04ce[];
extern volatile s16 FAR g_04d6[];
extern void FAR * volatile FAR g_8b8e[];
extern char FAR s_124a[];
extern u8 FN f_03aa_0165();
extern int FN f_03aa_0266();
extern int FN f_03aa_02ec();
void FN x_03aa_0372(volatile s16 x, volatile s16 y, volatile u8 btn)
{
  volatile struct { s16 oy, ox; u8 pad, sh; } L;
  rm_save_sidi();
  if (btn & 2) {
    g_938e = g_8b8c;
    g_938c = g_8b8a;
    g_78e2 = 1;
    goto out;
  }
  if (g_78e1 != 0) goto out;
  g_78e1 = 1;
  L.ox = g_8b8c;
  L.oy = g_8b8a;
  g_8b8c = x >> 1;
  g_8b8a = y;
  if (g_8b8c < 0) g_8b8c = 0;
  if (g_8b8c > 0x13f) g_8b8c = 0x13f;
  if (g_8b8a < 0) g_8b8a = 0;
  if (g_8b8a > 0xc7) g_8b8a = 0xc7;
  L.sh = f_03aa_0165();
  if (g_78e0 != 0 && g_8b8c == L.ox && g_8b8a == L.oy && L.sh == g_04de) {
    g_78e1 = 0;
    goto out;
  }
  g_04b8 = 1;
  if (g_78e0 != 0) {
    rm_set_si(L.ox - g_04ce[g_04de]);
    rm_set_di(L.oy - g_04d6[g_04de]);
    if ((s16)rm_get_si() < 0) rm_set_si(0);
    if ((s16)rm_get_di() < 0) rm_set_di(0);
    f_03aa_02ec(0xa000, (char FAR*)s_124a, rm_get_si(), rm_get_di());
  }
  g_04de = L.sh;
  rm_set_si(g_8b8c - g_04ce[g_04de]);
  rm_set_di(g_8b8a - g_04d6[g_04de]);
  if ((s16)rm_get_si() < 0) rm_set_si(0);
  if ((s16)rm_get_di() < 0) rm_set_di(0);
  f_03aa_0266(0xa000, rm_get_si(), rm_get_di());
  f_03aa_02ec(0xa000, g_8b8e[g_04de], rm_get_si(), rm_get_di());
  g_78e0 = 1;
  g_78e1 = 0;
out:
  rm_rest_sidi();
}
