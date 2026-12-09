/* sks: ret=al near=0 */
/* x_39f8_08da true-C rewrite: write-all wrapper. Returns 1
   when n == 0, else 1 when f_0000_2fa8(h, buf, n) returns
   n, else 0 (only AL is set). The callee chain reaches
   int 21h, whose trace exposes the register state at the
   call: the original arrives with SI = n, AX = its entry
   AX and every argument pushed from memory or SI. So the
   port: saves SI on the stack, loads SI from the parameter
   slot, restores entry AX just before the call, and pushes
   n from SI by hand (the hybrid did the same push;
   here the branch, the call and the compare are plain C
   and the result is computed in C, not by an asm compare
   helper). All C locals are volatile frame slots so Watcom
   keeps nothing in SI/DI across the call. Asm left: small
   register/stack primitives, 9 bytes. */
#include "ghidra.h"
extern u16 FN f_0000_2fa8();
u16 get_ax(void);     /* (reads AX) */
#pragma aux get_ax = "" value [ax] modify exact [];
void set_ax(u16 v);   /* (loads AX) */
#pragma aux set_ax = "" parm [ax] modify exact [ax];
void save_si(void);   /* push si */
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);   /* pop si */
#pragma aux rest_si = 0x5e modify exact [sp];
void push_si(void);   /* push si */
#pragma aux push_si = 0x56 modify exact [sp];
void drop2(void);     /* add sp,2 */
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
void ld_si_n(void);   /* mov si,[bp+0c] */
#pragma aux ld_si_n = 0x8b 0x76 0x0c modify exact [si];
u8 FN x_39f8_08da(u16 h, void FAR *buf, u16 n)
{
  volatile u16 r;
  volatile u16 savedax;
  volatile u16 nn;
  volatile u8 out;
  savedax = get_ax();
  nn = n;
  save_si();
  if (nn == 0) {
    out = 1;
  } else {
    ld_si_n();
    set_ax(savedax);
    push_si();
    r = f_0000_2fa8(h, buf);
    drop2();
    out = (u8)(r == nn);
  }
  rest_si();
  return out;
}
