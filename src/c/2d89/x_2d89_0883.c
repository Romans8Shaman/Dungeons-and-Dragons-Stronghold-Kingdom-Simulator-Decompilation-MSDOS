/* sks: ret=void near=0 */
#include "ghidra.h"
/* draw edge marks (colour 0xfd) around a 2x3 cell at (x,y) of a 320-wide surface */
void FN x_2d89_0883(u16 x, u16 y, u8 c, u8 d, u16 seg)
{
  u8 FAR *p = (u8 FAR*)MK_FP(seg, x + y * 0x140);
  if (c & 1) { p[0x140] = 0xfd; p[0x141] = 0xfd; }
  if (c & 2) { p[0] = 0xfd; p[0x140] = 0xfd; }
  if (d & 2) {
    p[0x280] = 0xfd;
    if (d & 1) p[0x281] = 0xfd;
  }
}
