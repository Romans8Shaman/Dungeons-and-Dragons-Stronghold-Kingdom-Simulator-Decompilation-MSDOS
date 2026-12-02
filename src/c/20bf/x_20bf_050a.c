/* sks: ret=ax near=0 */
/* r16z: print one word-wrapped line of s in font `font` (colour `col`) starting at text x
   g_042c, at most maxw + 1 pixels wide (char widths from f_20bf_04eb): take characters up to the
   end, a newline (0x0a) or 0x1a; break after the last space if the line was cut, else at the end;
   draw them with f_20bf_028c; then skip CRs, one LF (or else spaces) and 0x1a marks. Returns the
   index where the next line starts (0 for an empty string).
   Register mirror (src/regmirror.h): the original keeps the index in SI and the break in DI, and
   the callees' DOS ints see them, so I and BRK live in SI / DI here too (parameters volatile so
   Watcom uses no SI/DI itself). The font pointer is taken as its two words so Watcom
   pushes it without going through DX. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_042c;
extern u8 FN f_20bf_04eb();
extern int FN f_20bf_028c();
/* les bx,[bp+6]; mov al,es:[bx+si] / es:[bx+di]: read s[SI] / s[DI] without Watcom's own index registers */
u8 s_at_si(void);
#pragma aux s_at_si = 0xc4 0x5e 0x06 0x26 0x8a 0x00 value [al] modify exact [ax bx es];
u8 s_at_di(void);
#pragma aux s_at_di = 0xc4 0x5e 0x06 0x26 0x8a 0x01 value [al] modify exact [ax bx es];
u8 s_at_si_inc(void);   /* ... then inc si */
#pragma aux s_at_si_inc = 0xc4 0x5e 0x06 0x26 0x8a 0x00 0x46 value [al] modify exact [ax bx es];
u16 rest_ret_di(void);  /* mov ax,di; pop di; pop si */
#pragma aux rest_ret_di = 0x8b 0xc7 0x5f 0x5e value [ax] modify exact [ax sp];
u16 sum_dx(u16 a, u16 b);  /* add dx,ax: the original sums the width in DX, which the draw calls see */
#pragma aux sum_dx = 0x03 0xd0 parm [dx] [ax] value [dx] modify exact [dx];
u16 si_lt_di(void);        /* cmp si,di; sbb ax,ax */
#pragma aux si_lt_di = 0x3b 0xf7 0x1b 0xc0 value [ax] modify exact [ax];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
#define I rm_get_si()
#define BRK rm_get_di()
u16 FN x_20bf_050a(u8 FAR * volatile s, volatile u16 font_o, volatile u16 font_s, volatile u16 maxw, volatile u8 col)
{
  volatile struct { u16 w; u16 last; } l;
  rm_save_sidi();
  if (*s == 0) { rm_rest_sidi(); return 0; }
  rm_set_di(0);
  l.last = 0;
  l.w = g_042c;
  rm_set_si(0);
  while (s_at_si() != 0 && s_at_si() != 0xa && s_at_si() != 0x1a && sum_dx(l.w, f_20bf_04eb(font_o, font_s, s_at_si())) <= maxw + 1) {
    if (s_at_si() == 0x20) rm_set_di(I + 1);
    l.last = I + 1;
    l.w += f_20bf_04eb(font_o, font_s, s_at_si_inc());
  }
  if (s_at_si() == 0 || s_at_si() == 0xa || s_at_si() == 0x20 || s_at_si() == 0x1a) rm_set_di(I);
  if (BRK == 0) rm_set_di(l.last);
  for (rm_set_si(0); si_lt_di(); inc_si()) f_20bf_028c(s_at_si(), font_o, font_s, col);
  while (s_at_di() == 0xd) rm_set_di(BRK + 1);
  if (s_at_di() == 0xa) rm_set_di(BRK + 1);
  else while (s_at_di() == 0x20) rm_set_di(BRK + 1);
  while (s_at_di() == 0x1a) rm_set_di(BRK + 1);
  return rest_ret_di();
}
