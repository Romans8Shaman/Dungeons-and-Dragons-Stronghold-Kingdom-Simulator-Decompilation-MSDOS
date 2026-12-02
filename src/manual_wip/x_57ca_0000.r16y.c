/* sks: ret=al near=0 */
/* r16y: load the 6 blocks saved by x_57ca_008a: name = sprintf(buf, DS:6a89, DGROUP:8c6c)
   (f_1337_007a), h = f_1337_0066(name) (open). If h < 0, clear p[0..5] and return AL = 0x14 (the
   low byte of the last i*4). Else p[i] = f_132e_0034(h) for i < 6, close h (f_0000_2225) and return
   its AL. The DOS calls in the callees see the caller's registers: SI = i, DI = h, and AX/BX/CX/DX/ES
   as the original leaves them (the open's, then AX:DX = last result, BX = &p[i], ES = p's segment;
   kept in st[]). The name buffer is at bp-0x50 and the frame is 0x54 bytes deep, as in the original. */
#include "ghidra.h"
extern char FAR * FN f_1337_007a();
extern int FN f_1337_0066();
extern void FN f_132e_0034(void);   /* returns DX:AX; read with the no-code pragmas below */
extern void FN f_0000_2225(void);
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
u8 get_al(void);
#pragma aux get_al = value [al] modify exact [];
void set_es(u16 v);
#pragma aux set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void pin6(u16 a, u16 b, u16 c, u16 d, u16 s, u16 t);
#pragma aux pin6 = parm [ax] [bx] [cx] [dx] [si] [di] modify exact [];
u16 get_ax(void);
#pragma aux get_ax = value [ax] modify exact [];
u16 get_bx(void);
#pragma aux get_bx = 0x89 0xd8 value [ax] modify exact [ax];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
u16 get_dx(void);
#pragma aux get_dx = 0x89 0xd0 value [ax] modify exact [ax];
u16 rd_ax(void);
#pragma aux rd_ax = value [ax] modify exact [];
u16 rd_cx(void);
#pragma aux rd_cx = value [cx] modify exact [];
u16 rd_dx(void);
#pragma aux rd_dx = value [dx] modify exact [];
u16 get_es(void);
#pragma aux get_es = 0x8c 0xc0 value [ax] modify exact [ax];
u8 FN x_57ca_0000(u32 FAR *p)
{
  volatile u16 st[5];   /* ax bx cx dx es */
  struct { u16 pad[2]; char b[0x3e]; } fb;
  int h, i;
  fb.pad[0] = 0;
  h = f_1337_0066(f_1337_007a((char FAR*)fb.b, MK_DG(0x6a89), MK_DG(0x8c6c)));
  if (h < 0) {
    for (i = 0; i < 6; i++) p[i] = 0;
    return 0x14;
  }
  st[1] = get_bx(); st[2] = get_cx(); st[3] = get_dx(); st[4] = get_es(); st[0] = h;
  for (i = 0; i < 6; i++) {
    u32 r;
    push_w(h);
    set_es(st[4]);
    pin6(st[0], st[1], st[2], st[3], i, h);
    f_132e_0034();
    st[2] = rd_cx(); st[3] = rd_dx(); st[0] = rd_ax();
    r = ((u32)st[3] << 16) | st[0];
    pop_2();
    p[i] = r;
    st[0] = (u16)r; st[1] = (u16)p + (u16)i * 4; st[3] = (u16)(r >> 16); st[4] = (u16)((u32)p >> 16);
  }
  push_w(h);
  set_es(st[4]);
  pin6(st[0], st[1], st[2], st[3], 6, h);
  f_0000_2225();
  pop_2();
  return get_al();
}
