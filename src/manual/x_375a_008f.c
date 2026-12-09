/* sks: ret=dxax near=0 */
/* Hand port (2026-12-09 continuation) of x_375a_008f (375a:008f, 993 B):
   clamped 32-bit transfer toward the s_0ef4 per-slot position tables.
   idx = [bp+6] (held in SI as in the original), pos pair p2/p3 =
   [bp+8]/[bp+0xa], amount = [bp+0xc] lo / [bp+0xe] hi (the pair is
   rewritten in place when clamped). cur = dword s_0ef4[idx*4+0x1320],
   lim = dword s_0ef4[idx*4+0xaa0]; if cur >= lim, returns the amount
   pair itself in DX:AX (the 00d4 exit). If cur + amount > lim,
   amount = lim - cur (stored back to the parameter slots). Other
   exits return (entry amount) - (clamped amount) in DX:AX.
   For idx 0, phase A first transfers against DGROUP limit1
   (0x2a51:0x2a4f) via f_12a6_0025 + f_0000_032f, then against
   limit2 = limit1 + (0x2a55:0x2a53) via f_12a6_0025 + f_0000_05c5
   (positions relative to limit1), then calls f_0000_0c57(slot0 word,
   cur, 0) when limit2 <= cur. Each phase-A step advances the pos
   pair by (amount>>4 via f_0000_0ab3 with CL=4) : (amount & 0xf)
   and cur/rem by the step amount.
   Phase B (all idx): chunked loop, chunk = 0xc000 unless the
   remaining high word is 0 and lo <= 0xc000; n = f_0000_0d07(
   slot word s_0ef4[idx*2+0x2420], p2c, p3c, chunk); on a short
   result, f_0000_2747(g_45a3, slot dword s_0ef4[idx*4]) and
   f_12a6_0057() (fatal) and stop; else rem -= n, the pos pair is
   renormalised by f_12a6_0025(p2c + n, p3c) (DX:AX result), and
   cur += n.
   The frame is the original's sub sp,0x14 as one array: AT(off)
   is the word at [bp-off]: AT(2) slot word (phase A: caller's DI
   stash), AT(4)/AT(6) entry amount hi/lo, AT(8)/AT(0xa) step
   amount hi/lo (phase B: DI result stash / have-DI flag),
   AT(0xc)/AT(0xe) remaining hi/lo, AT(0x10) chunk,
   AT(0x12)/AT(0x14) pos-pair copies p3c/p2c. SI = idx and DI are
   held in the register mirror and RE-PINNED immediately before
   every call: Watcom otherwise uses SI/DI as scratch for u32
   arithmetic (seen in wdis and in a trace: SI was 0x2800 at a
   callee entry). All address arithmetic uses the stack idx
   parameter, never rm_get_si(). The f_12a6_0025 -> f_0000_032f /
   05c5 pairs use the original's deferred-cleanup stack layout
   (the step amount and position words stay pushed under the
   second call, the x_375a_0953 pattern), and f_0000_0d07 is
   entered via push0d07 so AX = chunk at entry (a plain C call
   left the handle's low byte in AL, seen at the DOS read inside:
   orig AX = 0x3f00, cand 0x3f6d). */
#include "ghidra.h"
#include "regmirror.h"
/* Local re-declaration of the two pin helpers with truthful modify
   lists: regmirror.h hides SI/DI from Watcom (modify exact []),
   which is correct only when Watcom never uses SI/DI itself. This
   function's u32 work makes Watcom allocate SI as scratch, so the
   pins must be visible: Watcom then saves SI+DI in the prologue
   and restores the caller's values in the epilogue, exactly like
   the original's push si / push di frame. */
#pragma aux rm_set_si = 0x8b 0xf0 parm [ax] modify exact [si];
#pragma aux rm_set_di = 0x8b 0xf8 parm [ax] modify exact [di];
extern char FAR s_0ef4[];
extern char FAR g_45a3[];
extern u32 FN f_12a6_0025();
extern int FN f_0000_032f();
extern int FN f_0000_05c5();
extern int FN f_0000_0c57();
extern int FN f_0000_0d07();
extern int FN f_0000_2747();
extern int FN f_12a6_0057();
extern u32 __far f_0000_0ab3();
#pragma aux f_0000_0ab3 "_f_0000_0ab3" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx];
void push_w(u16 w);
#pragma aux push_w = 0x50 parm [ax] modify exact [sp];
void pop_8(void);
#pragma aux pop_8 = 0x83 0xc4 0x08 modify exact [sp];
/* SP normalisation around call sites: the original's frame is
   0x18 below BP, and this build's is exactly 0x18 too (prologue
   push bp / mov bp,sp / push si / push di / sub sp,0x14 -- the
   SI+DI saves appear because rm_set_si/rm_set_di are re-declared
   above with truthful modify lists, so Watcom saves and restores
   the caller's SI/DI itself, like the original). Callee chains
   that derive a frame from SP (seen in f_0000_032f's chain)
   observe SP differences, so SP is set to BP-0x18 before the
   pushes of a call and restored to BP-0x18 after its cleanup
   (both lea's are no-ops while the depth stays 0x18; they guard
   against codegen drift). VERIFY the prologue in wdis after any
   edit. Two register lessons from the screens: (1) a C local
   that Watcom keeps in SI is destroyed by an rm_set_si pin --
   after any pin, step amounts are re-read from the AMT frame
   slots, never from the local; (2) Watcom uses CX as its
   ES-segment scratch for far reads, so CX is captured into a
   frame slot after each call step and re-pinned before the
   next call (the value the original carries in CX: the entry
   clamp-check sum low word, the s_0ef4 segment when the clamp
   path ran, then whatever each callee chain leaves). */
