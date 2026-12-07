/* sks: ret=al near=0 */
/* r16z (continuation): pick a direction for a unit at (p1, p2) whose current direction
   is p3. Start at a random direction (f_1337_005c(4)) and try all 4 in turn: skip the
   reverse of p3, and skip a repeat of *p4 while *p5 >= 2. For each tried direction d,
   cost = f_2463_23f9(p1 + dx[d], p2 + dy[d]) (dx at DGROUP 0x885, dy at 0x889, signed
   bytes); track the best cost overall (bp-0xa / bp-3) and, when f_2463_2452(p1+dx,
   p2+dy, d) returns nonzero, the best such cost (bp-0xc / bp-4) and the last such
   direction (bp-5). Chosen = best-2452, else last-2452, else best overall, else the
   last tried. Then update the p4/p5 bytes with (chosen - p3) & 3 as in the original and
   return the chosen direction in AL. p1 stays in DI and the current cost in SI, as
   in the original (regmirror); locals keep the original's 0xc-byte frame layout. */
#include "ghidra.h"
#include "regmirror.h"
#pragma disable_message(202)
extern char __near g_0885[];
extern char __near g_0889[];
extern int FN f_2463_23f9();
extern u8 FN f_2463_2452();
extern u8 FN f_1337_005c();
u8 FN x_2463_24c3(volatile int p1, volatile int p2, volatile u8 p3,
                    u8 FAR * volatile p4, u8 FAR * volatile p5)
{
  volatile u8 chosen;
  volatile struct { u16 lc; u16 le; u8 gap; u8 tmp; u8 last; u8 anyt; u8 bg; u8 ba; u8 start; u8 cur; } L;
  rm_save_sidi();
  rm_set_di(p1);
  L.le = f_2463_23f9(rm_get_di(), p2) + 0x14;
  L.lc = L.le;
  L.bg = 0xff; L.ba = 0xff; L.anyt = 0xff; L.last = 0xff;
  L.start = f_1337_005c(4);
  L.cur = L.start;
  for (;;) {
    L.tmp = (L.cur - p3) & 3;
    if (L.tmp != 2 && !(*p5 >= 2 && *p4 == L.tmp)) {
      L.last = L.cur;
      rm_set_si(f_2463_23f9(rm_get_di() + (s8)g_0885[L.cur], p2 + (s8)g_0889[L.cur]));
      if (rm_get_si() <= L.le) { L.ba = L.cur; L.le = rm_get_si(); }
      if (f_2463_2452(rm_get_di() + (s8)g_0885[L.cur], p2 + (s8)g_0889[L.cur], L.cur)) {
        L.anyt = L.cur;
        if (rm_get_si() <= L.lc) { L.bg = L.cur; L.lc = rm_get_si(); }
      }
    }
    L.cur = (L.cur + 1) & 3;
    if (L.cur == L.start) break;
  }
  if (L.bg != 0xff) L.cur = L.bg;
  else if (L.anyt != 0xff) L.cur = L.anyt;
  else if (L.ba != 0xff) L.cur = L.ba;
  else L.cur = L.last;
  L.tmp = (L.cur - p3) & 3;
  if (L.tmp != 0) {
    if (*p4 == L.tmp) *p5 = *p5 + 1;
    else { *p5 = 0; *p4 = L.tmp; }
  }
  chosen = L.cur;
  rm_rest_sidi();
  return chosen;
}
