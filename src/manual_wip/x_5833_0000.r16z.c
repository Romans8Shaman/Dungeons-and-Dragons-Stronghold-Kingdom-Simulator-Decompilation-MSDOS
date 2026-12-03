/* sks: ret=dxax near=0 */
/* r16z: zero-terminated heap copy of text resource id. id >= 0x22: a 1-byte buffer
   (f_1337_0043(1)). Else: src = f_1337_0020(g_9390[id]) (load), n = the dword at +5 of the
   resource header g_9390[id] (at least 1), buffer = f_1337_0043(n), f_0000_261e(buffer, src, n)
   (copy). In both cases buffer[n - 1] = 0; returns the buffer. Locals in the original's frame. */
#include "ghidra.h"
extern u8 FAR * __near g_9390[];
extern u32 FN f_1337_0020();
extern u32 FN f_1337_0043();
extern int FN f_0000_261e();
void FAR * FN x_5833_0000(volatile u8 id)
{
  volatile struct { u32 src, n; u8 FAR *dst; u32 cp; } L;
  if (id >= 0x22) {
    L.dst = (u8 FAR*)f_1337_0043(1L);
    L.n = 1;
  } else {
    L.src = f_1337_0020(g_9390[id]);
    L.n = *(volatile u32 FAR*)(g_9390[id] + 5);
    L.cp = L.src;
    if (L.n == 0) L.n++;
    L.dst = (u8 FAR*)f_1337_0043(L.n);
    f_0000_261e(L.dst, L.cp, (u16)L.n);
  }
  L.dst[(u16)L.n - 1] = 0;
  return L.dst;
}
/* PARKED r16z (21:04 ET): failed the first deep run (round rule: park on the first deep failure). See PROGRESS part 41. */
