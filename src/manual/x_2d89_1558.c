/* sks: ret=void near=0 args=--budget 9000000 --plant !d0448=a000|a800,!d0430=a000|a800 */
/* Manual port (2026-12-08 continuation) of the big map renderer at 2d89:1558.
   Hand-ported from the disassembly (the g2c auto draft garbles the pointer
   prefetch). The original: clamp g_9010 = g_899f-0x35 and g_900e = g_899d-0x18
   into the visible window; then for 0x30 rows, walk four far pointers over the
   tile planes (byte planes pA = next row / pB = this row at seg g_8a07, word
   planes pC = this row / pD = previous row at seg g_8a0b), prefetched one cell
   ahead; per cell call f_12ef_0057 twice (chained) and f_12a6_00f7/00fc, plus
   f_2d89_0883 when the top bits of either word are set; after each row
   f_2d89_0c22(0x69, row). The draw calls f_12a6_00f7/00fc really take five
   args (x, y, val2, val1, seg): the original's stack only shows three pushes
   because the last two slots are the two f_12ef_0057 calls' deferred-cleanup
   leftovers (the first result and saved448, which is the framebuffer
   segment) -- the C passes all five explicitly. Then f_2d89_135d /
   f_2d89_1b3b, the border box via f_12a6_009d / f_12da_0025, f_2d89_0e03,
   and (when g_7144 == 0) a name print: f_1379_0043(...), sprintf
   (f_1337_007a) of DG:0x864 into the frame buffer, f_12c4_002f(result,
   g_8a21, g_8a23, 0x13f) -- the original's stack shows Borland's deferred
   cleanup / shared argument slots across those three calls; the C below
   writes the same statements plainly.
   Frame is the original's sub sp,0x78 / push si / push di, as ONE array so
   every slot sits at the original's exact offset (wild draws can land on
   the frame in randomized trials, so slot-for-slot identity matters --
   separate locals did not keep it). W(K) is the word at [bp-K]:
   0x02 saved g_0430, 0x04/0x06 pA seg/off, 0x08/0x0a pB, 0x0c/0x0e pC,
   0x10/0x12 pD, 0x14 row, 0x16 y, 0x18 prevA, 0x1a curA, 0x1c prevB,
   0x1e curB, 0x20 saved g_0448, 0x22 box x, 0x24 box y, 0x26 wC, 0x28 wD,
   0x2a/0x2c the two f_12ef_0057 results (dead space in the original's
   buffer span, only used before sprintf runs), buffer at [bp-0x78].
   The plane dereferences go through the ld8/ld16 aux helpers below: real
   far-pointer locals made Watcom cache the pointers in SI/DI inside the
   loop (and building pointers from seg/off words made it scratch SI/DI
   for the es: loads), destroying the mirror either way.
   SI = screen x (0xc, +2 per cell), DI = column, via the register mirror;
   both are set only after the row setup, which is free to scratch them.
   Required plants (PROOF part 15 rule): g_0448/g_0430 are the screen
   segments (pristine a000, as planted for x_1ed2_10c7 / x_20bf_028c).
   Byte-randomising a segment global can make it alias the live stack
   (e.g. trial 5: ES=9500, the draw's stosw at 1e00:06a7 overwrites the
   draw callee's own saved-DI slot at phys 9fe6a, DI comes back f2f2 and
   the original runs wild for >9M instructions while the C, whose stack
   layout differs, completes) -- a harness artefact of exactly the part
   15 kind, not a behaviour difference. The plant keeps both segments at
   realistic screen values (a000 VGA / a800) in every trial.
   The deep gate additionally uses --stk-filter-callees (audit only,
   PROOF continuation part 1): deep-randomised plane segments can alias
   the live stack the same way (g_8a07 = 9ea7 in deep trial 121), and
   those trials are excluded with the 90% guard (394 OK / 0 DIFF /
   3 budget / 3 stkalias). */
#include "ghidra.h"
#include "regmirror.h"
extern u16 FAR g_042c;
extern u16 FAR g_042e;
extern u16 FAR g_0430;
extern u16 FAR g_0448;
extern u8 FAR g_7144;
extern u16 FAR g_899d;
extern u16 FAR g_899f;
extern u16 FAR g_8a05;
extern u16 FAR g_8a07;
extern u16 FAR g_8a09;
extern u16 FAR g_8a0b;
extern u16 FAR g_8a21;
extern u16 FAR g_8a23;
extern u16 FAR g_900e;
extern u16 FAR g_9010;
extern int FN f_12a6_009d();
extern int FN f_12a6_00f7();
extern int FN f_12a6_00fc();
extern int FN f_12c4_002f();
extern int FN f_12da_0025();
extern int FN f_12ef_0057();
extern char FAR * FN f_1337_007a();
extern int FN f_1379_0043();
extern int FN f_2d89_0883();
extern int FN f_2d89_0c22();
extern int FN f_2d89_0e03();
extern int FN f_2d89_135d();
extern int FN f_2d89_1b3b();

u8 ld8(u16 seg, u16 off);
#pragma aux ld8 = "mov es,ax" "mov bx,dx" "mov al,byte ptr es:[bx]" parm [ax] [dx] value [al] modify exact [es bx];
u16 ld16(u16 seg, u16 off);
#pragma aux ld16 = "mov es,ax" "mov bx,dx" "mov ax,word ptr es:[bx]" parm [ax] [dx] value [ax] modify exact [es bx];

