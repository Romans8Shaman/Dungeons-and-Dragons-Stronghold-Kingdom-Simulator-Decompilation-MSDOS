/* sks: ret=void near=0 */
/* r16z: move sprite object o (unit record u = s_0726 + o[0x0c]*0x34, frame an =
   (u+0x13)[u[0x12]]; f_12ce_0020(0x12) when it is null, with BX/DX as the original leaves them) towards its target u.w26 / u.w28 -
   an.w0d/2 with the move limits of m (+0x0f x, +0x11 y), moving only when c[5] is set. Arrived
   (both distances < 4, 16-bit abs) -> f_13d5_00a7(o, o[0x0c]), g_07e2 = 3 (before) or 5 (after
   the move), f_2b98_0a53(o). Unless m[0x1c] bit 2: x speed is +-m.wf by the facing o[0x0b] when
   dy != 0 or the target is behind. Off screen (o.w8 < -0x0e or > 0xe0) -> g_07e2 = 4, done.
   Else animate: ++o[0x0e] up to m[0x1b], then loop to m[0x1a] or (0xff) finish with
   g_07e2 = 6. x distance in a plain local (Watcom uses SI for it anyway); locals in its frame layout. */
#include "ghidra.h"
#include "regmirror.h"
extern volatile u8 FAR s_0726[];
extern volatile u8 __near g_07e2;
extern int FN f_12ce_0020r(u16 bxv, u16 dxv, int code);
u16 rdw(u16 off, u16 seg);
#pragma aux rdw = 0x8e 0xc2 0x26 0x8b 0x07 parm [bx] [dx] value [ax] modify exact [es ax];
u16 es_dx0(u16 seg);
#pragma aux es_dx0 = 0x8e 0xc2 0x31 0xd2 parm [dx] value [dx] modify exact [es dx];
#pragma aux f_12ce_0020r "_f_12ce_0020" parm caller [bx] [dx] modify [ax bx cx dx es];
extern int FN f_13d5_00a7();
extern int FN f_2b98_0a53();
#define OB(k) (*(volatile u8 FAR*)(o + (k)))
#define OW(k) (*(volatile int FAR*)(o + (k)))
#define MW(k) (*(volatile int FAR*)(m + (k)))
#define UW(k) (*(volatile int FAR*)(L.u + (k)))
#define ABS4(v) ((int)((v) < 0 ? -(u16)(v) : (u16)(v)) < 4)
#define SI ((int)rm_get_si())
void FN x_2b98_0d82(u8 FAR * volatile o, u8 FAR * volatile m, u8 FAR * volatile c)
{
  volatile struct { int dy; u8 FAR *tbl; u8 FAR *u; u8 FAR *an; } L;
  rm_save_si();
  L.u = (u8 FAR*)s_0726 + o[0xc] * 0x34;
  L.tbl = *(u8 FAR * volatile FAR*)(L.u + 0x13);
  ((volatile u16*)&L.an)[0] = rdw(((volatile u16*)&L.tbl)[0] + L.u[0x12] * 4, ((volatile u16*)&L.tbl)[1]);
  ((volatile u16*)&L.an)[1] = rdw(((volatile u16*)&L.tbl)[0] + L.u[0x12] * 4 + 2, ((volatile u16*)&L.tbl)[1]);
  if (L.an == 0) {
    u16 bo = ((volatile u16*)&L.tbl)[0] + L.u[0x12] * 4;
    f_12ce_0020r(bo, es_dx0(((volatile u16*)&L.tbl)[1]), 0x12);
  }
  rm_set_si(UW(0x26) - OW(8));
  L.dy = UW(0x28) - OB(0xa) - (*(volatile int FAR*)(L.an + 0xd) >> 1);
  if (ABS4(SI) && ABS4(L.dy)) {
    f_13d5_00a7(o, (u16)OB(0xc));
    g_07e2 = 3;
    f_2b98_0a53(o);
    goto out;
  }
  if (-MW(0x11) > L.dy) L.dy = -MW(0x11);
  else if (MW(0x11) < L.dy) L.dy = MW(0x11);
  if (c[5] != 0) OB(0xa) = OB(0xa) + (u8)L.dy;
  L.dy = UW(0x28) - OB(0xa) - (*(volatile int FAR*)(L.an + 0xd) >> 1);
  if (MW(0xf) < SI) rm_set_si(MW(0xf));
  else if (-MW(0xf) > SI) rm_set_si(-MW(0xf));
  if ((m[0x1c] & 4) == 0) {
    if (L.dy != 0 || ((s8)OB(0xb) == 0 && SI < 0) || (OB(0xb) != 0 && SI > 0)) {
      if (OB(0xb) != 0) rm_set_si(-MW(0xf));
      else rm_set_si(MW(0xf));
    }
  }
  if (c[5] != 0) OW(8) += SI;
  rm_set_si(UW(0x26) - OW(8));
  L.dy = UW(0x28) - OB(0xa) - (*(volatile int FAR*)(L.an + 0xd) >> 1);
  if (ABS4(SI) && ABS4(L.dy)) {
    f_13d5_00a7(o, (u16)OB(0xc));
    g_07e2 = 5;
    f_2b98_0a53(o);
    goto out;
  }
  if (OW(8) < -0xe || OW(8) > 0xe0) {
    g_07e2 = 4;
    f_2b98_0a53(o);
    goto out;
  }
  OB(0xe)++;
  if (OB(0xe) >= m[0x1b]) {
    if (m[0x1a] != 0xff) OB(0xe) = m[0x1a];
    else {
      f_2b98_0a53(o);
      g_07e2 = 6;
    }
  }
out:
  rm_rest_si();
}
/* PARKED r16z: screen b34 default 200/0/200, deep 238/4/158. The SI mirror was dropped (Watcom
   uses SI as a temporary and clobbered it); the fatal call f_12ce_0020(0x12) now gets the
   original's BX/DX/ES, but SI at that call is Watcom's temporary (0x0203) instead of the
   caller's value, and the callee's output differs (DGROUP bytes 0x24319/a). Next: keep SI free
   until that call (compute the BX value with an inline helper). */
