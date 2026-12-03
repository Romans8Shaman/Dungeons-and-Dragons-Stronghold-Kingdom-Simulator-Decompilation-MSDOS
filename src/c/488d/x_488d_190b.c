/* sks: ret=void near=0 args=--plant r0=0-7,d90e6=1-8,!d9097=1-6,!d908e=0-20,!d9090=9000|9100,f900000800=0|1|2|7,f910000800=0|1|3|ff,!d8999=f8-120,!d8995=0-30,!d8997=9200|9300,f920000a00=0|1|3|ff,f930000a00=0|2|7 */
/* r16z: hand over the units of side p (records 0x37 bytes at g_908e) when p is removed.
   Sides: far pointers s_117a[i], +0x39/+0x3b = position, +0x3d = active, +0x3f = ally group. If p
   is in group 0: heir = the active side in group 0 nearest by |dx|+|dy| (strictly smaller wins,
   p itself included); units of p (rec[0x1a] == p) go to the heir. Otherwise: target = the active
   group-0 side nearest by |dx|+2|dy|; units of p get rec[0x1a] = 0xff and their goal rec[8]/[0xa]
   = the target's position. Finally table g_8995 (9-byte entries), entries 0xf8..g_8999-1 owned by
   p (+2) are freed (0xff). Side count DGROUP byte 0x90e6. No calls. */
#include "ghidra.h"
extern u8 FAR * volatile FAR s_117a[];
extern volatile u8 __near g_90e6;
extern u8 FAR * volatile __near g_908e;
extern volatile u16 __near g_9097;
extern u8 FAR * volatile __near g_8995;
extern volatile u16 __near g_8999;
#define S(i) (s_117a[(u8)(i)])
#define SW(i, o) (*(volatile int FAR*)(S(i) + (o)))
#define AB(v) ((u16)((v) < 0 ? -(v) : (v)))
void FN x_488d_190b(volatile u8 p)
{
  volatile struct { u16 d8, d6; u8 b4, b3; u16 k; } L;
  u16 i; u8 c; u16 d;
  L.d6 = 0xffff; L.d8 = 0xffff; L.b3 = 0xff; L.b4 = 0xff;
  if (S(p)[0x3f] == 0) {
    for (c = 0; c < g_90e6; c++) {
      if (S(c)[0x3d] == 0 || S(c)[0x3f] != S(p)[0x3f]) continue;
      d = AB(SW(c, 0x39) - SW(p, 0x39)) + AB(SW(c, 0x3b) - SW(p, 0x3b));
      if (d < L.d6) { L.d6 = d; L.b3 = c; }
    }
  } else {
    for (c = 0; c < g_90e6; c++) {
      if (S(c)[0x3d] == 0 || S(c)[0x3f] != 0) continue;
      d = AB(SW(c, 0x39) - SW(p, 0x39)) + AB(SW(c, 0x3b) - SW(p, 0x3b)) * 2;
      if (d < L.d8) { L.d8 = d; L.b4 = c; }
    }
  }
  for (i = 0; i < g_9097; i++) {
    u8 FAR *r = g_908e + i * 0x37;
    if (r[0x1a] != p) continue;
    r[0x1a] = L.b3;
    if (L.b4 != 0xff) {
      *(volatile int FAR*)(r + 8) = SW(L.b4, 0x39);
      *(volatile int FAR*)(r + 0xa) = SW(L.b4, 0x3b);
    }
  }
  for (L.k = 0xf8; L.k < g_8999; L.k++)
    if (g_8995[L.k * 9 + 2] == p) g_8995[L.k * 9 + 2] = 0xff;
}
