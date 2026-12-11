/* sks: ret=al near=0 */
/* Spawn a unit of type `type` at map (x, y) from the template table in s_095d
   (record stride 0x95): find a reusable slot in the s_117a far-pointer unit
   table (g_90e6 records), else append a fresh 0xae-byte record; zero it, copy
   the template name pointer, and initialise the fields. Returns the slot index,
   or 0xff when the table is full of live units.
   ORIGINAL BUG 1 fix (see BUGFIXES.md): the original tested the record's
   flags byte +0x28 for a reusable slot; that byte is only ever OR-ed with
   bits and never cleared, so the scan could never fire and dead units kept
   their slots forever. The scan now tests the active byte +0x3d (set at
   creation, cleared only when a unit dies). And where the original called
   the fatal error handler (error 0x21) when the count reached 0x50, this
   version simply returns 0xff; the sole caller (x_50b7_05a5) handles it.
   The pre-fix transcription passed difftest DIFF=0 (ok=242, cov=95.6). */
#include "ghidra.h"
extern char FAR s_117a[];
extern char FAR s_095d[];
extern u8 FAR g_90e6;
extern u8 FAR g_7144;
extern void FN f_12f8_0039(int);
extern u8 FAR * FN f_1337_0043(u16, u16);
extern void FN f_0000_2666(u8 FAR *, int, u16);
extern void FN f_0000_2d31(u8 FAR *, u8 FAR *);
extern u8 FN f_1337_005c(int);
extern void FN f_1356_0025(u8 FAR *);
extern void FN f_1363_002f(int);
#define U(i) (((u8 FAR* FAR*)s_117a)[i])
#define TB(type, off) (*(u8 FAR*)(s_095d + (u16)((u16)(type) * 0x95) + (off)))
#define TW(type, off) (*(u16 FAR*)(s_095d + (u16)((u16)(type) * 0x95) + (off)))

u8 FN x_50b7_0339(u8 type, int x, int y)
{
  int i;
  u8 FAR *rec;

  i = 0;
  while (i < (int)(u16)g_90e6 && U(i)[0x3d] != 0) i++;
  if (i < (int)(u16)g_90e6) {
    rec = U(i);
  } else {
    if (g_90e6 >= 0x50) return 0xff;
    if (g_7144 == 0) f_12f8_0039(1);
    rec = f_1337_0043(0xae, 0);
    i = g_90e6;
    U(i) = rec;
    g_90e6++;
  }
  f_0000_2666(rec, 0, 0xae);
  f_0000_2d31(rec, *(u8 FAR* FAR*)(s_095d + (u16)((u16)type * 0x95) + 0x26fa));
  rec[0x3d] = 1;
  *(int FAR*)(rec + 0x39) = x;
  *(int FAR*)(rec + 0x3b) = y;
  rec[0x3e] = type;
  rec[0x2f] = 0xff;
  rec[0x30] = 3;
  rec[0x34] = f_1337_005c(1);
  f_1356_0025(rec);
  if (TB(type, 0x2729) != 0xff) rec[0x2a] = TB(type, 0x2729);
  if (TW(type, 0x2716) & 0x800) rec[0x2d] = 0x12;
  rec[0x3f] = TB(type, 0x26d6);
  rec[0x33] = TB(type, 0x271b);
  rec[0x31] = TB(type, 0x2711);
  rec[0x32] = rec[0x31];
  rec[0x28] |= 0x16;
  rec[0x40] = 1;
  *(u16 FAR*)(rec + 0x58) = 0;
  *(u16 FAR*)(rec + 0x56) = 100;
  rec[0x89] = 0xff;
  f_1363_002f(i);
  return (u8)i;
}
