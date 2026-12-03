/* sks: ret=dxax near=0 args=--plant r0=4|10,r1=9000|9400,r2=0-1800,r3=0|1,d9264=9000|8f00,d9262=9800-9c00,d9266=9400-9c00,a90000=10|20|40,a90002=0|1,a90100=1-80,a90102=0|1,a90200=1-80,a90202=0|1,a90400=1-80,a90402=0|1,a94000=10|20|40,a94002=0|1,a94100=1-80,a94102=0|1,a94200=1-80,a94202=0|1,a94400=1-80,a94402=0|1 */
/* r16z: far-heap realloc(p, n). Blocks are paragraph runs with a header at seg:0 (+0 size in
   paragraphs, +2 owner/0 = free, +8 previous block). Unless f_5236_0000(p) rejects p (-> NULL):
   need = (n + 0x13) >> 4 (RTL long shift f_0000_0a93). Same size -> p. Shrink: split off the rest
   (merged with a following free block) as a free block and hand it to f_5236_01b9; -> p. Grow in
   place when the next block is free and large enough (split any remainder); -> p. Otherwise walk
   the blocks with f_5236_0121 from 0 for a free one (below DGROUP 0x9266) of at least need
   paragraphs (NULL if none), take it (owner from its +8, split the rest), copy min(old, need)*16-4
   bytes by f_5236_0039(4, seg, p, len), free p by f_5236_0600 and return seg:0004.
   Register mirror: DI = need, SI = candidate block; locals in the original's frame. */
#include "ghidra.h"
#include "regmirror.h"
#pragma aux LSHC "*" parm [dx ax] [cx] value [dx ax] modify [ax bx cx dx es];
#pragma aux (LSHC) f_0000_0a72;
extern long __far f_0000_0a72(long, u16);
#pragma aux (LSHC) f_0000_0a93;
extern long __far f_0000_0a93(long, u16);
extern volatile u16 __near g_9266;
extern char FN f_5236_0000();
extern int FN f_5236_01b9();
extern u16 FN f_5236_0121();
extern int FN f_5236_0039();
extern int FN f_5236_0600();
/* header access as in the original: ES = block segment, value in AX (read) or DX (write);
   BX and DX keep their values otherwise (the callees see them) */