void sp_norm(void);
#pragma aux sp_norm = 0x8d 0x66 0xe8 modify exact [sp];
void sp_rest(void);
#pragma aux sp_rest = 0x8d 0x66 0xe8 modify exact [sp];
void set_bx(u16 v);
#pragma aux set_bx = 0x8b 0xd8 parm [ax] modify exact [];
u16 get_cx(void);
#pragma aux get_cx = 0x89 0xc8 value [ax] modify exact [ax];
void set_es0ef4(u16 seg);
#pragma aux set_es0ef4 = 0x8e 0xc0 parm [ax] modify exact [es];
#define SEG0EF4 ((u16)((u32)(void FAR*)s_0ef4 >> 16))
/* push CHUNK, P3C, P2C, TBLW out of the frame array through an
   SS-based pointer (offsets +4, +2, +0, +18), then AX = CHUNK and
   BX = SI*2 (a: first iteration) or SI*4 (b: later iterations),
   the original's BX at the f_0000_0d07 call. Based-pointer form
   so Watcom frame-layout shifts cannot break it. */
void push0d07a(u16 __based(__segname("SS")) *fr);
#pragma aux push0d07a = 0x36 0xff 0x77 0x04 0x36 0xff 0x77 0x02 0x36 0xff 0x37 \
  0x36 0xff 0x77 0x12 0x36 0x8b 0x47 0x04 0x89 0xf3 0xd1 0xe3 parm [bx] modify exact [ax bx sp];
void push0d07b(u16 __based(__segname("SS")) *fr);
#pragma aux push0d07b = 0x36 0xff 0x77 0x04 0x36 0xff 0x77 0x02 0x36 0xff 0x37 \
  0x36 0xff 0x77 0x12 0x36 0x8b 0x47 0x04 0x89 0xf3 0xc1 0xe3 0x02 parm [bx] modify exact [ax bx sp];
#define AT(off) L[(0x14 - (off)) / 2]
#define TBLW AT(2)
#define ORIGHI AT(4)
#define ORIGLO AT(6)
#define AMTHI AT(8)
#define AMTLO AT(0xa)
#define REMHI AT(0xc)
#define REMLO AT(0xe)
#define CHUNK AT(0x10)
#define P3C AT(0x12)
#define P2C AT(0x14)
#define REM32 (((u32)REMHI << 16) | REMLO)
#define SETREM(v) do { REMHI = (u16)((v) >> 16); REMLO = (u16)(v); } while (0)
#define CUR32 (*(u32 FAR*)(s_0ef4 + (u16)(idx * 4) + 0x1320))
#define LIM32 (*(u32 FAR*)(s_0ef4 + (u16)(idx * 4) + 0xaa0))
#define LIM1 (*(u32 FAR*)MK_DG(0x2a4f))
#define LIM2S (*(u32 FAR*)MK_DG(0x2a53))

