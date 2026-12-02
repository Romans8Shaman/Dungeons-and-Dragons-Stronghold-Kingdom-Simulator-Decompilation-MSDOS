/* sks: ret=al near=0 args=--plant p1d=0,p1f=2410,p17=0,p19=2410,d46=4,de=1000 */
/* r16y: show the info line for unit p when its type (byte 0x46 of the far pointer at p+0x1d)
   is 4 with level (byte 0x0f of the far pointer at p+0x17) >= 0x10, or type 6 with level >= 9:
   name = f_12ff_002f(p, buf, DGROUP word 0x8ff7), text = sprintf(line, DS:5bbf, f_1322_0025(name))
   (f_1337_007a), then f_12c4_0039(text, w) and return 1; else 0. The original pops 6 bytes after
   pushing 4, so f_12c4_0039's third argument word w is the first word of buf (bp-0xc8).
   Test header: --plant points both unit pointers at DGROUP 0 (segment 0x2410 in the harness) with
   type 4 / level 0x10 there, so the drawing path is covered (87% instead of 57%). */
#include "ghidra.h"
extern u32 FN f_12ff_002f();
extern u32 FN f_1322_0025();
extern char FAR * FN f_1337_007a();
extern void FN f_12c4_0039();
struct fr4d { u16 a[0x28]; char b[0x78]; };   /* a at bp-0xc8, b at bp-0x78 */
u8 FN x_4d16_0fd2(u8 FAR *p)
{
  struct fr4d f;
  u8 FAR *q = *(u8 FAR* FAR*)(p + 0x1d);
  u8 FAR *l = *(u8 FAR* FAR*)(p + 0x17);
  if ((q[0x46] == 4 && l[0x0f] >= 0x10) ||
      (((u8 FAR*)*(u8 FAR* FAR*)(p + 0x1d))[0x46] == 6 && ((u8 FAR*)*(u8 FAR* FAR*)(p + 0x17))[0x0f] >= 9)) {
    u32 s = f_12ff_002f(p, (void FAR*)f.a, *(u16 FAR*)MK_DG(0x8ff7));
    char FAR *t = f_1337_007a((char FAR*)f.b, MK_DG(0x5bbf), f_1322_0025(s));
    f_12c4_0039(t, f.a[0]);
    return 1;
  }
  return 0;
}
