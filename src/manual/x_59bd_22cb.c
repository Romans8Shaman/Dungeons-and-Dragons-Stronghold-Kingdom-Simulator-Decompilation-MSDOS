/* sks: ret=void near=0 */
/* Hand port (2026-12-09 continuation) of x_59bd_22cb (59bd:22cb,
   1714 B): report/action dispatcher for the record at rec and the
   kind index idx. T = s_0726 + idx*0x34 (the kind record). If
   f_59bd_0b39(rec) fails, idx < 0, or idx >= g_8ffe, nothing
   happens. A zero byte at T+0x11 clears T+4/T+5. (rec word +0x2b
   & 8) delegates to f_59bd_2084(rec, idx); a nonzero rec byte
   +0x2e delegates to f_1389_002a(rec, idx). Otherwise a value v
   is computed (rec byte +0x21, halved when f_1389_004d(T) holds,
   on the rec byte +0xd == 4 / Q word +0x3e & 0x200 path; else
   f_1356_0057(Q+0x38, Q+0x39) + Q byte +0x3a + f_12ff_0043(rec),
   with Q = far ptr at rec+0x1d), adjusted by f_12ff_003e when
   Q word +0x40 & 8 (clamped to >= 1). Then a series of gated
   message blocks: each builds a name with f_12ff_002f into a
   stack buffer, formats it with f_1337_007a / f_1322_0025 and
   shows it with f_12c4_0039. flag = f_59bd_1c74(rec, T, v) gates
   the second half; f_1389_0048(rec, T, 1|2) and f_1337_005c gate
   the last blocks. Written from the disassembly; the Ghidra auto
   attempt did not compile (a CONCAT22 temporary as lvalue).
   Frame: the three buffers must sit at the original's addresses
   (BP-0x11e / BP-0xce / BP-0x7e) because their far pointers are
   call arguments. They are back-to-back in one volatile struct;
   with Watcom's SI/DI saves (4 bytes) the struct's buffers land
   exactly when (struct size - bytes below B3) == 0x11a, so the
   small values (kind offset, v, t48, flag) live in the 6 bytes
   below B3 and the 2 above B2, and the struct is the function's
   only stack local. Q is re-read at every use (macro), as the
   original re-loads it per block. */
#include "ghidra.h"
extern u16 FAR g_8ff7;
extern u8 FAR g_8ffe;
extern char FAR s_0726[];
extern int FN f_59bd_0b39();
extern int FN f_59bd_2084();
extern int FN f_59bd_1c74();
extern int FN f_59bd_063f();
extern int FN f_1389_002a();
extern int FN f_1389_003e();
extern int FN f_1389_0048();
extern int FN f_1389_004d();
extern int FN f_1356_0057();
extern int FN f_12ff_003e();
extern int FN f_12ff_0043();
extern u32 FN f_12ff_002f();
extern u32 FN f_1322_0025();
extern long FN f_1337_007a();
extern int FN f_1337_005c();
extern int FN f_12c4_0039();
extern int FN f_12f8_002f();
extern int FN f_12f8_0048();
#define QB(p, o) (*(u8 FAR*)((u8 FAR*)(p) + (o)))
#define QW(p, o) (*(u16 FAR*)((u8 FAR*)(p) + (o)))
#define PTRAT(p, o) (*(u8 FAR * FAR*)((u8 FAR*)(p) + (o)))
#define QQ PTRAT(rec, 0x1d)
#define B3P ((char FAR*)(u8 __based(__segname("SS"))*)F.b3)
#define B1P ((char FAR*)(u8 __based(__segname("SS"))*)F.b1)
#define B2P ((char FAR*)(u8 __based(__segname("SS"))*)F.b2)
#define TP ((u8 FAR*)((u8 FAR*)s_0726 + (*(volatile u16*)F.below)))
#define V (*(volatile int*)(F.below + 2))
#define T48 (*(volatile int*)(F.below + 4))
#define MSG1(fmt) { u32 r; \
  r = f_1322_0025(f_12ff_002f(TP, B1P, g_8ff7)); \
  f_12c4_0039(f_1337_007a(B2P, (char FAR*)MK_FP(DGSEG, fmt), r)); \
  T48 = f_12f8_0048(TP); f_12f8_002f(0x16, 0, T48); }
