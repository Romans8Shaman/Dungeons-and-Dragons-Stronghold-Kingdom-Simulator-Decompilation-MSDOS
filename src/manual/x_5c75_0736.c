/* sks: ret=al near=0 args=--budget 2000000 */
/* r16w: move the 0xf0 bytes at p+0xf0 to p+0x210 (f_0000_26d7 = RTL memmove), then shift
   every VGA pixel (A000:0000..F9FF) with colour 0x50..0x9f up by 0x60. AL = the last pixel byte
   read (before any change). Needs a larger budget: the original's 64000-pixel loop. */
#include "ghidra.h"
extern void FN f_0000_26d7();
u8 FN x_5c75_0736(u16 po, u16 ps)
{
  u8 FAR *v = (u8 FAR*)MK_FP(0xa000, 0);
  u16 i;
  u8 c = 0;
  f_0000_26d7(MK_FP(ps, po + 0x210), MK_FP(ps, po + 0xf0), 0xf0);
  for (i = 0; i < 0xfa00; i++) {
    c = v[i];
    if (c >= 0x50 && c <= 0x9f) v[i] = c + 0x60;
  }
  return c;
}