#define W(K) F[(0x78-(K))/2]
#define saved430 W(0x02)
#define pAseg W(0x04)
#define pAoff W(0x06)
#define pBseg W(0x08)
#define pBoff W(0x0a)
#define pCseg W(0x0c)
#define pCoff W(0x0e)
#define pDseg W(0x10)
#define pDoff W(0x12)
#define row W(0x14)
#define yscr W(0x16)
#define prevA W(0x18)
#define curA W(0x1a)
#define prevB W(0x1c)
#define curB W(0x1e)
#define saved448 W(0x20)
#define bx0 W(0x22)
#define by0 W(0x24)
#define wC W(0x26)
#define wD W(0x28)
#define rr W(0x2a)
#define r1 W(0x2c)

void FN x_2d89_1558(void)
{
  volatile u16 F[0x3c];

  rm_save_sidi();
  g_9010 = g_899f - 0x35;
  g_900e = g_899d - 0x18;
  if ((s16)g_9010 < 0) g_9010 = 0;
  if ((s16)g_900e < 0) g_900e = 0;
  if ((u16)(g_9010 + 0x69) > 0x92) g_9010 = 0x29;
  if ((u16)(g_900e + 0x2f) > 0x3a) g_900e = 0xb;
  saved448 = g_0448;
  yscr = 7;
  row = 0;
  while ((s16)row < 0x30) {
    pAseg = g_8a07;
    pAoff = (u16)((s16)(g_900e + row) * 0x94) + g_8a05 + g_9010 + 0x94;
    pBseg = g_8a07;
    pBoff = (u16)((s16)(g_900e + row) * 0x94) + g_8a05 + g_9010;
    pCseg = g_8a0b;
    pCoff = (u16)((s16)(g_900e + row) * 0x128) + g_8a09 + (u16)(g_9010 * 2);
    if ((s16)(g_900e + row) > 0) {
      pDseg = g_8a0b;
      pDoff = (u16)((s16)(g_900e + row) * 0x128) + g_8a09 + (u16)(g_9010 * 2) - 0x128;
    } else {
      pDseg = pCseg;
      pDoff = pCoff;
    }
    curA = (u16)(s16)(s8)ld8(pAseg, pAoff); pAoff++;
    curB = (u16)(s16)(s8)ld8(pBseg, pBoff); pBoff++;
    rm_set_si(0xc);
    rm_set_di(0);
    while (rm_get_di() < 0x69) {
      prevA = curA;
      prevB = curB;
      curA = (u16)(s16)(s8)ld8(pAseg, pAoff); pAoff++;
      curB = (u16)(s16)(s8)ld8(pBseg, pBoff); pBoff++;
      wC = ld16(pCseg, pCoff); pCoff += 2;
      wD = ld16(pDseg, pDoff); pDoff += 2;
      if (wC & 4) {
        r1 = (u16)f_12ef_0057((s16)prevA, (s16)curA, (s16)curB, (u8)wC, 2, saved448);
        rr = (u16)f_12ef_0057((s16)prevB, (s16)curB, (s16)prevA, (u8)wC, 1, (s16)r1);
        f_12a6_00fc(rm_get_si(), (u8)yscr, (s16)rr, (s16)r1, saved448);
      } else {
        r1 = (u16)f_12ef_0057((s16)prevA, (s16)curA, (s16)prevB, (u8)wC, 1, saved448);
        rr = (u16)f_12ef_0057((s16)prevB, (s16)curB, (s16)curA, (u8)wC, 2, (s16)r1);
        f_12a6_00f7(rm_get_si(), (u8)yscr, (s16)rr, (s16)r1, saved448);
      }
      if ((wC | wD) & 0xc000) {
        f_2d89_0883(rm_get_si(), (s16)yscr, (wD >> 14) & 3, (wC >> 14) & 3, saved448);
      }
      rm_set_di(rm_get_di() + 1);
      rm_set_si(rm_get_si() + 2);
    }
    f_2d89_0c22(0x69, (s16)row);
    row++;
    yscr += 3;
  }
  f_2d89_135d();
  f_2d89_1b3b();
  bx0 = (u16)((g_899f - g_9010) * 2 + 7);
  by0 = (u16)((g_899d - g_900e) * 3 + 8);
  f_12a6_009d((s16)bx0, (s16)bx0 + 9, (s16)by0, 0xe0, MK_DG(0x440));
  f_12a6_009d((s16)bx0, (s16)bx0 + 9, (s16)by0 + 4, 0xe0, MK_DG(0x440));
  f_12da_0025((s16)bx0, (s16)by0, (s16)bx0, (s16)by0 + 4, 0xe0, MK_DG(0x440));
  f_12da_0025((s16)bx0 + 9, (s16)by0, (s16)bx0 + 9, (s16)by0 + 4, 0xe0, MK_DG(0x440));
  f_2d89_0e03();
  saved430 = g_0430;
  g_0430 = g_0448;
  g_042c = 0xb6;
  g_042e = 10;
  if (g_7144 == 0) {
    rr = (u16)f_1379_0043(g_899f, g_899d, g_8a21, g_8a23, 0x13f, 0xe0);
    f_12c4_002f((char FAR*)f_1337_007a((char FAR*)F, (char FAR*)MK_FP(DGSEG, 0x864), (s16)rr),
                g_8a21, g_8a23, 0x13f);
  }
  g_0430 = saved430;
  rm_rest_sidi();
}