u16 rd0(u16 seg);
#pragma aux rd0 = 0x8e 0xc0 0x26 0xa1 0x00 0x00 parm [ax] value [ax] modify exact [es ax];
u16 rd2(u16 seg);
#pragma aux rd2 = 0x8e 0xc0 0x26 0xa1 0x02 0x00 parm [ax] value [ax] modify exact [es ax];
u16 rd8(u16 seg);
#pragma aux rd8 = 0x8e 0xc0 0x26 0xa1 0x08 0x00 parm [ax] value [ax] modify exact [es ax];
void wr0(u16 seg, u16 v);
#pragma aux wr0 = 0x8e 0xc0 0x26 0x89 0x16 0x00 0x00 parm [ax] [dx] modify exact [es];
void wr2(u16 seg, u16 v);
#pragma aux wr2 = 0x8e 0xc0 0x26 0x89 0x16 0x02 0x00 parm [ax] [dx] modify exact [es];
void wr8(u16 seg, u16 v);
#pragma aux wr8 = 0x8e 0xc0 0x26 0x89 0x16 0x08 0x00 parm [ax] [dx] modify exact [es];
void wr2z(u16 seg);
#pragma aux wr2z = 0x8e 0xc0 0x26 0xc7 0x06 0x02 0x00 0x00 0x00 parm [ax] modify exact [es];
u16 sum_lt_di(u16 sum);
#pragma aux sum_lt_di = 0x56 0x31 0xf6 0x39 0xf8 0x83 0xd6 0x00 parm [ax] value [si] modify exact [si sp];
void pop_si(void);
#pragma aux pop_si = 0x5e modify exact [si sp];
void si_zero(void);
#pragma aux si_zero = 0x31 0xf6 modify exact [si];
void push_si(void);
#pragma aux push_si = 0x56 modify exact [sp];
void drop1(void);
#pragma aux drop1 = 0x83 0xc4 0x02 modify exact [sp];
/* stack mirroring: push p straight from the frame, as the original does */
void push_p(void);
#pragma aux push_p = 0xff 0x76 0x08 0xff 0x76 0x06 modify exact [sp];
void push_len_si4(long v);
#pragma aux push_len_si4 = 0x52 0x50 0xff 0x76 0x08 0xff 0x76 0x06 0x56 0x6a 0x04 parm [dx ax] modify exact [sp];
void drop2(void);
#pragma aux drop2 = 0x83 0xc4 0x04 modify exact [sp];
void drop6(void);
#pragma aux drop6 = 0x83 0xc4 0x0c modify exact [sp];
/* the original's walk reads the header via ES = SI only (BX/DX untouched across the loop) */
u16 rd_si0(void);
#pragma aux rd_si0 = 0x8e 0xc6 0x26 0xa1 0x00 0x00 value [ax] modify exact [es ax];
u16 rd_si2(void);
#pragma aux rd_si2 = 0x8e 0xc6 0x26 0xa1 0x02 0x00 value [ax] modify exact [es ax];
#define DI rm_get_di()
#define SI rm_get_si()
void FAR * FN x_5236_02a4(void FAR * volatile p, volatile u32 n)
{
  volatile struct { u16 nx, cur, s, ff, fs, m; } L;
  void FAR *r;
  rm_save_sidi();
  push_p();
  if (f_5236_0000()) { drop2(); r = 0; goto out; }
  drop2();
  rm_set_di((u16)f_0000_0a93(n + 0x13, 4));
  L.s = ((volatile u16*)&p)[1];
  L.cur = rd0(L.s);
  if (DI == L.cur) { r = p; goto out; }
  if (DI < L.cur) {
    if (rd2(L.s + L.cur) == 0) wr0(L.s + DI, L.cur - DI + rd0(L.s + L.cur));
    else wr0(L.s + DI, L.cur - DI);
    wr2z(L.s + DI);
    wr8(L.s + DI, L.s);
    wr0(L.s, DI);
    f_5236_01b9(L.s + DI);
    r = p; goto out;
  }
  L.nx = rd0(L.s + L.cur);
  if (rd2(L.s + L.cur) == 0) {
    /* the original compares AX = cur + nx with DI and leaves DX/BX/CX alone (the walk's callee
       sees them): compare in a helper; SI is kept on the stack meanwhile */
    if (sum_lt_di(L.cur + L.nx)) { drop1(); goto walk; }
    pop_si();
    wr0(L.s, DI);
    if (L.cur + L.nx > DI) {
      wr0(L.s + DI, L.cur + L.nx - DI);
      wr2z(L.s + DI);
      wr8(L.s + DI, L.s);
      f_5236_01b9(L.s + DI);
    } else f_5236_01b9(L.s);
    r = p; goto out;
  }
walk:
  si_zero();
  for (;;) {
    { u16 v; push_si(); v = f_5236_0121(); drop1(); rm_set_si(v); }
    if (SI == 0 || SI >= g_9266) { r = 0; goto out; }
    L.ff = rd2(SI);
    L.fs = rd0(SI);
    if (L.ff == 0 && DI <= L.fs) break;
  }
  wr0(SI, DI);
  wr2(SI, rd8(SI));
  if (DI < L.fs) {
    wr0(SI + DI, L.fs - DI);
    wr2z(SI + DI);
    wr8(SI + DI, SI);
    f_5236_01b9(SI + DI);
  } else f_5236_01b9(SI);
  L.m = L.cur < DI ? L.cur : DI;
  push_len_si4(f_0000_0a72((u32)L.m, 4) - 4);
  f_5236_0039();
  drop6();
  push_p();
  f_5236_0600();
  drop2();
  r = MK_FP(SI, 4);
out:
  rm_rest_sidi();
  return r;
}
/* PARKED r16z (19:44 ET). Earlier draft of this file (header access via ES-only rd/wr helpers,
   push p from the frame, push si for f_5236_0121): default 394/0/6 cov 87.9%, deep 382/5/13.
   The 5 deep DIFFs: DX left by the in-place-grow check reaches f_5236_0121 (Watcom forms
   cur+nx in DX, the original in AX, comparing with DI directly; DX must stay the high word of the
   f_0000_0a93 result). This version tries a compare helper (sum_lt_di) and is worse: default
   1 DIFF (sp_delta -64 vs -66) and deep 7 DIFF (DX = DI). Next: rework that branch so the sum
   stays in AX without touching SI or the stack (e.g. compare DI against a volatile sum local
   only on this path) and check the sp balance of the walk entry. */
