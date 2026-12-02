/* sks: ret=void near=0 */
/* r16z: fill the span of object o in the 0x69-wide occupancy rows of s_0726 with v:
   a = *(o+0x13) (far table), b = a[o[0x12]]; row = clamp(word o+2 >> 1, 0, 7); half width
   w = word b+0x17: from = (word o+0 - w) >> 1, to = (o+0 + w) >> 1, both clamped to 0..0x68;
   f_0000_2666(s_0726 + row*0x69 + from + base, v, to - from + 1) for the bases 0x8fa, 0x963 when
   o[0x11] == 0, else 0x4e0, 0x549, 0x5b2.
   Register mirror: row in DI and from in SI as in the original; locals one struct in the
   original's frame layout (b -0a, a -06, to -02). */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern int FN f_0000_2666();
/* L.b = a[o[0x12]], read as the original does (word by word, no SI) */
void ld_b(void);
#pragma aux ld_b = 0xc4 0x5e 0x08 0x26 0x8a 0x47 0x12 0xb4 0x00 0xc1 0xe0 0x02 0xc4 0x5e 0xfa \
  0x03 0xd8 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 0x89 0x46 0xf8 0x89 0x56 0xf6 modify exact [ax bx dx es];
#define WO(k) (*(volatile s16 FAR*)(o + (k)))
#define FILL(base) f_0000_2666((char FAR*)s_0726 + rm_get_di() * 0x69 + rm_get_si() + (base), v, L.to - rm_get_si() + 1)
void FN x_73f0_1753(volatile u8 v, u8 FAR * volatile o)
{
  volatile struct { u8 FAR *b; u8 FAR *a; s16 to; } L;
  rm_save_sidi();
  L.a = *(u8 FAR * volatile FAR*)(o + 0x13);
  ld_b();
  rm_set_di(WO(2) >> 1);
  if ((s16)rm_get_di() < 0) rm_set_di(0);
  if ((s16)rm_get_di() >= 8) rm_set_di(7);
  rm_set_si((s16)(WO(0) - *(volatile s16 FAR*)(L.b + 0x17)) >> 1);
  L.to = (s16)(WO(0) + *(volatile s16 FAR*)(L.b + 0x17)) >> 1;
  if ((s16)rm_get_si() < 0) rm_set_si(0);
  if (L.to < 0) L.to = 0;
  if ((s16)rm_get_si() >= 0x69) rm_set_si(0x68);
  if (L.to >= 0x69) L.to = 0x68;
  if (o[0x11] == 0) {
    FILL(0x8fa);
    FILL(0x963);
  } else {
    FILL(0x4e0);
    FILL(0x549);
    FILL(0x5b2);
  }
  rm_rest_sidi();
}
