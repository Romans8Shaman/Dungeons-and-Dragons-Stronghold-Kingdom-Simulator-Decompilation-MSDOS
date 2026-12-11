/* sks: ret=void near=0 args=--plant d8990=0,d906f=0-a,d906e=0-f,d906d=0-5 */
/* r16z: game tick. g_909b = 1, ++g_9067, trace point 3 (g_898e; logged with format g_08da
   via 0000:2747 when g_0438), g_0161 = 0, f_2f6d_1082(). Unless paused (g_8990): every 10th tick
   (g_906f) point 7 + f_137f_0025; every 15th (g_906e) point 5 + f_1363_0020, f_13c2_0048,
   f_13b6_0020, f_13c2_004d; f_13c2_004d again when g_0166; every 5th (g_906d) point 0x20 +
   f_1363_002a and point 0x3c; then the 32-bit tick count g_9069 += 1 and g_9070 = *g_015b.
   Test header: --plant clears the pause flag g_8990 and keeps the tick counters in their real
   ranges (0..10, 0..15, 0..5), so every branch is reached.
   Register structure (mandate part 158): the original reloads AX = ES = DGROUP
   before every global access and reaches every callee with those leftovers
   (or the previous callee's exit AX in the chained calls); Watcom's codegen
   leaves the counter/test values in AX instead. set_ax_es / push_2747 / tail
   reproduce the original's entry state at each call and at both exits. */
#include "ghidra.h"
extern volatile u8 FAR g_909b;
extern volatile u16 __near g_9067;
extern volatile u16 FAR g_898e;
extern volatile u8 FAR g_0438;
extern char __near g_08da[];
extern volatile u8 FAR g_0161;
extern volatile u8 FAR g_0166;
extern volatile u8 FAR g_8990;
extern volatile u8 __near g_906f;
extern volatile u8 __near g_906e;
extern volatile u8 __near g_906d;
extern volatile u32 __near g_9069;
extern volatile u32 __near g_9070;
extern u32 FAR * volatile FAR g_015b;
extern int FN f_0000_2747();
extern int FN f_2f6d_1082();
extern int FN f_137f_0025();
extern int FN f_1363_0020();
extern int FN f_13c2_0048();
extern int FN f_13b6_0020();
extern int FN f_13c2_004d();
extern int FN f_1363_002a();
void set_ax_es(void);    /* mov ax, ds; mov es, ax (AX = ES = DGROUP) */
#pragma aux set_ax_es = 0x8c 0xd8 0x8e 0xc0 modify exact [ax es];
/* push_2747: the original's logger setup (2f6d:2548-2556): AX = ES = DGROUP,
   then push word es:[0x898e]; push ds; push 0x8da. */
void push_2747(void);
#pragma aux push_2747 = 0x8c 0xd8 0x8e 0xc0 0x26 0xff 0x36 0x8e 0x89 0x1e \
  0x68 0xda 0x08 modify exact [ax es sp];
void drop6(void);        /* add sp, 6 */
#pragma aux drop6 = 0x83 0xc4 0x06 modify exact [sp];
/* tail: the original's closing sequence (2f6d:2699-26b7): add/adc the tick
   count, then AX = timer high, DX = timer low via les bx,[0x15b], stored to
   0x9072 / 0x9070 (so the exit registers match the original's). */
void tail(void);
#pragma aux tail = 0x83 0x06 0x69 0x90 0x01 0x83 0x16 0x6b 0x90 0x00 0x1e \
  0x07 0xc4 0x1e 0x5b 0x01 0x26 0x8b 0x47 0x02 0x26 0x8b 0x17 0xa3 0x72 0x90 \
  0x89 0x16 0x70 0x90 modify exact [ax bx dx es];
#define POINT(n) do { g_898e = (n); if (g_0438 != 0) { push_2747(); f_0000_2747(); drop6(); } else set_ax_es(); } while (0)
void FN x_2f6d_251d(void)
{
  g_909b = 1;
  g_9067++;
  POINT(3);
  g_0161 = 0;
  set_ax_es();
  f_2f6d_1082();
  if (g_8990 != 0) { set_ax_es(); return; }
  if (++g_906f >= 0xa) {
    g_906f = 0;
    POINT(7);
    f_137f_0025();
  }
  if (++g_906e >= 0xf) {
    g_906e = 0;
    POINT(5);
    f_1363_0020();
    f_13c2_0048();
    f_13b6_0020();
    f_13c2_004d();
  }
  if (g_0166 != 0) { set_ax_es(); f_13c2_004d(); }
  if (++g_906d >= 5) {
    g_906d = 0;
    POINT(0x20);
    f_1363_002a();
    POINT(0x3c);
  }
  tail();
}
