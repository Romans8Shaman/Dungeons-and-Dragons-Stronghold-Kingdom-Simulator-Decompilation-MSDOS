/* sks: ret=void near=0 args=--plant d9097=0-21c */
/* r16z: cycle the type of every record (0x37 bytes, far g_908e) at x in [g_899f-2,
   g_899f+1] (unsigned) and y == g_899d: type byte +0x0d += 1, wrapping to 0 at >= 0x2a, and show
   its name (sprintf f_1337_007a of DS:0x6f33 with the long at s_095d:(type*0x95 + 0x26fa) into an
   80-byte local, f_12c4_003e). Then clear g_00d9 and g_9096 and call f_59bd_11d2(1).
   Test: record count planted at random 0..0x21c (the game's limit; 403f compares with 0x21c). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern volatile u16 FAR g_899d;
extern volatile u16 FAR g_899f;
extern volatile u8 FAR g_00d9;
extern volatile u8 FAR g_9096;
extern char FAR s_095d[];
extern long FN f_1337_007a();
extern int FN f_12c4_003e();
extern int FN f_59bd_11d2();
void FN x_59bd_108a(void)
{
  char buf[0x50];
  uint i;
  for (i = 0; i < g_9097; i++) {
    if (g_899f - 2 > *(u16 FAR*)(g_908e + i * 0x37)) continue;
    if (g_899f + 1 < *(u16 FAR*)(g_908e + i * 0x37)) continue;
    if (*(u16 FAR*)(g_908e + i * 0x37 + 2) != g_899d) continue;
    g_908e[i * 0x37 + 0xd]++;
    if (g_908e[i * 0x37 + 0xd] >= 0x2a) g_908e[i * 0x37 + 0xd] = 0;
    f_12c4_003e(f_1337_007a((char FAR*)buf, (char FAR*)MK_FP(DGSEG, 0x6f33),
                            *(long FAR*)(s_095d + (u16)g_908e[i * 0x37 + 0xd] * 0x95 + 0x26fa)));
  }
  g_00d9 = 0;
  g_9096 = 0;
  f_59bd_11d2(1);
}
