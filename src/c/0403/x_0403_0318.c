/* sks: ret=void near=1 args=--cmp-dxcf --cmp-regs */
/* x_0403_0318 -- VROOMM overlay-manager internal (segment 0403).
   Near function, no frame, no stack args; all state in the
   manager globals (DS-relative) and registers. Original
   (0x318-0x3d7):
     cx = [0x122]; [0x12c] = cx; bx = cx; si = [0x124];
     di = [0x126]; push ds
     loop1: ds = cx; cx = ds:[0x12]; jcxz done1; es = cx;
       ax = es:[4]; dx = es:[6]; ax -= ds:[4]; dx -= ds:[6];
       cx = 0x10; div cx; ax += si; cmp ax, di; ja done1;
       ds:[0x10] = si; si = ax; cx = es; ds:[0x1c] = cx;
       bx = ds; jmp loop1
     done1: ds = bx; [0x1c] = 0 (DS=bx); pop ds; [0x120] = si;
       ax = [0x124]; si -= ax; je clc_ret
       cl = 4; rol si, cl; di = si & 0xf; si &= 0xfff0;
       es = [0x12c]; dx = es:[4]; cx = es:[6]; call 0x3e5;
       jb ret (CF kept)
     loop2: ax = [0x12c]; push ds; es = ax;
       cx = es:[0xa]; jcxz +3; call 0x41e;
       cmp word es:[0xc], 0; je +3; call 0x690;
       ax = es:[0x10]; dec ax; ds = ax; [0xe] = es;
       push es; ax = bx = 0xffff; ds = cs:[2]; lcall [0x86];
       pop es; ax = es:[0x1c]; jne loop2 (to es = ax)
       pop ds
     clc_ret: clc; ret
   Port notes: the chain walk (loop1) has no calls, so it is
   reformulated with ES-based segment helpers; every value the
   original keeps in a register across a call or to the return
   (BX, CX at the loop1 exits, SI/DI at the 0x3e5 call and at
   the returns, DX/CX at the 0x3e5 call, AX = [0x124] at the
   si==0 return) is re-established with mov helpers immediately
   before the point of use, and all C temporaries are volatile
   (frame memory) so the compiler cannot park them in compared
   registers. The 0x3e5 carry exit uses a flags-only helper
   (jae over a ret) so CF reaches the return untouched. DS is
   never switched outside push/pop helpers, so current-DS
   reads/writes hit the entry DS exactly as the original's do. */

#include "ghidra.h"
extern int __near __cdecl n_03e5();
extern int __near __cdecl n_041e();
extern int __near __cdecl n_0690();

