/* sks: ret=dxax near=0 */
/* r11 hand draft, register-mirrored (mandate part 138). The C
   logic was already faithful (paragraph allocator: walk blocks via
   f_5236_0121, take the first free block big enough, split the rest
   via f_5236_01b9, return seg:0004). The deep DIFFs were the
   register-leftover class. The original holds the block segment in
   SI and paras in DI throughout (push/pop at entry/exit), calls the
   real f_0000_0a93 shift helper with DX:AX = (hi:lo)+0x13 and
   CL = 4, reaches f_5236_0121 with AX = paras (first call) then the
   previous block's size word, DX/BX/CX as the previous callee left
   them, ES = entry ES (first call) then the previous block segment,
   and reaches f_5236_01b9 with AX = ES = the split segment,
   DX = size - paras. All values are staged in volatile locals,
   arguments are pushed with aux helpers (Watcom's own pushes go via
   AX), and every register is set immediately before each no-arg
   prototype call, with capture chains where the original leaves a
   register to the previous callee. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR g_9266;
extern int FN f_0000_0a93_na();
#pragma aux f_0000_0a93_na "_f_0000_0a93" modify exact [ax bx cx dx si di es];
extern int FN f_5236_0121_na();
#pragma aux f_5236_0121_na "_f_5236_0121" modify exact [ax bx cx dx si di es];
extern int FN f_5236_01b9_na();
#pragma aux f_5236_01b9_na "_f_5236_01b9" modify exact [ax bx cx dx si di es];
u16 rm_get_bx(void);
#pragma aux rm_get_bx = 0x8b 0xc3 value [ax] modify exact [ax];
void rm_set_bx(u16 v);
#pragma aux rm_set_bx = 0x8b 0xd8 parm [ax] modify exact [bx];
void rm_set_ax(u16 v);
#pragma aux rm_set_ax = parm [ax] modify exact [];
u16 rm_get_ax(void);
#pragma aux rm_get_ax = 0x90 value [ax] modify exact [];
u16 rm_get_cx(void);
#pragma aux rm_get_cx = 0x8b 0xc1 value [ax] modify exact [ax];
u16 rm_get_dx(void);
#pragma aux rm_get_dx = 0x8b 0xc2 value [ax] modify exact [ax];
u16 rm_get_es(void);
#pragma aux rm_get_es = 0x8c 0xc0 value [ax] modify exact [ax];
void rm_set_es(u16 v);
#pragma aux rm_set_es = 0x8e 0xc0 parm [ax] modify exact [es];
void pushw(u16 v);
#pragma aux pushw = 0x50 parm [ax] modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x02 modify exact [sp];

u32 FN x_5236_01ed(u16 lo, u16 hi)
{
  volatile u16 paras, seg, sz, ns, flag, w8;
  volatile u16 bxc, cxc, dxc, esc, ax0121, es0121, vlo, vhi;
  volatile u32 v;

  v = ((u32)hi << 16 | lo) + 0x13;
  vlo = (u16)v; vhi = (u16)(v >> 16);
  bxc = rm_get_bx(); cxc = rm_get_cx(); dxc = rm_get_dx(); esc = rm_get_es();
  rm_save_sidi();
  /* f_0000_0a93: DX:AX = (hi:lo)+0x13, CL = 4; returns DX:AX >> 4 */
  rm_set_es(esc); rm_set_di(rm_get_di()); rm_set_si(rm_get_si());
  rm_set_bx(bxc); rm_set_cx((cxc & 0xff00) | 4); rm_set_dx(vhi); rm_set_ax(vlo);
  f_0000_0a93_na();
  paras = rm_get_ax();
  dxc = rm_get_dx(); bxc = rm_get_bx(); cxc = rm_get_cx(); esc = rm_get_es();
  ax0121 = paras; es0121 = esc;
  seg = 0;
  for (;;) {
    pushw(seg);
    rm_set_es(es0121); rm_set_di(paras); rm_set_si(seg); rm_set_bx(bxc);
    rm_set_cx(cxc); rm_set_dx(dxc); rm_set_ax(ax0121);
    f_5236_0121_na();
    drop2();
    seg = rm_get_ax();
    dxc = rm_get_dx(); bxc = rm_get_bx(); cxc = rm_get_cx();
    if (seg == 0) { rm_rest_sidi(); return 0; }
    if (seg >= g_9266) { rm_rest_sidi(); return 0; }
    flag = *(u16 FAR*)MK_FP(seg, 2);
    sz = *(u16 FAR*)MK_FP(seg, 0);
    ax0121 = sz; es0121 = seg;
    if (flag != 0) continue;
    if (paras > sz) continue;
    *(u16 FAR*)MK_FP(seg, 0) = paras;
    w8 = *(u16 FAR*)MK_FP(seg, 8);
    *(u16 FAR*)MK_FP(seg, 2) = w8;
    if (paras < sz) {
      ns = seg + paras;
      *(u16 FAR*)MK_FP(ns, 0) = sz - paras;
      *(u16 FAR*)MK_FP(ns, 2) = 0;
      *(u16 FAR*)MK_FP(ns, 8) = seg;
      pushw(ns);
      rm_set_es(ns); rm_set_di(paras); rm_set_si(seg); rm_set_bx(bxc);
      rm_set_cx(cxc); rm_set_dx(sz - paras); rm_set_ax(ns);
      f_5236_01b9_na();
      drop2();
    }
    rm_rest_sidi();
    return (u32)seg << 16 | 4;
  }
}
