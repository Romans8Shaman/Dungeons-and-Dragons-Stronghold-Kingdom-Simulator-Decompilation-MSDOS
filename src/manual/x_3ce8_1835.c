/* sks: ret=void near=0 */
/* Place/create-unit action. Copies the 8-byte context block at DGROUP 0x4a1e,
   shows the target picture, and scans the s_117a unit table (g_90e6 records)
   for a unit already standing on the target cell (g_899f, g_899d): if found,
   optionally credits it (g_0163: +10000 at +0x56) and opens its sheet
   (f_3ce8_1bee). Otherwise, with g_90e4 == 0, runs the character-creation
   routine f_3ce8_1296 (at most g_90e3 times per g_90e5 counter), finds a
   reusable slot or appends a new record, and finishes with the placement
   dialog f_1391_0020. With g_90e4 != 0 it reinitialises that slot instead.
   ORIGINAL BUG 1 fix (see BUGFIXES.md): the original's reusable-slot scan
   tested the record's flags byte +0x28, which is only ever OR-ed with bits
   and never cleared, so the scan could never fire and dead units kept their
   slots forever; the scan now tests the active byte +0x3d (set at
   creation/placement, cleared only when a unit dies). And where the
   original called the fatal error handler (error 0x1d) when the count
   reached 0x50, this version frees the just-created record and leaves via
   the function's own graceful-refusal cleanup (f_13ac_003e, f_13d5_0089),
   exactly like its other refusal paths. The pre-fix transcription passed
   difftest DIFF=0 (ok=200, cov=24.8). */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FAR g_07a6;
extern u8 FAR g_0163;
extern u16 FAR g_0430;
extern u8 FAR g_896f;
extern u8 FAR g_8970;
extern u8 FAR g_8980;
extern u8 FAR g_8971;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a01;
extern u16 FAR g_8a03;
extern u8 FAR g_90e3;
extern u8 FAR g_90e4;
extern u8 FAR g_90e5;
extern u8 FAR g_90e6;
extern void FN f_0000_094f(void);
extern void FN f_12d3_002a(u16, u16, u16, u16);
extern void FN f_1315_0020();
extern void FN f_12bb_0039();
extern void FN f_12f8_002a();
extern void FN f_13ac_0034();
extern void FN f_13ac_003e();
extern void FN f_13ac_002f(char FAR *);
extern void FN f_13d5_0089();
extern void FN f_1337_0070(u8 FAR *);
extern char FAR * FN f_1337_004d(char FAR *, u8 FAR *);
extern u8 FN f_1391_0020(u8 FAR *, int, int, int, int);
extern void FN f_1342_0025(int);
extern void FN f_3ce8_1bee(int);
extern u8 FAR * FN f_3ce8_1296();
extern void FN f_3ce8_0081();
extern void FN f_3ce8_056e(u8 FAR *);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
#define U(i) (((u8 FAR* FAR*)s_117a)[i])

void FN x_3ce8_1835(void)
{
  u8 buf[8];
  int i;
  u8 FAR *rec;
  char FAR *nm;

  push_w(get_ss()); push_w((u16)(void __near*)buf);
  push_w(DGSEG); push_w(0x4a1e);
  set_cx(8);
  f_0000_094f();
  f_12d3_002a(g_8a01, g_8a03, 0xc31d, 0xa000);
  f_1315_0020();
  f_12bb_0039();
  f_12f8_002a();
  g_07a6 = 0xff;
  g_8971 = g_8980;
  g_8970 = g_896f;
  g_0430 = 0xa000;
  for (i = 0; i < (int)(u16)g_90e6; i++) {
    if (U(i)[0x3d] != 0 && *(u16 FAR*)(U(i) + 0x39) == g_899f &&
        *(u16 FAR*)(U(i) + 0x3b) == g_899d) {
      if (g_0163 != 0) {
        *(u32 FAR*)(U(i) + 0x56) += 10000;
        g_0163 = 0;
      }
      f_3ce8_1bee(0x1400 | i);
      f_13ac_003e();
      f_13d5_0089();
      return;
    }
  }
  f_13ac_0034();
  if (g_90e4 == 0) {
    if (g_90e5 >= g_90e3) { f_13d5_0089(); return; }
    rec = f_3ce8_1296();
    if (rec == 0) { f_13ac_003e(); f_13d5_0089(); return; }
    i = 0;
    while (i < (int)(u16)g_90e6 && U(i)[0x3d] != 0) i++;
    if (i < (int)(u16)g_90e6) {
      g_90e4 = (u8)(i + 1);
      f_1337_0070(U(i));
    } else {
      if (g_90e6 >= 0x50) { f_1337_0070(rec); f_13ac_003e(); f_13d5_0089(); return; }
      g_90e6++;
      g_90e4 = g_90e6;
    }
    rec[0x28] |= 0x40;
    rec[0x51] = g_90e4 - 1;
    U(g_90e4 - 1) = rec;
    if (g_90e5 == 0) rec[0x86] = 1;
    g_90e5++;
  } else {
    f_3ce8_0081();
    rec = U(g_90e4 - 1);
    f_3ce8_056e(rec);
  }
  nm = f_1337_004d((char FAR*)MK_DG(0x5072), rec);
  f_13ac_002f(nm);
  if (f_1391_0020((u8 FAR*)MK_FP(get_ss(), (u16)(void __near*)buf), 2, 0, 0, 0) != 1) {
    f_13ac_003e();
    f_13d5_0089();
    return;
  }
  if (g_90e5 == 1) f_1342_0025(2); else f_1342_0025(1);
  f_13d5_0089();
}
