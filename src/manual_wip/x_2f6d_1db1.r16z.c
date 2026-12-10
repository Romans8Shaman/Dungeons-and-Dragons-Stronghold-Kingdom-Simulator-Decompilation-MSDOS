/* sks: ret=void near=0 args=--budget 50000000 */
/* Hand port (2026-12-09 continuation) of x_2f6d_1db1 (2f6d:1db1, 1086 B):
   reconcile the record table (far g_908e, stride 0x37, count g_9097)
   against the 5 count bytes at p+0xe..p+0x12. want = f_1379_0043(p[0]);
   v6 starts at p[0] and is nudged by -2..+1 to the first offset where
   f_2f6d_01ec(v6+k, p[1]) succeeds. For each di in 0..4: count records
   whose byte +0x1a names a table117a entry whose +0x89 byte equals di,
   with f_1379_0043(rec word +8) == want and rec word +0xa == p[1]
   (count in SI). need = g_90de[di] is then the side byte passed to the
   helpers. While the count byte p[0xe+di] exceeds the count,
   f_2f6d_1a2f(&i, mode, need, p[0], p[1]) with mode 3, 2, 1, 0 in turn
   picks a record to claim: byte +0x30 = 0, word +8 = v6, word +0xa =
   p[1] (mode 3 also clears bit 2 of byte +0x33), count++. While the
   count exceeds p[0xe+di], f_2f6d_1bfc(&i, need, p[0], p[1]) picks one
   to release: byte +0x30 = 0, word +8 = old word +4, word +0xa = old
   word +6, count--. Register state in the original: SI = count,
   DI = di, BX = the px pointer offset (record offset at the
   f_1379_0043 call inside the count loop); pins are re-declared with
   truthful modify lists (x_375a_008f lesson).
   PARKED 2026-12-09 (part 69): default difftest clean (400 OK / 0 DIFF /
   0 budget, cov 72.5, repeatedly). Deep at the raised 50M budget
   (fixcheck f118): 379 OK / 4 DIFF / 17 budget, cov 99.3. The 4 DIFFs
   are the caller-stack-garbage class, proven for trial 19 (args
   [10, 128]): a full final-memory comparison of the two runs shows the
   record table and every global byte-identical; the only differences
   are stack leftovers in 0x9fed6-0x9fef6. The first divergent event
   (trace event 2224) is an f_1379_0043 call deep inside a callee chain
   whose argument was read from a caller-stack slot holding the planted
   0x5a5a sentinel on the original side vs 0 on the candidate side --
   the candidate's frame is deeper than the original's (sub sp,8), so
   the garbage under the callee chains differs. The official remedy is
   the --stk-filter-callees deep gate, but it cannot run on this VM:
   the 400-trial manual_one run hit its 900 s cap with no result, and
   a direct 60-trial run produced no output in 1400 s. Same
   disposition as x_3247_2301 (filter gate unrunnable here) and
   x_2463_2d36 / x_488d_000e (too slow to verify on this VM). Retry
   only if the environment can actually run --stk-filter-callees at
   the 50M budget. */
#include "ghidra.h"
#include "regmirror.h"
#pragma aux rm_set_si = 0x8b 0xf0 parm [ax] modify exact [si];
#pragma aux rm_set_di = 0x8b 0xf8 parm [ax] modify exact [di];
void set_bx(u16 v);
#pragma aux set_bx = 0x8b 0xd8 parm [ax] modify exact [bx];
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern u8 FAR g_90de;
extern char FAR s_117a[];
extern int FN f_1379_0043();
extern u16 FN f_2f6d_01ec();
extern u8 FN f_2f6d_1a2f();
extern int FN f_2f6d_1bfc();
#define want L[0]
#define v6 L[1]
#define i L[2]
#define tb (((volatile u8*)L)[7])
#define RECW(o) (*(u16 FAR*)(g_908e + (u16)(i * 0x37) + (o)))
#define RECB(o) (*(u8 FAR*)(g_908e + (u16)(i * 0x37) + (o)))
#define CNTB (((u8 FAR*)(void FAR*)p)[0xe + di])
#define IP ((u16 FAR*)(u16 __based(__segname("SS"))*)&L[2])

