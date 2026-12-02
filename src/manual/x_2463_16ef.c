/* sks: ret=void near=0 */
/* r16z: allocate the game tables (f_1337_0043): g_8995 (0x2a30 bytes, cleared with
   f_0000_2642), f_2463_1697(), g_8999 = 0xf8, the two map layers g_8a0d / g_8a09 (0x4560 each),
   g_8a05 (0x22b0), the record table g_908e (0x80e8) and g_91e8 (0x6541); then f_2463_17e8() and
   g_90e6 = 0, g_909b = 0, g_9016 = 0xff. */
#include "ghidra.h"
extern void FAR * volatile FAR g_8995;
extern volatile u16 FAR g_8999;
extern void FAR * volatile FAR g_8a0d;
extern void FAR * volatile FAR g_8a09;
extern void FAR * volatile FAR g_8a05;
extern void FAR * volatile FAR g_908e;
extern void FAR * volatile FAR g_91e8;
extern volatile u8 FAR g_90e6;
extern volatile u8 FAR g_909b;
extern volatile u8 FAR g_9016;
extern void FAR * FN f_1337_0043();
extern int FN f_0000_2642();
extern int FN f_2463_1697();
extern int FN f_2463_17e8();
void FN x_2463_16ef(void)
{
  g_8995 = f_1337_0043(0x2a30L);
  f_0000_2642(g_8995, 0x2a30L);
  f_2463_1697();
  g_8999 = 0xf8;
  g_8a0d = f_1337_0043(0x4560L);
  g_8a09 = f_1337_0043(0x4560L);
  g_8a05 = f_1337_0043(0x22b0L);
  g_908e = f_1337_0043(0x80e8L);
  g_91e8 = f_1337_0043(0x6541L);
  f_2463_17e8();
  g_90e6 = 0;
  g_909b = 0;
  g_9016 = 0xff;
}