/* Update r16z (2026-12-02 18:01 ET): SI and CX now kept as the caller's up to the fatal call (the
   table words read by an inline helper rdw, all far-pointer halves read as words, so Watcom needs
   no SI and no CX there). Screen b41: default 200/0/200 cov 93.9%; deep 241 ok / 1 DIFF / 158
   budget (was 11 DIFF). The last DIFF (args 29,346,8700,8000,62b,8f00) is memory written after
   the fatal call returns (0x24100, 0x27c98, 0x33900); --stk-filter excludes nothing. Next: trialtrace
   that trial (TRIAL=-2 --deep) to see which store differs. */
/* Update r16z (18:53 ET): traced trial 289 with the new OWN=1 trialtrace (own code only): on both
   sides the function runs to the fatal call f_12ce_0020(0x12) and never comes back (orig 32
   instructions, C 58), with identical AX/BX/DX/SI/DI/ES/BP/SP at the call. So the remaining DIFF
   is inside the fatal handler (f_320a: message print then exit path), from state other than the
   registers: candidates are the return address the call pushes (2b98:0de0 vs F800:xxxx) and the
   stack below the frame. Next: trace the handler with OWN covering f_320a_0000 and diff the two
   logs; if it reads its caller's return address, this is a harness artefact to document. */
/* Update r16z (19:43 ET): traced trial 289 again with OWNX="x_220a_0000" (the fatal handler
   f_12ce_0020 -> 220a:0000 = 0x320a0). Both sides run the same handler instructions. The first
   register difference comes right after the handler calls f_0000_0295(word DGROUP 0x7c4): it
   returns BX = 3b98 (orig) vs f800 (C) and DX = 0011 vs 0026. Those are the caller's code
   segment and a matching offset, so the RTL routine reads its caller chain (return CS:IP)
   through BP/stack. That is a harness artefact (the C runs at F800, not 2b98), not behaviour.
   Still parked; counting it needs a documented rule for return-address-dependent callees,
   which needs approval first. */

/* MANDATE RUN (2026-12-09, part 117): default gate fully clean
   (200/0/200); deep 241/1/158, the sole DIFF (trial 289) traced:
   identical for 6370 steps inside the f_12ce_0020 fatal handler,
   first divergence a single memory-loaded AX inside the handler
   (analysis/deviation/0d82/run1/). Promoted under CHANGES.md
   deviation D16 into the FUNCTIONAL count only. */
