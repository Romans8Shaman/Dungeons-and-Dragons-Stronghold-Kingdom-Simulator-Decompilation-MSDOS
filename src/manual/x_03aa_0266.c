/* sks: ret=void near=0 args= */
/* r16z: blit the 17x17 cursor image (s_124a:0, 17 bytes per row) to (x, y) in the 320x200
   buffer at seg:0, clipped at the right and bottom edges; one f_0000_261e (movedata-style:
   src far, dst far, length) per row. The auto C took the image as a DS offset. */
#include "ghidra.h"
extern char FAR s_124a[];
extern int FN f_0000_261e();
void FN x_03aa_0266(u16 seg, int x, int y)
{
  u16 base = y * 0x140 + x;
  u16 w = 0x13f - x + 1, h = 0xc7 - y + 1, r;
  u16 so = 0, d = 0;
  if (w > 0x11) w = 0x11;
  if (h > 0x11) h = 0x11;
  for (r = 0; r < h; r++) {
    f_0000_261e((char FAR*)s_124a + so, (char FAR*)MK_FP(seg, base + d), w);
    d += 0x140;
    so += 0x11;
  }
}
