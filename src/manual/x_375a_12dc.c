/* sks: ret=al near=0 */
/* r16z: make room for `need` bytes: 1 at once when f_12f8_0039(0) succeeds. Paragraphs
   t = (need + 0x13) >> 4 (signed long shift, RTL f_0000_0a93) + g_9266; limit (DI) = t capped at
   0xffff. When an EMS/XMS pool (g_07a2 or g_079e) is set and its free count g_07a4 < t, try
   f_12f8_0039(1). Then walk the cache list g_47fa (next +9): every loaded entry (block +0x11)
   whose size +0x13 is below the limit is freed (f_375a_0718) -> 1; else the smallest one is
   remembered (size in SI, the previous best in L.prev) and g_9266 = the smallest size seen. If
   nothing was freed: none loaded -> f_12f8_0039(1) ? 1 : (g_2a4e ? 0 : fatal f_12ce_0020(0x14));
   free the smallest, g_9266 = L.prev, 1. Register mirror: smallest size in SI, limit in DI;
   locals in the original's frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_079e, FAR g_07a0, FAR g_07a2, FAR g_07a4;
extern volatile u8 __near g_2a4e;
extern u8 FAR * volatile FAR g_47fa;
extern volatile u16 FAR g_9266;
extern int FN f_12ce_0020();
extern u8 FN f_12f8_0039();
extern int FN f_375a_0718();
extern s32 __far f_0000_0a93(s32 v, u16 n);
#pragma aux f_0000_0a93 "_f_0000_0a93" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx];
#define PW(q, k) (*(volatile u16 FAR*)((q) + (k)))
#define PD(q, k) (*(void FAR * volatile FAR*)((q) + (k)))
u8 FN x_375a_12dc(volatile u32 need)
{
  volatile struct { u8 FAR *best; u32 t; u16 prev; u8 pad, freed; u16 po, ps; } L;
#define P ((u8 FAR*)MK_FP(L.ps, L.po))
  rm_save_sidi();
  if (f_12f8_0039(0) != 0) { rm_rest_sidi(); return 1; }
  L.t = (u32)f_0000_0a93((s32)(need + 0x13), 4);
  L.t += g_9266;
  if (L.t >= 0x10000UL) rm_set_di(0xffff);
  else rm_set_di((u16)L.t);
  if ((g_07a2 | g_07a4) != 0 && (u32)g_07a4 < L.t) f_12f8_0039(1);
  else if ((g_079e | g_07a0) != 0 && (u32)g_07a4 < L.t) f_12f8_0039(1);
  L.prev = 0xffff;
  g_9266 = 0xffff;
  rm_set_si(0xffff);
  L.freed = 0;
  for (L.po = PW((u8 FAR*)&g_47fa, 0), L.ps = PW((u8 FAR*)&g_47fa, 2); (L.po | L.ps) != 0;
       L.ps = PW(P, 0xb), L.po = PW(P, 9)) {
    if (PD(P, 0x11) == 0) continue;
    if (PW(P, 0x13) < rm_get_di()) {
      f_375a_0718(PD(P, 0x11));
      PD(P, 0x11) = 0;
      L.freed = 1;
      continue;
    }
    if (PW(P, 0x13) < rm_get_si()) {
      L.prev = rm_get_si();
      rm_set_si(PW(P, 0x13));
      L.best = P;
    }
    if (PW(P, 0x13) < g_9266) g_9266 = PW(P, 0x13);
  }
  if (L.freed == 0) {
    if (rm_get_si() == 0xffff) {
      if (f_12f8_0039(1) != 0) { rm_rest_sidi(); return 1; }
      if (g_2a4e != 0) { rm_rest_sidi(); return 0; }
      f_12ce_0020(0x14);
    }
    f_375a_0718(PD(L.best, 0x11));
    PD(L.best, 0x11) = 0;
    g_9266 = L.prev;
  }
  rm_rest_sidi();
  return 1;
}
/* PARKED r16z: screen b34 deep 278/7/115: all DIFFs on the path where the fatal f_12ce_0020(0x14)
   returns (mocked) and the original then frees the never-set "smallest" pointer [bp-0x10]
   (uninitialised; the stack garbage there differs, e.g. return addresses of the RTL helper
   call). The frame layout now matches (sub sp,0x10). Needs a way to treat the fatal call as
   final, or demonstrate the uninitialised read is unreachable. */
