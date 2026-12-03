/* sks: ret=al near=0 */
/* r16z: pick a random item kind for slot a (a < 4; a == 4 -> 0x29). Locals: copies of the
   4-byte rows at DGROUP 0x5dec (low limits) and 0x5df0 (high limits). Repeat k = f_1337_005c(0x2a)
   (random) until k != 0x29, the s_095d record k (stride 0x95) has byte 0x26d6 set, and
   lo[a] <= its byte 0x2729 <= hi[a]; return k. As in the original, the byte before k is set from
   k's old value on each try ([bp-0xa], never read). */
#include "ghidra.h"
extern char FAR s_095d[];
extern volatile u8 __near g_5dec[4];
extern volatile u8 __near g_5df0[4];
extern u8 FN f_1337_005c();
/* byte at SS:off (the original indexes its frame through BX with an SS override; a >= 4 reads past
   the row into the frame, as there) */
u8 ss_rd(u16 off);
#pragma aux ss_rd = 0x36 0x8a 0x07 parm [bx] value [al] modify exact [al];
u8 FN x_50b7_025d(u8 a)
{
  volatile struct { u16 o; u8 prev, k; u8 hi[4]; u8 lo[4]; } L;   /* o: extra local below the original frame (keeps SI free) */
  *(volatile u16*)&L.lo[2] = *(volatile u16 __near*)&g_5dec[2];
  *(volatile u16*)&L.lo[0] = *(volatile u16 __near*)&g_5dec[0];
  *(volatile u16*)&L.hi[2] = *(volatile u16 __near*)&g_5df0[2];
  *(volatile u16*)&L.hi[0] = *(volatile u16 __near*)&g_5df0[0];
  if (a == 4) return 0x29;
  for (;;) {
    L.prev = L.k;
    L.k = f_1337_005c(0x2a);
    if (L.k == 0x29) continue;
    L.o = (u16)(L.k * 0x95);
    if (s_095d[L.o + 0x26d6] == 0) continue;
    if (ss_rd((u16)(void __near*)L.lo + a) > (u8)s_095d[L.o + 0x2729]) continue;
    if (ss_rd((u16)(void __near*)L.hi + a) < (u8)s_095d[L.o + 0x2729]) continue;
    return L.k;
  }
}