void push_ax(void);
#pragma aux push_ax = 0x50 modify exact [sp];
void pop_ax(void);
#pragma aux pop_ax = 0x58 modify exact [ax sp];
void push_es(void);
#pragma aux push_es = 0x06 modify exact [sp];
void pop_es(void);
#pragma aux pop_es = 0x07 modify exact [es sp];
void do_clc(void);     /* clc */
#pragma aux do_clc = 0xf8 modify exact [];
void cf_ret(void);     /* jae +1; ret -- returns at once when CF=1 */
#pragma aux cf_ret = 0x73 0x01 0xc3 modify exact [];
u16 rd_cur(u16 off);   /* mov ax, [bx] (DS = entry DS) */
#pragma aux rd_cur parm [bx] = 0x8b 0x07 value [ax] modify exact [ax];
void wr_cur(u16 off, u16 v); /* mov [bx], ax */
#pragma aux wr_cur parm [bx] [ax] = 0x89 0x07 modify exact [];
u16 rd124(void);       /* mov ax, [0x124] */
#pragma aux rd124 = 0xa1 0x24 0x01 value [ax] modify exact [ax];
u16 rd_ds12(u16 s);    /* push ds; mov ds, ax; mov ax, [0x12]; pop ds -- the original reads the chain via DS, so ES must not move */
#pragma aux rd_ds12 parm [ax] = 0x1e 0x8e 0xd8 0xa1 0x12 0x00 0x1f value [ax] modify exact [ax];
u16 rd_ds04(u16 s);    /* push ds; mov ds, ax; mov ax, [4]; pop ds */
#pragma aux rd_ds04 parm [ax] = 0x1e 0x8e 0xd8 0xa1 0x04 0x00 0x1f value [ax] modify exact [ax];
u16 rd_ds06(u16 s);    /* push ds; mov ds, ax; mov ax, [6]; pop ds */
#pragma aux rd_ds06 parm [ax] = 0x1e 0x8e 0xd8 0xa1 0x06 0x00 0x1f value [ax] modify exact [ax];
u16 rd_es04(void);     /* mov ax, es:[4] (ES already loaded, as in the original) */
#pragma aux rd_es04 = 0x26 0xa1 0x04 0x00 value [ax] modify exact [ax];
u16 rd_es06(void);     /* mov ax, es:[6] */
#pragma aux rd_es06 = 0x26 0xa1 0x06 0x00 value [ax] modify exact [ax];
u16 rd_seg04(u16 s);   /* mov es, ax; mov ax, es:[4] */
#pragma aux rd_seg04 parm [ax] = 0x8e 0xc0 0x26 0xa1 0x04 0x00 value [ax] modify exact [ax es];
u16 rd_seg06(u16 s);   /* mov es, ax; mov ax, es:[6] */
#pragma aux rd_seg06 parm [ax] = 0x8e 0xc0 0x26 0xa1 0x06 0x00 value [ax] modify exact [ax es];
void wr_ds10(u16 s, u16 v); /* push ds; mov ds, ax; mov [0x10], cx; pop ds */
#pragma aux wr_ds10 parm [ax] [cx] = 0x1e 0x8e 0xd8 0x89 0x0e 0x10 0x00 0x1f modify exact [];
void wr_ds1c(u16 s, u16 v); /* push ds; mov ds, ax; mov [0x1c], cx; pop ds */
#pragma aux wr_ds1c parm [ax] [cx] = 0x1e 0x8e 0xd8 0x89 0x0e 0x1c 0x00 0x1f modify exact [];
u32 div16(u16 hi, u16 lo);   /* mov cx, 0x10; div cx -> dx:ax */
#pragma aux div16 parm [dx] [ax] = 0xb9 0x10 0x00 0xf7 0xf1 value [dx ax] modify exact [ax cx dx];
void set_es(u16 v);    /* mov es, ax */
#pragma aux set_es parm [ax] = 0x8e 0xc0 modify exact [es];
void set_bx(u16 v);    /* mov bx, ax */
#pragma aux set_bx parm [ax] = 0x89 0xc3 modify exact [bx];
void set_cx(u16 v);    /* mov cx, ax */
#pragma aux set_cx parm [ax] = 0x89 0xc1 modify exact [cx];
void set_dx(u16 v);    /* mov dx, ax */
#pragma aux set_dx parm [ax] = 0x89 0xc2 modify exact [dx];
void set_si(u16 v);    /* mov si, ax */
#pragma aux set_si parm [ax] = 0x89 0xc6 modify exact [si];
void set_di(u16 v);    /* mov di, ax */
#pragma aux set_di parm [ax] = 0x89 0xc7 modify exact [di];
u16 rd_es0a_cx(void);  /* mov cx, es:[0xa]; mov ax, cx */
#pragma aux rd_es0a_cx = 0x26 0x8b 0x0e 0x0a 0x00 0x89 0xc8 value [ax] modify exact [ax cx];
u16 rd_es0c(void);     /* mov ax, es:[0xc] */
#pragma aux rd_es0c = 0x26 0xa1 0x0c 0x00 value [ax] modify exact [ax];
u16 rd_es10d(void);    /* mov ax, es:[0x10]; dec ax */
#pragma aux rd_es10d = 0x26 0xa1 0x10 0x00 0x48 value [ax] modify exact [ax];
u16 rd_es1c(void);     /* mov ax, es:[0x1c] */
#pragma aux rd_es1c = 0x26 0xa1 0x1c 0x00 value [ax] modify exact [ax];
u16 rd_cur12c(void);   /* mov ax, [0x12c] */
#pragma aux rd_cur12c = 0xa1 0x2c 0x01 value [ax] modify exact [ax];
void wr_ns_e(u16 ns);  /* push ds; mov ds, ax; mov [0xe], es; pop ds */
#pragma aux wr_ns_e parm [ax] = 0x1e 0x8e 0xd8 0x8c 0x06 0x0e 0x00 0x1f modify exact [];
void call86_ff(void);  /* mov ax, 0xffff; mov bx, ax; push ds; mov ds, cs:[2]; call far [0x86]; pop ds */
#pragma aux call86_ff = 0xb8 0xff 0xff 0x89 0xc3 0x1e 0x2e 0x8e 0x1e 0x02 0x00 0xff 0x1e 0x86 0x00 0x1f modify exact [ax bx];
u16 id_ax(u16 v);      /* mov ax, ax -- materialise a value in AX */
#pragma aux id_ax parm [ax] = 0x89 0xc0 value [ax] modify exact [];

