/* sks: ret=dxax near=0 args=--plant r0=0,a1f9e0=ffff,a1f9e2=7fff */
/* r16y: cached file length of slot i. When the s_0ef4 dword at 0xaa0 + i*4 is still 0x7fffffff,
   open the slot's file (f_375a_0b70 with the s_0ef4 dword at i*4, returns a handle), store its length
   (f_0000_238b = RTL filelength) there and close it (f_0000_2225). Returns the cached dword (address
   taken, so DX:AX is exact). The DOS calls in the callees see the caller's registers, so they are
   reproduced: SI = i throughout, DI = the caller's DI and then the handle; before the open
   AX = ES = segment of s_0ef4, BX = i*4, CX/DX the caller's; before filelength AX = handle and
   BX/CX/DX/ES as the open left them; before close AX:DX = the length, BX = i*4, CX = ES = segment. */
#include "ghidra.h"
extern char FAR s_0ef4[];
extern int FN f_375a_0b70(void);
extern u32 FN f_0000_238b(void);
extern void FN f_0000_2225(void);
#define SEG0EF4 ((u16)((u32)(void FAR*)s_0ef4 >> 16))
#define T(o) (*(u16 FAR*)(s_0ef4 + (o)))
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_2(void);
#pragma aux pop_2 = 0x83 0xc4 0x02 modify exact [sp];
void pop_4(void);
#pragma aux pop_4 = 0x83 0xc4 0x04 modify exact [sp];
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
u16 get_di(void);
#pragma aux get_di = 0x89 0xf8 value [ax] modify exact [ax];
u16 get_es(void);
#pragma aux get_es = 0x8c 0xc0 value [ax] modify exact [ax];
u32 FN x_375a_0aa7(int i)
{
  u16 k = (u16)i * 4;
  if (T(0xaa2 + k) == 0x7fff && T(0xaa0 + k) == 0xffff) {
    volatile u16 st[5];   /* cx dx di, then bx es after the open */
    u16 h;
    u32 r;
    st[0] = get_cx(); st[1] = get_dx(); st[2] = get_di();
    push_w(T(k + 2)); push_w(T(k));
    set_es(SEG0EF4);
    pin6(SEG0EF4, k, st[0], st[1], (u16)i, st[2]);
    h = (u16)f_375a_0b70();
    st[0] = get_cx(); st[1] = get_dx(); st[3] = get_bx(); st[4] = get_es();
    pop_4();
    push_w(h);
    set_es(st[4]);
    pin6(h, st[3], st[0], st[1], (u16)i, h);
    r = f_0000_238b();
    pop_2();
    T(0xaa2 + k) = (u16)(r >> 16);
    T(0xaa0 + k) = (u16)r;
    push_w(h);
    set_es(SEG0EF4);
    pin6((u16)r, k, SEG0EF4, (u16)(r >> 16), (u16)i, h);
    f_0000_2225();
    pop_2();
  }
  return ((u32)T(0xaa2 + k) << 16) | T(0xaa0 + k);
}
