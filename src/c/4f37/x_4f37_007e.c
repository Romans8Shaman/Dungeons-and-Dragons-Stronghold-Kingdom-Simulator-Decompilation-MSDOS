/* sks: ret=void near=0 args= */
/* r16z: draw the speed/pause button: target segment g_0430 = A000; when g_0439 is clear,
   or f_1322_0057() is true and g_899c clear, blit sprite far g_926c and print DS:0x5cf2 at
   (0xf0, 0x76) with font g_8a1d; else sprite g_9270 and DS:0x5cf8 at (0xf1, 0x76) with font
   g_8a19 (f_12d3_0034 blit to 0xeb,0x74 via DS:0x44a; f_12c4_0057 text, 0x13f, 0xe0). The far pointers are
   passed as two words pushed straight from memory, as in the original (DX untouched: the callee
   reaches the BIOS with it). */
#include "ghidra.h"
extern volatile u16 FAR g_0430;
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern volatile u8 FAR g_0439;
extern volatile u8 FAR g_899c;
extern volatile u16 FAR g_926c[2];
extern volatile u16 FAR g_9270[2];
extern volatile u16 FAR g_8a19[2];
extern volatile u16 FAR g_8a1d[2];
extern char FN f_1322_0057();
extern int FN f_12d3_0034();
extern int FN f_12c4_0057();
void FN x_4f37_007e(void)
{
  g_0430 = 0xa000;
  if (g_0439 == 0 || (f_1322_0057() != 0 && g_899c == 0)) {
    f_12d3_0034(g_926c[0], g_926c[1], 0xeb, 0x74, (void FAR*)MK_FP(DGSEG, 0x44a), 0x10, 0);
    g_042e = 0x76;
    g_042c = 0xf0;
    f_12c4_0057((char FAR*)MK_FP(DGSEG, 0x5cf2), g_8a1d[0], g_8a1d[1], 0x13f, 0xe0);
  } else {
    f_12d3_0034(g_9270[0], g_9270[1], 0xeb, 0x74, (void FAR*)MK_FP(DGSEG, 0x44a), 0x10, 0);
    g_042e = 0x76;
    g_042c = 0xf1;
    f_12c4_0057((char FAR*)MK_FP(DGSEG, 0x5cf8), g_8a19[0], g_8a19[1], 0x13f, 0xe0);
  }
}
