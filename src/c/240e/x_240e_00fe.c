/* sks: ret=void near=0 */
/* r16z: draw the 16x16 (0x11-byte rows) sprite s_124a at (x, y), clipped to the rectangle
   r = {x0, y0, x1, y1, video segment} (unsigned clip, signed empty test): row by row
   f_0000_261e(s_124a + src, r[4]:(y*0x140 + x), w) with w, h clamped to 0x11.
   Register mirror: source index in SI and row counter in DI as in the original; locals one
   struct in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_124a[];
extern int FN f_0000_261e();
void add_si11(void);
#pragma aux add_si11 = 0x83 0xc6 0x11 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
void FN x_240e_00fe(volatile u16 x, volatile u16 y, u16 FAR * volatile r)
{
  volatile struct { u16 doff, dseg, h, w, y1, x1, y0, x0; } L;
  rm_save_sidi();
  if (r[0] < x) L.x0 = x; else L.x0 = r[0];
  if (r[1] < y) L.y0 = y; else L.y0 = r[1];
  if (r[2] > x + 0x10) L.x1 = x + 0x10; else L.x1 = r[2];
  if (r[3] > y + 0x10) L.y1 = y + 0x10; else L.y1 = r[3];
  if ((int)L.x0 <= (int)L.x1 && (int)L.y0 <= (int)L.y1) {
    L.doff = L.y0 * 0x140 + L.x0;
    L.dseg = r[4];
    rm_set_si((L.y0 - y) * 0x11 + L.x0 - x);
    L.w = L.x1 - L.x0 + 1;
    L.h = L.y1 - L.y0 + 1;
    if (L.w > 0x11) L.w = 0x11;
    if (L.h > 0x11) L.h = 0x11;
    for (rm_set_di(0); rm_get_di() < L.h; inc_di()) {
      f_0000_261e((char FAR*)s_124a + rm_get_si(), MK_FP(L.dseg, L.doff), L.w);
      L.doff += 0x140;
      add_si11();
    }
  }
  rm_rest_sidi();
}
