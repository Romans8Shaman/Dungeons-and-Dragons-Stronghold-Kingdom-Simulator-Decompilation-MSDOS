/* sks: ret=al near=0 */
/* r16z: find a target record for unit u among the g_8ffe records (0x34 bytes, s_0726): skip
   u if its flag word +0x2b has bit 0; a record qualifies if its side (+0x2f) differs from u's, its
   flags have none of 0xae4, byte +0x24 is 0 and f_2b98_1bf5(its type's byte +0x42, u's stat +0x0f)
   agrees. Then u's flags |= 3, *out = index + 1, f_12f8_002f(0x3b, 0, f_12f8_0048(u)), return 1. */
#include "ghidra.h"
extern char FAR s_0726[];
extern volatile u8 __near g_8ffe;
extern u8 FN f_2b98_1bf5();
extern int FN f_12f8_0048();
extern int FN f_12f8_002f();
#define REC(i) ((u8 FAR*)(s_0726 + (i) * 0x34))
u8 FN x_2b98_1c26(u8 FAR *u, u8 FAR *out)
{
  volatile int i;
  if (*(u16 FAR*)(u + 0x2b) & 1) return 0;
  for (i = 0; (int)g_8ffe > i; i++) {
    if (REC(i)[0x2f] == u[0x2f]) continue;
    if (*(u16 FAR*)(REC(i) + 0x2b) & 0xae4) continue;
    if (REC(i)[0x24] != 0) continue;
    if (!f_2b98_1bf5((*(u8 FAR* FAR*)(REC(i) + 0x1d))[0x42], (*(u8 FAR* FAR*)(u + 0x17))[0xf])) continue;
    *(u16 FAR*)(u + 0x2b) |= 3;
    *out = (u8)i + 1;
    f_12f8_002f(0x3b, 0, f_12f8_0048(u));
    return 1;
  }
  return 0;
}
