/* sks: ret=void near=0 args= */
/* r16z: step the value of the selected map object. id = word at far g_8a0d +
   (g_899f-1)*0x78 + g_899d*2; if id >= 0xf8, byte 0 of its 9-byte record (far g_8995) += d,
   wrapping to 0 at >= 0xf8; then f_12ef_0039, sprintf (f_1337_007a) of DS:0x6f23 with the value
   and the long at s_095d:(value*0x27 + 0x10e) into an 80-byte local, shown by f_12c4_003e.
   Locals as in the original: buf bp-0x52, value byte bp-1. */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_8995;
extern u8 FAR * volatile FAR g_8a0d;
extern volatile int FAR g_899d;
extern volatile int FAR g_899f;
extern char FAR s_095d[];
extern int FN f_12ef_0039();
extern long FN f_1337_007a();
extern int FN f_12c4_003e();
void FN x_59bd_0fc1(u8 d)
{
  volatile struct { char buf[0x51]; u8 v; } l;
  int id = *(int FAR*)(g_8a0d + g_899f * 0x78 + g_899d * 2 - 0x78);
  if (id < 0xf8) return;
  l.v = g_8995[id * 9];
  l.v += d;
  if (l.v >= 0xf8) l.v = 0;
  g_8995[id * 9] = l.v;
  f_12ef_0039();
  f_12c4_003e(f_1337_007a((char FAR*)l.buf, (char FAR*)MK_FP(DGSEG, 0x6f23), (u16)l.v,
                          *(long FAR*)(s_095d + (u16)l.v * 0x27 + 0x10e)));
}
