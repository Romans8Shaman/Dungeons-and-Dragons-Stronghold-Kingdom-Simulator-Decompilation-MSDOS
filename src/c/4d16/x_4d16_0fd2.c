/* sks: ret=al near=0 args=--plant p1d=0,p1f=2410,p17=0,p19=2410,d46=4,de=1000 */
/* r16y: show the info line for unit p when its type (byte 0x46 of the far pointer at p+0x1d)
   is 4 with level (byte 0x0f of the far pointer at p+0x17) >= 0x10, or type 6 with level >= 9:
   name = f_12ff_002f(p, buf, DGROUP word 0x8ff7), text = sprintf(line, DS:5bbf, f_1322_0025(name))
   (f_1337_007a), then f_12c4_0039(text, w) and return 1; else 0. r16z: the original pops 8 of the 10
   argument bytes of f_12ff_002f, so the DGROUP word 0x8ff7 stays on the stack and is the third
   word f_12c4_0039 sees (it is called with 4 bytes pushed and 6 popped). Reproduced with push_w;
   no locals in SI/DI, so the frame matches.
   Test header: --plant points both unit pointers at DGROUP 0 (segment 0x2410 in the harness) with
   type 4 / level 0x10 there, so the drawing path is covered (87% instead of 57%). */
#include "ghidra.h"
/* les bx,[bp+6]; les bx,es:[bx+0x1d]; mov al,es:[bx+0x46]  (no SI, so the frame matches) */
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
u8 kind46(void);
#pragma aux kind46 = 0xc4 0x5e 0x06 0x26 0xc4 0x5f 0x1d 0x26 0x8a 0x47 0x46 value [al] modify exact [ax bx es];
/* les bx,[bp+6]; les bx,es:[bx+0x17]; mov al,es:[bx+0x0f] */
u8 lvl0f(void);
#pragma aux lvl0f = 0xc4 0x5e 0x06 0x26 0xc4 0x5f 0x17 0x26 0x8a 0x47 0x0f value [al] modify exact [ax bx es];
extern u32 FN f_12ff_002f();
extern u32 FN f_1322_0025();
extern char FAR * FN f_1337_007a();
extern void FN f_12c4_0039();
struct fr4d { u16 a[0x28]; char b[0x78]; };   /* a at bp-0xc8, b at bp-0x78 */
u8 FN x_4d16_0fd2(u8 FAR *p)
{
  struct fr4d f;
  if ((kind46() == 4 && lvl0f() >= 0x10) || (kind46() == 6 && lvl0f() >= 9)) {
    u32 s;
    char FAR *t;
    push_w(*(u16 FAR*)MK_DG(0x8ff7));        /* stays on the stack (the original pops only 8 of 10) */
    s = f_12ff_002f(p, (void FAR*)f.a);
    t = f_1337_007a((char FAR*)f.b, MK_DG(0x5bbf), f_1322_0025(s));
    f_12c4_0039(t);                          /* third word = that leftover */
    pop_2();
    return 1;
  }
  return 0;
}