#define MSG2(fmt) { u32 r1, r2; \
  r1 = f_12ff_002f(TP, B3P, g_8ff7); \
  r2 = f_12ff_002f(rec, B1P, r1); \
  f_12c4_0039(f_1337_007a(B2P, (char FAR*)MK_FP(DGSEG, fmt), \
                          f_1322_0025(r2))); }

void FN x_59bd_22cb(u8 FAR *rec, int idx)
{
  volatile struct { u8 below[6]; u8 b3[80]; u8 b1[80]; u8 b2[120];
                    u8 above[2]; } F;
  if (f_59bd_0b39(rec) != 0) return;
  if (idx < 0) return;
  if ((int)(u16)g_8ffe <= idx) return;
  *(volatile u16*)F.below = (u16)(idx * 0x34);
  if (QB(TP, 0x11) == 0) { QB(TP, 4) = 0; QB(TP, 5) = 0; }
  if ((QW(rec, 0x2b) & 8) != 0) { f_59bd_2084(rec, idx); return; }
  if (QB(rec, 0x2e) != 0) { f_1389_002a(rec, idx); return; }
  if (QB(rec, 0xd) == 4 && (QW(QQ, 0x3e) & 0x200) != 0) {
    V = (int)QB(rec, 0x21);
    if (f_1389_004d(TP) != 0) V = V >> 1;
  } else {
    V = (int)(u8)f_1356_0057((int)QB(QQ, 0x38), (int)QB(QQ, 0x39));
    V += (int)QB(QQ, 0x3a);
    V += (int)(s8)f_12ff_0043(rec);
  }
  if (V != 0 && (QW(QQ, 0x40) & 8) != 0) {
    V += (int)(s8)f_12ff_003e((int)QB(PTRAT(rec, 0x17), 0x1a), 0);
    if (V < 1) V = 1;
  }
  if ((QW(PTRAT(TP, 0x1d), 0x3e) & 8) != 0) {
    if ((s8)f_12ff_0043(rec) <= 0) { MSG1(0x7031); return; }
  }
  if ((QW(PTRAT(TP, 0x1d), 0x40) & 0x40) != 0) {
    if ((s8)f_12ff_0043(rec) <= 1) { MSG1(0x705e); return; }
  }
  if ((QW(PTRAT(TP, 0x1d), 0x3e) & 0x10) != 0 && QB(rec, 0xd) == 2) {
    MSG1(0x708c); return;
  }
  F.above[0] = (u8)f_59bd_1c74(rec, TP, V);
  if (F.above[0] == 0 && QB(rec, 0xd) == 0
      && (QW(QQ, 0x3e) & 2) != 0 && (u8)f_1389_003e(TP, 0) == 0) {
    MSG2(0x70b5);
    T48 = f_12f8_0048(rec); f_12f8_002f(0x55, 0, T48);
    f_59bd_063f(rec, TP);
    F.above[0] = 1;
  }
  if (F.above[0] == 0 && (QW(QQ, 0x3e) & 4) != 0
      && (u8)f_1389_003e(TP, 0) == 0
      && (QW(PTRAT(TP, 0x17), 0x14) & 1) == 0) {
    MSG2(0x70c4);
    T48 = f_12f8_0048(TP); f_12f8_002f(5, 0, T48);
    *(u16 FAR*)(PTRAT(TP, 0x17) + 0x14) |= 1;
  }
  if (F.above[0] == 0 && (QW(QQ, 0x3e) & 0x400) != 0
      && (u8)f_1337_005c((int)QB(PTRAT(rec, 0x17), 0xe)) == 0) {
    if ((u8)f_1389_0048(rec, TP, 1) != 0) { MSG2(0x70ec); }
    else { MSG2(0x7107); }
  }
  if (F.above[0] != 0) return;
  if ((QW(QQ, 0x3e) & 0x800) != 0
      && (u8)f_1337_005c((int)QB(PTRAT(rec, 0x17), 0xe)) == 0) {
    if ((u8)f_1389_0048(rec, TP, 2) != 0) { MSG2(0x7125); }
    else { MSG2(0x7107); }
  }
}
