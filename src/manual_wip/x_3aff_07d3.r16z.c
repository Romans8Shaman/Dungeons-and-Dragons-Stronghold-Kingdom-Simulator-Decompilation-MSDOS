/* sks: ret=dxax near=0 args=--plant d9088=0-4e */
/* r16z: take the next 0xb0-byte block from the pool g_908a:g_908c (index g_9088++, fatal
   f_12ce_0020(0x36) at 0x4f; the local is then left unset, as in the original), normalised by
   f_12a6_0025, cleared (f_0000_2642(p, 0xb0, 0)). For each of the n 0x1e-byte entries e of list
   until one with e[0x1b] == 0: slot t = e[0]: p[t] (far pointers) = e; then e[0x1b] calls of
   f_13ed_0020(), the first one's result stored as the long at p + t*4 + 0x58. Returns p.
   Register mirror: entry index in DI and call counter in SI as in the original; locals one struct
   in the original's frame layout.
   Test header: --plant g_9088 = 0..0x4e, so the pool path runs. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_9088;
extern volatile u16 FAR g_908a;
extern volatile u16 FAR g_908c;
extern u8 FAR * FN f_12a6_0025();
extern int FN f_12ce_0020();
extern int FN f_0000_2642();
extern u32 FN f_13ed_0020();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
#define E(o) (*(volatile u8 FAR*)(list + rm_get_di() * 0x1e + (o)))
u8 FAR * FN x_3aff_07d3(u8 FAR * volatile list, volatile u16 n)
{
  volatile struct { u8 FAR *p; u16 t; } L;
  u32 r;
  rm_save_sidi();
  if (g_9088 < 0x4f) {
    u16 k = g_9088++;
    L.p = f_12a6_0025(MK_FP(g_908c, g_908a + k * 0xb0));
  } else f_12ce_0020(0x36);
  f_0000_2642(((volatile u16 *)&L.p)[0], ((volatile u16 *)&L.p)[1], 0xb0, 0);   /* pushed from the frame, DX untouched */
  for (rm_set_di(0); rm_get_di() < n; inc_di()) {
    if (E(0x1b) == 0) break;
    L.t = E(0);
    ((u8 FAR * FAR*)L.p)[L.t] = list + rm_get_di() * 0x1e;
    for (rm_set_si(0); E(0x1b) > rm_get_si(); inc_si()) {
      if (rm_get_si() == 0) {
        r = f_13ed_0020();
        *(u32 FAR*)(L.p + L.t * 4 + 0x58) = r;
      } else f_13ed_0020();
    }
  }
  rm_rest_sidi();
  return L.p;
}

/* PARKED r16z (new draft, box): default 348/0/52, deep 333/3/64: on the fatal path (pool
   full) DX differs at the ints inside the callees after f_12ce_0020 returns (orig 0, ours 0x24),
   and the return DX (uninitialised local, as the original) differs; not traced further. */
