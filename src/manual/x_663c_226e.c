/* sks: ret=ax near=0 args= */
/* r16z: fit a string into max pixels. If textwidth(src, font) (f_12c4_0034) <= max, return
   src; else copy characters to dst while dots + width so far + glyph (font byte +0xa1+c, c as a
   signed char) <= max (signed), then append ".." (mode 2) or "...", NUL, and return dst. The dots
   width is textwidth of DS:0x78d8 ("..") or DS:0x78db ("..."). */
#include "ghidra.h"
extern u16 FN f_12c4_0034();
char FAR * FN x_663c_226e(char FAR *dst, char FAR *src, u8 FAR *font, u16 max, char mode)
{
  int dots, w, i;
  if (f_12c4_0034(src, font) <= max) return src;
  if (mode == 2) dots = f_12c4_0034((char FAR*)MK_FP(DGSEG, 0x78d8), font);
  else dots = f_12c4_0034((char FAR*)MK_FP(DGSEG, 0x78db), font);
  w = 0;
  for (i = 0; src[i] != 0 && dots + w + font[(int)src[i] + 0xa1] <= (int)max; i++) {
    w += font[(int)src[i] + 0xa1];
    dst[i] = src[i];
  }
  dst[i++] = '.';
  dst[i++] = '.';
  if (mode != 2) dst[i++] = '.';
  dst[i] = 0;
  return dst;
}
