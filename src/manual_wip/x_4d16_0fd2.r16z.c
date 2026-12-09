/* sks: ret=al near=0 args=--plant p1d=0,p1f=2410,p17=0,p19=2410,d46=4,de=1000 */
/* x_4d16_0fd2 true-C rewrite: show the info line for unit
   p when its type (byte 0x46 of the far pointer at
   p+0x1d) is 4 with level (byte 0x0f of the far pointer
   at p+0x17) >= 0x10, or type 6 with level >= 9:
   name = f_12ff_002f(p, buf, DGROUP word 0x8ff7),
   text = sprintf(line, DS:5bbf, f_1322_0025(name))
   (f_1337_007a), then f_12c4_0039(text, w) and return 1;
   else 0. The original pops 8 of the 10 argument bytes
   of f_12ff_002f, so the DGROUP word 0x8ff7 stays on the
   stack and is the third word f_12c4_0039 sees (it is
   called with 4 bytes pushed and 6 popped); reproduced
   with push_w / pop_2, as in the hybrid. What is
   new: the type/level pointer chases are plain C (his
   kind46 / lvl0f byte helpers are gone); the buffers sit
   in one frame struct at bp-0xc8 / bp-0x78, as his did. */
#include "ghidra.h"
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
extern u32 FN f_12ff_002f();
extern u32 FN f_1322_0025();
extern char FAR * FN f_1337_007a();
extern void FN f_12c4_0039();
struct fr4d { u16 a[0x28]; char b[0x78]; };   /* a at bp-0xc8, b at bp-0x78 */
#define KIND (*(u8 FAR * FAR *)(p + 0x1d))[0x46]
#define LVL (*(u8 FAR * FAR *)(p + 0x17))[0x0f]
u8 FN x_4d16_0fd2(u8 FAR *p)
{
  struct fr4d f;
  if ((KIND == 4 && LVL >= 0x10) || (KIND == 6 && LVL >= 9)) {
    u32 s;
    char FAR *t;
    push_w(*(u16 FAR*)MK_DG(0x8ff7));
    s = f_12ff_002f(p, (void FAR*)f.a);
    t = f_1337_007a((char FAR*)f.b, MK_DG(0x5bbf), f_1322_0025(s));
    f_12c4_0039(t);
    pop_2();
    return 1;
  }
  return 0;
}
