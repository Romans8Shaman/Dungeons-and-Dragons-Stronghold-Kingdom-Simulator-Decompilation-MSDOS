/* sks: ret=al near=0 */
/* r16z: 1 when word p[1] > 0x14 and byte p+0x25 != 1, or word p[0] (signed) is outside
   0..0xd2; else f_1408_002a(p). The original compares memory directly, so the callee sees the
   caller's AX: kept here around the tests; only AL is set on the early-out path. */
#include "ghidra.h"
extern u8 FN f_1408_002a();
void set_al(u8 v);
#pragma aux set_al = parm [al] modify exact [];
u8 rd_al(void);
#pragma aux rd_al = value [al] modify exact [];
void push_ax(void);
#pragma aux push_ax = 0x50 modify exact [sp];
void pop_ax(void);
#pragma aux pop_ax = 0x58 modify exact [ax sp];
u8 FN x_2b98_0079(int FAR *p)
{
  push_ax();
  if ((p[1] > 0x14 && ((u8 FAR*)p)[0x25] != 1) || p[0] > 0xd2 || p[0] < 0) {
    pop_ax(); set_al(1); goto out;
  }
  pop_ax();
  f_1408_002a(p);
out:
  return rd_al();
}
