/* sks: ret=ax near=0 args= */
/* r16z: set player p's level byte +0xa4 (player records: far pointers in table s_117a).
   If byte +0x3f is set: g_91e6/2 + 1; else word +0x45 / 10 + 2, and +2 more when word +0x4f >=
   (u16)(word +0x4d * 3) >> 1; capped at 10 (unsigned byte). Returns it in AL; AH is (p*4)>>8 as
   the original leaves it. The auto C read the players through s_117a. */
#include "ghidra.h"
extern u8 FAR * FAR s_117a[];
extern volatile u8 FAR g_91e6;
u16 FN x_403f_1470(u8 p)
{
  u8 v;
  u8 FAR *r = s_117a[p];
  if (r[0x3f] != 0) {
    v = g_91e6 / 2 + 1;
  } else {
    v = *(u16 FAR*)(s_117a[p] + 0x45) / 10 + 2;
    if (*(u16 FAR*)(s_117a[p] + 0x4f) >= (u16)(*(u16 FAR*)(s_117a[p] + 0x4d) * 3) >> 1) v += 2;
  }
  if (v > 10) v = 10;
  s_117a[p][0xa4] = v;
  return (((u16)p << 2) & 0xff00) | v;
}
