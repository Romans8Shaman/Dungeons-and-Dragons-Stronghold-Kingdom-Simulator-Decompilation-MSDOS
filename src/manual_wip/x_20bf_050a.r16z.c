/* sks: ret=ax near=0 */
/* r16z: print one word-wrapped line of s in font `font` (colour `col`) starting at text x
   g_042c, at most maxw + 1 pixels wide (char widths from f_20bf_04eb): take characters up to the
   end, a newline (0x0a) or 0x1a; break after the last space if the line was cut, else at the end;
   draw them with f_20bf_028c; then skip CRs, one LF (or else spaces) and 0x1a marks. Returns the
   index where the next line starts (0 for an empty string). */
#include "ghidra.h"
extern volatile u16 FAR g_042c;
extern u8 FN f_20bf_04eb();
extern int FN f_20bf_028c();
u16 FN x_20bf_050a(u8 FAR *s, void FAR *font, u16 maxw, u8 col)
{
  u16 i, brk;
  volatile struct { u16 w; u16 last; } l;
  if (s[0] == 0) return 0;
  brk = 0;
  l.last = 0;
  l.w = g_042c;
  i = 0;
  while (s[i] != 0 && s[i] != 0xa && s[i] != 0x1a && l.w + f_20bf_04eb(font, s[i]) <= maxw + 1) {
    if (s[i] == 0x20) brk = i + 1;
    l.last = i + 1;
    l.w += f_20bf_04eb(font, s[i++]);
  }
  if (s[i] == 0 || s[i] == 0xa || s[i] == 0x20 || s[i] == 0x1a) brk = i;
  if (brk == 0) brk = l.last;
  for (i = 0; i < brk; i++) f_20bf_028c(s[i], font, col);
  while (s[brk] == 0xd) brk++;
  if (s[brk] == 0xa) brk++;
  else while (s[brk] == 0x20) brk++;
  while (s[brk] == 0x1a) brk++;
  return brk;
}
