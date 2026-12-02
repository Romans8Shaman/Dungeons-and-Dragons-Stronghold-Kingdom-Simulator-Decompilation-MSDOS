/* sks: ret=al near=0 */
/* r16y: save 6 blocks to a file: name = sprintf(buf, DS:6a89, DGROUP:8c6c) (f_1337_007a),
   h = f_1337_0061(name) (open/create); if h < 0 return AL = low byte of h. Else write each non-NULL
   block p[i] (i < 6) with f_132e_0039(h, p[i]), close h (f_0000_2225) and return its AL.
   The DOS calls in the callees see the caller's registers; the original keeps i in SI and h in DI,
   and the name buffer at bp-0x50. Reproduced: DI = h from the open on, AX = i*4, BX = &p[i] and
   ES = p's segment at each write, and the close gets the registers the loop left (kept in st[]). */
#include "ghidra.h"
extern char FAR * FN f_1337_007a();
extern int FN f_1337_0061();
extern void FN f_132e_0039(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_6(void);
#pragma aux pop_6 = 0x83 0xc4 0x06 modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
u8 get_al(void);
#pragma aux get_al = value [al] modify exact [];
extern void FN f_0000_2225(void);
void set_di(u16 v);
#pragma aux set_di = 0x89 0xc7 parm [ax] modify exact [di];
void set_es(u16 v);
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void pin_abcd(u16 a, u16 b, u16 c, u16 d, u16 s, u16 t);
#pragma aux pin_abcd = parm [ax] [bx] [cx] [dx] [si] [di] modify exact [];
u16 get_ax(void);
#pragma aux get_ax = value [ax] modify exact [];
u16 get_bx(void);
#pragma aux get_bx = 0x89 0xd8 value [ax] modify exact [ax];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
u16 get_dx(void);
#pragma aux get_dx = 0x89 0xd0 value [ax] modify exact [ax];
u16 get_es(void);
#pragma aux get_es = 0x8c 0xc0 value [ax] modify exact [ax];
u8 FN x_57ca_008a(void FAR * FAR *p)
{
  volatile u16 st[5];   /* ax bx cx dx es as the last callee or loop test left them */
  struct { u16 pad[2]; char b[0x3c]; } fb;  /* b at bp-0x50 as in the original (the DOS open gets
                                                its offset), frame depth 0x54 */
  int h, i;
  h = f_1337_0061(f_1337_007a((char FAR*)fb.b, MK_DG(0x6a89), MK_DG(0x8c6c)));
  if (h < 0) return (u8)h;
  st[0] = get_ax(); st[1] = get_bx(); st[2] = get_cx(); st[3] = get_dx(); st[4] = get_es();
  for (i = 0; i < 6; i++) {
    u16 FAR *q = (u16 FAR*)&p[i];
    st[0] = q[0] | q[1]; st[1] = (u16)p + (u16)i * 4; st[4] = (u16)((u32)p >> 16);
    if (st[0] != 0) {
      u16 lo = q[0], hi = q[1];
      push_w(hi); push_w(lo); push_w(h);
      set_es((u16)((u32)p >> 16));
      pin_abcd((u16)i * 4, (u16)p + (u16)i * 4, st[2], st[3], i, h);
      f_132e_0039();
      st[0] = get_ax(); st[1] = get_bx(); st[2] = get_cx(); st[3] = get_dx(); st[4] = get_es();
      pop_6();
    }
  }
  push_w(h);
  set_es(st[4]);
  pin_abcd(st[0], st[1], st[2], st[3], 6, h);
  f_0000_2225();
  pop_2();
  return get_al();
}
