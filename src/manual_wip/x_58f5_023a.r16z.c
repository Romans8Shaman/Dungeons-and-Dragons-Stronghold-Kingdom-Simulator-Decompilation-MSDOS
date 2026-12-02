/* sks: ret=dxax near=0 */
/* r16z: build palette set k: copy the 0xcf bytes at +0x231 of resource g_92d0 (resolved by
   f_1337_0020) into a local buffer, overwrite its bytes 0xab..0xb6 with the 12 bytes at +0x2ac of
   resource g_90d0, then copy the buffer to +0x231 of resource g_933c (k == 4) or g_92d4[k] and
   return that resource (memcpy = 0000:26d7). Locals as in the original. */
#include "ghidra.h"
extern void FAR * __near g_92d0;
extern void FAR * FAR g_90d0;
extern void FAR * FAR g_933c;
extern void FAR * FAR g_92d4[];
extern u8 FAR * FN f_1337_0020();
extern int FN f_0000_26d7();
u8 FAR * FN x_58f5_023a(u8 k)
{
  volatile struct { u8 buf[0xcf]; u8 pad; u8 FAR *p; } l;
  l.p = f_1337_0020(g_92d0);
  f_0000_26d7((u8 FAR*)l.buf, l.p + 0x231, 0xcf);
  l.p = f_1337_0020(g_90d0);
  f_0000_26d7((u8 FAR*)l.buf + 0xab, l.p + 0x2ac, 0xc);
  if (k == 4) l.p = f_1337_0020(g_933c);
  else l.p = f_1337_0020(g_92d4[k]);
  f_0000_26d7(l.p + 0x231, (u8 FAR*)l.buf, 0xcf);
  return l.p;
}
