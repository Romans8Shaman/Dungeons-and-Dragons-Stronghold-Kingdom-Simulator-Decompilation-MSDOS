/* sks: ret=ax near=0 */
/* r16z: n times over bytes of p: a nonzero byte becomes v when random(0x100)
   (f_1337_005c, AL) <= t, else 0. As in the original the counter is in SI (seen by the callee),
   the pointer offset is advanced in place, and AX ends as the counter's last value (0). */
#include "ghidra.h"
extern u8 FN f_1337_005c();
void save_si(void);
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);
#pragma aux rest_si = 0x5e modify exact [sp];
/* mov si,[bp+0a] */
void ld_si(void);
#pragma aux ld_si = 0x8b 0x76 0x0a modify exact [];
/* mov ax,si; dec si */
u16 si_post_dec(void);
#pragma aux si_post_dec = 0x8b 0xc6 0x4e value [ax] modify exact [ax];
/* les bx,[bp+6]; mov al,es:[bx] */
u8 rd_p(void);
#pragma aux rd_p = 0xc4 0x5e 0x06 0x26 0x8a 0x07 value [al] modify exact [al bx es];
/* les bx,[bp+6]; mov es:[bx],al */
void wr_p(u8 v);
#pragma aux wr_p = 0xc4 0x5e 0x06 0x26 0x88 0x07 parm [al] modify exact [bx es];
/* inc word [bp+6] */
void inc_p(void);
#pragma aux inc_p = 0xff 0x46 0x06 modify exact [];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
#pragma disable_message(202)
u16 FN x_223c_0879(u8 FAR *p, u16 n, u8 v, u8 t)
{
  save_si();
  ld_si();
  while (si_post_dec()) {
    if (rd_p()) {
      if (f_1337_005c(0x100) <= t) wr_p(v); else wr_p(0);
    }
    inc_p();                       /* p's offset, in place */
  }
  rest_si();
  return rd_ax();
}
