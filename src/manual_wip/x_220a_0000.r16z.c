/* sks: ret=void near=0 */
/* r16z: program exit with code c: for 0 < c < 0x80 printf("<03ef>", c) + f_12a6_0057;
   f_12a6_002f(3) (text mode); message: c >= 0x80 -> printf("<03fb>", table 013e[c] (far));
   c != 0 -> printf("<03ff>", g_898e, c). Shut down: f_12a6_0034 when g_0432, f_12a6_00de when
   g_07ac, release the blocks g_07c2 / g_07ba (f_0000_0295 of their segment) when set, close file
   g_04e4 (f_1337_002f) when >= 0, f_0000_044f, f_0000_069f, f_12e3_0039(&g_8c28), exit
   (f_0000_08fd) with 0x80 for c != 0, else 0. Register mirror: c in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR g_0432;
extern volatile s16 FAR g_04e4;
extern volatile u8 FAR g_07ac;
extern volatile u16 FAR g_07ba, FAR g_07bc, FAR g_07c2, FAR g_07c4;
extern volatile u16 __near g_898e;
extern volatile u16 __near g_013e[];
extern char __near g_03ef[], __near g_03fb[], __near g_03ff[];
extern char FAR g_8c28[];
extern int FN f_0000_0295();
extern int FN f_0000_044f();
extern int FN f_0000_069f();
extern int FN f_0000_08fd();
extern int FN f_0000_2747();
extern int FN f_12a6_002f();
extern int FN f_12a6_0034();
extern int FN f_12a6_0057();
extern int FN f_12a6_00de();
extern int FN f_12e3_0039();
extern int FN f_1337_002f();
void rm_save_si_(void);
#pragma aux rm_save_si_ = 0x56 modify exact [sp];
void rm_rest_si_(void);
#pragma aux rm_rest_si_ = 0x5e modify exact [sp];
#define C ((int)rm_get_si())
void FN x_220a_0000(volatile int c)
{
  rm_save_si_();
  rm_set_si(c);
  if (C != 0 && C < 0x80) {
    f_0000_2747((char FAR*)g_03ef, C);
    f_12a6_0057();
  }
  f_12a6_002f(3);
  if (C >= 0x80) f_0000_2747((char FAR*)g_03fb, g_013e[C * 2], g_013e[C * 2 + 1]);
  else if (C != 0) f_0000_2747((char FAR*)g_03ff, g_898e, C);
  if (g_0432 != 0) f_12a6_0034();
  if (g_07ac != 0) f_12a6_00de();
  if ((g_07c2 | g_07c4) != 0) f_0000_0295(g_07c4);
  if ((g_07ba | g_07bc) != 0) f_0000_0295(g_07bc);
  if (g_04e4 >= 0) f_1337_002f(g_04e4);
  f_0000_044f();
  f_0000_069f();
  f_12e3_0039((char FAR*)g_8c28);
  if (C != 0) f_0000_08fd(0x80);
  else f_0000_08fd(0);
  rm_rest_si_();
}
/* PARKED r16z: screen b28 default 200/0/200, deep 206/8/186: the DIFFs are after the exit call
   (f_0000_08fd), where both sides run on into random memory (port I/O, wild SP) and diverge with
   the frame layout. Needs a way to stop the trial at the exit call. */
