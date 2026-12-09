/* sks: ret=ax near=0 */
/* x_20bf_050a true-C rewrite: print one word-wrapped
   line of s in font `font` (colour `col`) starting at
   text x g_042c, at most maxw + 1 pixels wide (char
   widths from f_20bf_04eb): take characters up to the
   end, a newline (0x0a) or 0x1a; break after the last
   space if the line was cut, else at the end; draw
   them with f_20bf_028c; then skip CRs, one LF (or
   else spaces) and 0x1a marks. Returns the index where
   the next line starts (0 for an empty string).
   The logic is the hybrid's, unchanged; what is
   new: his s_at_si / s_at_di / s_at_si_inc byte
   readers (7 bytes at sixteen sites) are plain C
   reads s[get_si_s()] / s[get_di_s()] - the index
   "returned" in SI/DI itself, so Watcom addresses
   ES:[BX+SI] / ES:[BX+DI] exactly as the original
   does, leaving BX = s.off and the length/break in
   SI/DI for the callees' DOS ints to see. Register
   mirror via src/regmirror.h as in his version; the
   width sum stays in DX (sum_dx), which the draw
   calls see. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_042c;
extern u8 FN f_20bf_04eb();
extern int FN f_20bf_028c();
u16 get_si_s(void);
#pragma aux get_si_s = "" value [si] modify exact [];
u16 get_di_s(void);
#pragma aux get_di_s = "" value [di] modify exact [];
u16 rest_ret_di(void);  /* mov ax,di; pop di; pop si */
#pragma aux rest_ret_di = 0x8b 0xc7 0x5f 0x5e value [ax] modify exact [ax sp];
u16 sum_dx(u16 a, u16 b);  /* add dx,ax: the original sums the width in DX, which the draw calls see */
#pragma aux sum_dx = 0x03 0xd0 parm [dx] [ax] value [dx] modify exact [dx];
u16 si_lt_di(void);        /* cmp si,di; sbb ax,ax */
#pragma aux si_lt_di = 0x3b 0xf7 0x1b 0xc0 value [ax] modify exact [ax];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void bx_s(void);   /* les bx,[bp+6]: BX back to s.off after a C read (the original's
                      condition and draw reads address [bx+si] and leave it there) */
#pragma aux bx_s = 0xc4 0x5e 0x06 modify exact [bx es];
#define I rm_get_si()
#define BRK rm_get_di()
#define S_AT_I s[get_si_s()]
#define S_AT_B s[get_di_s()]
u16 FN x_20bf_050a(u8 FAR * volatile s, volatile u16 font_o, volatile u16 font_s, volatile u16 maxw, volatile u8 col)
{
  volatile struct { u16 tmp; u16 w; u16 last; } l;  /* tmp at bp-6 (scratch), w at bp-4, last at bp-2 */
  rm_save_sidi();
  if (*s == 0) { rm_rest_sidi(); return 0; }
  rm_set_di(0);
  l.last = 0;
  l.w = g_042c;
  rm_set_si(0);
  for (;;) {
    if (S_AT_I == 0 || S_AT_I == 0xa || S_AT_I == 0x1a) break;
    l.tmp = S_AT_I;
    bx_s();
    l.tmp = f_20bf_04eb(font_o, font_s, (u8)l.tmp);
    if (sum_dx(l.w, l.tmp) > maxw + 1) break;
    if (S_AT_I == 0x20) rm_set_di(I + 1);
    l.last = I + 1;
    l.tmp = S_AT_I; inc_si(); l.w += f_20bf_04eb(font_o, font_s, (u8)l.tmp);
  }
  l.tmp = S_AT_I; bx_s();
  if ((u8)l.tmp == 0 || (u8)l.tmp == 0xa || (u8)l.tmp == 0x20 || (u8)l.tmp == 0x1a) rm_set_di(I);
  if (BRK == 0) rm_set_di(l.last);
  for (rm_set_si(0); si_lt_di(); inc_si()) { l.tmp = S_AT_I; bx_s(); f_20bf_028c((u8)l.tmp, font_o, font_s, col); }
  while (S_AT_B == 0xd) rm_set_di(BRK + 1);
  if (S_AT_B == 0xa) rm_set_di(BRK + 1);
  else while (S_AT_B == 0x20) rm_set_di(BRK + 1);
  while (S_AT_B == 0x1a) rm_set_di(BRK + 1);
  return rest_ret_di();
}
