/* sks: ret=al near=0 */
/* Spawn a stack of `n` units of type `type` (f_50b7_0339 each), choosing each
   position by `mode`: 2 = at the last spawn position (g_5df4, g_5df6), then
   mode becomes 1; 0 = near the last position, range growing with the attempt
   count; other = anywhere on the map, rejecting positions within `rad` of a
   hidden unit or within 10 of a visible one (up to 100 retries). A position
   must pass f_12ef_002a (twice) and f_1342_002f == 0. After each spawn:
   optional f_1322_0020 registrations, map-grid (g_8a0d, stride 0x78) writes
   and f_136f_0052 calls; mode is re-rolled (rand(100) < pct -> 1 else 0).
   Gives up after 500 failed attempts. Returns the last spawned slot index.
   ORIGINAL BUG 1 fix (see BUGFIXES.md): x_50b7_0339 can now return 0xff
   (unit table full of live units) where the original died inside its fatal
   error handler; the post-spawn bookkeeping below is skipped for such a
   unit — the spawn simply does not happen. Everything else is a faithful
   transcription of the original (asm seg_50b7 L_05a5); the pre-fix
   transcription passed difftest DIFF=0 (ok=92, cov=70.6). */
#include "ghidra.h"
extern char FAR s_117a[];
extern char FAR s_095d[];
extern u8 FAR g_90e6;
extern u8 FAR g_9210;
extern u16 FAR g_5df4;
extern u16 FAR g_5df6;
extern u16 FAR * FAR g_8a0d;
extern int FN f_137f_0034(int);
extern u8 FN f_1337_005c(int);
extern u8 FN f_12ef_002a(int, int);
extern u8 FN f_1342_002f(int, int);   /* caller zeroes AH before testing: AL only */
extern void FN f_1322_0020(int, int, int, int, int, int, int);
extern void FN f_1342_002a(int, int, int, int);
extern void FN f_136f_0052(int, int, int, int);
extern u8 FN f_50b7_0000();
extern u8 FN f_50b7_0339(u8, int, int);
extern void FN f_50b7_0a5e(int, int);
#define U(i) (((u8 FAR* FAR*)s_117a)[i])
#define TB(type, off) (*(u8 FAR*)(s_095d + (u16)((u16)(type) * 0x95) + (off)))
#define TW(type, off) (*(u16 FAR*)(s_095d + (u16)((u16)(type) * 0x95) + (off)))

u8 FN x_50b7_05a5(u8 type, int n, u8 mode, u8 pct)
{
  int tries, rad, lo, hi, xx, yy, j, si, d;
  u8 idx, found, cnt;

  tries = 1;
  idx = 0xff;
  rad = f_137f_0034(type) * 3 + 0xf;
  if (rad > 0x32) rad = 0x32;
  for (;;) {
    if (n == 0) return idx;
    if (mode == 2) {
      xx = g_5df4;
      yy = g_5df6;
      mode = 1;
    } else if (mode == 0) {
      lo = g_5df4 - tries * 8;
      hi = g_5df4 + tries * 8;
      if (lo < 8) lo = 8;
      if (hi > 0x8c) hi = 0x8c;
      xx = (f_1337_005c(hi - lo + 1) + lo) & 0xfffc;
      lo = g_5df6 - tries * 4;
      hi = g_5df6 + tries * 4;
      if (lo < 8) lo = 8;
      if (hi > 0x34) hi = 0x34;
      yy = f_1337_005c(hi - lo + 1) + lo;
    } else {
      cnt = 0;
      do {
        found = 0;
        xx = (f_1337_005c(0x8c) + 4) & 0xfffc;
        yy = f_1337_005c(0x3a);
        for (si = 0; si < (int)(u16)g_90e6; si++) {
          if (U(si)[0x3d] == 0) continue;
          d = *(int FAR*)(U(si) + 0x39) - xx;
          if (d < 0) d = -d;
          d = d / 2;
          j = *(int FAR*)(U(si) + 0x3b) - yy;
          if (j < 0) j = -j;
          d += j;
          if (U(si)[0x3f] != 0) {
            if (d < 10) { found = 1; cnt++; break; }
          } else {
            if (d < rad) { found = 1; cnt++; break; }
          }
        }
      } while (found != 0 && cnt < 100);
    }
    if (f_12ef_002a(xx - 1, yy) == 0) goto next;
    if (f_12ef_002a(xx, yy) == 0) goto next;
    if (f_1342_002f(xx, yy) != 0) goto next;
    idx = f_50b7_0339(type, xx, yy);
    if (idx != 0xff) {
      if (g_9210 >= 2) U(idx)[0x5d] |= 0x10;
      if (TW(type, 0x2716) & 0x800) {
        f_1322_0020(xx, yy, xx, yy, type, 1, idx);
        j = 0;
        while ((int)(u16)f_50b7_0000() * 2 > j) {
          f_1342_002a(idx, xx, yy, 2);
          j++;
        }
      } else if (g_9210 <= 1) {
        f_1322_0020(xx, yy, xx, yy, type, U(idx)[0xa4], idx);
      } else {
        j = 0;
        while ((int)(u16)f_50b7_0000() > j) {
          f_1322_0020(xx, yy, xx, yy, type, 10, idx);
          j++;
        }
      }
      if (TW(type, 0x2716) & 0x1000) f_50b7_0a5e(xx, yy);
      U(idx)[0x5a] = 0;
      *(u16 FAR*)((u8 FAR*)g_8a0d + (u16)(xx * 0x78) + (u16)(yy * 2) - 0x78) =
          TB(type, 0x2723);
      f_136f_0052(xx - 1, yy,
                  (int)(((u16)((u16)g_8a0d + (u16)(xx * 0x78) + (u16)(yy * 2)) & 0xff00) |
                        TB(type, 0x2723)),
                  idx);
      f_136f_0052(xx, yy, 0, idx);
      *(u16 FAR*)((u8 FAR*)g_8a0d + (u16)(xx * 0x78) + (u16)(yy * 2)) = 0;
    }
    n--;
    g_5df4 = xx;
    g_5df6 = yy;
    mode = (f_1337_005c(100) < pct) ? 1 : 0;
    tries = 0;
    continue;
  next:
    tries++;
    if (tries > 0x1f4) return idx;
  }
}
