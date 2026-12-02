/* sks: ret=void near=0 args=--plant d9097=1-8,d908e=0,d9090=8000,d899f=2-1f,d899d=0-7,a80000=0-1f,a80002=0-7,a80037=0-1f,a80039=0-7,a8006e=0-1f,a80070=0-7,a800a5=0-1f,a800a7=0-7,a800dc=0-1f,a800de=0-7,a80113=0-1f,a80115=0-7,a8014a=0-1f,a8014c=0-7,a80181=0-1f,a80183=0-7 */
/* r16z: cycle the type of every record (0x37 bytes, far g_908e) at x in [g_899f-2,
   g_899f+1] (unsigned) and y == g_899d: type byte +0x0d += 1, wrapping to 0 at >= 0x2a, and show
   its name (sprintf f_1337_007a of DS:0x6f33 with the long at s_095d:(type*0x95 + 0x26fa) into an
   80-byte local, f_12c4_003e). Then clear g_00d9 and g_9096 and call f_59bd_11d2(1).
   Test: record count planted at random 0..0x21c (the game's limit; 403f compares with 0x21c). */
#include "ghidra.h"
extern u8 FAR * volatile FAR g_908e;
extern volatile u16 FAR g_9097;
extern volatile u16 __near g_899d;
extern volatile u16 __near g_899f;
extern volatile u8 FAR g_00d9;
extern volatile u8 FAR g_9096;
extern char FAR s_095d[];
extern long FN f_1337_007a();
extern int FN f_12c4_003e();
extern int FN f_59bd_11d2();
u16 ld_899f(void);   /* mov dx,[899fh] (DS-relative g_899f) into DX, so no CX temp */
#pragma aux ld_899f = 0x8b 0x16 0x9f 0x89 value [dx] modify exact [dx];
void FN x_59bd_108a(void)
{
  char buf[0x50];
  uint i;
  for (i = 0; i < g_9097; i++) {
    u16 v;
    /* the cell bound first, then the record (les): no CX temp, which f_59bd_11d2 would see */
    v = ld_899f() - 2;
    if (v > *(u16 FAR*)(g_908e + i * 0x37)) continue;
    v = ld_899f() + 1;
    if (v < *(u16 FAR*)(g_908e + i * 0x37)) continue;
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
