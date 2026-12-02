/* sks: ret=void near=0 args=--budget 2000000 */
/* r16z: draw up to n list entries: for each non-null far string p[i], clear its row (copy
   from far g_89c5 to video A000:(i*15*320 + 0x2096) with f_12d3_002a), set the text cursor
   g_042c = 0x2a, g_042e = i*15 + 0x1d, and print it (f_12c4_002f(p[i], font g_8a25, 0xde, 0x0f)).
   The auto C took the video address as a DS offset. Register-exact: i in SI and n in DI as in the
   original (the callees reach DOS/BIOS with them). */
#include "ghidra.h"
extern volatile u16 FAR g_042c;
extern volatile u16 FAR g_042e;
extern void FAR * volatile FAR g_89c5;
extern void FAR * volatile FAR g_8a25;
extern int FN f_12d3_002a();
extern int FN f_12c4_002f();
void save_sidi(void);
#pragma aux save_sidi = 0x56 0x57 modify exact [sp];
void rest_sidi(void);
#pragma aux rest_sidi = 0x5f 0x5e modify exact [sp];
void init_sidi(void);   /* mov di,[bp+0ah]; xor si,si */
#pragma aux init_sidi = 0x8b 0x7e 0x0a 0x33 0xf6 modify exact [];
u8 si_lt_di(void);      /* cmp si,di; mov bl,0; jge +2; mov bl,1 */
#pragma aux si_lt_di = 0x3b 0xf7 0xb3 0x00 0x7d 0x02 0xb3 0x01 value [bl] modify exact [bx];
u16 get_si(void);
#pragma aux get_si = 0x8b 0xc6 value [ax] modify exact [ax];
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void FN x_354f_0664(char FAR * FAR *p, int n)
{
  save_sidi();
  init_sidi();
  for (; si_lt_di(); inc_si()) {
    if (p[get_si()] == 0) continue;
    f_12d3_002a(g_89c5, MK_FP(0xa000, (u16)(get_si() * 0xf * 0x140 + 0x2096)));
    g_042c = 0x2a;
    g_042e = get_si() * 0xf + 0x1d;
    f_12c4_002f(p[get_si()], g_8a25, 0xde, 0xf);
  }
  rest_sidi();
}
