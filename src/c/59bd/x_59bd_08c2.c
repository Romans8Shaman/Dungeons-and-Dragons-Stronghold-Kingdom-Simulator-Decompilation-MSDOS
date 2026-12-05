/* sks: ret=void near=0 */
/* r16z: move unit u's target t = U(u)[0xc] (units: s_0726, 0x34 bytes) one step. d =
   local copy of the 4 words at DGROUP 0x6e00; k = min(word U(u)+6, 3) (no lower bound, read
   through SS as the original). Word 0 of t = word 0 of u + d[k] if byte U(u)[0xf] == 0, else
   - d[k]; clamped to 0..0xd2. Word 2 of t = word 2 of u; bytes 5 and 4 of t = 0.
   u in DI, t in SI as in the original; DX = the table segment at the end. */
#include "ghidra.h"
#include "regmirror.h"
extern char FAR s_0726[];
extern void FN f_0000_094f(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void set_cx(u16 v);
#pragma aux set_cx = parm [cx] modify exact [];
u16 get_ss(void);
#pragma aux get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
u16 ss_rdw(u16 a);
#pragma aux ss_rdw = 0x8b 0xd8 0x36 0x8b 0x07 parm [ax] value [ax] modify exact [bx ax];
u16 mul34(u16 i);
#pragma aux mul34 = 0x6b 0xc0 0x34 parm [ax] value [ax] modify exact [ax];
u16 rdw(void FAR *q);
#pragma aux rdw = 0x26 0x8b 0x07 parm [es bx] value [ax] modify exact [ax];
void wrw(void FAR *q, u16 v);
#pragma aux wrw = 0x26 0x89 0x07 parm [es bx] [ax] modify exact [];
u8 rdb(void FAR *q);
#pragma aux rdb = 0x26 0x8a 0x07 parm [es bx] value [al] modify exact [al];
void wrb(void FAR *q, u8 v);
#pragma aux wrb = 0x26 0x88 0x07 parm [es bx] [al] modify exact [];
#define P(i, o) ((void FAR*)(s_0726 + mul34(i) + (o)))
void FN x_59bd_08c2(volatile int u)
{
  volatile struct { int k; int d[4]; } L;
  rm_save_sidi();
  rm_set_di(u);
  push_w(get_ss()); push_w((u16)(void __near*)L.d);
  push_w(DGSEG); push_w(0x6e00);
  set_cx(8);
  f_0000_094f();
  rm_set_si(rdb(P(rm_get_di(), 0xc)));
  L.k = rdw(P(rm_get_di(), 6));
  if (L.k >= 3) L.k = 3;
  if (rdb(P(rm_get_di(), 0xf)) == 0)
    wrw(P(rm_get_si(), 0), rdw(P(rm_get_di(), 0)) + ss_rdw(L.k * 2 + (u16)(void __near*)L.d));
  else
    wrw(P(rm_get_si(), 0), rdw(P(rm_get_di(), 0)) - ss_rdw(L.k * 2 + (u16)(void __near*)L.d));
  if ((int)rdw(P(rm_get_si(), 0)) > 0xd2) wrw(P(rm_get_si(), 0), 0xd2);
  if ((int)rdw(P(rm_get_si(), 0)) < 0) wrw(P(rm_get_si(), 0), 0);
  wrw(P(rm_get_si(), 2), rdw(P(rm_get_di(), 2)));
  wrb(P(rm_get_si(), 5), 0);
  wrb(P(rm_get_si(), 4), 0);
  rm_set_dx((u16)((u32)(void FAR*)s_0726 >> 16));
  rm_rest_sidi();
}
