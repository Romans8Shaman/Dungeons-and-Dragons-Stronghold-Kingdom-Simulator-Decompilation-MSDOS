/* sks: ret=void near=0 */
/* r16x: walk the blocks returned by f_5236_0121(prev) (a segment, 0 = end) and, for each block
   whose word 2 is 0, print it with f_0000_2747 (printf, format DS:61d9: segment, word 0, word 2,
   word 8) and call f_12a6_0057. The original keeps word 2 in DI (callees see it; the entry DI
   before the first block), so DI is set before each call;
   SI likewise holds the current block. g2c read the block words through DS and mixed up the arguments. */
#include "ghidra.h"
extern u16 FN f_5236_0121();
extern void FN f_0000_2747();
extern void FN f_12a6_0057();
u16 get_di(void);
#pragma aux get_di = 0x89 0xf8 value [ax] modify exact [ax];
void set_sd(u16 a, u16 b);
#pragma aux set_sd = parm [si] [di] modify exact [si di];
void FN x_5236_05aa(void)
{
  u16 s = 0, d = get_di();
  for (;;) {
    u16 a, b, c;
    set_sd(s, d);
    s = f_5236_0121(s);
    if (s == 0) return;
    a = *(u16 FAR*)MK_FP(s, 0);
    b = *(u16 FAR*)MK_FP(s, 2);
    c = *(u16 FAR*)MK_FP(s, 8);
    d = b;
    if (b == 0) {
      set_sd(s, 0);
      f_0000_2747(MK_DG(0x61d9), s, a, b, c);
      f_12a6_0057();
    }
  }
}
