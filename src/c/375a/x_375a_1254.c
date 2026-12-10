/* sks: ret=void near=0 */
/* r10 hand draft, register-mirrored (mandate part 136). The C
   logic was already faithful (walk the g_47fa cache list; free every
   loaded entry via f_375a_0718; if the freed entry's segment word
   equals g_9266, call f_375a_1133). The deep DIFFs were the
   register-leftover class. The original's registers at the calls:
   - f_12f8_0039: all entry leftovers (it runs before anything).
   - f_375a_0718: AX = (p+0x11)|(p+0x13) or-result, BX = DX = p_off,
     SI = the previous freed entry's segment word (caller's SI before
     the first free; the original loads SI only at 129d, after the
     free), DI = whatever the previous callee left.
   - f_375a_1133: AX = DGROUP segment (mov ax,0x1410 at 12b0),
     BX = p_off, DX = f_375a_0718's exit DX, SI = the just-freed
     segment word, DI = f_375a_0718's exit DI.
   Watcom uses SI:DI for the list pointer itself, so every call is
   preceded by staging the arguments in volatile locals, pushing them
   with push2args (Watcom's own arg pushes go via AX), and setting all
   five registers immediately before a no-arg prototype call. DI/DX
   are carried through capture chains where the original leaves them
   to the previous callee. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR * FAR g_47fa;
extern u16 FAR g_9266;
extern int FN f_12f8_0039();
extern int FN f_375a_0718_na();
#pragma aux f_375a_0718_na "_f_375a_0718" modify exact [ax bx cx dx si di es];
extern int FN f_375a_1133();
u16 rm_get_bx(void);
#pragma aux rm_get_bx = 0x8b 0xc3 value [ax] modify exact [ax];
void rm_set_bx(u16 v);
#pragma aux rm_set_bx = 0x8b 0xd8 parm [ax] modify exact [bx];
void rm_set_ax(u16 v);
#pragma aux rm_set_ax = parm [ax] modify exact [];
u16 rm_get_ax(void);
#pragma aux rm_get_ax = 0x90 value [ax] modify exact [];
u16 rm_get_dx(void);
#pragma aux rm_get_dx = 0x8b 0xc2 value [ax] modify exact [ax];
u16 rm_get_cx(void);
#pragma aux rm_get_cx = 0x8b 0xc1 value [ax] modify exact [ax];
void push2args(u16 hi, u16 lo);
#pragma aux push2args = 0x50 0x51 parm [ax] [cx] modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];

void FN x_375a_1254(void)
{
  volatile u16 bx0, dx0, ax0, di0, dgseg0;
  volatile u16 po, w11, w13, orv, sic, dic, dxc, cxc;
  volatile u8 FAR *p;
  u16 v;

  bx0 = rm_get_bx();
  dx0 = rm_get_dx();
  ax0 = rm_get_ax();
  di0 = rm_get_di();
  dgseg0 = DGSEG;
  sic = rm_get_si();
  dic = di0;
  dxc = dx0;
  cxc = rm_get_cx();
  rm_save_sidi();
  rm_set_bx(bx0);
  rm_set_dx(dxc);
  rm_set_cx(cxc);
  rm_set_ax(ax0);
  rm_set_di(dic);
  rm_set_si(sic);
  f_12f8_0039(1);
  dic = rm_get_di();
  dxc = rm_get_dx();
  cxc = rm_get_cx();
  p = g_47fa;
  while (p != 0) {
    w11 = *(u16 FAR*)(p + 0x11);
    w13 = *(u16 FAR*)(p + 0x13);
    orv = w11 | w13;
    if (orv != 0) {
      po = (u16)(u32)p;
      push2args(w13, w11);
      rm_set_di(dic);
      rm_set_si(sic);
      rm_set_bx(po);
      rm_set_dx(po);
      rm_set_cx(cxc);
      rm_set_ax(orv);
      f_375a_0718_na();
      drop4();
      dic = rm_get_di();
      dxc = rm_get_dx();
      cxc = rm_get_cx();
      v = w13;
      sic = v;
      *(u16 FAR*)(p + 0x13) = 0;
      *(u16 FAR*)(p + 0x11) = 0;
      if (g_9266 == v) {
        po = (u16)(u32)p;
        rm_set_di(dic);
        rm_set_si(sic);
        rm_set_bx(po);
        rm_set_dx(dxc);
        rm_set_cx(cxc);
        rm_set_ax(dgseg0);
        f_375a_1133();
        dic = rm_get_di();
        dxc = rm_get_dx();
        cxc = rm_get_cx();
      }
    }
    p = *(u8 FAR* FAR*)(p + 9);
  }
  rm_rest_sidi();
}
