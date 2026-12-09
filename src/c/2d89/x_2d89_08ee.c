/* sks: ret=void near=0 args=--budget 3000000 --plant !d0466=a000|a800 */
/* Manual port (2026-12-08 continuation) of the minimap renderer at
   2d89:08ee, the small sibling of x_2d89_1558. It sets the minimap
   window g_900c = g_899f-0x11, g_900a = g_899d-8, clamped: negative
   -> 0; (s16)(g_900c+0x22) > 0x92 -> g_900c = 0x70;
   (s16)(g_900a+0xf) > 0x3a -> g_900a = 0x2b (signed compares, unlike
   1558's unsigned ones). Then 16 rows x 35 cols of the same
   four-plane prefetch walk as 1558 (byte planes at seg g_8a07, word
   planes at seg g_8a0b), SI = screen x starting at 0xef (+2 per
   cell), y starting at 7 (+3 per row), draws through the segment in
   g_0466 with the same f_12ef_0057 chain and f_12a6_00f7/00fc
   five-arg convention as 1558 (last two args arrive via the 0057
   calls' deferred-cleanup leftovers in the original; the C passes
   all five explicitly), f_2d89_0883 on the top-bit test, and the
   same border box (pointer DG:0x45e) after f_2d89_06a2(), finishing
   with f_2d89_0472().
   Frame is the original's sub sp,0x26 as one array: W(K) = word at
   [bp-K]: 0x02 saved g_0466, 0x04 row, 0x06 y, 0x08 box x, 0x0a box
   y, 0x0c/0x0e pA seg/off, 0x10/0x12 pB, 0x14/0x16 pC, 0x18/0x1a pD,
   0x1c prevA, 0x1e curA, 0x20 prevB, 0x22 curB, 0x24 wC, 0x26 wD.
   The two f_12ef_0057 results are kept in the bx0/by0 slots, which
   are dead until the tail (the original keeps the results in
   registers/leftover stack slots).
   Required plant for g_0466 per the PROOF part 15 rule, exactly as
   for x_2d89_1558's g_0448/g_0430: it is a screen segment (pristine
   a000); byte-randomising it can alias the live stack under the
   draws, a harness artefact, not a behaviour difference. The deep
   gate may need --stk-filter-callees for the plane segments, as
   with 1558. */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR g_0466;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a05;
extern u16 FAR g_8a07;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern u16 FAR g_900a;
extern u16 FAR g_900c;
extern int FN f_12a6_009d();
extern int FN f_12a6_00f7();
extern int FN f_12a6_00fc();
extern int FN f_12da_0025();
extern int FN f_12ef_0057();
extern int FN f_2d89_0472();
extern int FN f_2d89_06a2();
extern int FN f_2d89_0883();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];

#define W(K) F[(0x26-(K))/2]
#define saved466 W(0x02)
#define row W(0x04)
#define yscr W(0x06)
#define bx0 W(0x08)
#define by0 W(0x0a)
#define pAseg W(0x0c)
#define pAoff W(0x0e)
#define pBseg W(0x10)
#define pBoff W(0x12)
#define pCseg W(0x14)
#define pCoff W(0x16)
#define pDseg W(0x18)
#define pDoff W(0x1a)
#define prevA W(0x1c)
#define curA W(0x1e)
#define prevB W(0x20)
#define curB W(0x22)
#define wC W(0x24)
#define wD W(0x26)
#define rr W(0x08)
#define r1 W(0x0a)

void FN x_2d89_08ee(void)
{
  volatile u16 F[0x13];

  rm_save_sidi();
  g_900c = g_899f - 0x11;
  g_900a = g_899d - 8;
  if ((s16)g_900c < 0) g_900c = 0;
  if ((s16)g_900a < 0) g_900a = 0;
  if ((s16)(g_900c + 0x22) > 0x92) g_900c = 0x70;
  if ((s16)(g_900a + 0xf) > 0x3a) g_900a = 0x2b;
  yscr = 7;
  saved466 = g_0466;
  row = 0;
  while ((s16)row < 0x10) {
    pAseg = g_8a07;
    pAoff = (u16)((s16)(g_900a + row) * 0x94) + g_8a05 + g_900c + 0x94;
    pBseg = g_8a07;
    pBoff = (u16)((s16)(g_900a + row) * 0x94) + g_8a05 + g_900c;
    pCseg = g_8a0b;
    pCoff = (u16)((s16)(g_900a + row) * 0x128) + g_8a09 + (u16)(g_900c * 2);
    if ((s16)(g_900a + row) > 0) {
      pDseg = g_8a0b;
      pDoff = (u16)((s16)(g_900a + row) * 0x128) + g_8a09 + (u16)(g_900c * 2) - 0x128;
    } else {
      pDseg = pCseg;
      pDoff = pCoff;
    }
    curA = (u16)(s16)(s8)ld8(pAseg, pAoff); pAoff++;
    curB = (u16)(s16)(s8)ld8(pBseg, pBoff); pBoff++;
    rm_set_si(0xef);
    rm_set_di(0);
    while (rm_get_di() < 0x23) {
      prevA = curA;
      prevB = curB;
      curA = (u16)(s16)(s8)ld8(pAseg, pAoff); pAoff++;
      curB = (u16)(s16)(s8)ld8(pBseg, pBoff); pBoff++;
      wC = ld16(pCseg, pCoff); pCoff += 2;
      wD = ld16(pDseg, pDoff); pDoff += 2;
      if (wC & 4) {
        r1 = (u16)f_12ef_0057((s16)prevA, (s16)curA, (s16)curB, (u8)wC, 2, saved466);
        rr = (u16)f_12ef_0057((s16)prevB, (s16)curB, (s16)prevA, (u8)wC, 1, (s16)r1);
        f_12a6_00fc(rm_get_si(), (u8)yscr, (s16)rr, (s16)r1, saved466);
      } else {
        r1 = (u16)f_12ef_0057((s16)prevA, (s16)curA, (s16)prevB, (u8)wC, 1, saved466);
        rr = (u16)f_12ef_0057((s16)prevB, (s16)curB, (s16)curA, (u8)wC, 2, (s16)r1);
        f_12a6_00f7(rm_get_si(), (u8)yscr, (s16)rr, (s16)r1, saved466);
      }
      if ((wC | wD) & 0xc000) {
        f_2d89_0883(rm_get_si(), (s16)yscr, (wD >> 14) & 3, (wC >> 14) & 3, saved466);
      }
      rm_set_di(rm_get_di() + 1);
      rm_set_si(rm_get_si() + 2);
    }
    row++;
    yscr += 3;
  }
  f_2d89_06a2();
  bx0 = (u16)((g_899f - g_900c) * 2 + 0xea);
  by0 = (u16)((g_899d - g_900a) * 3 + 8);
  f_12a6_009d((s16)bx0, (s16)bx0 + 9, (s16)by0, 0xe0, MK_DG(0x45e));
  f_12a6_009d((s16)bx0, (s16)bx0 + 9, (s16)by0 + 4, 0xe0, MK_DG(0x45e));
  f_12da_0025((s16)bx0, (s16)by0, (s16)bx0, (s16)by0 + 4, 0xe0, MK_DG(0x45e));
  f_12da_0025((s16)bx0 + 9, (s16)by0, (s16)bx0 + 9, (s16)by0 + 4, 0xe0, MK_DG(0x45e));
  f_2d89_0472();
  rm_rest_sidi();
}
