/* sks: ret=al near=0 */
/* r16w: write a long count n of bytes at far pointer p with handle fd, in chunks of at most
   0xc000 (f_0000_2fa8 = RTL write); p is normalized first by f_12a6_0025 each time (DX:AX). The loop
   runs at least once (n tested at the bottom, as in the original). Returns AL = 0.
   The DOS call inside sees SI and DI, so the C keeps the chunk size in SI, fd in DI and the pointer offset in AX as the
   original does (arguments pushed by one-instruction pragmas). */
#include "ghidra.h"
extern u32 FN f_12a6_0025();
extern void FN f_0000_2fa8(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_8(void);
#pragma aux pop_8 = 0x83 0xc4 0x08 modify exact [sp];
void sidi(u16 s, u16 d, u16 a);
#pragma aux sidi = parm [si] [di] [ax] modify exact [];
u8 FN x_3aff_0721(int fd, u16 po, u16 ps, s32 n)
{
  u16 c;
  u32 q;
  do {
    if (n > 0xbfffL) c = 0xc000; else c = (u16)n;
    q = f_12a6_0025(po, ps);
    po = (u16)q; ps = (u16)(q >> 16);
    push_w(c); push_w(ps); push_w(po); push_w(fd);
    sidi(c, fd, po);
    f_0000_2fa8();
    pop_8();
    po += c;
    n -= c;
  } while (n != 0);
  return 0;
}
