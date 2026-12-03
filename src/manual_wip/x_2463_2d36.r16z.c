/* sks: ret=void near=0 */
/* r16z: fill the map flag bits. For every x < 0x94, y < 0x3c and k < 4: when
   f_136f_0048(x, y, k) is true, OR (0x10 << k) into the map word at g_8a09 + y*0x128 + x*2.
   Register mirror: x in DI and y in SI as in the original, k in the original's [bp-1]
   (pushed as AX with AH left over, as the original does). */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * FAR g_8a09;
extern char FN f_136f_0048();
/* mov al,[bp-1]; push ax; push si; push di */
void push_args(void);
#pragma aux push_args = 0x8a 0x46 0xff 0x50 0x56 0x57 modify exact [sp al];
void drop3(void);
#pragma aux drop3 = 0x83 0xc4 0x06 modify exact [sp];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
void FN x_2463_2d36(void)
{
  volatile struct { u8 pad, k; } L;
  rm_save_sidi();
  for (rm_set_di(0); (int)rm_get_di() < 0x94; inc_di())
    for (rm_set_si(0); (int)rm_get_si() < 0x3c; inc_si())
      for (L.k = 0; L.k < 4; L.k++) {
        char r;
        push_args();
        r = f_136f_0048();
        drop3();
        if (r)
          *(volatile u16 FAR*)(g_8a09 + rm_get_si() * 0x128 + rm_get_di() * 2) |= 0x10 << L.k;
      }
  rm_rest_sidi();
}
/* PARKED r16z (20:32 ET): fixcheck f75 (--budget 6000000 both sides): default 200/0/200 (cov 90.6%),
   deep 217/1/182. The deep DIFF is SI = 3463 (orig CS) / F800 and DI = 2d57 (return IP after the
   f_136f_0048 call) / 3172 at return: a callee pops the return address into SI/DI, the
   return-address class of PROOF part 22. But with ~50% budget-outs the 90% OK guard can't
   pass. Next: a larger budget (12M+, slow: ~8 min per 400 trials at 6M), or a plant that makes
   f_136f_0048 return quickly, then --ret-filter on deep and covcheck. */