u32 FN x_375a_008f(volatile u16 idx, volatile u16 p2, volatile u16 p3,
                   volatile u16 alo, volatile u16 ahi)
{
  volatile u16 L[10];

  TBLW = rm_get_di();                     /* stash caller's DI (phase A) */
  rm_set_si(idx);
  ORIGHI = ahi; ORIGLO = alo;             /* entry amount */
  if (CUR32 >= LIM32) {                   /* 00d4 exit: DX:AX = amount pair */
    return ((u32)ahi << 16) | alo;
  }
  CHUNK = (u16)(alo + (u16)CUR32);        /* CX from here on: the 00ed sum low word */
  if (CUR32 + (((u32)ahi << 16) | alo) > LIM32) {
    u32 v = LIM32 - CUR32;
    alo = (u16)v; ahi = (u16)(v >> 16);   /* clamped, in place */
    CHUNK = SEG0EF4;                      /* the original reloads ES via CX here */
  }
  SETREM(((u32)ahi << 16) | alo);
  P3C = 0;                                /* CX source: 0 = entry sum, else P2C capture */
  if (idx == 0) {
    /* phase A1: against limit1 */
    if (CUR32 < LIM1) {
      u32 a = LIM1 - CUR32;
      u32 use = a <= REM32 ? a : REM32;
      AMTHI = (u16)(use >> 16); AMTLO = (u16)use;
      sp_norm();
      push_w(AMTHI); push_w(AMTLO); push_w((u16)(CUR32 >> 16)); push_w((u16)CUR32);
      rm_set_si(idx); rm_set_di(TBLW); rm_set_cx(CHUNK);
      {
        u32 r = f_12a6_0025(p2, p3);
        f_0000_032f(r);
      }
      pop_8();
      sp_rest();
      CUR32 += ((u32)AMTHI << 16) | AMTLO;   /* step re-read from the slots: */
      SETREM(REM32 - (((u32)AMTHI << 16) | AMTLO));  /* the C local sat in SI */
      rm_set_si(idx);
      p3 = (u16)(p3 + (u16)f_0000_0ab3(((u32)AMTHI << 16) | AMTLO, 4));
      p2 = (u16)(p2 + (AMTLO & 0xf));
      P2C = get_cx(); P3C = 1;            /* CX as the original has it after A1 */
    }
    /* phase A2: against limit2, positions relative to limit1 */
    if (REM32 != 0 && CUR32 < LIM1 + LIM2S) {
      u32 a = (LIM1 + LIM2S) - CUR32;
      u32 use = a <= REM32 ? a : REM32;
      u32 rel = CUR32 - LIM1;
      AMTHI = (u16)(use >> 16); AMTLO = (u16)use;
      sp_norm();
      push_w(AMTHI); push_w(AMTLO); push_w((u16)(rel >> 16)); push_w((u16)rel);
      rm_set_si(idx); rm_set_di(TBLW);
      set_es0ef4(SEG0EF4);              /* original: ES = s_0ef4 seg at the pair */
      rm_set_cx(P3C ? P2C : CHUNK);       /* Watcom used CX as ES scratch above */
      {
        u32 r = f_12a6_0025(p2, p3);
        f_0000_05c5(r);
      }
      pop_8();
      sp_rest();
      CUR32 += ((u32)AMTHI << 16) | AMTLO;   /* step re-read from the slots: */
      SETREM(REM32 - (((u32)AMTHI << 16) | AMTLO));  /* the C local sat in SI */
      rm_set_si(idx);
      p3 = (u16)(p3 + (u16)f_0000_0ab3(((u32)AMTHI << 16) | AMTLO, 4));
      p2 = (u16)(p2 + (AMTLO & 0xf));
      P2C = get_cx(); P3C = 2;
    }
    /* phase A3 */
    if (LIM1 + LIM2S <= CUR32) {
      rm_set_si(idx); rm_set_di(TBLW); rm_set_cx(P3C ? P2C : CHUNK);
      sp_norm();
      f_0000_0c57(*(u16 FAR*)(s_0ef4 + 0x2420), (u16)CUR32, (u16)(CUR32 >> 16), 0);
      sp_rest();
      P2C = get_cx(); P3C = 3;
    }
    if (REM32 == 0) goto out;
  }
  /* phase B */
  AMTLO = TBLW;                           /* DI source: caller's DI, then each result */
  AMTHI = 0;                              /* no DI result yet */
  if (P3C) CHUNK = P2C;                   /* CX after phase A, else the entry sum */
  TBLW = *(u16 FAR*)(s_0ef4 + (u16)(idx * 2) + 0x2420);
  P3C = p3; P2C = p2;
  while (REM32 != 0) {
    rm_set_cx(CHUNK);                     /* CX capture from the previous step */
    CHUNK = (REMHI != 0 || REMLO > 0xc000) ? 0xc000 : REMLO;
    rm_set_di(AMTLO);
    rm_set_si(idx);
    rm_set_dx(p2);                        /* original: DX = p2 all through phase B */
    sp_norm();
    if (AMTHI) push0d07b(L); else push0d07a(L);
    AMTLO = (u16)f_0000_0d07();
    pop_8();
    sp_rest();
    AMTHI = 1;
    if (AMTLO != CHUNK) {
      rm_set_si(idx); rm_set_di(AMTLO);
      rm_set_dx(p2);
      set_bx((u16)(idx * 4));
      sp_norm();
      f_0000_2747((char FAR*)g_45a3, *(u32 FAR*)(s_0ef4 + (u16)(idx * 4)));
      f_12a6_0057();
      sp_rest();
      goto out;
    }
    SETREM(REM32 - AMTLO);
    rm_set_si(idx); rm_set_di(AMTLO);
    rm_set_dx(p2);
    sp_norm();
    {
      u32 r = f_12a6_0025((u16)(P2C + AMTLO), P3C);
      P2C = (u16)r; P3C = (u16)(r >> 16);
    }
    sp_rest();
    CHUNK = get_cx();                     /* CX as the callee chain left it */
    CUR32 += AMTLO;                       /* (capture first: Watcom's add uses CX) */
  }
out:
  {
    u32 r = (((u32)ORIGHI << 16) | ORIGLO) - (((u32)ahi << 16) | alo);
    return r;
  }
}
