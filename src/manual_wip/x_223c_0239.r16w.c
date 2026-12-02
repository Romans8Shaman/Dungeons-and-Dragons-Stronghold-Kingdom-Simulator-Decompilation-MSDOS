/* sks: ret=dxax near=0 */
/* r16w: draw a stored bitmap. If mode == 0, f_223c_01b2(p, dst). Else, for a non-null record p
   (rows at p+9, row count word +7, row width word +5), copy each row with f_12a6_0110(src, dst, w),
   advancing src by the returned length and dst by 0x140 (one screen line). DX:AX as in the original:
   the last callee's result, or (seg of p+9 area) DX = off+9, AX = seg when there are no rows, or
   AX = 0 with the caller's DX for a null p. */
#include "ghidra.h"
extern u32 FN f_223c_01b2();
extern u32 FN f_12a6_0110();
u32 get_dxax(void);
#pragma aux get_dxax = value [dx ax] modify exact [];
u32 FN x_223c_0239(u16 po, u16 ps, u16 dst, u16 dseg, int mode)
{
  u32 e = get_dxax();
  u16 n, so;
  u32 r;
  if ((u8)mode == 0) return f_223c_01b2(po, ps, dst, dseg);
  if ((po | ps) == 0) return e & 0xffff0000UL;
  so = po + 9;
  n = *(u16 FAR*)MK_FP(ps, po + 7);
  r = ((u32)so << 16) | ps;
  for (; n != 0; n--) {
    r = f_12a6_0110(so, ps, dst, dseg, *(u16 FAR*)MK_FP(ps, po + 5));
    so += (u16)r;
    dst += 0x140;
  }
  return r;
}
