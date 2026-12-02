/* sks: ret=void near=0 */
/* r16z: redraw both screen pages through a 0xfa0f-byte off-screen buffer: the buffer's
   segment (f_12cb_0025 of the block from f_1337_0043) becomes the target segment of the two
   page descriptors g_0440 / g_045e (words +8 / +6 = g_0448, g_0466); each is set up
   (f_12de_0020), the scene drawn (f_2786_0995), each page made current (f_12de_0025) and copied
   (f_2786_0313), with f_12de_0043 between; then both point at video memory (0xa000) again and the
   buffer is freed (f_1337_0070). */
#include "ghidra.h"
extern volatile u16 FAR g_0448;
extern volatile u16 FAR g_0466;
extern char FAR g_0440[];
extern char FAR g_045e[];
extern void FAR * FN f_1337_0043();
extern u32 FN f_12cb_0025();
extern int FN f_12de_0020();
extern int FN f_12de_0025();
extern int FN f_12de_0043();
extern int FN f_2786_0995();
extern int FN f_2786_0313();
extern int FN f_1337_0070();
void FN x_2786_1db4(void)
{
  void FAR * volatile buf;
  u16 s;
  buf = f_1337_0043(0xfa0fL);
  s = (u16)(f_12cb_0025(buf) >> 16);
  g_0448 = s;
  g_0466 = s;
  f_12de_0020((char FAR*)g_0440);
  f_12de_0020((char FAR*)g_045e);
  f_2786_0995();
  f_12de_0025((char FAR*)g_0440);
  f_2786_0313((char FAR*)g_0440);
  f_12de_0043();
  f_12de_0025((char FAR*)g_045e);
  f_2786_0313((char FAR*)g_045e);
  g_0466 = 0xa000;
  g_0448 = 0xa000;
  f_1337_0070(buf);
}