#pragma aux x_0403_0318 "_*" modify [ax bx cx dx si di es];
void __near __cdecl x_0403_0318(void)
{
  volatile u16 s0, bxv, siv, lim, cur, n, cxexit;
  volatile u16 c4, c6, a4, a6, p0, t1, t2, cur2, nxt, ns, v;
  volatile u32 vv, r;
  volatile u16 rol;

  s0 = rd_cur(0x122);
  wr_cur(0x12c, s0);
  bxv = s0;
  siv = rd_cur(0x124);
  lim = rd_cur(0x126);
  cur = s0;
  cxexit = 0;
  for (;;) {
    n = rd_ds12(cur);
    if (n == 0) {
      cxexit = 0;
      break;
    }
    set_es(n);
    a4 = rd_es04();
    a6 = rd_es06();
    c4 = rd_ds04(cur);
    c6 = rd_ds06(cur);
    vv = ((u32)a6 << 16 | a4) - ((u32)c6 << 16 | c4);
    r = div16((u16)(vv >> 16), (u16)vv);
    t1 = (u16)r + siv;
    if (t1 > lim) {
      cxexit = 0x10;
      break;
    }
    wr_ds10(cur, siv);
    siv = t1;
    wr_ds1c(cur, n);
    bxv = cur;
    cur = n;
  }
  wr_ds1c(bxv, 0);
  wr_cur(0x120, siv);
  p0 = rd124();
  siv = siv - p0;
  if (siv == 0) {
    set_bx(bxv);
    set_cx(cxexit);
    set_di(lim);
    set_si(siv);
    rd124();
    do_clc();
    return;
  }
  rol = (u16)((siv << 4) | (siv >> 12));
  t1 = rd_seg04(s0);
  t2 = rd_seg06(s0);
  set_dx(t1);
  set_cx(t2);
  set_bx(bxv);
  set_di(rol & 0xf);
  set_si(rol & 0xfff0);
  set_es(s0);
  /* AX must be p0 at the call: reload it last */
  rd124();
  n_03e5();
  cf_ret();
  cur2 = rd_cur12c();
  for (;;) {
    set_es(cur2);
    v = rd_es0a_cx();
    if (v != 0) {
      id_ax(cur2);
      n_041e();
    }
    push_ax();
    v = rd_es0c();
    pop_ax();
    if (v != 0) {
      n_0690();
    }
    ns = rd_es10d();
    wr_ns_e(ns);
    push_es();
    call86_ff();
    pop_es();
    nxt = rd_es1c();
    if (nxt == 0) {
      break;
    }
    cur2 = nxt;
  }
  do_clc();
}
