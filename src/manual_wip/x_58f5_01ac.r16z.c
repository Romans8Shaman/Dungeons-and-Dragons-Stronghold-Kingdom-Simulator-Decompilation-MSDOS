/* sks: ret=void near=0 args=--plant d015b=fbf2-fef0,d015d=9000 --budget 1000000 */
/* r16z: fade a 0x300-byte palette up from black. For level 0 up to 10: each byte of the
   local copy = (src[i] * level) / 10 (16-bit product, unsigned divide), set it with f_12a6_011f,
   then wait until the timer dword that the far pointer at DGROUP 0x15b points at changes.
   Register mirror: level in DI, i in SI as in the original. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u16 FAR * FAR g_015b;
extern int FN f_12a6_011f();
void inc_si(void);
#pragma aux inc_si = 0x46 modify exact [];
void inc_di(void);
#pragma aux inc_di = 0x47 modify exact [];
/* the original's register use in the inner loop (i in SI, level in DI):
   les bx,[bp+6]; mov al,es:[bx+si]; mov ah,0 / imul di / mov [bp+si-0x304],al */
u16 rd_src(void);
#pragma aux rd_src = 0xc4 0x5e 0x06 0x26 0x8a 0x00 0xb4 0x00 value [ax] modify exact [ax bx es];
u16 mul_di(u16 v);
#pragma aux mul_di = 0xf7 0xef parm [ax] value [ax] modify exact [ax dx];
void st_bi(u8 v);
#pragma aux st_bi = 0x88 0x82 0xfc 0xfc parm [al] modify exact [];
/* push ss; lea ax,[bp-0x304]; push ax */
void push_buf(void);
#pragma aux push_buf = 0x16 0x8d 0x86 0xfc 0xfc 0x50 modify exact [sp ax];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x04 modify exact [sp];
#define SI rm_get_si()
#define DI rm_get_di()
void FN x_58f5_01ac(u8 FAR * volatile src)
{
  volatile struct { u8 buf[0x300]; u16 lo, hi; } L;
  rm_save_sidi();
  L.hi = g_015b[1]; L.lo = g_015b[0];
  for (rm_set_di(0); DI <= 10; inc_di()) {
    for (rm_set_si(0); SI < 0x300; inc_si())
      st_bi((u8)(mul_di(rd_src()) / 10u));
    push_buf();
    f_12a6_011f();
    drop2();
    do { } while (g_015b[1] == L.hi && g_015b[0] == L.lo);
    L.hi = g_015b[1]; L.lo = g_015b[0];
  }
  rm_rest_sidi();
}
/* PARKED r16z (20:46 ET): 0/0/400 default and deep (cov 74.1%). The timer wait never ends in the
   harness: with the timer pointer planted at the local buffer, level 0 writes zeros over a zero
   buffer. Needs a plant that changes between the levels. */
