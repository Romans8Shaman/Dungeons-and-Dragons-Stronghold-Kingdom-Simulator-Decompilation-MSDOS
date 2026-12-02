/* sks: ret=ax near=0 args=--plant p1d=0,p1f=2410,p17=0,p19=2410,d46=5,de=1000 */
/* r16z: sibling of x_4d16_0fd2. Show the info line for unit p when its type (byte 0x46 of the
   far pointer at p+0x1d) is 5 with level (byte 0x0f of the far pointer at p+0x17) >= 0x0e, or type 6
   with level >= 0x0f: name = f_12ff_002f(p, buf, DGROUP word 0x8ff7), text = sprintf(line, DS:5be1,
   f_1322_0025(name)) (f_1337_007a), then f_12c4_0039(text, w) and return 1; else 0. As in 0fd2 the
   original pops 8 of f_12ff_002f's 10 argument bytes, so the 0x8ff7 word is f_12c4_0039's third word.
   Address taken, so the full AX is reproduced: AL = 1/0, AH = f_12c4_0039's AH after the call, or
   the caller's AH on the 0 path (the tests use BL only, like the original's code leaves AX alone).
   Test header: --plant as in 0fd2 with type 5 / level 0x10, to cover the drawing path. */
#include "ghidra.h"
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
/* les bx,[bp+6]; les bx,es:[bx+0x1d]; mov bl,es:[bx+0x46] */
u8 kind46(void);
#pragma aux kind46 = 0xc4 0x5e 0x06 0x26 0xc4 0x5f 0x1d 0x26 0x8a 0x5f 0x46 value [bl] modify exact [bx es];
/* les bx,[bp+6]; les bx,es:[bx+0x17]; mov bl,es:[bx+0x0f] */
u8 lvl0f(void);
#pragma aux lvl0f = 0xc4 0x5e 0x06 0x26 0xc4 0x5f 0x17 0x26 0x8a 0x5f 0x0f value [bl] modify exact [bx es];
u16 al_set1(void);
#pragma aux al_set1 = 0xb0 0x01 value [ax] modify exact [ax];
u16 al_set0(void);
#pragma aux al_set0 = 0xb0 0x00 value [ax] modify exact [ax];
extern u32 FN f_12ff_002f();
extern u32 FN f_1322_0025();
extern char FAR * FN f_1337_007a();
extern void FN f_12c4_0039();
struct fr4e { u16 a[0x28]; char b[0x78]; };   /* a at bp-0xc8, b at bp-0x78 */
u16 FN x_4d16_105e(u8 FAR *p)
{
  struct fr4e f;
  if ((kind46() == 5 && lvl0f() >= 0x0e) || (kind46() == 6 && lvl0f() >= 0x0f)) {
    u32 s;
    char FAR *t;
    push_w(*(u16 FAR*)MK_DG(0x8ff7));
    s = f_12ff_002f(p, (void FAR*)f.a);
    t = f_1337_007a((char FAR*)f.b, MK_DG(0x5be1), f_1322_0025(s));
    f_12c4_0039(t);
    pop_2();
    return al_set1();
  }
  return al_set0();
}
