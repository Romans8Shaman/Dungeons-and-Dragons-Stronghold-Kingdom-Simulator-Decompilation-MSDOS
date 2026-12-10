/* sks: ret=void near=0 */
/* r16z: toggle the selection of unit k (record u = s_0726 + k*0x34, stats s = *(u+0x17)):
   s[0x33] ^= 1; when now selected: f_52b3_1353(s[0x1a]), s[0x33] |= 4 and f_1315_007a(word
   u+0x1b, 0, 0, &tmp); else s[0x33] &= ~4. Then s[0x33] &= ~2; f_52b3_06cd(u, 0, 0); and the
   status line f_52b3_24c2(sprintf(buf, ..)): unselected "<g_63b1>" with f_1322_0025(type name
   *(*(u+0x1d)+0x24)), selected "<g_63c8>" with f_52b3_12b7(k, buf2).
   Locals one struct in the original's frame layout (buf2 -d0, buf -80, tmp -08, word -02). */
#include "ghidra.h"
extern char FAR s_0726[];
extern char __near g_63b1[];
extern char __near g_63c8[];
extern int FN f_1315_007a();
extern char FAR * FN f_1322_0025();
extern char FAR * FN f_1337_007a();
extern int FN f_52b3_06cd();
extern char FAR * FN f_52b3_12b7();
extern int FN f_52b3_1353();
extern int FN f_52b3_24c2();
/* *(far*)(s_0726 + k*0x34 + 0x17 / 0x1d) as the original reads it (DX = the segment after, no
   SI); the segment comes from C (parm dx) */
u8 FAR *u_17(u16 seg);
#pragma aux u_17 = 0x52 0x8a 0x46 0x06 0xb4 0x00 0xba 0x34 0x00 0xf7 0xea 0x07 0x8c 0xc2 0x8b 0xd8 0x26 0xc4 0x5f 0x17 \
  parm [dx] value [es bx] modify exact [ax bx dx es];
u8 FAR *u_1d(u16 seg);
#pragma aux u_1d = 0x52 0x8a 0x46 0x06 0xb4 0x00 0xba 0x34 0x00 0xf7 0xea 0x07 0x8c 0xc2 0x8b 0xd8 0x26 0xc4 0x5f 0x1d \
  parm [dx] value [es bx] modify exact [ax bx dx es];
#define SEG0726 ((u16)((u32)(void FAR*)s_0726 >> 16))
#define U ((u8 FAR*)s_0726 + k * 0x34)
#define S u_17(SEG0726)
#define NAME (*(char FAR * volatile FAR*)(u_1d(SEG0726) + 0x24))
void FN x_52b3_13a1(volatile u8 k)
{
  volatile struct { char b2[0x50]; char b1[0x78]; u8 t[6]; u16 w; } L;
  S[0x33] ^= 1;
  if (S[0x33] & 1) {
    f_52b3_1353(S[0x1a]);
    S[0x33] |= 4;
    L.w = *(volatile u16 FAR*)(U + 0x1b);
    f_1315_007a(L.w, 0, 0, (u8 FAR*)L.t);
  } else S[0x33] &= 0xfb;
  S[0x33] &= 0xfd;
  f_52b3_06cd(U, 0, 0);
  if (!(S[0x33] & 1))
    f_52b3_24c2(f_1337_007a((char FAR*)L.b1, (char FAR*)g_63b1, f_1322_0025(NAME)));
  else
    f_52b3_24c2(f_1337_007a((char FAR*)L.b1, (char FAR*)g_63c8, f_52b3_12b7(k, (char FAR*)L.b2)));
}

/* PARKED r16z (new draft, box): no SI use (unit pointers through helpers). Default
   200/0/200, deep 198/1/201: one trial where the original crashes (unmapped read at 7780:b46e,
   inside a callee) and ours returns normally; not traced. */

/* MANDATE RUN (2026-12-09, part 120): default gate fully clean
   (200/0/200); deep 198/1/201, the sole DIFF (trial 277) traced:
   first difference an inert entry AX at f_52b3_1353 (dead register),
   the consequential split is the original crashing on an unmapped
   read through the wild type-name pointer downstream
   (analysis/deviation/13a1/run1/). Promoted under CHANGES.md
   deviation D18 into the FUNCTIONAL count only. */
