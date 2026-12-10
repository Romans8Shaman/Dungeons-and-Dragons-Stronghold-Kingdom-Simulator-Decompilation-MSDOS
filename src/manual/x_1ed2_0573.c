/* sks: ret=void near=0 */
/* Auto C, register-mirrored (mandate part 139). The C logic was
   already faithful. The sole deep DIFF was DX at the f_12d3_002a
   call: the original computes the third argument in DX
   (imul for g_897c * 0x140, then DX = g_897e + product low) and
   leaves it there, with AX = the product's low word; Watcom left
   DX = DGROUP from its far-global reads, and f_12d3_002a's subtree
   observes DX at its int instructions. At f_1337_0070 the original
   has AX = ES = DGROUP and DX/BX/CX/SI/DI as f_12d3_002a left them.
   Arguments are pushed with pushw in the original's exact push
   order, every register is set immediately before each no-arg
   prototype call, and the second call's registers are captured
   from the first call's exit. */
#include "ghidra.h"
#include "regmirror.h"
extern u8 FAR g_015f;
extern u16 FAR g_0434;
extern u16 FAR g_0436;
extern u16 FAR g_897c;
extern u16 FAR g_897e;
extern int FN f_12d3_002a_na();
#pragma aux f_12d3_002a_na "_f_12d3_002a" modify exact [ax bx cx dx si di es];
extern int FN f_1337_0070_na();
#pragma aux f_1337_0070_na "_f_1337_0070" modify exact [ax bx cx dx si di es];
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
void pushw(u16 v);
#pragma aux pushw = 0x50 parm [ax] modify exact [sp];
void drop8(void);
#pragma aux drop8 = 0x83 0xc4 0x08 modify exact [sp];
void drop4(void);
#pragma aux drop4 = 0x83 0xc4 0x04 modify exact [sp];

void FN x_1ed2_0573(void)
{
  volatile u16 a3, plo, v434, v436, bxc, cxc, sic, dic;
  volatile u16 bxc2, cxc2, sic2, dic2, dxc2, dgseg0;

  if ((g_015f != '\0') && (g_0434 != 0 || g_0436 != 0)) {
    g_015f = '\0';
    v434 = g_0434; v436 = g_0436;
    plo = (u16)(g_897c * 0x140);
    a3 = g_897e + plo;
    bxc = rm_get_bx(); cxc = rm_get_cx(); sic = rm_get_si(); dic = rm_get_di();
    dgseg0 = DGSEG;
    pushw(0xa000);
    pushw(a3);
    pushw(v436);
    pushw(v434);
    rm_set_di(dic); rm_set_si(sic); rm_set_bx(bxc); rm_set_cx(cxc);
    rm_set_dx(a3); rm_set_ax(plo);
    f_12d3_002a_na();
    drop8();
    dxc2 = rm_get_dx(); bxc2 = rm_get_bx(); cxc2 = rm_get_cx();
    sic2 = rm_get_si(); dic2 = rm_get_di();
    v434 = g_0434; v436 = g_0436;
    pushw(v436);
    pushw(v434);
    rm_set_di(dic2); rm_set_si(sic2); rm_set_bx(bxc2); rm_set_cx(cxc2);
    rm_set_dx(dxc2); rm_set_ax(dgseg0);
    f_1337_0070_na();
    drop4();
    g_0436 = 0;
    g_0434 = 0;
  }
  return;
}
