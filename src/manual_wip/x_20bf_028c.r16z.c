/* sks: ret=void near=0 */
/* r16z: draw character c of font f at the text position (g_0430:g_042e*0x140+g_042c) in
   colour col: CR, LF and ^Z are ignored; 0x7f erases one cell from image g_9268; c -= 0x20, and
   above 0x60 printf("<g_02f5>", c) + f_12a6_0057 (fatal). Else h = f[0] rows, width w = f[c+0xc1],
   bitmap at f + word f[c*2+1] + 0x121; pixel bytes by style g_02f2: 2 -> 0x9f/0x9b become 0x92;
   1 -> 1 = 0xec, 0x0e = col, 0xe4..0xe7 | 0x10; 0 -> 1 = 0xec, 0x0e = col; 0 is transparent.
   g_042c += w. Register mirror: column in SI, width in DI as in the original; locals in its
   frame layout (row -0c, h -0a, src -08, dst -04). */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_0430;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern volatile u8 __near g_02f2;
extern char __near g_02f5[];
extern void FAR * FAR g_9268;
extern int FN f_12d3_002a();
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
#define SI_LT_DI ((int)rm_get_si() < (int)rm_get_di())
void FN x_20bf_028c(volatile u8 c, u8 FAR * volatile f, volatile u8 col)
{
  volatile struct { u16 r, h; u8 FAR *src; u8 FAR *dst; } L;
  u8 s;
  rm_save_sidi();
  if (c == 0xd || c == 0xa || c == 0x1a) goto out;
  if (c == 0x7f) {
    f_12d3_002a(g_9268, g_042e * 0x140 + g_042c + 0x140, g_0430);
    goto out;
  }
  c += 0xe0;
  if (c > 0x60) {
    f_0000_2747((char FAR*)g_02f5, c);
    f_12a6_0057();
    goto out;
  }
  L.h = f[0];
  rm_set_di(f[c + 0xc1]);
  L.dst = MK_FP(g_0430, g_042e * 0x140 + g_042c);
  L.src = f + *(volatile u16 FAR*)(f + c * 2 + 1) + 0x121;
  if (g_02f2 == 2) {
    for (L.r = 0; L.r < L.h; L.r++) {
      for (rm_set_si(0); SI_LT_DI; inc_si()) {
        s = *L.src;
        if (s == 0x9f || s == 0x9b) *L.dst = 0x92;
        else if (s != 0) *L.dst = s;
        L.dst++;
        L.src++;
      }
      L.dst += 0x140 - rm_get_di();
    }
  } else if (g_02f2 != 0) {
    for (L.r = 0; L.r < L.h; L.r++) {
      for (rm_set_si(0); SI_LT_DI; inc_si()) {
        if (*L.src == 1) *L.dst = 0xec;
        else if (*L.src == 0xe) *L.dst = col;
        else if (*L.src >= 0xe4 && *L.src <= 0xe7) *L.dst = *L.src | 0x10;
        else if (*L.src != 0) *L.dst = *L.src;
        L.dst++;
        L.src++;
      }
      L.dst += 0x140 - rm_get_di();
    }
  } else {
    for (L.r = 0; L.r < L.h; L.r++) {
      for (rm_set_si(0); SI_LT_DI; inc_si()) {
        if (*L.src == 1) *L.dst = 0xec;
        else if (*L.src == 0xe) *L.dst = col;
        else if (*L.src != 0) *L.dst = *L.src;
        L.dst++;
        L.src++;
      }
      L.dst += 0x140 - rm_get_di();
    }
  }
  g_042c += rm_get_di();
out:
  rm_rest_sidi();
}
/* PARKED r16z (17:00 ET): default 5 / deep 3 DIFF, all trials where the original runs out of the
   instruction budget and the C finishes (random fonts give glyphs up to 255x255). Still 6+6 at
   --budget 600000. Next: plant realistic glyph sizes (font far pointer arg is random, so needs a
   pointer plant) or a much larger identical budget raise. */
/* Correction r16z (17:50 ET): the DIFF tuples read ('err', original, C) = (None, 'budget'): it is
   the C that runs out of budget (slower per pixel: volatile far pointer bumps), not the
   original. Retry with the screen segment planted (d0430=a000): default 387/2/11, deep 374/9/17,
   same kind. Next: tighter pixel loop (pointer offsets in registers via helpers) or an identical
   budget raise large enough for 255x255 glyphs (logged). */
