/* sks: ret=void near=0 args=--budget 2000000 */
/* r16z: "not enough memory" report. Free memory = (PSP:[2] - PSP seg + 1) * 16 + 0x100 bytes
   (long shift through the runtime helper 0000:0a72, dx:ax << cl); if it is below 0x8ed28 it formats
   the number (f_1356_0043 into an 80-byte local), prints two messages (printf 0000:2747) and exits
   with code 0x84 (0000:08fd). Locals as in the original: buf bp-0x56, long bp-6, word bp-2. */
#include "ghidra.h"
extern u16 __near g_007b;
extern long FN f_1356_0043();
extern int FN f_0000_2747();
extern int FN f_0000_08fd();
#pragma aux LSHC "*" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx es];
#pragma aux (LSHC) f_0000_0a72;
extern long __far f_0000_0a72(long, u16);
/* the original drops printf's 2 arguments with pop cx; pop cx, so exit() is entered with CX = DS */
void cx_ds(void);
#pragma aux cx_ds = 0x8c 0xd9 modify exact [cx];
void FN x_5176_0a81(void)
{
  volatile struct { char buf[0x50]; long l; u16 top; } v;
  v.top = *(u16 FAR*)MK_FP(g_007b, 2);
  v.l = f_0000_0a72((long)(u16)(v.top - g_007b + 1), 4) + 0x100;
  if (v.l < 0x8ed28L) {
    f_0000_2747((char FAR*)MK_FP(DGSEG, 0x6158), f_1356_0043((char FAR*)v.buf, v.l));
    f_0000_2747((char FAR*)MK_FP(DGSEG, 0x618b));
    cx_ds();
    f_0000_08fd(0x84);
  }
}