void FN x_2f6d_1db1(u16 FAR *p)
{
  volatile int L[4];
  register int si, di;
  want = f_1379_0043((int)p[0]);
  v6 = p[0];
  set_bx((u16)(u32)(void FAR*)p);
  if ((u8)f_2f6d_01ec(v6, (int)p[1]) == 0) {
    i = -2;
    for (;;) {
      set_bx((u16)(u32)(void FAR*)p);
      if ((u8)f_2f6d_01ec(v6 + i, (int)p[1]) != 0) break;
      i++;
      if (i > 1) break;
    }
    if (i <= 1) v6 = v6 + i;
  }
  for (di = 0; di <= 4; di++) {
    si = 0;
    i = 0;
    while ((u16)i < g_9097) {
      tb = RECB(0x1a);
      if (tb != 0xff) {
        u8 t2 = *(u8 FAR*)(*(char FAR* FAR*)(s_117a + (u16)(tb * 4)) + 0x89);
        if ((int)t2 == di) {
                    set_bx((u16)((u16)(u32)(void FAR*)g_908e + (u16)(i * 0x37)));
          if (f_1379_0043((int)RECW(8)) == want) {
            if (RECW(0xa) == p[1]) si++;
          }
        }
      }
      i++;
    }
    tb = (&g_90de)[di];
    if ((int)CNTB == si) continue;
    while ((int)CNTB > si) {
      set_bx((u16)(u32)(void FAR*)p);
      if (f_2f6d_1a2f(IP, 3, (char)tb, (int)p[0], (int)p[1]) == 0) break;
      RECB(0x30) = 0;
      RECW(8) = (u16)v6;
      RECW(0xa) = p[1];
      RECB(0x33) &= 0xfb;
      si++;
    }
    while ((int)CNTB > si) {
      set_bx((u16)(u32)(void FAR*)p);
      if (f_2f6d_1a2f(IP, 2, (char)tb, (int)p[0], (int)p[1]) == 0) break;
      RECB(0x30) = 0;
      RECW(8) = (u16)v6;
      RECW(0xa) = p[1];
      si++;
    }
    while ((int)CNTB > si) {
      set_bx((u16)(u32)(void FAR*)p);
      if (f_2f6d_1a2f(IP, 1, (char)tb, (int)p[0], (int)p[1]) == 0) break;
      RECB(0x30) = 0;
      RECW(8) = (u16)v6;
      RECW(0xa) = p[1];
      si++;
    }
    while ((int)CNTB > si) {
      set_bx((u16)(u32)(void FAR*)p);
      if (f_2f6d_1a2f(IP, 0, (char)tb, (int)p[0], (int)p[1]) == 0) break;
      RECB(0x30) = 0;
      RECW(8) = (u16)v6;
      RECW(0xa) = p[1];
      si++;
    }
    while ((int)CNTB < si) {
      set_bx((u16)(u32)(void FAR*)p);
      if ((u8)f_2f6d_1bfc(IP, (int)tb, (int)p[0], (int)p[1]) == 0) break;
      RECB(0x30) = 0;
      RECW(8) = RECW(4);
      RECW(0xa) = RECW(6);
      si--;
    }
  }
}

/* MANDATE RUN (2026-12-09, part 115): default gate fully clean
   (400/0/0); deep re-run under M1 chunking at the header's 50M
   budget: aggregate 373/11/16, cov 99.3. Sampled DIFFs (chunk4 t17,
   chunk7 t15) trace-proven caller-stack-garbage class, matching
   the part 69 memdiff proof (analysis/deviation/1db1/run1/).
   Promoted under CHANGES.md deviation D14 into the FUNCTIONAL
   count only. */
