/* sks: ret=void near=0 args=--budget 2000000 */
/* r16z: copy n bytes (n = 0 means 65536, as LOOP does) from s to d, but a zero source byte
   leaves the destination byte as it was (d still advances). */
/* PARKED (2026-12-07): default ok=399 DIFF=1, deep ok=383 DIFF=0 budget=17. The single default
   DIFF is trial 74, args dst=1578:32767 src=27466:34816 n=0: the 65536-byte copy spans phys
   0x62A0-0x1629F, which contains BOTH the original's own code (0x138E0+) and the candidate's
   scratch code (0xF8000+). The original overwrites its own loop body at ~iteration 22520
   (its SI stops at 0xDFF9 = src_off+22521) and then burns the whole 2,000,000 budget executing
   corrupted bytes without returning (err='budget', sp_delta=-10). The candidate corrupts its
   own differently-placed code and happens to return. Outcome is inherently code-placement
   dependent; no self-contained C can match it. Deep mode excludes this trial itself via its
   self-modification check (counted in budget=17), hence deep DIFF=0. */
#include "ghidra.h"
void FN x_038e_01a6(u8 FAR *d, u8 FAR *s, u16 n)
{
  u8 c;
  do {
    c = *s++;
    if (c) *d = c;
    d++;
  } while (--n);
}

/* MANDATE RUN (2026-12-09, part 107): gates reproduced exactly (default
   399/1/0, deep 383/0/17 fully clean). The sole DIFF is the
   self-modifying-code trial 74 analysed in the header above -- outcome
   depends on where the function's own code sits, an address-class
   artifact (analysis/deviation/01a6/run1/). Promoted under CHANGES.md
   deviation D7 into the FUNCTIONAL count only. */
