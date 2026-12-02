/* sks: ret=void near=0 args=--plant p0=4125|4140|4141 */
/* r16z: draw a two-state text button at (x, y): background picture g_9280 at
   a000:(y*0x140+x), text position (x+6, y+2), then the caption: "%..." -> style 2 (g_02f2) while
   printing s+1, "@..." -> s+1, else s; formatted by f_13f1_0039 into a local buffer with the font
   pair (g_8a1d, g_8a1d) for %/@ or (g_8a19, g_8a1d) otherwise, 0x45, 3, and shown by f_12c4_0057
   (f_12c4_002f for plain text) clipped to 0x13f, 8. f_4f37_0000(3), then the same with picture
   g_927c and fonts (g_8a19, g_8a19). Register mirror: x in SI, y in DI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_9280[2];
extern volatile u16 FAR g_927c[2];
#define OFF ((u16)(rm_get_di() * 0x140 + rm_get_si()))
extern void FAR * volatile FAR g_8a19;
extern void FAR * volatile FAR g_8a1d;
extern volatile u8 FAR g_02f2;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern int FN f_12d3_002a();
extern char FAR * FN f_13f1_0039();
extern int FN f_12c4_0057();
extern int FN f_12c4_002f();
extern int FN f_4f37_0000();
typedef struct { char b[0x50]; } BUF;
void FN x_4f37_0813(volatile int x, volatile int y, char FAR * volatile s)
{
  volatile BUF L;
  rm_save_sidi();
  rm_set_si(x);
  rm_set_di(y);
  f_12d3_002a((rm_set_dx(OFF), g_9280[0]), g_9280[1], OFF, 0xa000);
  g_042c = rm_get_si() + 6;
  g_042e = rm_get_di() + 2;
  if (*s == '%') {
    g_02f2 = 2;
    f_12c4_0057(f_13f1_0039((char FAR*)L.b, s + 1, g_8a1d, 0x45, 3), g_8a1d, 0x13f, 8);
    g_02f2 = 0;
  } else if (*s == '@') {
    f_12c4_0057(f_13f1_0039((char FAR*)L.b, s + 1, g_8a1d, 0x45, 3), g_8a1d, 0x13f, 8);
  } else {
    f_12c4_002f(f_13f1_0039((char FAR*)L.b, s, g_8a19, 0x45, 3), g_8a1d, 0x13f, 8);
  }
  f_4f37_0000(3);
  f_12d3_002a((rm_set_dx(OFF), g_927c[0]), g_927c[1], OFF, 0xa000);
  g_042c = rm_get_si() + 6;
  g_042e = rm_get_di() + 2;
  if (*s == '%') {
    g_02f2 = 2;
    f_12c4_0057(f_13f1_0039((char FAR*)L.b, s + 1, g_8a19, 0x45, 3), g_8a19, 0x13f, 8);
    g_02f2 = 0;
  } else if (*s == '@') {
    f_12c4_0057(f_13f1_0039((char FAR*)L.b, s + 1, g_8a19, 0x45, 3), g_8a19, 0x13f, 8);
  } else {
    f_12c4_002f(f_13f1_0039((char FAR*)L.b, s, g_8a19, 0x45, 3), g_8a19, 0x13f, 8);
  }
  rm_rest_sidi();
}
