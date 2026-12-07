/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern int FAR g_899f;
extern int FAR g_899d;
extern u8 FAR * FAR g_8a09;
/* Low byte of map cell (x + g_899f, g_899d - y), 3 outside the map.
   The original's bounds checks are flag-driven, not plain compares:
   check 1 is a signed cmp of the WRAPPED sum w=(u16)(x+g_899f) against 0x94,
   check 2 is a jl on the ADD's flags, i.e. it fails iff the TRUE signed sum
   (s16)x + (s16)g_899f is negative.  Same pattern for t = g_899d - y:
   signed cmp of the wrapped difference against 0x3c, then a jge on the SUB's
   flags, i.e. success requires the TRUE signed difference >= 0 (so a true
   difference in [32768,65535] wraps negative yet still succeeds, with the
   imul using the wrapped signed t).  Exit DX/AX leftovers per path:
   fail on x-checks: DX=w, AX=(DGSEG&0xff00)|3.
   fail on y-checks: DX=w, AX=(t_wrapped&0xff00)|3.
   success: DX=(u16)(w<<1), AX=(DGSEG&0xff00)|cell byte. */
u32 FN x_2786_0080(int x, int y)
{
  u16 w = (u16)(x + g_899f);
  u16 hi = DGSEG & 0xff00;
  s32 tsum = (s32)x + (s32)g_899f;
  u16 tw;
  s32 tdiff;
  if ((s16)w >= 0x94 || tsum < 0)
    return ((u32)w << 16) | hi | 3;
  tw = (u16)(g_899d - y);
  tdiff = (s32)g_899d - (s32)y;
  if ((s16)tw >= 0x3c || tdiff < 0)
    return ((u32)w << 16) | (tw & 0xff00) | 3;
  return ((u32)(u16)(w << 1) << 16) | hi |
         *(g_8a09 + (u16)((u16)((s32)(s16)tw * 0x128L) + (u16)(w << 1)));
}
