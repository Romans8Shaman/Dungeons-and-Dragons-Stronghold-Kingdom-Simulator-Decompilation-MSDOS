/* sks: ret=void near=0 */
/* r16z: show list line `row` (0x0f pixels high) of a menu: restore the line's background
   from image g_89c9 at video offset row*0xf*0x140 + 0x2096 (f_12d3_002a), set the text position
   g_042c = 0x2a, g_042e = row*0xf + 0x1d and print text[row + first] in font g_8a25, colour 0xde,
   style 8 (f_12c4_002f); f_1391_0048(3) (delay); then the same with image g_89c5 and style 0xf. */
#include "ghidra.h"
extern void FAR * FAR g_89c9;
extern void FAR * FAR g_89c5;
extern void FAR * FAR g_8a25;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern int FN f_12d3_002a();
extern int FN f_12c4_002f();
extern int FN f_1391_0048();
void FN x_354f_02fb(char FAR * FAR *text, int row, int first)
{
  f_12d3_002a(g_89c9, row * 0xf * 0x140 + 0x2096, 0xa000);
  g_042c = 0x2a;
  g_042e = row * 0xf + 0x1d;
  f_12c4_002f(text[row + first], g_8a25, 0xde, 8);
  f_1391_0048(3);
  f_12d3_002a(g_89c5, row * 0xf * 0x140 + 0x2096, 0xa000);
  g_042c = 0x2a;
  g_042e = row * 0xf + 0x1d;
  f_12c4_002f(text[row + first], g_8a25, 0xde, 0xf);
}
/* PARKED r16z: default PASS but deep DIFFs: caller SI/DI leak into callee's int 66h (and later divergence/crash on random far data), same class as x_375a_075a. */
