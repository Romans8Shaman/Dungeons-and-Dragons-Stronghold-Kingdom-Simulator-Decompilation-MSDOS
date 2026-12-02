/* sks: ret=void near=0 args=--plant r1=fe|0|1|2,r0=ff|0|1|2|3|4|5|6|7 */
/* r16z: show the minimap with filter (lvl, side) and print its caption: g_4b6d = lvl,
   g_4b6e = side for the redraw (f_13ac_003e first when g_26a8 is set; f_130c_0020 with the image
   pointer g_899d temporarily replaced by g_90d8), then both back to 0xff. Caption into a local
   buffer via sprintf f_1337_007a and shown by f_12c4_003e: lvl 0xfe -> "<5538>" with the side's
   name s_117a[side] and f_1363_003e(side), or the fixed text at 5564 for side 0xff; otherwise
   "<557d>" with `name` too, or "<55b0>" with only `name` for side 0xff. The byte arguments go out
   as words whose high byte is DGROUP's high byte (the original's leftover AH). Locals in the
   original's frame layout (buffer -0x104, saved pointer -4). */
#include "ghidra.h"
extern volatile u8 __near g_4b6d;
extern volatile u8 __near g_4b6e;
extern volatile u8 FAR g_26a8;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern volatile u16 __near g_90d8;
extern volatile u16 __near g_90da;
extern void FAR * volatile FAR s_117a[];
extern char __near g_5538[];
extern char __near g_5564[];
extern char __near g_557d[];
extern char __near g_55b0[];
extern int FN f_13ac_003e();
extern int FN f_130c_0020();
extern void FAR * FN f_1363_003e();
extern char FAR * FN f_1337_007a();
extern int FN f_12c4_003e();
#define AHW(b) ((u16)(((u16)((u32)(void FAR*)&g_899d >> 16) & 0xff00) | (b)))
void FN x_3ce8_330c(volatile u8 side, volatile u16 lvl, char FAR * volatile name)
{
  volatile struct { char buf[0x100]; u16 lo, hi; } L;
  g_4b6d = (u8)lvl;
  g_4b6e = side;
  if (g_26a8 != 0) f_13ac_003e();
  L.hi = g_899f;
  L.lo = g_899d;
  g_899f = g_90da;
  g_899d = g_90d8;
  f_130c_0020();
  g_899f = L.hi;
  g_899d = L.lo;
  g_4b6d = 0xff;
  g_4b6e = 0xff;
  if (lvl == 0xfe) {
    if (side != 0xff)
      f_12c4_003e(f_1337_007a((char FAR*)L.buf, (char FAR*)g_5538, s_117a[side], f_1363_003e(AHW(side))));
    else
      f_12c4_003e((char FAR*)g_5564);
  } else {
    if (side != 0xff)
      f_12c4_003e(f_1337_007a((char FAR*)L.buf, (char FAR*)g_557d, name, s_117a[side], f_1363_003e(AHW(side))));
    else
      f_12c4_003e(f_1337_007a((char FAR*)L.buf, (char FAR*)g_55b0, name));
  }
}
