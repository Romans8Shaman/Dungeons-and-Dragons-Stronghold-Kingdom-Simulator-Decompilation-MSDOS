/* sks: ret=ax near=0 */
/* x_2786_0345 true-C rewrite: copy a screen rectangle to
   the VGA page: saved = d word +8; set it to 0xa000;
   f_12de_0020(d); f_12a6_0043(d[0], d[1], d[2], d[3],
   0xa000, saved); f_12de_0025(d); restore d word +8;
   return the last call's AX. The deep gate exposed the
   frame contract: the original's stack at the calls is
   exactly push bp + push si deep, and a wild deep trial
   reads the caller's stack depth off a runaway path
   (sp_delta differed by exactly the extra frame words).
   So this version has NO C locals: saved lives only in
   SI (loaded from d word +8, stored back from SI, both
   with the frame-independent primitives), the saved
   argument of the middle call is pushed from SI by hand
   (leaving AX = the first call's return, as the original
   does), and the result is returned straight from AX.
   d is only read through a volatile pointer reload (DD)
   so Watcom never caches it in SI:DI. The calls, the
   segment-word swap and the sequencing are plain C. */
#include "ghidra.h"
extern void FN f_12de_0020();
extern void FN f_12a6_0043();
extern u16 FN f_12de_0025();
void save_si(void);   /* push si */
#pragma aux save_si = 0x56 modify exact [sp];
void rest_si(void);   /* pop si */
#pragma aux rest_si = 0x5e modify exact [sp];
void push_si(void);   /* push si */
#pragma aux push_si = 0x56 modify exact [sp];
void drop2(void);     /* add sp,2 */
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];
/* les bx,[bp+6]; mov si,es:[bx+8] */
void ld_si_d8(void);
#pragma aux ld_si_d8 = 0xc4 0x5e 0x06 0x26 0x8b 0x77 0x08 modify exact [bx es];
/* les bx,[bp+6]; mov es:[bx+8],si */
void st_si_d8(void);
#pragma aux st_si_d8 = 0xc4 0x5e 0x06 0x26 0x89 0x77 0x08 modify exact [bx es];
u16 rd_ax(void);      /* (reads AX) */
#pragma aux rd_ax = "" value [ax] modify exact [];
#define DD (*(u16 FAR * volatile *)&d)
u16 FN x_2786_0345(u16 FAR *d)
{
  save_si();
  ld_si_d8();
  DD[4] = 0xa000;
  f_12de_0020(DD);
  push_si();
  f_12a6_0043(DD[0], DD[1], DD[2], DD[3], 0xa000);
  drop2();
  f_12de_0025(DD);
  st_si_d8();
  rest_si();
  return rd_ax();
}
