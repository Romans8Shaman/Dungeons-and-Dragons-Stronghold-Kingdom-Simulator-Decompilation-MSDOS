/* sks: ret=void near=0 */
/* r16z: give out free units for level k. t = the 4 bytes at DGROUP 0x69d7 (local copy).
   For each side j < g_90e6 whose unit record (s_117a[j], byte 0xa5) is >= t[k] (t read through SS,
   as the original): for records i = 0xf8 .. g_8999-1 of the 9-byte table g_8995 with owner
   byte [2] == j and state [1] < 8, if f_5703_09b9(i, j) set state 8 and count n. If n:
   f_12c4_004d(0x24, 0); s = f_13d5_0039(n); f_12c4_0039(f_1337_007a(buf, &g_6a6e, n, s), 0xa000)
   (sprintf of the message, shown). i in SI, n in DI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 __near g_69d7;
extern volatile u16 __near g_69d9;
extern char __near g_6a6e[];
extern char FAR s_117a[];
extern volatile u8 FAR g_90e6;
extern volatile u16 FAR g_8999;
extern u8 FAR * volatile FAR g_8995;
extern u8 FN f_5703_09b9();
extern int FN f_12c4_004d();
extern u32 FN f_13d5_0039();
extern char FAR * FN f_1337_007a();
extern int FN f_12c4_0039();
u8 ss_rdb(u16 a);
#pragma aux ss_rdb = 0x8b 0xd8 0x36 0x8a 0x07 parm [ax] value [al] modify exact [bx al];
u8 rd_a5(u8 FAR *p);
#pragma aux rd_a5 = 0x26 0x8a 0x87 0xa5 0x00 parm [es bx] value [al] modify exact [al];
void FN x_5703_0a5c(volatile u8 k)
{
  volatile struct { char buf[0x79]; u8 j; u16 t0, t1; } L;
  rm_save_sidi();
  { u16 hi = g_69d9, lo = g_69d7; L.t1 = hi; L.t0 = lo; }
  rm_set_di(0);
  for (L.j = 0; L.j < g_90e6; L.j++) {
    { u8 c; c = ss_rdb((u16)k + (u16)(void __near*)&L.t0);
    if (c > rd_a5(((u8 FAR* FAR*)s_117a)[L.j])) continue; }
    for (rm_set_si(0xf8); rm_get_si() < g_8999; rm_set_si(rm_get_si() + 1)) {
      if (g_8995[rm_get_si() * 9 + 2] != L.j) continue;
      if (g_8995[rm_get_si() * 9 + 1] >= 8) continue;
      if (f_5703_09b9(rm_get_si(), (u16)L.j) == 0) continue;
      g_8995[rm_get_si() * 9 + 1] = 8;
      rm_set_di(rm_get_di() + 1);
    }
  }
  if (rm_get_di() != 0) {
    u32 s;
    f_12c4_004d(0x24, 0);
    s = f_13d5_0039(rm_get_di());
    f_12c4_0039(f_1337_007a((char FAR*)L.buf, (char FAR*)g_6a6e, rm_get_di(), s), 0xa000);
  }
  rm_rest_sidi();
}
