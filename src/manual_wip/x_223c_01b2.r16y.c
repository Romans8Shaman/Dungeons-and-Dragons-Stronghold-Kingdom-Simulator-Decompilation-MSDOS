/* sks: ret=dxax near=0 */
/* r16y: draw an image p (loaded first by f_1337_0020 when its first byte is 0; it must then be
   type 1, else error 0x1a via f_12ce_0020) at the screen pointer dst: for each of the word p+7 rows,
   f_12a6_012e(src, dst, word p+5) copies one row and returns the source bytes used; dst advances by
   0x140 (offset only). The address is taken, so DX:AX is reproduced: AX = 0 at the end, DX = the
   last row call's DX, else (no rows) the offset of the pixel data, else (p == NULL) the entry DX. */
#include "ghidra.h"
extern u8 FAR * FN f_1337_0020();
extern void FN f_12ce_0020();
extern u32 FN f_12a6_012e();
u16 get_dx(void);
#pragma aux get_dx = 0x89 0xd0 value [ax] modify exact [ax];
u32 FN x_223c_01b2(u8 FAR *p, u8 FAR *dst)
{
  u16 d = get_dx();
  u8 FAR *src;
  int n;
  if (p == 0) return (u32)d << 16;
  if (*p == 0) p = f_1337_0020(p);
  if (*p != 1) f_12ce_0020(0x1a);
  src = p + 9;
  d = (u16)src;
  n = *(int FAR*)(p + 7);
  while (n-- != 0) {
    u32 r = f_12a6_012e(src, dst, *(u16 FAR*)(p + 5));
    src += (u16)r;
    dst += 0x140;
    d = (u16)(r >> 16);
  }
  return (u32)d << 16;
}
