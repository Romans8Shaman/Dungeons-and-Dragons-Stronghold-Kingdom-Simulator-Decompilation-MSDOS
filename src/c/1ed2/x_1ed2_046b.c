/* sks: ret=void near=0 */
/* Auto C, hand-fixed and register-mirrored (mandate part 140). Two
   defects in the auto C: (1) it read the struct's words 2/3 through
   MK_DG (DGROUP segment), but the original reads them through the
   far pointer stored in g_0434/g_0436 (les bx, es:[0x434];
   es:[bx+5] / es:[bx+7]); (2) its five separate locals were not the
   original's contiguous 5-word stack struct at [bp-0xa] that
   f_12de_0020 / f_12de_0025 receive by far pointer. The port builds
   the struct in one volatile array and mirrors the registers at
   all four calls: f_12de_0020 with AX = struct offset, BX = g_0434,
   ES = g_0436, the rest entry leftovers; the first f_12d3_002a with
   DX = the computed third argument, AX = the imul low word,
   BX/SI/DI/CX as f_12de_0020 left them; the second f_12d3_002a
   with AX = g_015f*4, DX = ES = DGROUP, BX = g_015f*4; f_12de_0025
   with AX = struct offset and the rest as the last f_12d3_002a
   left them. Arguments are pushed with aux helpers in the
   original's push order. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR g_015f;
extern u16 FAR g_0434;
extern u16 FAR g_0436;
extern u8 FAR g_896c;
extern u8 FAR g_897b;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern u16 FAR g_8b75;
extern u16 FAR g_8b77;
extern int FN f_12d3_002a_na();
#pragma aux f_12d3_002a_na "_f_12d3_002a" modify exact [ax bx cx dx si di es];
extern int FN f_12de_0020_na();
#pragma aux f_12de_0020_na "_f_12de_0020" modify exact [ax bx cx dx si di es];
extern int FN f_12de_0025_na();
#pragma aux f_12de_0025_na "_f_12de_0025" modify exact [ax bx cx dx si di es];
u16 rm_get_bx(void);
#pragma aux rm_get_bx = 0x8b 0xc3 value [ax] modify exact [ax];
void rm_set_bx(u16 v);
#pragma aux rm_set_bx = 0x8b 0xd8 parm [ax] modify exact [bx];
void rm_set_ax(u16 v);
#pragma aux rm_set_ax = parm [ax] modify exact [];
u16 rm_get_cx(void);
#pragma aux rm_get_cx = 0x8b 0xc1 value [ax] modify exact [ax];
u16 rm_get_dx(void);
#pragma aux rm_get_dx = 0x8b 0xc2 value [ax] modify exact [ax];
u16 rm_get_es(void);
#pragma aux rm_get_es = 0x8c 0xc0 value [ax] modify exact [ax];
void rm_set_es(u16 v);
#pragma aux rm_set_es = 0x8e 0xc0 parm [ax] modify exact [es];
u16 rm_get_ss(void);
#pragma aux rm_get_ss = 0x8c 0xd0 value [ax] modify exact [ax];
void pushw(u16 v);
#pragma aux pushw = 0x50 parm [ax] modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];

void FN x_1ed2_046b(void)
{
  volatile u16 st[5];
  volatile u16 a3, plo, v434, v436, ssval, stoff, t1, t2;
  volatile u16 bxc, cxc, dxc, esc, sic, dic, dgseg0;

  if (g_896c == '\0') {
    if ((((g_0434 != 0 || g_0436 != 0) &&
         (g_897b = g_897b + 1, 2 < g_897b)) &&
        (g_897b = 0, g_015f != 0)) && (g_015f < 5)) {
      v434 = g_0434; v436 = g_0436;
      st[0] = g_897e;
      st[1] = g_897c;
      st[2] = g_897e + *(u16 FAR*)MK_FP(v436, v434 + 5) - 1;
      st[3] = g_897c + *(u16 FAR*)MK_FP(v436, v434 + 7) - 1;
      st[4] = 0xa000;
      plo = (u16)(g_897c * 0x140);
      a3 = g_897e + plo;
      ssval = rm_get_ss();
      stoff = (u16)(u32)&st[0];
      bxc = rm_get_bx(); cxc = rm_get_cx(); dxc = rm_get_dx();
      esc = rm_get_es(); sic = rm_get_si(); dic = rm_get_di();
      dgseg0 = DGSEG;
      /* f_12de_0020(ss, &st): BX = g_0434, ES = g_0436, DX/CX/SI/DI entry */
      pushw(ssval); pushw(stoff);
      rm_set_di(dic); rm_set_si(sic); rm_set_es(v436); rm_set_bx(v434);
      rm_set_cx(cxc); rm_set_dx(dxc); rm_set_ax(stoff);
      f_12de_0020_na();
      drop4();
      bxc = rm_get_bx(); cxc = rm_get_cx(); sic = rm_get_si(); dic = rm_get_di();
      /* f_12d3_002a(g_0434, g_0436, a3, 0xa000) */
      pushw(0xa000); pushw(a3); pushw(v436); pushw(v434);
      rm_set_di(dic); rm_set_si(sic); rm_set_es(dgseg0); rm_set_bx(bxc);
      rm_set_cx(cxc); rm_set_dx(a3); rm_set_ax(plo);
      f_12d3_002a_na();
      drop8();
      bxc = rm_get_bx(); cxc = rm_get_cx(); dxc = rm_get_dx();
      esc = rm_get_es(); sic = rm_get_si(); dic = rm_get_di();
      if (g_015f < 4) {
        t1 = ((u16 FAR*)&g_8b75)[(u16)g_015f * 2];
        t2 = ((u16 FAR*)&g_8b77)[(u16)g_015f * 2];
        pushw(0xa000); pushw(a3); pushw(t2); pushw(t1);
        rm_set_di(dic); rm_set_si(sic); rm_set_es(dgseg0);
        rm_set_bx((u16)g_015f * 4); rm_set_cx(cxc);
        rm_set_dx(dgseg0); rm_set_ax((u16)g_015f * 4);
        f_12d3_002a_na();
        drop8();
        bxc = rm_get_bx(); cxc = rm_get_cx(); dxc = rm_get_dx();
        esc = rm_get_es(); sic = rm_get_si(); dic = rm_get_di();
      }
      /* f_12de_0025(ss, &st): rest as the last f_12d3_002a left them */
      pushw(ssval); pushw(stoff);
      rm_set_di(dic); rm_set_si(sic); rm_set_es(esc); rm_set_bx(bxc);
      rm_set_cx(cxc); rm_set_dx(dxc); rm_set_ax(stoff);
      f_12de_0025_na();
      drop4();
      g_015f = g_015f + 1;
    }
  }
  return;
}
