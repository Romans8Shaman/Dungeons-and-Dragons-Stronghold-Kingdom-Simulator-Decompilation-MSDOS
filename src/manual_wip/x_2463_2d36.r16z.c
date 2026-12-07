/* sks: ret=void near=0 args=--budget 16000000 */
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
/* PARKED (worker, 2026-12-07): the C/aux logic is CORRECT but the function is
   intrinsically huge: 0x94*0x3c*4 = 35,520 calls to f_136f_0048, ~13M instructions
   per run per side. Proven: difftest --budget 16000000, 20 trials: ok=20 DIFF=0
   budget=0 cov=90.6. At --budget 6000000, 30 trials: ok=14 DIFF=0 budget=16
   (the export fixcheck at 6M: default ok=200/400 DIFF=0; deep ok=217 DIFF=1 budget=182,
   the 1 deep DIFF being the PROOF part 22 return-address class: SI=orig CS /
   DI=return IP 2463:2d57 read off the stack inside the overlay callee chain).
   BLOCKER: wall clock. 400 trials take ~15-22 min on this VM (~3.3 s/trial at
   16M), exceeding manual_one.sh's internal `timeout 900`, which then prints an
   empty result. A --plant steering f_136f_0048 to its early-return path
   (!d0885/d0887/d0889/d088b = 8080|8181, forcing out-of-bounds coords in
   2f6d:007e) did NOT help: a planted 400-trial run at budget 5M still hit a
   850 s cap with no output, so per-trial cost is not dominated by the callee's
   long paths. Needs a faster host / higher harness timeout, or fixcheck's own
   runner, to confirm 400/400. */
