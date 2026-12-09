/* sks: ret=dxax near=0 */
/* x_52b3_065c true-C rewrite: number to text; values of
   1,000,000 or more are shown in thousands with a K
   suffix. If n < 1000000: f_1356_0043(dst, n) (format a
   long into dst); else f_1356_0043(dst, n / 1000) and
   'K' + NUL appended at the strlen. Returns dst.
   The original pushes only SI in its prologue (no DI, no
   locals) and callees derive stored pointers from the
   resulting stack depth, so the stack at every call must
   match exactly: the function is declared modify [si di]
   so Watcom saves neither register, SI is stack-saved by
   hand (the 1-byte primitives), and dst/n are only
   ever read through volatile reloads of their frame
   slots (the DD trick, part 80) so Watcom never caches
   dst in SI:DI across a call. The hybrid loaded
   every argument with aux loaders instead; the logic
   here is plain C. */
#include "ghidra.h"
extern char FAR * FN f_1356_0043();
extern u16 FN f_0000_2d9b();
void save_si(void);   /* push si */
#pragma aux save_si = 0x56 modify exact [sp];
/* pop si, keeping the DX:AX return value */
char FAR * rest_si(void);
#pragma aux rest_si = 0x5e value [dx ax] modify exact [sp];
#pragma aux x_52b3_065c "_*" value [dx ax] modify [ax bx cx dx si di];
#define DD (*(char FAR * volatile *)&dst)
#define NN (*(s32 volatile *)&n)
char FAR * FN x_52b3_065c(char FAR *dst, s32 n)
{
  save_si();
  if (NN < 1000000L) {
    f_1356_0043(DD, NN);
    return rest_si();
  }
  f_1356_0043(DD, NN / 1000L);
  *(u16 FAR *)(DD + f_0000_2d9b(DD)) = 0x4b;
  rest_si();
  return DD;
}
