/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern int FAR g_899f;
extern int FAR g_899d;
extern u8 FAR * FAR g_8a09;
/* low byte of map cell (x + g_899f, g_899d - y), 3 outside the map.
   DX/AH carry the same leftover values as the original (some callers read them). */
u32 FN x_2786_0080(int x, int y)
{
  int cx = x + g_899f, t;
  u16 hi = DGSEG & 0xff00;
  if (cx >= 0x94 || cx < 0) return ((u32)(u16)cx << 16) | hi | 3;
  t = g_899d - y;
  if (t >= 0x3c || t < 0) return ((u32)(u16)cx << 16) | ((u16)t & 0xff00) | 3;
  return ((u32)(u16)(cx << 1) << 16) | hi | *(g_8a09 + t * 0x128 + (u16)(cx << 1));
}
