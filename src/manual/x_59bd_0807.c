/* sks: ret=al near=0 */
/* r16z: splash damage from unit n (records of 0x34 bytes at s_0726): when bit 2 of word 0x3e
   of n's type (far pointer at +0x1d) is set, every other unit i < DGROUP byte 0x8ffe whose word 0
   (position) is within 0x31 of n's gets damage d = f_1356_0057(6, 6) (low byte), halved when
   f_1389_003e(&unit i, 1) holds, applied with f_59bd_1c74(&unit n, &unit i, d). AL as the original
   leaves it: the count byte after the loop, or the low byte of n*0x34 on the early exit. */
#include "ghidra.h"
extern char FAR s_0726[];
extern u16 FN f_1356_0057();
extern u8 FN f_1389_003e();
extern void FN f_59bd_1c74();
#define U(i) ((u8 FAR*)(s_0726 + (u16)((i) * 0x34)))
u8 FN x_59bd_0807(int n)
{
  u8 FAR * volatile p;
  int i, d;
  p = U(n);
  if (!(*(u16 FAR*)((*(u8 FAR* FAR*)(p + 0x1d)) + 0x3e) & 4)) return (u8)(n * 0x34);
  for (i = 0; i < (int)*(u8 FAR*)MK_DG(0x8ffe); i++) {
    if (i == n) continue;
    d = (int)(*(u16 FAR*)p - *(u16 FAR*)U(i));
    if (d < 0) d = -d;
    if (d >= 0x32) continue;
    d = (u8)f_1356_0057(6, 6);
    if (f_1389_003e(U(i), 1)) d >>= 1;
    f_59bd_1c74(p, U(i), d);
  }
  return *(u8 FAR*)MK_DG(0x8ffe);
}
