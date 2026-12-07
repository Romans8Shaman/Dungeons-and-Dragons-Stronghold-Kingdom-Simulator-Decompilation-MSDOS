/* sks: ret=dxax near=0 */
#include "ghidra.h"
extern char FAR * FN f_1356_0043();   /* format a long into dst */
extern u16 FN f_0000_2d9b();          /* strlen */

/* number to text; values of 1,000,000 or more are shown in thousands with a K suffix.
   The original pushes only SI in its prologue (no DI, no locals) and callees derive
   stored pointers from the resulting stack depth, so the stack at every call must
   match exactly. Watcom would cache dst in SI:DI (pushing both), so the arguments
   are re-read from the stack frame by the aux loaders below and never held in a
   C variable across a call. */
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
/* dst ([bp+6]) into DX:AX, ES preserved */
char FAR * ld_dst(void);
#pragma aux ld_dst = 0x06 0xc4 0x46 0x06 0x8c 0xc2 0x07 value [dx ax] modify exact [ax dx];
/* n ([bp+0xa]) into DX:AX */
s32 ld_n(void);
#pragma aux ld_n = 0x8b 0x46 0x0a 0x8b 0x56 0x0c value [dx ax] modify exact [ax dx];
/* pop si, keeping the DX:AX return value */
char FAR * rest_si_ret(void);
#pragma aux rest_si_ret = 0x5e value [dx ax] modify exact [sp];
/* pop si and load dst ([bp+6]) into DX:AX as the return value */
char FAR * ret_dst(void);
#pragma aux ret_dst = 0x5e 0xc4 0x46 0x06 0x8c 0xc2 value [dx ax] modify exact [ax dx sp];

char FAR * FN x_52b3_065c(char FAR *dst, s32 n)
{
  (void)dst; (void)n;
  save_si();
  if (ld_n() < 1000000L) {
    f_1356_0043(ld_dst(), ld_n());
    return rest_si_ret();
  }
  f_1356_0043(ld_dst(), ld_n() / 1000L);
  *(u16 FAR *)(ld_dst() + f_0000_2d9b(ld_dst())) = 0x4b;
  return ret_dst();
}
