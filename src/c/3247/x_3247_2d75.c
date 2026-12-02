/* sks: ret=ax near=0 */
/* r15: hand-fixed (deep-suspect). Picks a 0x37-byte record (far table g_908e, g_9097 entries)
   for the strongest unit of each side (unit table s_117a, +0x3f side flag, +0x45 strength), starting
   at a random index; falls back to a random index. */
#include "ghidra.h"
extern char FAR s_117a[];
extern u8 FAR * FAR g_908e;
extern u16 FAR g_9097;
extern u8 FAR g_90e6;
extern int FN f_1337_005c();
extern int FN f_136f_0034();

u16 FN x_3247_2d75(void)
{
  u16 best0 = 0, best1 = 0, i, start;
  u8 who0 = 0xff, who1 = 0xff, k;
  u8 FAR *u, FAR *r;
  for (k = 0; k < g_90e6; k++) {
    u = ((u8 FAR* FAR*)s_117a)[k];
    if (u[0x3f] == 0 && *(u16 FAR*)(u + 0x45) > best0) { who0 = k; best0 = *(u16 FAR*)(u + 0x45); }
    u = ((u8 FAR* FAR*)s_117a)[k];
    if (u[0x3f] != 0 && *(u16 FAR*)(u + 0x45) > best1) { who1 = k; best1 = *(u16 FAR*)(u + 0x45); }
  }
  if (who1 != 0xff && best1 >= 0xf) {
    start = (u8)f_1337_005c(g_9097);
    i = start;
    do {
      r = g_908e + i * 0x37;
      if (r[0x1a] == who1 && (u8)f_136f_0034(*(u16 FAR*)r, *(u16 FAR*)(r + 2)) == 0) return i;
      if (++i >= g_9097) i = 0;
    } while (i != start);
  }
  if (who0 != 0xff && best0 >= 0x1e) {
    start = (u8)f_1337_005c(g_9097);
    i = start;
    do {
      r = g_908e + i * 0x37;
      if (r[0x1a] == who0 && (u8)f_136f_0034(*(u16 FAR*)r, *(u16 FAR*)(r + 2)) == 0
          && ((g_908e + i * 0x37)[0x33] & 3) == 0) return i;
      if (++i >= g_9097) i = 0;
    } while (i != start);
  }
  return (u8)f_1337_005c(g_9097);
}
