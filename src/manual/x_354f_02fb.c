/* sks: ret=void near=0 */
/* r16z: show list line `row` (0x0f pixels high) of a menu: restore the line's background
   from image g_89c9 at video offset row*0xf*0x140 + 0x2096 (f_12d3_002a), set the text position
   g_042c = 0x2a, g_042e = row*0xf + 0x1d and print text[row + first] in font g_8a25, colour 0xde,
   style 8 (f_12c4_002f); f_1391_0048(3) (delay); then the same with image g_89c5 and style 0xf.
   Register mirror (src/regmirror.h): the original keeps row in SI and first in DI, which the
   callees' int 66h sees; parameters are volatile so Watcom uses no SI/DI itself. DX is set
   before each call to what the original's arithmetic leaves there. */
#include "ghidra.h"
#include "regmirror.h"
extern void FAR * FAR g_89c9;
extern void FAR * FAR g_89c5;
extern void FAR * FAR g_8a25;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern int FN f_12d3_002a();
extern int FN f_12c4_002f();
extern int FN f_1391_0048();
/* DX the original leaves for each call: the high word of row*0xf*0x140 (its imul), and the
   DGROUP segment before the text call */
u16 dx_imul320(u16 v);   /* mov dx,0x140; imul dx: leaves the high word in DX */
#pragma aux dx_imul320 = 0xba 0x40 0x01 0xf7 0xea parm [ax] value [dx] modify exact [ax dx];
void FN x_354f_02fb(char FAR * FAR * volatile text, volatile int row, volatile int first)
{
  rm_save_sidi();
  rm_set_si(row);
  rm_set_di(first);
  f_12d3_002a((dx_imul320(row * 0xf), g_89c9), row * 0xf * 0x140 + 0x2096, 0xa000);
  g_042c = 0x2a;
  g_042e = row * 0xf + 0x1d;
  f_12c4_002f((rm_set_dx((u16)((u32)(void FAR*)&g_042c >> 16)), text[row + first]), g_8a25, 0xde, 8);
  f_1391_0048(3);
  f_12d3_002a((dx_imul320(row * 0xf), g_89c5), row * 0xf * 0x140 + 0x2096, 0xa000);
  g_042c = 0x2a;
  g_042e = row * 0xf + 0x1d;
  f_12c4_002f((rm_set_dx((u16)((u32)(void FAR*)&g_042c >> 16)), text[row + first]), g_8a25, 0xde, 0xf);
  rm_rest_sidi();
}
