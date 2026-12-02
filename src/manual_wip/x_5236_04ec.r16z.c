/* sks: ret=dxax near=0 args=--plant d9264=8000,d9262=80f0,a80000=10,a80002=0-1,a80100=20,a80102=0-1,a80300=40,a80302=0-1,a80700=80,a80702=0-1,r0=1-7f0,r1=0 */
/* r16z: far-heap allocate n bytes (paragraph blocks). need = (n + 0x13) >> 4 paragraphs
   (long shift through the runtime helper 0000:0a93). Walk the blocks (f_5236_0121(prev) -> next
   segment, 0 at the end) and take the LAST free one (owner word +2 == 0) whose size (+0) >= need.
   If it is bigger, it is split: the lower part keeps size - need and the new block is its top
   need paragraphs, linked to the old block; else it inherits word +8. The block's size and link
   (+2) are set, f_5236_01b9(block) is called, the low-water mark g_9266 updated, and seg:4 is
   returned (0:0 if none). */
#include "ghidra.h"
extern volatile u16 __near g_9266;
extern u16 FN f_5236_0121();
extern int FN f_5236_01b9();
#pragma aux LSHR "*" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx es];
#pragma aux (LSHR) f_0000_0a93;
extern long __far f_0000_0a93(long, u16);
#define W(s, o) (*(u16 volatile FAR*)MK_FP((s), (o)))
void FAR * FN x_5236_04ec(u32 n)
{
  u16 need = (u16)f_0000_0a93((long)n + 0x13, 4);
  u16 s = 0, best = 0, size, link;
  for (;;) {
    s = f_5236_0121(s);
    if (s == 0) break;
    if (W(s, 2) != 0) continue;
    if (need > W(s, 0)) continue;
    best = s;
  }
  if (best == 0) return 0;
  size = W(best, 0);
  link = W(best, 8);
  if (need < size) {
    W(best, 0) = size - need;
    link = best;
    best += size - need;
  }
  W(best, 0) = need;
  W(best, 2) = link;
  f_5236_01b9(best);
  if (best < g_9266) g_9266 = best;
  return MK_FP(best, 4);
}
